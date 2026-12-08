.class public Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;
.super Lcom/sec/internal/ims/imsservice/handler/ImHandler;
.source "ResipImHandler.java"


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "UseSparseArrays"
    }
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;,
        Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;,
        Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;
    }
.end annotation


# static fields
.field private static final EVENT_ACCEPT_FT_SESSION:I = 0x5

.field private static final EVENT_ACCEPT_IM_SESSION:I = 0x2

.field private static final EVENT_ADD_PARTICIPANTS:I = 0xc

.field private static final EVENT_CANCEL_FT_SESSION:I = 0x6

.field private static final EVENT_CHANGE_GC_ICON:I = 0x1e

.field private static final EVENT_CHANGE_GC_LEADER:I = 0x13

.field private static final EVENT_CHANGE_GC_SUBJECT:I = 0x16

.field private static final EVENT_CHANGE_GROUP_ALIAS:I = 0x17

.field private static final EVENT_CHATBOT_ANONYMIZE:I = 0x20

.field private static final EVENT_CLOSE_IM_SESSION:I = 0x3

.field private static final EVENT_DESTROY_FT_SESSION:I = 0x10

.field private static final EVENT_EXTEND_TO_GROUP_CHAT:I = 0xd

.field private static final EVENT_REJECT_FT_SESSION:I = 0x7

.field private static final EVENT_REJECT_IM_GC_SESSION:I = 0x14

.field private static final EVENT_REJECT_IM_SESSION:I = 0x11

.field private static final EVENT_REMOVE_PARTICIPANTS:I = 0x15

.field private static final EVENT_REPORT_CHATBOT_AS_SPAM:I = 0x1f

.field private static final EVENT_SEND_COMPOSING_NOTIFICATION:I = 0x9

.field private static final EVENT_SEND_DISPOSITION_NOTIFICATION:I = 0xa

.field private static final EVENT_SEND_FT_DISPOSITION_NOTIFICATION:I = 0xe

.field private static final EVENT_SEND_IM_MESSAGE:I = 0x4

.field private static final EVENT_SEND_MESSAGE_REVOKE_REQUEST:I = 0x1c

.field private static final EVENT_SET_MORE_INFO_TO_SIP_USER_AGENT:I = 0x1d

.field private static final EVENT_STACK_NOTIFY:I = 0x64

.field private static final EVENT_START_FT_MEDIA:I = 0x12

.field private static final EVENT_START_FT_SESSION:I = 0x8

.field private static final EVENT_START_IM_SESSION:I = 0x1

.field private static final EVENT_SUBSCRIBE_GROUP_CHAT_INFO:I = 0x19

.field private static final EVENT_SUBSCRIBE_GROUP_CHAT_LIST:I = 0x18

.field private static final GROUPCHAT_ROLE_ADMIN:Ljava/lang/String; = "Administrator"

.field private static final GROUPCHAT_ROLE_CHAIRMAN:Ljava/lang/String; = "chairman"


# instance fields
.field private final mChatbotAnonymizeNotifyRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mChatbotAnonymizeResponseRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mComposingRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mConferenceInfoUpdateRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mFtSessions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;",
            ">;"
        }
    .end annotation
.end field

.field private final mGroupChatInfoRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mGroupChatListRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mImdnFailedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private mImdnHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;

.field private final mIncomingFileTransferRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mIncomingMessageRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mIncomingSessionRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mMessageFailedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mMessageRevokeResponseRegistransts:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mPendingFtSessions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;",
            ">;"
        }
    .end annotation
.end field

.field private final mPendingSessions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;",
            ">;"
        }
    .end annotation
.end field

.field private final mReportChatbotAsSpamRespRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mSendMessageRevokeResponseRegistransts:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mSessionClosedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mSessionEstablishedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mSessions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;",
            ">;"
        }
    .end annotation
.end field

.field private mStackResponseHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;

.field private final mTransferProgressRegistrants:Lcom/sec/internal/ims/util/RegistrantList;


# direct methods
.method public constructor <init>(Landroid/os/Looper;)V
    .locals 4
    .param p1, "looper"    # Landroid/os/Looper;

    .line 482
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/ImHandler;-><init>(Landroid/os/Looper;)V

    .line 245
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mFtSessions:Ljava/util/Map;

    .line 249
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mPendingFtSessions:Ljava/util/Map;

    .line 252
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessions:Ljava/util/Map;

    .line 256
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mPendingSessions:Ljava/util/Map;

    .line 258
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessionEstablishedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 259
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessionClosedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 260
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mIncomingSessionRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 261
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mIncomingFileTransferRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 262
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mIncomingMessageRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 263
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mComposingRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 264
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mConferenceInfoUpdateRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 265
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mMessageFailedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 266
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mImdnFailedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 267
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mTransferProgressRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 269
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mGroupChatListRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 270
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mGroupChatInfoRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 271
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mMessageRevokeResponseRegistransts:Lcom/sec/internal/ims/util/RegistrantList;

    .line 272
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSendMessageRevokeResponseRegistransts:Lcom/sec/internal/ims/util/RegistrantList;

    .line 273
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mChatbotAnonymizeResponseRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 274
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mChatbotAnonymizeNotifyRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 275
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mReportChatbotAsSpamRespRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 483
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;

    invoke-direct {v0, p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;-><init>(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mStackResponseHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;

    .line 484
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;

    invoke-direct {v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mImdnHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;

    .line 487
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getInstance()Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mStackResponseHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;

    const/16 v2, 0x64

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->registerImHandler(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 488
    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;
    .param p1, "x1"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;

    .line 205
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleStartImSessionResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;)V

    return-void
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;
    .param p1, "x1"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;

    .line 205
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleAcceptImSessionResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;)V

    return-void
.end method

.method static synthetic access$1000(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;
    .param p1, "x1"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;

    .line 205
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleRejectFtSessionResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;)V

    return-void
.end method

.method static synthetic access$1100(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;
    .param p1, "x1"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;

    .line 205
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleRejectImSessionResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;)V

    return-void
.end method

.method static synthetic access$1200(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;
    .param p1, "x1"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;
    .param p2, "x2"    # Landroid/os/Message;

    .line 205
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleCloseImSessionResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$1300(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;
    .param p1, "x1"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;

    .line 205
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleChangeGroupChatSubjectResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;)V

    return-void
.end method

.method static synthetic access$1400(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;
    .param p1, "x1"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;

    .line 205
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleChangeGroupChatIconResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;)V

    return-void
.end method

.method static synthetic access$1500(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;
    .param p1, "x1"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;

    .line 205
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleChangeGroupChatAliasResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;)V

    return-void
.end method

.method static synthetic access$1600(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;
    .param p1, "x1"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;

    .line 205
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleSubscribeGroupChatListResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;)V

    return-void
.end method

.method static synthetic access$1700(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;
    .param p1, "x1"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;

    .line 205
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleSubscribeGroupChatInfoResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;)V

    return-void
.end method

.method static synthetic access$1800(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;

    .line 205
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1900(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Landroid/os/Message;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendMessageRevokeInternalResponse;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;
    .param p1, "x1"    # Landroid/os/Message;
    .param p2, "x2"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendMessageRevokeInternalResponse;

    .line 205
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleSendMessageRevokeInternalResponse(Landroid/os/Message;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendMessageRevokeInternalResponse;)V

    return-void
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendImMessageResponse;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;
    .param p1, "x1"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendImMessageResponse;

    .line 205
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleSendMessageResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendImMessageResponse;)V

    return-void
.end method

.method static synthetic access$2000(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;
    .param p1, "x1"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;

    .line 205
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleSetMoreInfoToSipUAResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;)V

    return-void
.end method

.method static synthetic access$2100(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;

    .line 205
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;
    .param p1, "x1"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 205
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    return-void
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;
    .param p1, "x1"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;

    .line 205
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleChangeGroupChatLeaderResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;)V

    return-void
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;
    .param p1, "x1"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;

    .line 205
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleAddParticipantsResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;)V

    return-void
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;
    .param p1, "x1"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;

    .line 205
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleRemoveParticipantsResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;)V

    return-void
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;
    .param p1, "x1"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;

    .line 205
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleStartFtSessionResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;)V

    return-void
.end method

.method static synthetic access$800(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;
    .param p1, "x1"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;

    .line 205
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleAcceptFtSessionResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;)V

    return-void
.end method

.method static synthetic access$900(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;
    .param p1, "x1"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;

    .line 205
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleCancelFtSessionResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;)V

    return-void
.end method

.method private static adjustFilePath(Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "path"    # Ljava/lang/String;

    .line 4748
    return-object p0
.end method

.method private getImsUriOffsetArray(Lcom/google/flatbuffers/FlatBufferBuilder;Ljava/lang/Iterable;I)[I
    .locals 6
    .param p1, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p3, "size"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/flatbuffers/FlatBufferBuilder;",
            "Ljava/lang/Iterable<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;I)[I"
        }
    .end annotation

    .line 4767
    .local p2, "stringList":Ljava/lang/Iterable;, "Ljava/lang/Iterable<Lcom/sec/ims/util/ImsUri;>;"
    new-array v0, p3, [I

    .line 4768
    .local v0, "stringArray":[I
    const/4 v1, 0x0

    .line 4769
    .local v1, "i":I
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/util/ImsUri;

    .line 4770
    .local v3, "uri":Lcom/sec/ims/util/ImsUri;
    if-eqz v3, :cond_0

    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    .line 4771
    add-int/lit8 v4, v1, 0x1

    .end local v1    # "i":I
    .local v4, "i":I
    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v5

    aput v5, v0, v1

    move v1, v4

    .line 4772
    .end local v3    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v4    # "i":I
    .restart local v1    # "i":I
    :cond_0
    goto :goto_0

    .line 4773
    :cond_1
    return-object v0
.end method

.method private getStringOffsetArray(Lcom/google/flatbuffers/FlatBufferBuilder;Ljava/lang/Iterable;I)[I
    .locals 6
    .param p1, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p3, "size"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/flatbuffers/FlatBufferBuilder;",
            "Ljava/lang/Iterable<",
            "Ljava/lang/String;",
            ">;I)[I"
        }
    .end annotation

    .line 4757
    .local p2, "stringList":Ljava/lang/Iterable;, "Ljava/lang/Iterable<Ljava/lang/String;>;"
    new-array v0, p3, [I

    .line 4758
    .local v0, "stringArray":[I
    const/4 v1, 0x0

    .line 4759
    .local v1, "i":I
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 4760
    .local v3, "str":Ljava/lang/String;
    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    .line 4761
    add-int/lit8 v4, v1, 0x1

    .end local v1    # "i":I
    .local v4, "i":I
    invoke-virtual {p1, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v5

    aput v5, v0, v1

    move v1, v4

    .line 4762
    .end local v3    # "str":Ljava/lang/String;
    .end local v4    # "i":I
    .restart local v1    # "i":I
    :cond_0
    goto :goto_0

    .line 4763
    :cond_1
    return-object v0
.end method

.method private handleAcceptFtSessionRequest(Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;)V
    .locals 14
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;

    .line 2767
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleAcceptFtSessionRequest(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2769
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;->mRawHandle:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    .line 2770
    .local v0, "sessionHandle":Ljava/lang/Integer;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mFtSessions:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;

    .line 2771
    .local v1, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;
    const/4 v2, 0x0

    if-nez v1, :cond_1

    .line 2772
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "handleAcceptFtSessionRequest(): no session in map, return accept failure, id = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2777
    iget-object v3, p1, Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;->mCallback:Landroid/os/Message;

    if-eqz v3, :cond_0

    .line 2778
    iget-object v3, p1, Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;->mCallback:Landroid/os/Message;

    new-instance v4, Lcom/sec/internal/ims/im/event/FtResult;

    sget-object v5, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    sget-object v6, Lcom/sec/internal/ims/im/event/Result$Type;->ENGINE_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    invoke-static {v5, v6}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v5

    invoke-direct {v4, v5, v2}, Lcom/sec/internal/ims/im/event/FtResult;-><init>(Lcom/sec/internal/ims/im/event/Result;Ljava/lang/Object;)V

    invoke-direct {p0, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 2780
    iput-object v2, p1, Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;->mCallback:Landroid/os/Message;

    .line 2782
    :cond_0
    return-void

    .line 2784
    :cond_1
    iget-object v3, p1, Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;->mCallback:Landroid/os/Message;

    iput-object v3, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mAcceptCallback:Landroid/os/Message;

    .line 2785
    iget v3, p1, Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;->mMessageId:I

    iput v3, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mId:I

    .line 2788
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 2789
    .local v3, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    iget v4, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mUaHandle:I

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v4

    .line 2790
    .local v4, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v4, :cond_3

    .line 2791
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v6, "handleAcceptFtSessionRequest(): User agent not found!"

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2792
    iget-object v5, p1, Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;->mCallback:Landroid/os/Message;

    if-eqz v5, :cond_2

    .line 2793
    iget-object v5, p1, Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;->mCallback:Landroid/os/Message;

    new-instance v6, Lcom/sec/internal/ims/im/event/FtResult;

    sget-object v7, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    sget-object v8, Lcom/sec/internal/ims/im/event/Result$Type;->ENGINE_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    invoke-static {v7, v8}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v7

    invoke-direct {v6, v7, v2}, Lcom/sec/internal/ims/im/event/FtResult;-><init>(Lcom/sec/internal/ims/im/event/Result;Ljava/lang/Object;)V

    invoke-direct {p0, v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 2795
    iput-object v2, p1, Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;->mCallback:Landroid/os/Message;

    .line 2797
    :cond_2
    return-void

    .line 2801
    :cond_3
    new-instance v2, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v5, 0x0

    invoke-direct {v2, v5}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 2802
    .local v2, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    iget-object v5, p1, Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;->mFilePath:Ljava/lang/String;

    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->adjustFilePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v11

    .line 2803
    .local v11, "filePathOffset":I
    iget-object v5, p1, Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;->mUserAlias:Ljava/lang/String;

    if-eqz v5, :cond_4

    iget-object v5, p1, Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;->mUserAlias:Ljava/lang/String;

    goto :goto_0

    :cond_4
    const-string v5, ""

    :goto_0
    invoke-virtual {v2, v5}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v12

    .line 2806
    .local v12, "userAliasOffset":I
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestAcceptFtSession;->startRequestAcceptFtSession(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2807
    iget v5, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mHandle:I

    int-to-long v5, v5

    invoke-static {v2, v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestAcceptFtSession;->addSessionHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2808
    iget-wide v5, p1, Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;->mStart:J

    invoke-static {v2, v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestAcceptFtSession;->addStart(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2809
    iget-wide v5, p1, Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;->mEnd:J

    invoke-static {v2, v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestAcceptFtSession;->addEnd(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2810
    invoke-static {v2, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestAcceptFtSession;->addFilePath(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2811
    invoke-static {v2, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestAcceptFtSession;->addUserAlias(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2812
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestAcceptFtSession;->endRequestAcceptFtSession(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v5

    .line 2814
    .local v5, "offset":I
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2815
    const/16 v6, 0x229

    invoke-static {v2, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2816
    const/16 v6, 0x30

    invoke-static {v2, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 2817
    invoke-static {v2, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2818
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v13

    .line 2820
    .end local v5    # "offset":I
    .local v13, "offset":I
    const/16 v6, 0x229

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mStackResponseHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;

    const/4 v7, 0x5

    .line 2821
    invoke-virtual {v5, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v9

    .line 2820
    move-object v5, p0

    move-object v7, v2

    move v8, v13

    move-object v10, v4

    invoke-direct/range {v5 .. v10}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 2822
    return-void
.end method

.method private handleAcceptFtSessionResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;)V
    .locals 8
    .param p1, "response"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;

    .line 2826
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleAcceptFtSessionResponse() called!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2828
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;->sessionHandle()J

    move-result-wide v0

    long-to-int v0, v0

    .line 2831
    .local v0, "sessionHandle":I
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateFtResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v1

    .line 2834
    .local v1, "reason":Lcom/sec/internal/ims/im/event/Result;
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mFtSessions:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;

    .line 2835
    .local v3, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;
    const-string v4, ", result = "

    if-nez v3, :cond_0

    .line 2836
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "handleAcceptFtSessionResponse(): no session found sessionHandle = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2839
    return-void

    .line 2841
    :cond_0
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "handleAcceptFtSessionResponse(): sessionHandle = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2846
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    if-ne v4, v5, :cond_1

    .line 2849
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v4, "handleAcceptFtSessionResponse INVITE response sent"

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 2852
    :cond_1
    iget-object v4, v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mAcceptCallback:Landroid/os/Message;

    if-eqz v4, :cond_2

    .line 2853
    iget-object v4, v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mAcceptCallback:Landroid/os/Message;

    new-instance v5, Lcom/sec/internal/ims/im/event/FtResult;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-direct {v5, v1, v6}, Lcom/sec/internal/ims/im/event/FtResult;-><init>(Lcom/sec/internal/ims/im/event/Result;Ljava/lang/Object;)V

    invoke-direct {p0, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 2854
    iput-object v2, v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mAcceptCallback:Landroid/os/Message;

    .line 2857
    :cond_2
    :goto_0
    return-void
.end method

.method private handleAcceptImSessionRequest(Lcom/sec/internal/ims/im/event/AcceptImSessionParams;)V
    .locals 14
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/AcceptImSessionParams;

    .line 1299
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleAcceptImSessionRequest(): params "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1301
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/AcceptImSessionParams;->mRawHandle:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 1302
    .local v0, "sessionHandle":I
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessions:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 1304
    .local v1, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    const/4 v2, 0x0

    if-nez v1, :cond_1

    .line 1305
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v4, "handleAcceptImSessionRequest: no session in map, return accept failure"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1307
    iget-object v3, p1, Lcom/sec/internal/ims/im/event/AcceptImSessionParams;->mCallback:Landroid/os/Message;

    if-eqz v3, :cond_0

    .line 1308
    iget-object v3, p1, Lcom/sec/internal/ims/im/event/AcceptImSessionParams;->mCallback:Landroid/os/Message;

    new-instance v4, Lcom/sec/internal/ims/im/event/StartImSessionResult;

    sget-object v5, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    sget-object v6, Lcom/sec/internal/ims/im/event/Result$Type;->ENGINE_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 1309
    invoke-static {v5, v6}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v5

    .line 1310
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-direct {v4, v5, v2, v6}, Lcom/sec/internal/ims/im/event/StartImSessionResult;-><init>(Lcom/sec/internal/ims/im/event/Result;Lcom/sec/ims/util/ImsUri;Ljava/lang/Object;)V

    .line 1308
    invoke-direct {p0, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1311
    iput-object v2, p1, Lcom/sec/internal/ims/im/event/AcceptImSessionParams;->mCallback:Landroid/os/Message;

    .line 1313
    :cond_0
    return-void

    .line 1316
    :cond_1
    iget-object v3, p1, Lcom/sec/internal/ims/im/event/AcceptImSessionParams;->mChatId:Ljava/lang/String;

    invoke-static {v1, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2802(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;Ljava/lang/String;)Ljava/lang/String;

    .line 1318
    iget-object v3, p1, Lcom/sec/internal/ims/im/event/AcceptImSessionParams;->mCallback:Landroid/os/Message;

    invoke-static {v1, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2902(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;Landroid/os/Message;)Landroid/os/Message;

    .line 1319
    iget-boolean v3, p1, Lcom/sec/internal/ims/im/event/AcceptImSessionParams;->mIsSnF:Z

    invoke-static {v1, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$3002(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;Z)Z

    .line 1322
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 1323
    .local v3, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$3100(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v4

    .line 1324
    .local v4, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v4, :cond_3

    .line 1325
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "handleAcceptImSessionRequest(): UserAgent not found. UaHandle = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1326
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$3100(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1325
    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1327
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2900(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v5

    if-eqz v5, :cond_2

    .line 1328
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2900(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v5

    new-instance v6, Lcom/sec/internal/ims/im/event/StartImSessionResult;

    sget-object v7, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    sget-object v8, Lcom/sec/internal/ims/im/event/Result$Type;->ENGINE_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 1330
    invoke-static {v7, v8}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v7

    .line 1331
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-direct {v6, v7, v2, v8}, Lcom/sec/internal/ims/im/event/StartImSessionResult;-><init>(Lcom/sec/internal/ims/im/event/Result;Lcom/sec/ims/util/ImsUri;Ljava/lang/Object;)V

    .line 1328
    invoke-direct {p0, v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1332
    invoke-static {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2902(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;Landroid/os/Message;)Landroid/os/Message;

    .line 1334
    :cond_2
    return-void

    .line 1338
    :cond_3
    iget-object v2, p1, Lcom/sec/internal/ims/im/event/AcceptImSessionParams;->mUserAlias:Ljava/lang/String;

    if-nez v2, :cond_4

    const-string v2, ""

    goto :goto_0

    :cond_4
    iget-object v2, p1, Lcom/sec/internal/ims/im/event/AcceptImSessionParams;->mUserAlias:Ljava/lang/String;

    .line 1339
    .local v2, "userAlias":Ljava/lang/String;
    :goto_0
    new-instance v5, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v6, 0x0

    invoke-direct {v5, v6}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    move-object v11, v5

    .line 1340
    .local v11, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-direct {p0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v11, v5}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v12

    .line 1342
    .local v12, "userAliasOffset":I
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestAcceptImSession;->startRequestAcceptImSession(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1343
    int-to-long v5, v0

    invoke-static {v11, v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestAcceptImSession;->addSessionId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1344
    invoke-static {v11, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestAcceptImSession;->addUserAlias(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1345
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestAcceptImSession;->endRequestAcceptImSession(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v5

    .line 1346
    .local v5, "offset":I
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1347
    const/16 v6, 0x1f6

    invoke-static {v11, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1348
    const/16 v6, 0x28

    invoke-static {v11, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 1349
    invoke-static {v11, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1350
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v13

    .line 1352
    .end local v5    # "offset":I
    .local v13, "offset":I
    const/16 v6, 0x1f6

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mStackResponseHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;

    const/4 v7, 0x2

    .line 1353
    invoke-virtual {v5, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v9

    .line 1352
    move-object v5, p0

    move-object v7, v11

    move v8, v13

    move-object v10, v4

    invoke-direct/range {v5 .. v10}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 1354
    return-void
.end method

.method private handleAcceptImSessionResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;)V
    .locals 9
    .param p1, "response"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;

    .line 1357
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleAcceptImSessionResponse() called!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1359
    if-nez p1, :cond_0

    .line 1360
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleAcceptImSessionResponse(): response is null!!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1361
    return-void

    .line 1365
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;->sessionHandle()J

    move-result-wide v0

    long-to-int v0, v0

    .line 1368
    .local v0, "sessionHandle":I
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateImResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v1

    .line 1369
    .local v1, "result":Lcom/sec/internal/ims/im/event/Result;
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v3

    .line 1372
    .local v3, "imError":Lcom/sec/internal/ims/im/ImError;
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessions:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 1373
    .local v4, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    const-string v5, ", error = "

    if-nez v4, :cond_1

    .line 1374
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "handleAcceptImSessionResponse(): no session found sessionHandle = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1377
    return-void

    .line 1379
    :cond_1
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "handleAcceptImSessionResponse(): sessionHandle = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ", chat id = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1380
    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2800(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1379
    invoke-static {v6, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1385
    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2900(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v5

    if-eqz v5, :cond_2

    .line 1386
    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2900(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v5

    new-instance v6, Lcom/sec/internal/ims/im/event/StartImSessionResult;

    .line 1387
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-direct {v6, v1, v2, v7}, Lcom/sec/internal/ims/im/event/StartImSessionResult;-><init>(Lcom/sec/internal/ims/im/event/Result;Lcom/sec/ims/util/ImsUri;Ljava/lang/Object;)V

    .line 1386
    invoke-direct {p0, v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1388
    invoke-static {v4, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2902(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;Landroid/os/Message;)Landroid/os/Message;

    .line 1391
    :cond_2
    return-void
.end method

.method private handleAddParticipantsRequest(Lcom/sec/internal/ims/im/event/AddParticipantsParams;)V
    .locals 20
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/AddParticipantsParams;

    .line 1957
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleAddParticipantsRequest: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1959
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessions:Ljava/util/Map;

    iget-object v1, v7, Lcom/sec/internal/ims/im/event/AddParticipantsParams;->mRawHandle:Ljava/lang/Object;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 1960
    .local v8, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    if-nez v8, :cond_1

    .line 1961
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleAddParticipantsRequest: Session not exist."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1962
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/AddParticipantsParams;->mCallback:Landroid/os/Message;

    if-eqz v0, :cond_0

    .line 1963
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/AddParticipantsParams;->mCallback:Landroid/os/Message;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->TRANSACTION_DOESNT_EXIST:Lcom/sec/internal/ims/im/ImError;

    invoke-direct {v6, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1965
    :cond_0
    return-void

    .line 1968
    :cond_1
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/AddParticipantsParams;->mCallback:Landroid/os/Message;

    if-eqz v0, :cond_2

    .line 1969
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/AddParticipantsParams;->mCallback:Landroid/os/Message;

    iget-object v1, v7, Lcom/sec/internal/ims/im/event/AddParticipantsParams;->mReceivers:Ljava/util/List;

    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1970
    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$3600(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, v7, Lcom/sec/internal/ims/im/event/AddParticipantsParams;->mReqKey:Ljava/lang/String;

    iget-object v2, v7, Lcom/sec/internal/ims/im/event/AddParticipantsParams;->mCallback:Landroid/os/Message;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1974
    :cond_2
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 1975
    .local v9, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$3100(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)I

    move-result v0

    invoke-virtual {v9, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v10

    .line 1976
    .local v10, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v10, :cond_4

    .line 1977
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleAddParticipantsRequest: User agent not found."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1978
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/AddParticipantsParams;->mCallback:Landroid/os/Message;

    if-eqz v0, :cond_3

    .line 1979
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/AddParticipantsParams;->mCallback:Landroid/os/Message;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    invoke-direct {v6, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1981
    :cond_3
    return-void

    .line 1984
    :cond_4
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    move-object v11, v0

    .line 1985
    .local v11, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/AddParticipantsParams;->mReceivers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-array v12, v0, [I

    .line 1986
    .local v12, "receiversOffsets":[I
    const/4 v0, 0x0

    .line 1987
    .local v0, "index":I
    iget-object v2, v7, Lcom/sec/internal/ims/im/event/AddParticipantsParams;->mReceivers:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v13, v0

    .end local v0    # "index":I
    .local v13, "index":I
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const-string v3, ""

    if-eqz v0, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/ims/util/ImsUri;

    .line 1988
    .local v0, "recipient":Lcom/sec/ims/util/ImsUri;
    add-int/lit8 v4, v13, 0x1

    .end local v13    # "index":I
    .local v4, "index":I
    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_5
    invoke-virtual {v11, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v3

    aput v3, v12, v13

    .line 1989
    .end local v0    # "recipient":Lcom/sec/ims/util/ImsUri;
    move v13, v4

    goto :goto_0

    .line 1991
    .end local v4    # "index":I
    .restart local v13    # "index":I
    :cond_6
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/AddParticipantsParams;->mReqKey:Ljava/lang/String;

    invoke-virtual {v11, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v14

    .line 1992
    .local v14, "reqKeyOffset":I
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/AddParticipantsParams;->mSubject:Ljava/lang/String;

    if-eqz v0, :cond_7

    iget-object v0, v7, Lcom/sec/internal/ims/im/event/AddParticipantsParams;->mSubject:Ljava/lang/String;

    goto :goto_1

    :cond_7
    move-object v0, v3

    :goto_1
    invoke-virtual {v11, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v15

    .line 1993
    .local v15, "subjectOffset":I
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/AddParticipantsParams;->mPreferredUri:Lcom/sec/ims/util/ImsUri;

    if-eqz v0, :cond_8

    iget-object v0, v7, Lcom/sec/internal/ims/im/event/AddParticipantsParams;->mPreferredUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v0}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_8
    invoke-virtual {v11, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v5

    .line 1994
    .local v5, "preferredUriOffset":I
    invoke-static {v11, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->createReceiverVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v4

    .line 1995
    .local v4, "receiverOffset":I
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->startRequestUpdateParticipants(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1996
    invoke-static {v11, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->addReceiver(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1997
    invoke-static {v11, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->addReqKey(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1998
    invoke-static {v11, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->addSubject(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1999
    invoke-static {v11, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->addPreferredLineUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2000
    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2400(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-long v2, v0

    invoke-static {v11, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->addSessionHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2001
    invoke-static {v11, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2002
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->endRequestUpdateParticipants(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 2004
    .local v3, "requestUpdateParticipantOffset":I
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2005
    const/16 v0, 0x1fe

    invoke-static {v11, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2006
    const/16 v0, 0x36

    invoke-static {v11, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 2007
    invoke-static {v11, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2008
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v16

    .line 2010
    .local v16, "offset":I
    const/16 v1, 0x1fe

    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mStackResponseHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;

    const/16 v2, 0xc

    .line 2011
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v17

    .line 2010
    move-object/from16 v0, p0

    move-object v2, v11

    move/from16 v18, v3

    .end local v3    # "requestUpdateParticipantOffset":I
    .local v18, "requestUpdateParticipantOffset":I
    move/from16 v3, v16

    move/from16 v19, v4

    .end local v4    # "receiverOffset":I
    .local v19, "receiverOffset":I
    move-object/from16 v4, v17

    move/from16 v17, v5

    .end local v5    # "preferredUriOffset":I
    .local v17, "preferredUriOffset":I
    move-object v5, v10

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 2012
    return-void
.end method

.method private handleAddParticipantsResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;)V
    .locals 7
    .param p1, "response"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;

    .line 2015
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleAddParticipantsResponse: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2017
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;->sessionHandle()J

    move-result-wide v0

    long-to-int v0, v0

    .line 2018
    .local v0, "sessionHandle":I
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessions:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 2019
    .local v1, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    if-nez v1, :cond_0

    .line 2020
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v3, "handleAddParticipantsResponse(): no session found"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2021
    return-void

    .line 2022
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;->reqKey()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 2023
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v3, "handleAddParticipantsResponse(): response has no request key"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2024
    return-void

    .line 2027
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v2

    .line 2028
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;->warningHdr()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;

    move-result-object v3

    .line 2027
    invoke-static {v2, v3}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateImResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v2

    .line 2029
    .local v2, "result":Lcom/sec/internal/ims/im/event/Result;
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v3

    .line 2030
    .local v3, "imError":Lcom/sec/internal/ims/im/ImError;
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$3600(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/util/Map;

    move-result-object v4

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;->reqKey()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Message;

    .line 2031
    .local v4, "callback":Landroid/os/Message;
    if-eqz v4, :cond_2

    .line 2032
    invoke-direct {p0, v4, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    goto :goto_0

    .line 2034
    :cond_2
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v6, "handleAddParticipantsResponse(): no callback set"

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2036
    :goto_0
    return-void
.end method

.method private handleCancelFtSessionRequest(Lcom/sec/internal/ims/im/event/RejectFtSessionParams;)V
    .locals 6
    .param p1, "rejectParams"    # Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    .line 2861
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleCancelFtSessionRequest: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2863
    const/4 v0, 0x0

    .line 2866
    .local v0, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mPendingFtSessions:Ljava/util/Map;

    iget-object v2, p1, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mFileTransferId:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v0, v1

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;

    .line 2867
    if-eqz v0, :cond_0

    .line 2868
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleCancelFtSessionRequest(): pending session - postpone"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2869
    iput-object p1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mCancelParams:Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    .line 2870
    return-void

    .line 2873
    :cond_0
    if-nez v0, :cond_2

    .line 2874
    iget-object v1, p1, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mRawHandle:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    .line 2875
    .local v1, "sessionHandle":Ljava/lang/Integer;
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mFtSessions:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v0, v2

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;

    .line 2876
    if-nez v0, :cond_2

    .line 2877
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v3, "handleCancelFtSessionRequest(): unknown session!"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2878
    iget-object v2, p1, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mCallback:Landroid/os/Message;

    if-eqz v2, :cond_1

    .line 2879
    iget-object v2, p1, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mCallback:Landroid/os/Message;

    new-instance v3, Lcom/sec/internal/ims/im/event/FtResult;

    sget-object v4, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    sget-object v5, Lcom/sec/internal/ims/im/event/Result$Type;->ENGINE_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 2880
    invoke-static {v4, v5}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v4

    invoke-direct {v3, v4, v1}, Lcom/sec/internal/ims/im/event/FtResult;-><init>(Lcom/sec/internal/ims/im/event/Result;Ljava/lang/Object;)V

    .line 2879
    invoke-direct {p0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 2882
    const/4 v2, 0x0

    iput-object v2, p1, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mCallback:Landroid/os/Message;

    .line 2884
    :cond_1
    return-void

    .line 2890
    .end local v1    # "sessionHandle":Ljava/lang/Integer;
    :cond_2
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mCancelParams:Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    if-eqz v1, :cond_3

    .line 2891
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleCancelFtSessionRequest(): there is a ongoing cancel request, ignore further cancel request"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2893
    return-void

    .line 2896
    :cond_3
    iput-object p1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mCancelParams:Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    .line 2897
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendFtCancelRequestToStack(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;)V

    .line 2898
    return-void
.end method

.method private handleCancelFtSessionResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;)V
    .locals 8
    .param p1, "response"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;

    .line 2950
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;->sessionHandle()J

    move-result-wide v0

    long-to-int v0, v0

    .line 2953
    .local v0, "sessionHandle":I
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateFtResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v1

    .line 2957
    .local v1, "reason":Lcom/sec/internal/ims/im/event/Result;
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mFtSessions:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;

    .line 2958
    .local v3, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;
    const-string v4, ", result = "

    if-nez v3, :cond_0

    .line 2959
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "handleCancelFtSessionResponse(): cannot find ftsession sessionHandle = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2962
    return-void

    .line 2965
    :cond_0
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "handleCancelFtSessionResponse(): sessionHandle = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2969
    iget-object v4, v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mCancelParams:Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    if-eqz v4, :cond_1

    iget-object v4, v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mCancelParams:Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    iget-object v4, v4, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mCallback:Landroid/os/Message;

    if-eqz v4, :cond_1

    .line 2970
    iget-object v4, v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mCancelParams:Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    iget-object v4, v4, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mCallback:Landroid/os/Message;

    new-instance v5, Lcom/sec/internal/ims/im/event/FtResult;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-direct {v5, v1, v6}, Lcom/sec/internal/ims/im/event/FtResult;-><init>(Lcom/sec/internal/ims/im/event/Result;Ljava/lang/Object;)V

    invoke-direct {p0, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 2971
    iget-object v4, v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mCancelParams:Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    iput-object v2, v4, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mCallback:Landroid/os/Message;

    .line 2975
    :cond_1
    iput-object v2, v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mCancelParams:Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    .line 2976
    return-void
.end method

.method private handleChangeGroupChatAliasRequest(Lcom/sec/internal/ims/im/event/ChangeGroupAliasParams;)V
    .locals 17
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/ChangeGroupAliasParams;

    .line 2378
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleChangeGcAliasRequest: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2379
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/ChangeGroupAliasParams;->mRawHandle:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v8

    .line 2380
    .local v8, "sessionHandle":I
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessions:Ljava/util/Map;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 2382
    .local v9, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    if-nez v9, :cond_1

    .line 2383
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleChangeGcAliasRequest: Session not exist."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2384
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/ChangeGroupAliasParams;->mCallback:Landroid/os/Message;

    if-eqz v0, :cond_0

    .line 2385
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/ChangeGroupAliasParams;->mCallback:Landroid/os/Message;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->TRANSACTION_DOESNT_EXIST:Lcom/sec/internal/ims/im/ImError;

    invoke-direct {v6, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 2387
    :cond_0
    return-void

    .line 2390
    :cond_1
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/ChangeGroupAliasParams;->mCallback:Landroid/os/Message;

    if-eqz v0, :cond_2

    .line 2391
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/ChangeGroupAliasParams;->mCallback:Landroid/os/Message;

    iget-object v1, v7, Lcom/sec/internal/ims/im/event/ChangeGroupAliasParams;->mAlias:Ljava/lang/String;

    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 2392
    invoke-static {v9}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$4100(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, v7, Lcom/sec/internal/ims/im/event/ChangeGroupAliasParams;->mReqKey:Ljava/lang/String;

    iget-object v2, v7, Lcom/sec/internal/ims/im/event/ChangeGroupAliasParams;->mCallback:Landroid/os/Message;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2396
    :cond_2
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 2397
    .local v10, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    invoke-static {v9}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$3100(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)I

    move-result v0

    invoke-virtual {v10, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v11

    .line 2398
    .local v11, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v11, :cond_4

    .line 2399
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleChangeGcAliasRequest: User agent not found."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2400
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/ChangeGroupAliasParams;->mCallback:Landroid/os/Message;

    if-eqz v0, :cond_3

    .line 2401
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/ChangeGroupAliasParams;->mCallback:Landroid/os/Message;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    invoke-direct {v6, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 2403
    :cond_3
    return-void

    .line 2406
    :cond_4
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    move-object v12, v0

    .line 2408
    .local v12, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    const/4 v0, -0x1

    .line 2409
    .local v0, "ReqKeyOffset":I
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/ChangeGroupAliasParams;->mReqKey:Ljava/lang/String;

    if-eqz v1, :cond_5

    .line 2410
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/ChangeGroupAliasParams;->mReqKey:Ljava/lang/String;

    invoke-virtual {v12, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v0

    move v13, v0

    goto :goto_0

    .line 2409
    :cond_5
    move v13, v0

    .line 2413
    .end local v0    # "ReqKeyOffset":I
    .local v13, "ReqKeyOffset":I
    :goto_0
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/ChangeGroupAliasParams;->mAlias:Ljava/lang/String;

    invoke-direct {v6, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v14

    .line 2414
    .local v14, "aliasOffset":I
    invoke-static {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->startRequestUpdateParticipants(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2415
    const/4 v0, -0x1

    if-eq v13, v0, :cond_6

    .line 2416
    invoke-static {v12, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->addReqKey(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2418
    :cond_6
    invoke-static {v9}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2400(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-long v0, v0

    invoke-static {v12, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->addSessionHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2419
    const/4 v0, 0x3

    invoke-static {v12, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2420
    invoke-static {v12, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->addUserAlias(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2421
    invoke-static {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->endRequestUpdateParticipants(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v15

    .line 2423
    .local v15, "requestUpdateParticipantOffset":I
    invoke-static {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2424
    const/16 v0, 0x1fe

    invoke-static {v12, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2425
    const/16 v0, 0x36

    invoke-static {v12, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 2426
    invoke-static {v12, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2427
    invoke-static {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v16

    .line 2429
    .local v16, "offset":I
    const/16 v1, 0x1fe

    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mStackResponseHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;

    const/16 v2, 0x17

    .line 2430
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v4

    .line 2429
    move-object/from16 v0, p0

    move-object v2, v12

    move/from16 v3, v16

    move-object v5, v11

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 2431
    return-void
.end method

.method private handleChangeGroupChatAliasResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;)V
    .locals 7
    .param p1, "response"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;

    .line 2434
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleChangeGcAliasResponse: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2436
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;->sessionHandle()J

    move-result-wide v0

    long-to-int v0, v0

    .line 2437
    .local v0, "sessionHandle":I
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessions:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 2438
    .local v1, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    if-nez v1, :cond_0

    .line 2439
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v3, "handleChangeGcAliasResponse(): no session found"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2440
    return-void

    .line 2441
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;->reqKey()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 2442
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v3, "handleChangeGcAliasResponse(): response has no request key"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2443
    return-void

    .line 2446
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateImResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v2

    .line 2447
    .local v2, "result":Lcom/sec/internal/ims/im/event/Result;
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v3

    .line 2448
    .local v3, "imError":Lcom/sec/internal/ims/im/ImError;
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$4100(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/util/Map;

    move-result-object v4

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;->reqKey()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Message;

    .line 2449
    .local v4, "callback":Landroid/os/Message;
    if-eqz v4, :cond_2

    .line 2450
    invoke-direct {p0, v4, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    goto :goto_0

    .line 2452
    :cond_2
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v6, "handleChangeGcAliasResponse(): no callback set"

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2454
    :goto_0
    return-void
.end method

.method private handleChangeGroupChatIconRequest(Lcom/sec/internal/ims/im/event/ChangeGroupChatIconParams;)V
    .locals 11
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/ChangeGroupChatIconParams;

    .line 2279
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onChangeGroupChatIcon: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2280
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/ChangeGroupChatIconParams;->mRawHandle:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 2281
    .local v0, "sessionHandle":I
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessions:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 2283
    .local v1, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    if-nez v1, :cond_0

    .line 2284
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v3, "onChangeGroupChatIcon: Session does not exist."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2285
    return-void

    .line 2288
    :cond_0
    iget-object v2, p1, Lcom/sec/internal/ims/im/event/ChangeGroupChatIconParams;->mCallback:Landroid/os/Message;

    if-eqz v2, :cond_1

    .line 2289
    iget-object v2, p1, Lcom/sec/internal/ims/im/event/ChangeGroupChatIconParams;->mCallback:Landroid/os/Message;

    iget-object v3, p1, Lcom/sec/internal/ims/im/event/ChangeGroupChatIconParams;->mIconPath:Ljava/lang/String;

    iput-object v3, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 2290
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$4000(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/util/Map;

    move-result-object v2

    iget-object v3, p1, Lcom/sec/internal/ims/im/event/ChangeGroupChatIconParams;->mReqKey:Ljava/lang/String;

    iget-object v4, p1, Lcom/sec/internal/ims/im/event/ChangeGroupChatIconParams;->mCallback:Landroid/os/Message;

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2293
    :cond_1
    new-instance v2, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 2295
    .local v2, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    const/4 v3, -0x1

    .line 2297
    .local v3, "fileOffset":I
    iget-object v4, p1, Lcom/sec/internal/ims/im/event/ChangeGroupChatIconParams;->mIconPath:Ljava/lang/String;

    const/4 v5, -0x1

    if-eqz v4, :cond_7

    .line 2298
    const-string v4, ""

    .line 2299
    .local v4, "mimetype":Ljava/lang/String;
    iget-object v6, p1, Lcom/sec/internal/ims/im/event/ChangeGroupChatIconParams;->mIconPath:Ljava/lang/String;

    const-string v7, "."

    invoke-virtual {v6, v7}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v6

    .line 2300
    .local v6, "extPos":I
    if-ltz v6, :cond_2

    .line 2301
    iget-object v7, p1, Lcom/sec/internal/ims/im/event/ChangeGroupChatIconParams;->mIconPath:Ljava/lang/String;

    add-int/lit8 v8, v6, 0x1

    iget-object v9, p1, Lcom/sec/internal/ims/im/event/ChangeGroupChatIconParams;->mIconPath:Ljava/lang/String;

    .line 2302
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    .line 2301
    invoke-virtual {v7, v8, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    .line 2303
    .local v7, "extension":Ljava/lang/String;
    invoke-static {v7}, Lcom/sec/internal/ims/translate/ContentTypeTranslator;->isTranslationDefined(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 2304
    invoke-static {v7}, Lcom/sec/internal/ims/translate/ContentTypeTranslator;->translate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 2308
    .end local v7    # "extension":Ljava/lang/String;
    :cond_2
    const/4 v7, -0x1

    .line 2309
    .local v7, "IconPathOffset":I
    iget-object v8, p1, Lcom/sec/internal/ims/im/event/ChangeGroupChatIconParams;->mIconPath:Ljava/lang/String;

    if-eqz v8, :cond_3

    .line 2310
    iget-object v8, p1, Lcom/sec/internal/ims/im/event/ChangeGroupChatIconParams;->mIconPath:Ljava/lang/String;

    invoke-virtual {v2, v8}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v7

    .line 2313
    :cond_3
    const/4 v8, -0x1

    .line 2314
    .local v8, "mimetypeOffset":I
    if-eqz v4, :cond_4

    .line 2315
    invoke-virtual {v2, v4}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v8

    .line 2318
    :cond_4
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->startImFileAttr(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2319
    if-eq v7, v5, :cond_5

    .line 2320
    invoke-static {v2, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->addPath(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2322
    :cond_5
    if-eq v8, v5, :cond_6

    .line 2323
    invoke-static {v2, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->addContentType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2325
    :cond_6
    new-instance v9, Ljava/io/File;

    iget-object v10, p1, Lcom/sec/internal/ims/im/event/ChangeGroupChatIconParams;->mIconPath:Ljava/lang/String;

    invoke-direct {v9, v10}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/io/File;->length()J

    move-result-wide v9

    invoke-static {v2, v9, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->addSize(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2326
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->endImFileAttr(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 2329
    .end local v4    # "mimetype":Ljava/lang/String;
    .end local v6    # "extPos":I
    .end local v7    # "IconPathOffset":I
    .end local v8    # "mimetypeOffset":I
    :cond_7
    const/4 v4, -0x1

    .line 2330
    .local v4, "ReqKeyOffset":I
    iget-object v6, p1, Lcom/sec/internal/ims/im/event/ChangeGroupChatIconParams;->mReqKey:Ljava/lang/String;

    if-eqz v6, :cond_8

    .line 2331
    iget-object v6, p1, Lcom/sec/internal/ims/im/event/ChangeGroupChatIconParams;->mReqKey:Ljava/lang/String;

    invoke-virtual {v2, v6}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v4

    .line 2334
    :cond_8
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->startRequestUpdateParticipants(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2336
    iget-object v6, p1, Lcom/sec/internal/ims/im/event/ChangeGroupChatIconParams;->mIconPath:Ljava/lang/String;

    if-eqz v6, :cond_9

    .line 2337
    invoke-static {v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->addIconAttr(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2340
    :cond_9
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2400(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    int-to-long v6, v6

    invoke-static {v2, v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->addSessionHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2341
    const/4 v6, 0x5

    invoke-static {v2, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2342
    if-eq v4, v5, :cond_a

    .line 2343
    invoke-static {v2, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->addReqKey(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2346
    :cond_a
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->endRequestUpdateParticipants(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v5

    .line 2347
    .local v5, "requestUpdateParticipantOffset":I
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2348
    const/16 v6, 0x1fe

    invoke-static {v2, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2349
    const/16 v7, 0x36

    invoke-static {v2, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 2350
    invoke-static {v2, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2351
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v7

    .line 2353
    .local v7, "offset":I
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mStackResponseHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;

    const/16 v9, 0x1e

    .line 2354
    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v8

    .line 2353
    invoke-direct {p0, v6, v2, v7, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 2355
    return-void
.end method

.method private handleChangeGroupChatIconResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;)V
    .locals 7
    .param p1, "response"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;

    .line 2358
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleChangeGroupChatIconResponse: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2360
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;->sessionHandle()J

    move-result-wide v0

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 2361
    .local v0, "sessionHandle":Ljava/lang/Integer;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessions:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 2362
    .local v1, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    if-nez v1, :cond_0

    .line 2363
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v3, "handleChangeGroupChatIconResponse(): no session found"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2364
    return-void

    .line 2367
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateImResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v2

    .line 2368
    .local v2, "result":Lcom/sec/internal/ims/im/event/Result;
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v3

    .line 2369
    .local v3, "imError":Lcom/sec/internal/ims/im/ImError;
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$4000(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/util/Map;

    move-result-object v4

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;->reqKey()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Message;

    .line 2370
    .local v4, "callback":Landroid/os/Message;
    if-eqz v4, :cond_1

    .line 2371
    invoke-direct {p0, v4, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    goto :goto_0

    .line 2373
    :cond_1
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v6, "handleChangeGroupChatIconResponse(): no callback set"

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2375
    :goto_0
    return-void
.end method

.method private handleChangeGroupChatLeaderRequest(Lcom/sec/internal/ims/im/event/ChangeGroupChatLeaderParams;)V
    .locals 18
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/ChangeGroupChatLeaderParams;

    .line 2132
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleChangeGroupChatLeaderRequest: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2134
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessions:Ljava/util/Map;

    iget-object v1, v7, Lcom/sec/internal/ims/im/event/ChangeGroupChatLeaderParams;->mRawHandle:Ljava/lang/Object;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 2135
    .local v8, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    if-nez v8, :cond_1

    .line 2136
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleChangeGroupChatLeaderRequest: Session not exist."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2137
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/ChangeGroupChatLeaderParams;->mCallback:Landroid/os/Message;

    if-eqz v0, :cond_0

    .line 2138
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/ChangeGroupChatLeaderParams;->mCallback:Landroid/os/Message;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->TRANSACTION_DOESNT_EXIST:Lcom/sec/internal/ims/im/ImError;

    invoke-direct {v6, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 2140
    :cond_0
    return-void

    .line 2143
    :cond_1
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/ChangeGroupChatLeaderParams;->mLeader:Ljava/util/List;

    if-nez v0, :cond_3

    .line 2144
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleChangeGroupChatLeaderRequest: Leader info not exist."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2145
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/ChangeGroupChatLeaderParams;->mCallback:Landroid/os/Message;

    if-eqz v0, :cond_2

    .line 2146
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/ChangeGroupChatLeaderParams;->mCallback:Landroid/os/Message;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    invoke-direct {v6, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 2148
    :cond_2
    return-void

    .line 2151
    :cond_3
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/ChangeGroupChatLeaderParams;->mCallback:Landroid/os/Message;

    if-eqz v0, :cond_4

    .line 2152
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/ChangeGroupChatLeaderParams;->mCallback:Landroid/os/Message;

    iget-object v1, v7, Lcom/sec/internal/ims/im/event/ChangeGroupChatLeaderParams;->mLeader:Ljava/util/List;

    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 2153
    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$3800(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, v7, Lcom/sec/internal/ims/im/event/ChangeGroupChatLeaderParams;->mReqKey:Ljava/lang/String;

    iget-object v2, v7, Lcom/sec/internal/ims/im/event/ChangeGroupChatLeaderParams;->mCallback:Landroid/os/Message;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2156
    :cond_4
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 2157
    .local v9, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$3100(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)I

    move-result v0

    invoke-virtual {v9, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v10

    .line 2158
    .local v10, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v10, :cond_6

    .line 2159
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleChangeGroupChatLeaderRequest: User agent not found."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2160
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/ChangeGroupChatLeaderParams;->mCallback:Landroid/os/Message;

    if-eqz v0, :cond_5

    .line 2161
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/ChangeGroupChatLeaderParams;->mCallback:Landroid/os/Message;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    invoke-direct {v6, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 2163
    :cond_5
    return-void

    .line 2166
    :cond_6
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    move-object v11, v0

    .line 2167
    .local v11, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/ChangeGroupChatLeaderParams;->mLeader:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-array v12, v0, [I

    .line 2168
    .local v12, "receiversOffsets":[I
    const/4 v13, 0x0

    .line 2169
    .local v13, "index":I
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/ChangeGroupChatLeaderParams;->mLeader:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/ims/util/ImsUri;

    .line 2170
    .local v1, "recipient":Lcom/sec/ims/util/ImsUri;
    if-eqz v1, :cond_7

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_7
    const-string v2, ""

    :goto_1
    invoke-virtual {v11, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v2

    aput v2, v12, v13

    .line 2171
    .end local v1    # "recipient":Lcom/sec/ims/util/ImsUri;
    goto :goto_0

    .line 2173
    :cond_8
    const/4 v0, -0x1

    .line 2174
    .local v0, "ReqKeyOffset":I
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/ChangeGroupChatLeaderParams;->mReqKey:Ljava/lang/String;

    if-eqz v1, :cond_9

    .line 2175
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/ChangeGroupChatLeaderParams;->mReqKey:Ljava/lang/String;

    invoke-virtual {v11, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v0

    move v14, v0

    goto :goto_2

    .line 2174
    :cond_9
    move v14, v0

    .line 2178
    .end local v0    # "ReqKeyOffset":I
    .local v14, "ReqKeyOffset":I
    :goto_2
    invoke-static {v11, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->createReceiverVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v15

    .line 2179
    .local v15, "receiverOffset":I
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->startRequestUpdateParticipants(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2180
    invoke-static {v11, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->addReceiver(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2181
    const/4 v0, -0x1

    if-eq v14, v0, :cond_a

    .line 2182
    invoke-static {v11, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->addReqKey(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2184
    :cond_a
    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2400(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-long v0, v0

    invoke-static {v11, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->addSessionHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2185
    const/4 v0, 0x2

    invoke-static {v11, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2186
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->endRequestUpdateParticipants(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v5

    .line 2188
    .local v5, "requestUpdateParticipantOffset":I
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2189
    const/16 v0, 0x1fe

    invoke-static {v11, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2190
    const/16 v0, 0x36

    invoke-static {v11, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 2191
    invoke-static {v11, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2192
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v16

    .line 2194
    .local v16, "offset":I
    const/16 v1, 0x1fe

    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mStackResponseHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;

    const/16 v2, 0x13

    .line 2195
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v4

    .line 2194
    move-object/from16 v0, p0

    move-object v2, v11

    move/from16 v3, v16

    move/from16 v17, v5

    .end local v5    # "requestUpdateParticipantOffset":I
    .local v17, "requestUpdateParticipantOffset":I
    move-object v5, v10

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 2196
    return-void
.end method

.method private handleChangeGroupChatLeaderResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;)V
    .locals 7
    .param p1, "response"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;

    .line 2465
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleChangeGroupChatLeaderResponse: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2467
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;->sessionHandle()J

    move-result-wide v0

    long-to-int v0, v0

    .line 2468
    .local v0, "sessionHandle":I
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessions:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 2469
    .local v1, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    if-nez v1, :cond_0

    .line 2470
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v3, "handleChangeGroupChatLeaderResponse(): no session found"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2471
    return-void

    .line 2472
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;->reqKey()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 2473
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v3, "handleChangeGroupChatLeaderResponse(): response has no request key"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2474
    return-void

    .line 2477
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateImResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v2

    .line 2478
    .local v2, "result":Lcom/sec/internal/ims/im/event/Result;
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v3

    .line 2479
    .local v3, "imError":Lcom/sec/internal/ims/im/ImError;
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$3800(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/util/Map;

    move-result-object v4

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;->reqKey()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Message;

    .line 2480
    .local v4, "callback":Landroid/os/Message;
    if-eqz v4, :cond_2

    .line 2481
    invoke-direct {p0, v4, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    goto :goto_0

    .line 2483
    :cond_2
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v6, "handleChangeGroupChatLeaderResponse(): no callback set"

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2485
    :goto_0
    return-void
.end method

.method private handleChangeGroupChatSubjectRequest(Lcom/sec/internal/ims/im/event/ChangeGroupChatSubjectParams;)V
    .locals 17
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/ChangeGroupChatSubjectParams;

    .line 2199
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleChangeGcSubjectRequest: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2200
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/ChangeGroupChatSubjectParams;->mRawHandle:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v8

    .line 2201
    .local v8, "sessionHandle":I
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessions:Ljava/util/Map;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 2203
    .local v9, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    if-nez v9, :cond_1

    .line 2204
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleChangeGcSubjectRequest: Session not exist."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2205
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/ChangeGroupChatSubjectParams;->mCallback:Landroid/os/Message;

    if-eqz v0, :cond_0

    .line 2206
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/ChangeGroupChatSubjectParams;->mCallback:Landroid/os/Message;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->TRANSACTION_DOESNT_EXIST:Lcom/sec/internal/ims/im/ImError;

    invoke-direct {v6, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 2208
    :cond_0
    return-void

    .line 2211
    :cond_1
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/ChangeGroupChatSubjectParams;->mCallback:Landroid/os/Message;

    if-eqz v0, :cond_2

    .line 2212
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/ChangeGroupChatSubjectParams;->mCallback:Landroid/os/Message;

    iget-object v1, v7, Lcom/sec/internal/ims/im/event/ChangeGroupChatSubjectParams;->mSubject:Ljava/lang/String;

    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 2213
    invoke-static {v9}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$3900(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, v7, Lcom/sec/internal/ims/im/event/ChangeGroupChatSubjectParams;->mReqKey:Ljava/lang/String;

    iget-object v2, v7, Lcom/sec/internal/ims/im/event/ChangeGroupChatSubjectParams;->mCallback:Landroid/os/Message;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2217
    :cond_2
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 2218
    .local v10, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    invoke-static {v9}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$3100(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)I

    move-result v0

    invoke-virtual {v10, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v11

    .line 2219
    .local v11, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v11, :cond_4

    .line 2220
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleRemoveParticipantsRequest: User agent not found."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2221
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/ChangeGroupChatSubjectParams;->mCallback:Landroid/os/Message;

    if-eqz v0, :cond_3

    .line 2222
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/ChangeGroupChatSubjectParams;->mCallback:Landroid/os/Message;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    invoke-direct {v6, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 2224
    :cond_3
    return-void

    .line 2228
    :cond_4
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    move-object v12, v0

    .line 2229
    .local v12, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/ChangeGroupChatSubjectParams;->mSubject:Ljava/lang/String;

    invoke-virtual {v12, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v13

    .line 2231
    .local v13, "subjectOffset":I
    const/4 v0, -0x1

    .line 2232
    .local v0, "ReqKeyOffset":I
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/ChangeGroupChatSubjectParams;->mReqKey:Ljava/lang/String;

    if-eqz v1, :cond_5

    .line 2233
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/ChangeGroupChatSubjectParams;->mReqKey:Ljava/lang/String;

    invoke-virtual {v12, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v0

    move v14, v0

    goto :goto_0

    .line 2232
    :cond_5
    move v14, v0

    .line 2236
    .end local v0    # "ReqKeyOffset":I
    .local v14, "ReqKeyOffset":I
    :goto_0
    invoke-static {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->startRequestUpdateParticipants(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2237
    const/4 v0, -0x1

    if-eq v14, v0, :cond_6

    .line 2238
    invoke-static {v12, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->addReqKey(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2240
    :cond_6
    invoke-static {v9}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2400(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-long v0, v0

    invoke-static {v12, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->addSessionHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2241
    const/4 v0, 0x4

    invoke-static {v12, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2242
    invoke-static {v12, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->addSubject(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2243
    invoke-static {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->endRequestUpdateParticipants(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v15

    .line 2245
    .local v15, "requestUpdateParticipantOffset":I
    invoke-static {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2246
    const/16 v0, 0x1fe

    invoke-static {v12, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2247
    const/16 v0, 0x36

    invoke-static {v12, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 2248
    invoke-static {v12, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2249
    invoke-static {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v16

    .line 2251
    .local v16, "offset":I
    const/16 v1, 0x1fe

    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mStackResponseHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;

    const/16 v2, 0x16

    .line 2252
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v4

    .line 2251
    move-object/from16 v0, p0

    move-object v2, v12

    move/from16 v3, v16

    move-object v5, v11

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 2253
    return-void
.end method

.method private handleChangeGroupChatSubjectResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;)V
    .locals 7
    .param p1, "response"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;

    .line 2256
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleChangeGcSubjectResponse: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2258
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;->sessionHandle()J

    move-result-wide v0

    long-to-int v0, v0

    .line 2259
    .local v0, "sessionHandle":I
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessions:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 2260
    .local v1, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    if-nez v1, :cond_0

    .line 2261
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v3, "handleChangeGcSubjectResponse(): no session found"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2262
    return-void

    .line 2263
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;->reqKey()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 2264
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v3, "handleChangeGcSubjectResponse(): response has no request key"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2265
    return-void

    .line 2268
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateImResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v2

    .line 2269
    .local v2, "result":Lcom/sec/internal/ims/im/event/Result;
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v3

    .line 2270
    .local v3, "imError":Lcom/sec/internal/ims/im/ImError;
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$3900(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/util/Map;

    move-result-object v4

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;->reqKey()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Message;

    .line 2271
    .local v4, "callback":Landroid/os/Message;
    if-eqz v4, :cond_2

    .line 2272
    invoke-direct {p0, v4, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    goto :goto_0

    .line 2274
    :cond_2
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v6, "handleChangeGcSubjectResponse(): no callback set"

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2276
    :goto_0
    return-void
.end method

.method private handleCloseImSessionRequest(Lcom/sec/internal/ims/im/event/StopImSessionParams;)V
    .locals 5
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/StopImSessionParams;

    .line 1482
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleCloseImSessionRequest(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1484
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessions:Ljava/util/Map;

    iget-object v1, p1, Lcom/sec/internal/ims/im/event/StopImSessionParams;->mRawHandle:Ljava/lang/Object;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 1485
    .local v0, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    if-nez v0, :cond_1

    .line 1486
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleCloseImSessionRequest(): unknown session!"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1487
    iget-object v1, p1, Lcom/sec/internal/ims/im/event/StopImSessionParams;->mCallback:Landroid/os/Message;

    if-eqz v1, :cond_0

    .line 1488
    iget-object v1, p1, Lcom/sec/internal/ims/im/event/StopImSessionParams;->mCallback:Landroid/os/Message;

    new-instance v2, Lcom/sec/internal/ims/im/event/StopImSessionResult;

    iget-object v3, p1, Lcom/sec/internal/ims/im/event/StopImSessionParams;->mRawHandle:Ljava/lang/Object;

    sget-object v4, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    invoke-direct {v2, v3, v4}, Lcom/sec/internal/ims/im/event/StopImSessionResult;-><init>(Ljava/lang/Object;Lcom/sec/internal/ims/im/ImError;)V

    invoke-direct {p0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1490
    const/4 v1, 0x0

    iput-object v1, p1, Lcom/sec/internal/ims/im/event/StopImSessionParams;->mCallback:Landroid/os/Message;

    .line 1492
    :cond_0
    return-void

    .line 1494
    :cond_1
    invoke-static {v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$3302(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;Lcom/sec/internal/ims/im/event/StopImSessionParams;)Lcom/sec/internal/ims/im/event/StopImSessionParams;

    .line 1495
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendImCancelRequestToStack(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)V

    .line 1496
    return-void
.end method

.method private handleCloseImSessionResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;Landroid/os/Message;)V
    .locals 8
    .param p1, "response"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;
    .param p2, "callback"    # Landroid/os/Message;

    .line 1612
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleCloseImSessionResponse() called!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1614
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;->sessionHandle()J

    move-result-wide v0

    long-to-int v0, v0

    .line 1617
    .local v0, "sessionHandle":I
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateImResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v1

    .line 1618
    .local v1, "result":Lcom/sec/internal/ims/im/event/Result;
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v2

    .line 1621
    .local v2, "imError":Lcom/sec/internal/ims/im/ImError;
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessions:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 1622
    .local v3, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    const-string v4, ", error = "

    if-nez v3, :cond_0

    .line 1623
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "handleCloseImSessionResponse(): no session found sessionHandle = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1626
    return-void

    .line 1628
    :cond_0
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "handleCloseImSessionResponse(): sessionHandle = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", chat id = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1629
    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2800(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1628
    invoke-static {v5, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1634
    if-eqz p2, :cond_1

    .line 1635
    new-instance v4, Lcom/sec/internal/ims/im/event/StopImSessionResult;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-direct {v4, v5, v2}, Lcom/sec/internal/ims/im/event/StopImSessionResult;-><init>(Ljava/lang/Object;Lcom/sec/internal/ims/im/ImError;)V

    invoke-direct {p0, p2, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1636
    const/4 p2, 0x0

    .line 1638
    :cond_1
    return-void
.end method

.method private handleFtIncomingSessionNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 20
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 3959
    move-object/from16 v1, p0

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v0

    const/16 v2, 0x28

    if-eq v0, v2, :cond_0

    .line 3960
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleFtIncomingSessionNotify(): invalid notify"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3961
    return-void

    .line 3964
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;-><init>()V

    move-object/from16 v2, p1

    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;

    .line 3965
    .local v3, "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;->session()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;

    move-result-object v4

    .line 3966
    .local v4, "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;->payload()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;

    move-result-object v5

    .line 3968
    .local v5, "ftPayloadParam":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;
    if-eqz v5, :cond_15

    if-nez v4, :cond_1

    move-object/from16 v17, v3

    move-object/from16 v18, v4

    goto/16 :goto_c

    .line 3973
    :cond_1
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->sessionHandle()J

    move-result-wide v6

    long-to-int v6, v6

    .line 3974
    .local v6, "sessionHandle":I
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "handleFtIncomingSessionNotify(): session handle = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3976
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 3977
    .local v7, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;->userHandle()J

    move-result-wide v8

    long-to-int v0, v8

    invoke-virtual {v7, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v8

    .line 3978
    .local v8, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v8, :cond_2

    .line 3979
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "handleFtIncomingSessionNotify(): UserAgent not found. UserHandle = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3980
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;->userHandle()J

    move-result-wide v10

    long-to-int v10, v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 3979
    invoke-static {v0, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3981
    return-void

    .line 3985
    :cond_2
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;

    const/4 v9, 0x0

    invoke-direct {v0, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;-><init>(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$1;)V

    move-object v10, v0

    .line 3986
    .local v10, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;
    iput v6, v10, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mHandle:I

    .line 3987
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;->userHandle()J

    move-result-wide v11

    long-to-int v0, v11

    iput v0, v10, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mUaHandle:I

    .line 3988
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mFtSessions:Ljava/util/Map;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v0, v11, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3991
    new-instance v0, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;

    invoke-direct {v0}, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;-><init>()V

    move-object v11, v0

    .line 3992
    .local v11, "event":Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mRawHandle:Ljava/lang/Object;

    .line 3993
    const/4 v0, 0x0

    iput-boolean v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mIsSlmSvcMsg:Z

    .line 3994
    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getImsiByUserAgent(Lcom/sec/internal/ims/imsservice/UserAgent;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mOwnImsi:Ljava/lang/String;

    .line 3997
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->sessionUri()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mSenderUri:Lcom/sec/ims/util/ImsUri;

    .line 3998
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mParticipants:Ljava/util/List;

    .line 3999
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->isConference()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 4000
    iget-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mParticipants:Ljava/util/List;

    iget-object v12, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mSenderUri:Lcom/sec/ims/util/ImsUri;

    invoke-interface {v0, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 4002
    :cond_3
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->receiversLength()I

    move-result v12

    if-ge v0, v12, :cond_4

    .line 4003
    iget-object v12, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mParticipants:Ljava/util/List;

    invoke-virtual {v4, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->receivers(I)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v13

    invoke-interface {v12, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4002
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 4006
    .end local v0    # "i":I
    :cond_4
    :goto_1
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->preferredLineUri()Ljava/lang/String;

    move-result-object v12

    .line 4007
    .local v12, "preferredLineUri":Ljava/lang/String;
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    move-object v0, v9

    goto :goto_2

    :cond_5
    invoke-static {v12}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    :goto_2
    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    .line 4009
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->userAlias()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mUserAlias:Ljava/lang/String;

    .line 4010
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->sdpContentType()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mSdpContentType:Ljava/lang/String;

    .line 4011
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->isConference()Z

    move-result v0

    iput-boolean v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mIsConference:Z

    .line 4013
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->silenceSupported()Z

    move-result v0

    iput-boolean v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mIsRoutingMsg:Z

    .line 4014
    iget-boolean v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mIsRoutingMsg:Z

    if-eqz v0, :cond_6

    .line 4015
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v13, "handleFtIncomingSessionNotify -> routing message"

    invoke-static {v0, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4016
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->requestUri()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mRequestUri:Lcom/sec/ims/util/ImsUri;

    .line 4017
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->pAssertedId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mPAssertedId:Lcom/sec/ims/util/ImsUri;

    .line 4018
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->receiver()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mReceiver:Lcom/sec/ims/util/ImsUri;

    .line 4021
    :cond_6
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->deviceName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 4022
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->deviceName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mDeviceName:Ljava/lang/String;

    .line 4025
    :cond_7
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->reliableMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 4026
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->reliableMessage()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mReliableMessage:Ljava/lang/String;

    .line 4029
    :cond_8
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->extraFt()Z

    move-result v0

    iput-boolean v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mExtraFt:Z

    .line 4031
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->fileAttr()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;

    move-result-object v13

    .line 4032
    .local v13, "fileAttr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;
    if-eqz v13, :cond_9

    .line 4033
    invoke-virtual {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->contentType()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mContentType:Ljava/lang/String;

    .line 4035
    invoke-virtual {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->name()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mFileName:Ljava/lang/String;

    .line 4036
    invoke-virtual {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->path()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mFilePath:Ljava/lang/String;

    .line 4037
    invoke-virtual {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->size()J

    move-result-wide v14

    long-to-int v0, v14

    int-to-long v14, v0

    iput-wide v14, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mFileSize:J

    .line 4038
    invoke-virtual {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->start()J

    move-result-wide v14

    long-to-int v0, v14

    iput v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mStart:I

    .line 4039
    invoke-virtual {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->end()J

    move-result-wide v14

    long-to-int v0, v14

    iput v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mEnd:I

    .line 4040
    invoke-virtual {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->timeDuration()J

    move-result-wide v14

    long-to-int v0, v14

    iput v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mTimeDuration:I

    .line 4042
    :cond_9
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->iconAttr()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;

    move-result-object v14

    .line 4043
    .local v14, "iconAttr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;
    if-eqz v14, :cond_a

    invoke-virtual {v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->path()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_a

    invoke-virtual {v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->path()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a

    .line 4044
    invoke-virtual {v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->path()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mThumbPath:Ljava/lang/String;

    goto :goto_3

    .line 4046
    :cond_a
    iput-object v9, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mThumbPath:Ljava/lang/String;

    .line 4051
    :goto_3
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->contributionId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mContributionId:Ljava/lang/String;

    .line 4052
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->conversationId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 4053
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->conversationId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mConversationId:Ljava/lang/String;

    .line 4055
    :cond_b
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->inReplyToContributionId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_c

    .line 4056
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->inReplyToContributionId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mInReplyToConversationId:Ljava/lang/String;

    .line 4058
    :cond_c
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->id()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mFileTransferId:Ljava/lang/String;

    .line 4060
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->isPush()Z

    move-result v0

    iput-boolean v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mPush:Z

    .line 4063
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 4064
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->messageId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mImdnId:Ljava/lang/String;

    .line 4066
    :try_start_0
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->datetime()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/Iso8601;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mImdnTime:Ljava/util/Date;
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    .line 4070
    goto :goto_4

    .line 4067
    :catch_0
    move-exception v0

    .line 4068
    .local v0, "e":Ljava/text/ParseException;
    invoke-virtual {v0}, Ljava/text/ParseException;->printStackTrace()V

    .line 4069
    new-instance v15, Ljava/util/Date;

    invoke-direct {v15}, Ljava/util/Date;-><init>()V

    iput-object v15, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mImdnTime:Ljava/util/Date;

    .line 4072
    .end local v0    # "e":Ljava/text/ParseException;
    :goto_4
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4073
    .local v0, "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    const/4 v15, 0x0

    .local v15, "i":I
    :goto_5
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->notiLength()I

    move-result v9

    if-ge v15, v9, :cond_d

    .line 4074
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v9

    invoke-virtual {v9, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->noti(I)I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4073
    add-int/lit8 v15, v15, 0x1

    const/4 v9, 0x0

    goto :goto_5

    .line 4076
    .end local v15    # "i":I
    :cond_d
    invoke-static {v0}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateStackImdnNoti(Ljava/util/List;)Ljava/util/Set;

    move-result-object v9

    iput-object v9, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mDisposition:Ljava/util/Set;

    .line 4078
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v9

    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->deviceId()Ljava/lang/String;

    move-result-object v9

    iput-object v9, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mDeviceId:Ljava/lang/String;

    .line 4079
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v9

    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->originalToHdr()Ljava/lang/String;

    move-result-object v9

    iput-object v9, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mOriginalToHdr:Ljava/lang/String;

    .line 4081
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    iput-object v9, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mRecRouteList:Ljava/util/List;

    .line 4083
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_6
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v15

    invoke-virtual {v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->recRouteLength()I

    move-result v15

    if-ge v9, v15, :cond_f

    .line 4085
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v15

    invoke-virtual {v15, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->recRoute(I)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnRecRoute;

    move-result-object v15

    .line 4086
    .local v15, "route":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnRecRoute;
    if-eqz v15, :cond_e

    .line 4087
    move-object/from16 v16, v0

    .end local v0    # "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .local v16, "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    iget-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mRecRouteList:Ljava/util/List;

    new-instance v2, Lcom/sec/internal/ims/im/ImImdnRecRoute;

    move-object/from16 v17, v3

    .end local v3    # "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    .local v17, "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    iget-object v3, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mImdnId:Ljava/lang/String;

    .line 4088
    move-object/from16 v18, v4

    .end local v4    # "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    .local v18, "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    invoke-virtual {v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnRecRoute;->uri()Ljava/lang/String;

    move-result-object v4

    move-object/from16 v19, v7

    .end local v7    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .local v19, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    invoke-virtual {v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnRecRoute;->name()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v2, v3, v4, v7}, Lcom/sec/internal/ims/im/ImImdnRecRoute;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 4087
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 4086
    .end local v16    # "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v17    # "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    .end local v18    # "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    .end local v19    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .restart local v0    # "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .restart local v3    # "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    .restart local v4    # "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    .restart local v7    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    :cond_e
    move-object/from16 v16, v0

    move-object/from16 v17, v3

    move-object/from16 v18, v4

    move-object/from16 v19, v7

    .line 4083
    .end local v0    # "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v3    # "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    .end local v4    # "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    .end local v7    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .restart local v16    # "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .restart local v17    # "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    .restart local v18    # "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    .restart local v19    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    :goto_7
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v2, p1

    move-object/from16 v0, v16

    move-object/from16 v3, v17

    move-object/from16 v4, v18

    move-object/from16 v7, v19

    goto :goto_6

    .end local v15    # "route":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnRecRoute;
    .end local v16    # "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v17    # "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    .end local v18    # "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    .end local v19    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .restart local v0    # "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .restart local v3    # "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    .restart local v4    # "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    .restart local v7    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    :cond_f
    move-object/from16 v16, v0

    move-object/from16 v17, v3

    move-object/from16 v18, v4

    move-object/from16 v19, v7

    .end local v0    # "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v3    # "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    .end local v4    # "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    .end local v7    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .restart local v16    # "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .restart local v17    # "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    .restart local v18    # "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    .restart local v19    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    goto :goto_8

    .line 4063
    .end local v9    # "i":I
    .end local v16    # "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v17    # "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    .end local v18    # "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    .end local v19    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .restart local v3    # "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    .restart local v4    # "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    .restart local v7    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    :cond_10
    move-object/from16 v17, v3

    move-object/from16 v18, v4

    move-object/from16 v19, v7

    .line 4092
    .end local v3    # "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    .end local v4    # "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    .end local v7    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .restart local v17    # "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    .restart local v18    # "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    .restart local v19    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    :goto_8
    new-instance v0, Lcom/sec/internal/ims/im/ImCpimNamespaces;

    invoke-direct {v0}, Lcom/sec/internal/ims/im/ImCpimNamespaces;-><init>()V

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mCpimNamespaces:Lcom/sec/internal/ims/im/ImCpimNamespaces;

    .line 4093
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_9
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->cpimNamespacesLength()I

    move-result v2

    if-ge v0, v2, :cond_13

    .line 4094
    nop

    .line 4095
    invoke-virtual {v5, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->cpimNamespaces(I)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;

    move-result-object v2

    .line 4096
    .local v2, "protoNamespace":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;
    if-eqz v2, :cond_12

    .line 4097
    iget-object v3, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mCpimNamespaces:Lcom/sec/internal/ims/im/ImCpimNamespaces;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->name()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->uri()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v4, v7}, Lcom/sec/internal/ims/im/ImCpimNamespaces;->addNamespace(Ljava/lang/String;Ljava/lang/String;)V

    .line 4098
    const/4 v3, 0x0

    .local v3, "j":I
    :goto_a
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->headersLength()I

    move-result v4

    if-ge v3, v4, :cond_12

    .line 4100
    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->headers(I)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;

    move-result-object v4

    .line 4101
    .local v4, "header":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;
    if-eqz v4, :cond_11

    .line 4102
    iget-object v7, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mCpimNamespaces:Lcom/sec/internal/ims/im/ImCpimNamespaces;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->name()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Lcom/sec/internal/ims/im/ImCpimNamespaces;->getNamespace(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImCpimNamespaces$CpimNamespace;

    move-result-object v7

    .line 4103
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;->key()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;->value()Ljava/lang/String;

    move-result-object v15

    .line 4102
    invoke-virtual {v7, v9, v15}, Lcom/sec/internal/ims/im/ImCpimNamespaces$CpimNamespace;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 4098
    .end local v4    # "header":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;
    :cond_11
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    .line 4093
    .end local v2    # "protoNamespace":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;
    .end local v3    # "j":I
    :cond_12
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 4109
    .end local v0    # "i":I
    :cond_13
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleFtIncomingSessionNotify(): "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 4111
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mIncomingFileTransferRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/RegistrantList;->size()I

    move-result v0

    if-eqz v0, :cond_14

    .line 4112
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mIncomingFileTransferRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v2, Lcom/sec/internal/ims/util/AsyncResult;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v11, v3}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 4113
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    goto :goto_b

    .line 4117
    :cond_14
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Empty registrants, reject handle="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4118
    new-instance v0, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    .line 4119
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/im/FtRejectReason;->FORBIDDEN_SERVICE_NOT_AUTHORIZED:Lcom/sec/internal/ims/im/FtRejectReason;

    iget-object v4, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mFileTransferId:Ljava/lang/String;

    const/4 v7, 0x0

    invoke-direct {v0, v2, v7, v3, v4}, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;-><init>(Ljava/lang/Object;Landroid/os/Message;Lcom/sec/internal/ims/im/FtRejectReason;Ljava/lang/String;)V

    .line 4118
    invoke-direct {v1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleRejectFtSessionRequest(Lcom/sec/internal/ims/im/event/RejectFtSessionParams;)V

    .line 4123
    :goto_b
    return-void

    .line 3968
    .end local v6    # "sessionHandle":I
    .end local v8    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .end local v10    # "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;
    .end local v11    # "event":Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;
    .end local v12    # "preferredLineUri":Ljava/lang/String;
    .end local v13    # "fileAttr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;
    .end local v14    # "iconAttr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;
    .end local v17    # "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    .end local v18    # "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    .end local v19    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .local v3, "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    .local v4, "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    :cond_15
    move-object/from16 v17, v3

    move-object/from16 v18, v4

    .line 3969
    .end local v3    # "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    .end local v4    # "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    .restart local v17    # "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    .restart local v18    # "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    :goto_c
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleFtIncomingSessionNotify(): invalid notify data"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3970
    return-void
.end method

.method private handleFtProgressNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 17
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 3920
    move-object/from16 v0, p0

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v1

    const/16 v2, 0x27

    if-eq v1, v2, :cond_0

    .line 3921
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleFtProgressNotify(): invalid notify"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3922
    return-void

    .line 3925
    :cond_0
    new-instance v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtProgress;

    invoke-direct {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtProgress;-><init>()V

    move-object/from16 v2, p1

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtProgress;

    .line 3926
    .local v1, "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtProgress;
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtProgress;->sessionHandle()J

    move-result-wide v3

    long-to-int v3, v3

    .line 3927
    .local v3, "sessionHandle":I
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mFtSessions:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;

    .line 3929
    .local v4, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;
    if-nez v4, :cond_1

    .line 3930
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Unkown session id "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtProgress;->sessionHandle()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3931
    return-void

    .line 3935
    :cond_1
    nop

    .line 3936
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtProgress;->state()J

    move-result-wide v5

    long-to-int v5, v5

    invoke-static {v5}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateFtProgressState(I)Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;

    move-result-object v5

    .line 3937
    .local v5, "state":Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;
    sget-object v6, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;->TRANSFERRING:Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;

    if-eq v5, v6, :cond_2

    .line 3938
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mFtSessions:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3941
    :cond_2
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtProgress;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v6

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtProgress;->reasonHdr()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ReasonHdr;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateFtResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v15

    .line 3942
    .local v15, "reason":Lcom/sec/internal/ims/im/event/Result;
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "handleFtProgressNotify(): session handle = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ", state = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3943
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtProgress;->state()J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, ", fail reason = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, ", total = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3945
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtProgress;->total()J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, ", transferred = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3946
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtProgress;->transferred()J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 3942
    invoke-static {v6, v7}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 3948
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mTransferProgressRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v6}, Lcom/sec/internal/ims/util/RegistrantList;->size()I

    move-result v6

    if-eqz v6, :cond_3

    .line 3949
    new-instance v14, Lcom/sec/internal/ims/util/AsyncResult;

    new-instance v13, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;

    .line 3950
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget v8, v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mId:I

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtProgress;->total()J

    move-result-wide v9

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtProgress;->transferred()J

    move-result-wide v11

    move-object v6, v13

    move-object/from16 v16, v1

    move-object v1, v13

    .end local v1    # "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtProgress;
    .local v16, "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtProgress;
    move-object v13, v5

    move-object v2, v14

    move-object v14, v15

    invoke-direct/range {v6 .. v14}, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;-><init>(Ljava/lang/Object;IJJLcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;Lcom/sec/internal/ims/im/event/Result;)V

    const/4 v6, 0x0

    invoke-direct {v2, v6, v1, v6}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    move-object v1, v2

    .line 3952
    .local v1, "result":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mTransferProgressRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 3953
    .end local v1    # "result":Lcom/sec/internal/ims/util/AsyncResult;
    goto :goto_0

    .line 3954
    .end local v16    # "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtProgress;
    .local v1, "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtProgress;
    :cond_3
    move-object/from16 v16, v1

    .end local v1    # "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtProgress;
    .restart local v16    # "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtProgress;
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "No TransferProgressRegistrant for handle = "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mHandle:I

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3956
    :goto_0
    return-void
.end method

.method private handleFtSessionClosedNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 17
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 3813
    move-object/from16 v0, p0

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v1

    const/16 v2, 0x1b

    if-eq v1, v2, :cond_0

    .line 3814
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleFtSessionClosedNotify(): invalid notify"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3815
    return-void

    .line 3819
    :cond_0
    new-instance v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;

    invoke-direct {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;-><init>()V

    move-object/from16 v2, p1

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;

    .line 3820
    .local v1, "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;->sessionHandle()J

    move-result-wide v3

    long-to-int v3, v3

    .line 3823
    .local v3, "sessionHandle":I
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v4

    const/4 v5, 0x0

    invoke-static {v4, v5}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateFtResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v4

    .line 3826
    .local v4, "reason":Lcom/sec/internal/ims/im/event/Result;
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mFtSessions:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    move-object v15, v6

    check-cast v15, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;

    .line 3827
    .local v15, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;
    const-string v6, ", error = "

    if-nez v15, :cond_1

    .line 3828
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "handleFtSessionClosedNotify(): no session found sessionHandle = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3831
    return-void

    .line 3833
    :cond_1
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "handleFtSessionClosedNotify(): sessionHandle = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 3838
    invoke-virtual {v4}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v6

    sget-object v7, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    if-eq v6, v7, :cond_5

    .line 3839
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v7, "handleFtSessionClosedNotify(): abnormal close"

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3842
    iget-object v6, v15, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mStartCallback:Landroid/os/Message;

    if-eqz v6, :cond_2

    .line 3844
    iget-object v6, v15, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mStartCallback:Landroid/os/Message;

    new-instance v7, Lcom/sec/internal/ims/im/event/FtResult;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-direct {v7, v4, v8}, Lcom/sec/internal/ims/im/event/FtResult;-><init>(Lcom/sec/internal/ims/im/event/Result;Ljava/lang/Object;)V

    invoke-direct {v0, v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 3845
    iput-object v5, v15, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mStartCallback:Landroid/os/Message;

    .line 3848
    :cond_2
    iget-object v6, v15, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mAcceptCallback:Landroid/os/Message;

    if-eqz v6, :cond_3

    .line 3850
    iget-object v6, v15, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mAcceptCallback:Landroid/os/Message;

    new-instance v7, Lcom/sec/internal/ims/im/event/FtResult;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-direct {v7, v4, v8}, Lcom/sec/internal/ims/im/event/FtResult;-><init>(Lcom/sec/internal/ims/im/event/Result;Ljava/lang/Object;)V

    invoke-direct {v0, v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 3851
    iput-object v5, v15, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mAcceptCallback:Landroid/os/Message;

    move-object/from16 v16, v1

    goto :goto_0

    .line 3855
    :cond_3
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mTransferProgressRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v6}, Lcom/sec/internal/ims/util/RegistrantList;->size()I

    move-result v6

    if-eqz v6, :cond_4

    .line 3856
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v7, "handleFtSessionClosedNotify(): post cancelled to progress registrants"

    invoke-static {v6, v7}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 3859
    new-instance v14, Lcom/sec/internal/ims/util/AsyncResult;

    new-instance v13, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;

    .line 3860
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget v8, v15, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mId:I

    const-wide/16 v9, -0x1

    const-wide/16 v11, -0x1

    sget-object v16, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;->CANCELED:Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;

    move-object v6, v13

    move-object v5, v13

    move-object/from16 v13, v16

    move-object/from16 v16, v1

    move-object v1, v14

    .end local v1    # "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;
    .local v16, "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;
    move-object v14, v4

    invoke-direct/range {v6 .. v14}, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;-><init>(Ljava/lang/Object;IJJLcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;Lcom/sec/internal/ims/im/event/Result;)V

    const/4 v6, 0x0

    invoke-direct {v1, v6, v5, v6}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 3862
    .local v1, "result":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mTransferProgressRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v5, v1}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 3863
    .end local v1    # "result":Lcom/sec/internal/ims/util/AsyncResult;
    goto :goto_0

    .line 3864
    .end local v16    # "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;
    .local v1, "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;
    :cond_4
    move-object/from16 v16, v1

    .end local v1    # "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;
    .restart local v16    # "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "No TransferProgressRegistrant for handle = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v15, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mHandle:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 3871
    .end local v16    # "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;
    .restart local v1    # "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;
    :cond_5
    move-object/from16 v16, v1

    .end local v1    # "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;
    .restart local v16    # "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v5, "handleFtSessionClosedNotify(): get unexpected SessionClosed notify"

    invoke-static {v1, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 3874
    :goto_0
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mFtSessions:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3875
    return-void
.end method

.method private handleFtSessionEstablishedNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 9
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 3767
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v0

    const/16 v1, 0x1c

    if-eq v0, v1, :cond_0

    .line 3768
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleFtSessionEstablishedNotify(): invalid notify"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3769
    return-void

    .line 3773
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionEstablished;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionEstablished;-><init>()V

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionEstablished;

    .line 3774
    .local v0, "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionEstablished;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionEstablished;->sessionHandle()J

    move-result-wide v1

    long-to-int v1, v1

    .line 3777
    .local v1, "sessionHandle":I
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionEstablished;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateFtResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v2

    .line 3780
    .local v2, "reason":Lcom/sec/internal/ims/im/event/Result;
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mFtSessions:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;

    .line 3781
    .local v4, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;
    const-string v5, ", result = "

    if-nez v4, :cond_1

    .line 3782
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "handleFtSessionEstablishedNotify(): no session found sessionHandle = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3785
    return-void

    .line 3787
    :cond_1
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "handleFtSessionEstablishedNotify(): sessionHandle = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 3792
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v5

    sget-object v6, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    if-eq v5, v6, :cond_2

    .line 3793
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v5, "handleFtSessionEstablishedNotify(): failed"

    invoke-static {v3, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3794
    return-void

    .line 3798
    :cond_2
    iget-object v5, v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mStartCallback:Landroid/os/Message;

    if-eqz v5, :cond_3

    .line 3800
    iget-object v5, v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mStartCallback:Landroid/os/Message;

    new-instance v6, Lcom/sec/internal/ims/im/event/FtResult;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-direct {v6, v2, v7}, Lcom/sec/internal/ims/im/event/FtResult;-><init>(Lcom/sec/internal/ims/im/event/Result;Ljava/lang/Object;)V

    invoke-direct {p0, v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 3801
    iput-object v3, v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mStartCallback:Landroid/os/Message;

    goto :goto_0

    .line 3802
    :cond_3
    iget-object v5, v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mAcceptCallback:Landroid/os/Message;

    if-eqz v5, :cond_4

    .line 3805
    iget-object v5, v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mAcceptCallback:Landroid/os/Message;

    new-instance v6, Lcom/sec/internal/ims/im/event/FtResult;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-direct {v6, v2, v7}, Lcom/sec/internal/ims/im/event/FtResult;-><init>(Lcom/sec/internal/ims/im/event/Result;Ljava/lang/Object;)V

    invoke-direct {p0, v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 3806
    iput-object v3, v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mAcceptCallback:Landroid/os/Message;

    .line 3809
    :cond_4
    :goto_0
    return-void
.end method

.method private handleFtSessionStartedNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 9
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 3880
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v0

    const/16 v1, 0x1a

    if-eq v0, v1, :cond_0

    .line 3881
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleFtSessionStartedNotify(): invalid notify"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3882
    return-void

    .line 3886
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionStarted;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionStarted;-><init>()V

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionStarted;

    .line 3887
    .local v0, "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionStarted;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionStarted;->sessionHandle()J

    move-result-wide v1

    long-to-int v1, v1

    .line 3890
    .local v1, "sessionHandle":I
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionStarted;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v2

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionStarted;->warningHdr()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateFtResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v2

    .line 3892
    .local v2, "reason":Lcom/sec/internal/ims/im/event/Result;
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "handleFtSessionStartedNotify(): sessionHandle = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", error = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 3896
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mFtSessions:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;

    .line 3897
    .local v3, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;
    if-nez v3, :cond_1

    .line 3898
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "handleFtSessionStartedNotify(): Unknown session handle: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3899
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionStarted;->sessionHandle()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 3898
    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3900
    return-void

    .line 3904
    :cond_1
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    if-ne v4, v5, :cond_2

    .line 3906
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v5, "handleFtSessionStartedNotify(): SUCCESS"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 3909
    :cond_2
    iget-object v4, v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mStartCallback:Landroid/os/Message;

    if-eqz v4, :cond_4

    .line 3910
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionStarted;->retryHdr()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/RetryHdr;

    move-result-object v4

    .line 3911
    .local v4, "retryHdr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/RetryHdr;
    iget-object v5, v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mStartCallback:Landroid/os/Message;

    new-instance v6, Lcom/sec/internal/ims/im/event/FtResult;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 3912
    if-eqz v4, :cond_3

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/RetryHdr;->retryTimer()I

    move-result v8

    goto :goto_0

    :cond_3
    const/4 v8, 0x0

    :goto_0
    invoke-direct {v6, v2, v7, v8}, Lcom/sec/internal/ims/im/event/FtResult;-><init>(Lcom/sec/internal/ims/im/event/Result;Ljava/lang/Object;I)V

    .line 3911
    invoke-direct {p0, v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 3913
    const/4 v5, 0x0

    iput-object v5, v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mStartCallback:Landroid/os/Message;

    .line 3915
    .end local v4    # "retryHdr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/RetryHdr;
    :cond_4
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mFtSessions:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3917
    :goto_1
    return-void
.end method

.method private handleGroupChatInfoNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 25
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 4192
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleGroupChatInfoNotify()"

    invoke-static {v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 4194
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/GroupChatInfoUpdated;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/GroupChatInfoUpdated;-><init>()V

    move-object/from16 v2, p1

    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/GroupChatInfoUpdated;

    .line 4195
    .local v3, "groupChatInfoUpdated":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/GroupChatInfoUpdated;
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/GroupChatInfoUpdated;->uri()Ljava/lang/String;

    move-result-object v13

    .line 4197
    .local v13, "uri":Ljava/lang/String;
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/GroupChatInfoUpdated;->info()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated;

    move-result-object v14

    .line 4198
    .local v14, "imConferenceInfo":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated;
    if-nez v14, :cond_0

    .line 4199
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v4, "handleGroupChatInfoNotify(): info is null, return"

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4200
    return-void

    .line 4203
    :cond_0
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/GroupChatInfoUpdated;->uaHandle()J

    move-result-wide v4

    long-to-int v15, v4

    .line 4205
    .local v15, "mUaHandle":I
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 4206
    .local v12, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    invoke-virtual {v12, v15}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v11

    .line 4207
    .local v11, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v11, :cond_1

    .line 4208
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v4, "handleGroupChatInfoNotify(): User Agent not found!"

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4209
    return-void

    .line 4212
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent$ImConferenceInfoType;->FULL:Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent$ImConferenceInfoType;

    .line 4213
    .local v0, "infoType":Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent$ImConferenceInfoType;
    invoke-virtual {v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated;->state()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_7

    .line 4214
    invoke-virtual {v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated;->state()Ljava/lang/String;

    move-result-object v4

    const/4 v5, -0x1

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v6

    const v7, -0x2f43367f

    const/4 v8, 0x1

    if-eq v6, v7, :cond_4

    const v7, 0x5c6a3019

    if-eq v6, v7, :cond_3

    :cond_2
    goto :goto_0

    :cond_3
    const-string v6, "deleted"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    move v5, v8

    goto :goto_0

    :cond_4
    const-string/jumbo v6, "partial"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/4 v5, 0x0

    :goto_0
    if-eqz v5, :cond_6

    if-eq v5, v8, :cond_5

    .line 4222
    sget-object v0, Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent$ImConferenceInfoType;->FULL:Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent$ImConferenceInfoType;

    move-object/from16 v16, v0

    goto :goto_1

    .line 4219
    :cond_5
    sget-object v0, Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent$ImConferenceInfoType;->DELETED:Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent$ImConferenceInfoType;

    .line 4220
    move-object/from16 v16, v0

    goto :goto_1

    .line 4216
    :cond_6
    sget-object v0, Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent$ImConferenceInfoType;->PARTIAL:Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent$ImConferenceInfoType;

    .line 4217
    move-object/from16 v16, v0

    goto :goto_1

    .line 4213
    :cond_7
    move-object/from16 v16, v0

    .line 4227
    .end local v0    # "infoType":Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent$ImConferenceInfoType;
    .local v16, "infoType":Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent$ImConferenceInfoType;
    :goto_1
    const/4 v4, 0x0

    .line 4228
    .local v4, "subjectData":Lcom/sec/internal/ims/im/ImSubjectData;
    invoke-virtual {v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated;->subjectData()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/SubjectExt;

    move-result-object v0

    if-eqz v0, :cond_a

    .line 4229
    invoke-virtual {v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated;->subjectData()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/SubjectExt;

    move-result-object v5

    .line 4230
    .local v5, "subjectExt":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/SubjectExt;
    const/4 v0, 0x0

    .line 4231
    .local v0, "participant":Lcom/sec/ims/util/ImsUri;
    const/4 v6, 0x0

    .line 4232
    .local v6, "timestamp":Ljava/util/Date;
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/SubjectExt;->participant()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_8

    .line 4233
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/SubjectExt;->participant()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    move-object v7, v0

    goto :goto_2

    .line 4232
    :cond_8
    move-object v7, v0

    .line 4235
    .end local v0    # "participant":Lcom/sec/ims/util/ImsUri;
    .local v7, "participant":Lcom/sec/ims/util/ImsUri;
    :goto_2
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/SubjectExt;->timestamp()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 4237
    :try_start_0
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/SubjectExt;->timestamp()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/Iso8601;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v6, v0

    .line 4241
    goto :goto_3

    .line 4238
    :catch_0
    move-exception v0

    .line 4239
    .local v0, "e":Ljava/text/ParseException;
    invoke-virtual {v0}, Ljava/text/ParseException;->printStackTrace()V

    .line 4240
    new-instance v8, Ljava/util/Date;

    invoke-direct {v8}, Ljava/util/Date;-><init>()V

    move-object v6, v8

    .line 4243
    .end local v0    # "e":Ljava/text/ParseException;
    :cond_9
    :goto_3
    new-instance v0, Lcom/sec/internal/ims/im/ImSubjectData;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/SubjectExt;->subject()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v0, v8, v7, v6}, Lcom/sec/internal/ims/im/ImSubjectData;-><init>(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Ljava/util/Date;)V

    move-object/from16 v17, v0

    .end local v4    # "subjectData":Lcom/sec/internal/ims/im/ImSubjectData;
    .local v0, "subjectData":Lcom/sec/internal/ims/im/ImSubjectData;
    goto :goto_4

    .line 4228
    .end local v0    # "subjectData":Lcom/sec/internal/ims/im/ImSubjectData;
    .end local v5    # "subjectExt":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/SubjectExt;
    .end local v6    # "timestamp":Ljava/util/Date;
    .end local v7    # "participant":Lcom/sec/ims/util/ImsUri;
    .restart local v4    # "subjectData":Lcom/sec/internal/ims/im/ImSubjectData;
    :cond_a
    move-object/from16 v17, v4

    .line 4246
    .end local v4    # "subjectData":Lcom/sec/internal/ims/im/ImSubjectData;
    .local v17, "subjectData":Lcom/sec/internal/ims/im/ImSubjectData;
    :goto_4
    const/4 v4, 0x0

    .line 4247
    .local v4, "iconData":Lcom/sec/internal/ims/im/ImIconData;
    invoke-virtual {v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated;->iconData()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/Icon;

    move-result-object v0

    if-eqz v0, :cond_d

    .line 4248
    invoke-virtual {v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated;->iconData()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/Icon;

    move-result-object v5

    .line 4249
    .local v5, "icon":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/Icon;
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/Icon;->participant()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    .line 4250
    .local v6, "participant":Lcom/sec/ims/util/ImsUri;
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/Icon;->iconLocation()Ljava/lang/String;

    move-result-object v7

    .line 4251
    .local v7, "iconlocation":Ljava/lang/String;
    const/4 v8, 0x0

    .line 4252
    .local v8, "timestamp":Ljava/util/Date;
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/Icon;->icontype()I

    move-result v9

    .line 4254
    .local v9, "icon_type":I
    const/4 v0, 0x0

    .line 4256
    .local v0, "iconUri":Ljava/lang/String;
    sget-object v10, Lcom/sec/internal/ims/im/ImIconData$IconType;->ICON_TYPE_FILE:Lcom/sec/internal/ims/im/ImIconData$IconType;

    invoke-virtual {v10}, Lcom/sec/internal/ims/im/ImIconData$IconType;->ordinal()I

    move-result v10

    if-ne v9, v10, :cond_b

    .line 4257
    sget-object v10, Lcom/sec/internal/ims/im/ImIconData$IconType;->ICON_TYPE_FILE:Lcom/sec/internal/ims/im/ImIconData$IconType;

    move-object/from16 v24, v0

    .local v10, "iconType":Lcom/sec/internal/ims/im/ImIconData$IconType;
    goto :goto_5

    .line 4258
    .end local v10    # "iconType":Lcom/sec/internal/ims/im/ImIconData$IconType;
    :cond_b
    sget-object v10, Lcom/sec/internal/ims/im/ImIconData$IconType;->ICON_TYPE_URI:Lcom/sec/internal/ims/im/ImIconData$IconType;

    invoke-virtual {v10}, Lcom/sec/internal/ims/im/ImIconData$IconType;->ordinal()I

    move-result v10

    if-ne v9, v10, :cond_c

    .line 4259
    sget-object v10, Lcom/sec/internal/ims/im/ImIconData$IconType;->ICON_TYPE_URI:Lcom/sec/internal/ims/im/ImIconData$IconType;

    .line 4260
    .restart local v10    # "iconType":Lcom/sec/internal/ims/im/ImIconData$IconType;
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/Icon;->iconLocation()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v24, v0

    goto :goto_5

    .line 4262
    .end local v10    # "iconType":Lcom/sec/internal/ims/im/ImIconData$IconType;
    :cond_c
    sget-object v10, Lcom/sec/internal/ims/im/ImIconData$IconType;->ICON_TYPE_NONE:Lcom/sec/internal/ims/im/ImIconData$IconType;

    move-object/from16 v24, v0

    .line 4266
    .end local v0    # "iconUri":Ljava/lang/String;
    .restart local v10    # "iconType":Lcom/sec/internal/ims/im/ImIconData$IconType;
    .local v24, "iconUri":Ljava/lang/String;
    :goto_5
    :try_start_1
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/Icon;->timestamp()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/Iso8601;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0
    :try_end_1
    .catch Ljava/text/ParseException; {:try_start_1 .. :try_end_1} :catch_1

    .line 4270
    .end local v8    # "timestamp":Ljava/util/Date;
    .local v0, "timestamp":Ljava/util/Date;
    goto :goto_6

    .line 4267
    .end local v0    # "timestamp":Ljava/util/Date;
    .restart local v8    # "timestamp":Ljava/util/Date;
    :catch_1
    move-exception v0

    .line 4268
    .local v0, "e":Ljava/text/ParseException;
    invoke-virtual {v0}, Ljava/text/ParseException;->printStackTrace()V

    .line 4269
    new-instance v18, Ljava/util/Date;

    invoke-direct/range {v18 .. v18}, Ljava/util/Date;-><init>()V

    move-object/from16 v8, v18

    move-object v0, v8

    .line 4271
    .end local v8    # "timestamp":Ljava/util/Date;
    .local v0, "timestamp":Ljava/util/Date;
    :goto_6
    new-instance v8, Lcom/sec/internal/ims/im/ImIconData;

    move-object/from16 v18, v8

    move-object/from16 v19, v10

    move-object/from16 v20, v6

    move-object/from16 v21, v0

    move-object/from16 v22, v7

    move-object/from16 v23, v24

    invoke-direct/range {v18 .. v23}, Lcom/sec/internal/ims/im/ImIconData;-><init>(Lcom/sec/internal/ims/im/ImIconData$IconType;Lcom/sec/ims/util/ImsUri;Ljava/util/Date;Ljava/lang/String;Ljava/lang/String;)V

    move-object v4, v8

    move-object/from16 v18, v4

    goto :goto_7

    .line 4247
    .end local v0    # "timestamp":Ljava/util/Date;
    .end local v5    # "icon":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/Icon;
    .end local v6    # "participant":Lcom/sec/ims/util/ImsUri;
    .end local v7    # "iconlocation":Ljava/lang/String;
    .end local v9    # "icon_type":I
    .end local v10    # "iconType":Lcom/sec/internal/ims/im/ImIconData$IconType;
    .end local v24    # "iconUri":Ljava/lang/String;
    :cond_d
    move-object/from16 v18, v4

    .line 4274
    .end local v4    # "iconData":Lcom/sec/internal/ims/im/ImIconData;
    .local v18, "iconData":Lcom/sec/internal/ims/im/ImIconData;
    :goto_7
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v10, v0

    .line 4276
    .local v10, "participantsInfo":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;>;"
    invoke-virtual {v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated;->usersLength()I

    move-result v0

    if-lez v0, :cond_14

    .line 4277
    const/4 v0, 0x0

    move v4, v0

    .local v4, "index":I
    :goto_8
    invoke-virtual {v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated;->usersLength()I

    move-result v0

    if-ge v4, v0, :cond_14

    .line 4278
    invoke-virtual {v14, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated;->users(I)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUser;

    move-result-object v5

    .line 4279
    .local v5, "user":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUser;
    if-eqz v5, :cond_13

    .line 4280
    new-instance v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;

    invoke-direct {v0}, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;-><init>()V

    move-object v6, v0

    .line 4281
    .local v6, "info":Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUser;->entity()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    iput-object v0, v6, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mUri:Lcom/sec/ims/util/ImsUri;

    .line 4282
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUser;->state()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->translateImConferenceUserElemState(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceUserElemState;

    move-result-object v0

    iput-object v0, v6, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mUserElemState:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceUserElemState;

    .line 4283
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUser;->yourOwn()Z

    move-result v0

    iput-boolean v0, v6, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mIsOwn:Z

    .line 4284
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUser;->endpoint()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserEndpoint;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 4285
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUser;->endpoint()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserEndpoint;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserEndpoint;->status()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 4286
    nop

    .line 4287
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUser;->endpoint()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserEndpoint;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserEndpoint;->status()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->translateToImConferenceParticipantStatus(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    move-result-object v0

    iput-object v0, v6, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mParticipantStatus:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    .line 4289
    :cond_e
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUser;->endpoint()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserEndpoint;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserEndpoint;->disconnectMethod()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_f

    .line 4290
    nop

    .line 4292
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUser;->endpoint()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserEndpoint;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserEndpoint;->disconnectMethod()Ljava/lang/String;

    move-result-object v0

    .line 4291
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->translateToImConferenceDisconnectionReason(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;

    move-result-object v0

    iput-object v0, v6, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mDisconnectionReason:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;

    .line 4295
    :cond_f
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUser;->endpoint()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserEndpoint;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserEndpoint;->joininginfo()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserJoiningInfo;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 4296
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUser;->endpoint()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserEndpoint;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserEndpoint;->joininginfo()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserJoiningInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserJoiningInfo;->when()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 4298
    nop

    .line 4299
    :try_start_2
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUser;->endpoint()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserEndpoint;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserEndpoint;->joininginfo()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserJoiningInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserJoiningInfo;->when()Ljava/lang/String;

    move-result-object v0

    .line 4298
    invoke-static {v0}, Lcom/sec/internal/ims/util/Iso8601;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0

    iput-object v0, v6, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mJoiningTime:Ljava/util/Date;
    :try_end_2
    .catch Ljava/text/ParseException; {:try_start_2 .. :try_end_2} :catch_2

    .line 4303
    goto :goto_9

    .line 4300
    :catch_2
    move-exception v0

    .line 4301
    .local v0, "e":Ljava/text/ParseException;
    invoke-virtual {v0}, Ljava/text/ParseException;->printStackTrace()V

    .line 4302
    new-instance v7, Ljava/util/Date;

    invoke-direct {v7}, Ljava/util/Date;-><init>()V

    iput-object v7, v6, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mJoiningTime:Ljava/util/Date;

    .line 4305
    .end local v0    # "e":Ljava/text/ParseException;
    :cond_10
    :goto_9
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUser;->endpoint()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserEndpoint;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserEndpoint;->disconnectioninfo()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserDisconnectionInfo;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 4306
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUser;->endpoint()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserEndpoint;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserEndpoint;->disconnectioninfo()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserDisconnectionInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserDisconnectionInfo;->when()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 4308
    nop

    .line 4309
    :try_start_3
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUser;->endpoint()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserEndpoint;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserEndpoint;->disconnectioninfo()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserDisconnectionInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserDisconnectionInfo;->when()Ljava/lang/String;

    move-result-object v0

    .line 4308
    invoke-static {v0}, Lcom/sec/internal/ims/util/Iso8601;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0

    iput-object v0, v6, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mDisconnectionTime:Ljava/util/Date;
    :try_end_3
    .catch Ljava/text/ParseException; {:try_start_3 .. :try_end_3} :catch_3

    .line 4313
    goto :goto_a

    .line 4310
    :catch_3
    move-exception v0

    .line 4311
    .restart local v0    # "e":Ljava/text/ParseException;
    invoke-virtual {v0}, Ljava/text/ParseException;->printStackTrace()V

    .line 4312
    new-instance v7, Ljava/util/Date;

    invoke-direct {v7}, Ljava/util/Date;-><init>()V

    iput-object v7, v6, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mDisconnectionTime:Ljava/util/Date;

    .line 4316
    .end local v0    # "e":Ljava/text/ParseException;
    :cond_11
    :goto_a
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUser;->roles()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_12

    .line 4317
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUser;->roles()Ljava/lang/String;

    move-result-object v0

    const-string v7, "chairman"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, v6, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mIsChairman:Z

    .line 4319
    :cond_12
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUser;->userAlias()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mDispName:Ljava/lang/String;

    .line 4320
    invoke-interface {v10, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4277
    .end local v5    # "user":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUser;
    .end local v6    # "info":Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;
    :cond_13
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_8

    .line 4325
    .end local v4    # "index":I
    :cond_14
    new-instance v0, Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;

    .line 4326
    invoke-virtual {v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated;->maxUserCnt()J

    move-result-wide v4

    long-to-int v8, v4

    const/16 v19, 0x0

    .line 4327
    invoke-virtual {v12, v11}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getImsiByUserAgent(Lcom/sec/internal/ims/imsservice/UserAgent;)Ljava/lang/String;

    move-result-object v20

    move-object v4, v0

    move-object v5, v13

    move-object/from16 v6, v16

    move-object v7, v10

    move-object/from16 v9, v17

    move-object/from16 v21, v10

    .end local v10    # "participantsInfo":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;>;"
    .local v21, "participantsInfo":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;>;"
    move-object/from16 v10, v19

    move-object/from16 v19, v11

    .end local v11    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .local v19, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    move-object/from16 v11, v20

    move-object/from16 v20, v12

    .end local v12    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .local v20, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    move-object/from16 v12, v18

    invoke-direct/range {v4 .. v12}, Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent$ImConferenceInfoType;Ljava/util/List;ILcom/sec/internal/ims/im/ImSubjectData;Ljava/lang/Object;Ljava/lang/String;Lcom/sec/internal/ims/im/ImIconData;)V

    .line 4329
    .local v0, "event":Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;
    iget-object v4, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mGroupChatInfoRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v5, Lcom/sec/internal/ims/util/AsyncResult;

    const/4 v6, 0x0

    invoke-direct {v5, v6, v0, v6}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 4330
    return-void
.end method

.method private handleGroupChatListNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 13
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 4160
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleGroupChatListNotify()"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 4162
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/GroupChatListUpdated;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/GroupChatListUpdated;-><init>()V

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/GroupChatListUpdated;

    .line 4163
    .local v0, "groupChatListUpdated":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/GroupChatListUpdated;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/GroupChatListUpdated;->version()J

    move-result-wide v1

    long-to-int v1, v1

    .line 4164
    .local v1, "version":I
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/GroupChatListUpdated;->uaHandle()J

    move-result-wide v2

    long-to-int v2, v2

    .line 4166
    .local v2, "uaHandle":I
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 4167
    .local v3, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v4

    .line 4168
    .local v4, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v4, :cond_0

    .line 4169
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v6, "handleGcListNotify(): User Agent not found!"

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4170
    return-void

    .line 4173
    :cond_0
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/GroupChatListUpdated;->groupChatsLength()I

    move-result v5

    .line 4174
    .local v5, "groupChatListSize":I
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 4176
    .local v6, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/internal/ims/im/event/ImIncomingGroupChatListEvent$Entry;>;"
    const/4 v7, 0x0

    .local v7, "index":I
    :goto_0
    if-ge v7, v5, :cond_2

    .line 4177
    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/GroupChatListUpdated;->groupChats(I)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/GroupChatInfo;

    move-result-object v8

    .line 4178
    .local v8, "info":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/GroupChatInfo;
    if-eqz v8, :cond_1

    .line 4179
    new-instance v9, Lcom/sec/internal/ims/im/event/ImIncomingGroupChatListEvent$Entry;

    .line 4180
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/GroupChatInfo;->uri()Ljava/lang/String;

    move-result-object v10

    .line 4179
    invoke-static {v10}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v10

    .line 4180
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/GroupChatInfo;->conversationId()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/GroupChatInfo;->subject()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v9, v10, v11, v12}, Lcom/sec/internal/ims/im/event/ImIncomingGroupChatListEvent$Entry;-><init>(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)V

    .line 4179
    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4176
    .end local v8    # "info":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/GroupChatInfo;
    :cond_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 4184
    .end local v7    # "index":I
    :cond_2
    new-instance v7, Lcom/sec/internal/ims/im/event/ImIncomingGroupChatListEvent;

    .line 4185
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getImsiByUserAgent(Lcom/sec/internal/ims/imsservice/UserAgent;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v1, v6, v8}, Lcom/sec/internal/ims/im/event/ImIncomingGroupChatListEvent;-><init>(ILjava/util/List;Ljava/lang/String;)V

    .line 4187
    .local v7, "event":Lcom/sec/internal/ims/im/event/ImIncomingGroupChatListEvent;
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mGroupChatListRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v9, Lcom/sec/internal/ims/util/AsyncResult;

    const/4 v10, 0x0

    invoke-direct {v9, v10, v7, v10}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 4189
    return-void
.end method

.method private handleGroupChatSubscribeStatusNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 2
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 4156
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleGroupChatSubscribeStatusNotify()"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 4157
    return-void
.end method

.method private handleImComposingStatusReceivedNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 13
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 3666
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleImComposingStatusReceivedNotify"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3668
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v0

    const/16 v1, 0x1f

    if-eq v0, v1, :cond_0

    .line 3669
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleImComposingStatusReceivedNotify(): invalid notify"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3670
    return-void

    .line 3673
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImComposingStatusReceived;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImComposingStatusReceived;-><init>()V

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImComposingStatusReceived;

    .line 3674
    .local v0, "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImComposingStatusReceived;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImComposingStatusReceived;->sessionId()J

    move-result-wide v1

    long-to-int v1, v1

    .line 3675
    .local v1, "sessionHandle":I
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessions:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 3676
    .local v2, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    const/4 v3, 0x0

    .line 3678
    .local v3, "userAlias":Ljava/lang/String;
    if-nez v2, :cond_1

    .line 3679
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Unkown session id "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImComposingStatusReceived;->sessionId()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3680
    return-void

    .line 3683
    :cond_1
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImComposingStatusReceived;->status()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImComposingStatus;

    move-result-object v4

    .line 3684
    .local v4, "status":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImComposingStatus;
    if-nez v4, :cond_2

    .line 3685
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v6, "handleImComposingStatusReceivedNotify(): invalid notify data"

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3686
    return-void

    .line 3688
    :cond_2
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImComposingStatusReceived;->uri()Ljava/lang/String;

    move-result-object v5

    .line 3690
    .local v5, "remoteUri":Ljava/lang/String;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImComposingStatusReceived;->userAlias()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_3

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImComposingStatusReceived;->userAlias()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_3

    .line 3691
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v7, "handleImComposingStatusReceivedNotify: found userAlias"

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3692
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImComposingStatusReceived;->userAlias()Ljava/lang/String;

    move-result-object v3

    .line 3696
    :cond_3
    const-string v6, "\\<|\\>"

    const-string v7, ""

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 3697
    new-instance v12, Lcom/sec/internal/ims/im/event/ImComposingEvent;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2800(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/lang/String;

    move-result-object v7

    .line 3698
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImComposingStatus;->isActive()Z

    move-result v10

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImComposingStatus;->interval()J

    move-result-wide v8

    long-to-int v11, v8

    move-object v6, v12

    move-object v8, v5

    move-object v9, v3

    invoke-direct/range {v6 .. v11}, Lcom/sec/internal/ims/im/event/ImComposingEvent;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V

    .line 3700
    .local v6, "event":Lcom/sec/internal/ims/im/event/ImComposingEvent;
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "handleImComposingStatusReceivedNotify: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 3702
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mComposingRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v8, Lcom/sec/internal/ims/util/AsyncResult;

    const/4 v9, 0x0

    invoke-direct {v8, v9, v6, v9}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 3703
    return-void
.end method

.method private handleImConferenceInfoUpdateNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 31
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 4552
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleImConferenceInfoUpdateNotify"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4553
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v0

    const/16 v2, 0x45

    if-eq v0, v2, :cond_0

    .line 4554
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleImConferenceInfoUpdateNotify(): invalid notify"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4555
    return-void

    .line 4558
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated;-><init>()V

    move-object/from16 v2, p1

    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated;

    .line 4560
    .local v3, "imConferenceInfo":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated;
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated;->sessionId()J

    move-result-wide v4

    long-to-int v4, v4

    .line 4561
    .local v4, "sessionHandle":I
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessions:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 4562
    .local v5, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    if-eqz v5, :cond_1e

    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2800(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    move/from16 v23, v4

    goto/16 :goto_12

    .line 4567
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 4568
    .local v6, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$3100(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)I

    move-result v0

    invoke-virtual {v6, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v7

    .line 4569
    .local v7, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v7, :cond_2

    .line 4570
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v8, "handleImConferenceInfoUpdateNotify(): User Agent not found!"

    invoke-static {v0, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4571
    return-void

    .line 4574
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent$ImConferenceInfoType;->FULL:Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent$ImConferenceInfoType;

    .line 4575
    .local v0, "infoType":Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent$ImConferenceInfoType;
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated;->state()Ljava/lang/String;

    move-result-object v8

    .line 4576
    .local v8, "state":Ljava/lang/String;
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    const/4 v11, 0x1

    if-nez v9, :cond_8

    .line 4577
    const/4 v9, -0x1

    invoke-virtual {v8}, Ljava/lang/String;->hashCode()I

    move-result v12

    const v13, -0x2f43367f

    if-eq v12, v13, :cond_5

    const v13, 0x5c6a3019

    if-eq v12, v13, :cond_4

    :cond_3
    goto :goto_0

    :cond_4
    const-string v12, "deleted"

    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_3

    move v9, v11

    goto :goto_0

    :cond_5
    const-string/jumbo v12, "partial"

    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_3

    const/4 v9, 0x0

    :goto_0
    if-eqz v9, :cond_7

    if-eq v9, v11, :cond_6

    .line 4585
    sget-object v0, Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent$ImConferenceInfoType;->FULL:Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent$ImConferenceInfoType;

    move-object v9, v0

    goto :goto_1

    .line 4582
    :cond_6
    sget-object v0, Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent$ImConferenceInfoType;->DELETED:Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent$ImConferenceInfoType;

    .line 4583
    move-object v9, v0

    goto :goto_1

    .line 4579
    :cond_7
    sget-object v0, Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent$ImConferenceInfoType;->PARTIAL:Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent$ImConferenceInfoType;

    .line 4580
    move-object v9, v0

    goto :goto_1

    .line 4576
    :cond_8
    move-object v9, v0

    .line 4589
    .end local v0    # "infoType":Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent$ImConferenceInfoType;
    .local v9, "infoType":Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent$ImConferenceInfoType;
    :goto_1
    const/4 v12, 0x0

    .line 4590
    .local v12, "subjectData":Lcom/sec/internal/ims/im/ImSubjectData;
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated;->subjectData()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/SubjectExt;

    move-result-object v21

    .line 4591
    .local v21, "subjectExt":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/SubjectExt;
    if-eqz v21, :cond_b

    .line 4592
    invoke-virtual/range {v21 .. v21}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/SubjectExt;->subject()Ljava/lang/String;

    move-result-object v13

    .line 4594
    .local v13, "subject":Ljava/lang/String;
    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 4595
    const/4 v0, 0x0

    .line 4596
    .local v0, "participant":Lcom/sec/ims/util/ImsUri;
    invoke-virtual/range {v21 .. v21}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/SubjectExt;->participant()Ljava/lang/String;

    move-result-object v14

    .line 4597
    .local v14, "participantString":Ljava/lang/String;
    invoke-static {v14}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v15

    if-nez v15, :cond_9

    .line 4598
    invoke-static {v14}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    move-object v15, v0

    goto :goto_2

    .line 4597
    :cond_9
    move-object v15, v0

    .line 4601
    .end local v0    # "participant":Lcom/sec/ims/util/ImsUri;
    .local v15, "participant":Lcom/sec/ims/util/ImsUri;
    :goto_2
    const/16 v16, 0x0

    .line 4602
    .local v16, "timestamp":Ljava/util/Date;
    invoke-virtual/range {v21 .. v21}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/SubjectExt;->timestamp()Ljava/lang/String;

    move-result-object v10

    .line 4603
    .local v10, "timestampString":Ljava/lang/String;
    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 4605
    :try_start_0
    invoke-static {v10}, Lcom/sec/internal/ims/util/Iso8601;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    move-object/from16 v16, v0

    .line 4609
    goto :goto_3

    .line 4606
    :catch_0
    move-exception v0

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    .line 4607
    .local v0, "e":Ljava/text/ParseException;
    iget-object v11, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    move-object/from16 v19, v0

    .end local v0    # "e":Ljava/text/ParseException;
    .local v19, "e":Ljava/text/ParseException;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "parsing subject timestamp failed : "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4608
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    move-object/from16 v16, v0

    goto :goto_3

    .line 4603
    .end local v19    # "e":Ljava/text/ParseException;
    :cond_a
    move-object/from16 v0, v16

    .line 4611
    .end local v16    # "timestamp":Ljava/util/Date;
    .local v0, "timestamp":Ljava/util/Date;
    :goto_3
    new-instance v2, Lcom/sec/internal/ims/im/ImSubjectData;

    invoke-direct {v2, v13, v15, v0}, Lcom/sec/internal/ims/im/ImSubjectData;-><init>(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Ljava/util/Date;)V

    .end local v12    # "subjectData":Lcom/sec/internal/ims/im/ImSubjectData;
    .local v2, "subjectData":Lcom/sec/internal/ims/im/ImSubjectData;
    goto :goto_4

    .line 4615
    .end local v0    # "timestamp":Ljava/util/Date;
    .end local v2    # "subjectData":Lcom/sec/internal/ims/im/ImSubjectData;
    .end local v10    # "timestampString":Ljava/lang/String;
    .end local v13    # "subject":Ljava/lang/String;
    .end local v14    # "participantString":Ljava/lang/String;
    .end local v15    # "participant":Lcom/sec/ims/util/ImsUri;
    .restart local v12    # "subjectData":Lcom/sec/internal/ims/im/ImSubjectData;
    :cond_b
    move-object v2, v12

    .end local v12    # "subjectData":Lcom/sec/internal/ims/im/ImSubjectData;
    .restart local v2    # "subjectData":Lcom/sec/internal/ims/im/ImSubjectData;
    :goto_4
    const/4 v10, 0x0

    .line 4616
    .local v10, "iconData":Lcom/sec/internal/ims/im/ImIconData;
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated;->iconData()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/Icon;

    move-result-object v11

    .line 4617
    .local v11, "icon":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/Icon;
    if-eqz v11, :cond_11

    .line 4618
    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/Icon;->iconLocation()Ljava/lang/String;

    move-result-object v12

    .line 4619
    .local v12, "iconlocation":Ljava/lang/String;
    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_10

    .line 4620
    const/4 v0, 0x0

    .line 4621
    .local v0, "iconType":Lcom/sec/internal/ims/im/ImIconData$IconType;
    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/Icon;->icontype()I

    move-result v13

    .line 4622
    .local v13, "iconTypeInteger":I
    const/4 v14, 0x0

    .line 4624
    .local v14, "iconUri":Ljava/lang/String;
    sget-object v15, Lcom/sec/internal/ims/im/ImIconData$IconType;->ICON_TYPE_FILE:Lcom/sec/internal/ims/im/ImIconData$IconType;

    invoke-virtual {v15}, Lcom/sec/internal/ims/im/ImIconData$IconType;->ordinal()I

    move-result v15

    if-ne v13, v15, :cond_c

    .line 4625
    sget-object v0, Lcom/sec/internal/ims/im/ImIconData$IconType;->ICON_TYPE_FILE:Lcom/sec/internal/ims/im/ImIconData$IconType;

    move-object v15, v14

    move-object v14, v0

    goto :goto_5

    .line 4626
    :cond_c
    sget-object v15, Lcom/sec/internal/ims/im/ImIconData$IconType;->ICON_TYPE_URI:Lcom/sec/internal/ims/im/ImIconData$IconType;

    invoke-virtual {v15}, Lcom/sec/internal/ims/im/ImIconData$IconType;->ordinal()I

    move-result v15

    if-ne v13, v15, :cond_d

    .line 4627
    sget-object v0, Lcom/sec/internal/ims/im/ImIconData$IconType;->ICON_TYPE_URI:Lcom/sec/internal/ims/im/ImIconData$IconType;

    .line 4628
    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/Icon;->iconLocation()Ljava/lang/String;

    move-result-object v14

    move-object v15, v14

    move-object v14, v0

    goto :goto_5

    .line 4630
    :cond_d
    sget-object v0, Lcom/sec/internal/ims/im/ImIconData$IconType;->ICON_TYPE_NONE:Lcom/sec/internal/ims/im/ImIconData$IconType;

    move-object v15, v14

    move-object v14, v0

    .line 4633
    .end local v0    # "iconType":Lcom/sec/internal/ims/im/ImIconData$IconType;
    .local v14, "iconType":Lcom/sec/internal/ims/im/ImIconData$IconType;
    .local v15, "iconUri":Ljava/lang/String;
    :goto_5
    const/4 v0, 0x0

    .line 4634
    .local v0, "participant":Lcom/sec/ims/util/ImsUri;
    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/Icon;->participant()Ljava/lang/String;

    move-result-object v16

    .line 4635
    .local v16, "participantString":Ljava/lang/String;
    invoke-static/range {v16 .. v16}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v19

    if-nez v19, :cond_e

    .line 4636
    invoke-static/range {v16 .. v16}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    move-object/from16 v19, v0

    goto :goto_6

    .line 4635
    :cond_e
    move-object/from16 v19, v0

    .line 4639
    .end local v0    # "participant":Lcom/sec/ims/util/ImsUri;
    .local v19, "participant":Lcom/sec/ims/util/ImsUri;
    :goto_6
    const/16 v20, 0x0

    .line 4640
    .local v20, "timestamp":Ljava/util/Date;
    move-object/from16 v28, v8

    .end local v8    # "state":Ljava/lang/String;
    .local v28, "state":Ljava/lang/String;
    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/Icon;->timestamp()Ljava/lang/String;

    move-result-object v8

    .line 4641
    .local v8, "timestampString":Ljava/lang/String;
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_f

    .line 4643
    :try_start_1
    invoke-static {v8}, Lcom/sec/internal/ims/util/Iso8601;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0
    :try_end_1
    .catch Ljava/text/ParseException; {:try_start_1 .. :try_end_1} :catch_1

    .line 4647
    .end local v20    # "timestamp":Ljava/util/Date;
    .local v0, "timestamp":Ljava/util/Date;
    move-object/from16 v29, v10

    move-object/from16 v30, v11

    goto :goto_7

    .line 4644
    .end local v0    # "timestamp":Ljava/util/Date;
    .restart local v20    # "timestamp":Ljava/util/Date;
    :catch_1
    move-exception v0

    move-object/from16 v22, v0

    move-object/from16 v0, v22

    .line 4645
    .local v0, "e":Ljava/text/ParseException;
    nop

    .end local v0    # "e":Ljava/text/ParseException;
    .local v22, "e":Ljava/text/ParseException;
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    move-object/from16 v29, v10

    .end local v10    # "iconData":Lcom/sec/internal/ims/im/ImIconData;
    .local v29, "iconData":Lcom/sec/internal/ims/im/ImIconData;
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v30, v11

    .end local v11    # "icon":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/Icon;
    .local v30, "icon":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/Icon;
    const-string/jumbo v11, "parsing icon timestamp failed : "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v0, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4646
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    .end local v20    # "timestamp":Ljava/util/Date;
    .local v0, "timestamp":Ljava/util/Date;
    goto :goto_7

    .line 4641
    .end local v0    # "timestamp":Ljava/util/Date;
    .end local v22    # "e":Ljava/text/ParseException;
    .end local v29    # "iconData":Lcom/sec/internal/ims/im/ImIconData;
    .end local v30    # "icon":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/Icon;
    .restart local v10    # "iconData":Lcom/sec/internal/ims/im/ImIconData;
    .restart local v11    # "icon":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/Icon;
    .restart local v20    # "timestamp":Ljava/util/Date;
    :cond_f
    move-object/from16 v29, v10

    move-object/from16 v30, v11

    .end local v10    # "iconData":Lcom/sec/internal/ims/im/ImIconData;
    .end local v11    # "icon":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/Icon;
    .restart local v29    # "iconData":Lcom/sec/internal/ims/im/ImIconData;
    .restart local v30    # "icon":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/Icon;
    move-object/from16 v0, v20

    .line 4650
    .end local v20    # "timestamp":Ljava/util/Date;
    .restart local v0    # "timestamp":Ljava/util/Date;
    :goto_7
    new-instance v10, Lcom/sec/internal/ims/im/ImIconData;

    move-object/from16 v22, v10

    move-object/from16 v23, v14

    move-object/from16 v24, v19

    move-object/from16 v25, v0

    move-object/from16 v26, v12

    move-object/from16 v27, v15

    invoke-direct/range {v22 .. v27}, Lcom/sec/internal/ims/im/ImIconData;-><init>(Lcom/sec/internal/ims/im/ImIconData$IconType;Lcom/sec/ims/util/ImsUri;Ljava/util/Date;Ljava/lang/String;Ljava/lang/String;)V

    .end local v29    # "iconData":Lcom/sec/internal/ims/im/ImIconData;
    .restart local v10    # "iconData":Lcom/sec/internal/ims/im/ImIconData;
    goto :goto_9

    .line 4619
    .end local v0    # "timestamp":Ljava/util/Date;
    .end local v13    # "iconTypeInteger":I
    .end local v14    # "iconType":Lcom/sec/internal/ims/im/ImIconData$IconType;
    .end local v15    # "iconUri":Ljava/lang/String;
    .end local v16    # "participantString":Ljava/lang/String;
    .end local v19    # "participant":Lcom/sec/ims/util/ImsUri;
    .end local v28    # "state":Ljava/lang/String;
    .end local v30    # "icon":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/Icon;
    .local v8, "state":Ljava/lang/String;
    .restart local v11    # "icon":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/Icon;
    :cond_10
    move-object/from16 v28, v8

    move-object/from16 v29, v10

    move-object/from16 v30, v11

    .end local v8    # "state":Ljava/lang/String;
    .end local v10    # "iconData":Lcom/sec/internal/ims/im/ImIconData;
    .end local v11    # "icon":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/Icon;
    .restart local v28    # "state":Ljava/lang/String;
    .restart local v29    # "iconData":Lcom/sec/internal/ims/im/ImIconData;
    .restart local v30    # "icon":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/Icon;
    goto :goto_8

    .line 4617
    .end local v12    # "iconlocation":Ljava/lang/String;
    .end local v28    # "state":Ljava/lang/String;
    .end local v29    # "iconData":Lcom/sec/internal/ims/im/ImIconData;
    .end local v30    # "icon":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/Icon;
    .restart local v8    # "state":Ljava/lang/String;
    .restart local v10    # "iconData":Lcom/sec/internal/ims/im/ImIconData;
    .restart local v11    # "icon":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/Icon;
    :cond_11
    move-object/from16 v28, v8

    move-object/from16 v29, v10

    move-object/from16 v30, v11

    .line 4654
    .end local v8    # "state":Ljava/lang/String;
    .end local v10    # "iconData":Lcom/sec/internal/ims/im/ImIconData;
    .end local v11    # "icon":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/Icon;
    .restart local v28    # "state":Ljava/lang/String;
    .restart local v29    # "iconData":Lcom/sec/internal/ims/im/ImIconData;
    .restart local v30    # "icon":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/Icon;
    :goto_8
    move-object/from16 v10, v29

    .end local v29    # "iconData":Lcom/sec/internal/ims/im/ImIconData;
    .restart local v10    # "iconData":Lcom/sec/internal/ims/im/ImIconData;
    :goto_9
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v8, v0

    .line 4657
    .local v8, "participantsInfo":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;>;"
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated;->usersLength()I

    move-result v11

    .line 4658
    .local v11, "confUsersCount":I
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "handleOptionsReceived: tagLength "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v0, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4660
    const/4 v0, 0x0

    move v12, v0

    .local v12, "index":I
    :goto_a
    if-ge v12, v11, :cond_1c

    .line 4661
    invoke-virtual {v3, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated;->users(I)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUser;

    move-result-object v13

    .line 4662
    .local v13, "user":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUser;
    if-eqz v13, :cond_1b

    .line 4663
    new-instance v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;

    invoke-direct {v0}, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;-><init>()V

    move-object v14, v0

    .line 4664
    .local v14, "info":Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;
    invoke-virtual {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUser;->entity()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    iput-object v0, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mUri:Lcom/sec/ims/util/ImsUri;

    .line 4665
    invoke-virtual {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUser;->state()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->translateImConferenceUserElemState(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceUserElemState;

    move-result-object v0

    iput-object v0, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mUserElemState:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceUserElemState;

    .line 4666
    nop

    .line 4667
    invoke-virtual {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUser;->endpoint()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserEndpoint;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserEndpoint;->status()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->translateToImConferenceParticipantStatus(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    move-result-object v0

    iput-object v0, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mParticipantStatus:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    .line 4668
    invoke-virtual {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUser;->yourOwn()Z

    move-result v0

    iput-boolean v0, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mIsOwn:Z

    .line 4669
    invoke-virtual {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUser;->endpoint()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserEndpoint;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserEndpoint;->disconnectMethod()Ljava/lang/String;

    move-result-object v16

    .line 4670
    .local v16, "disconnectMethod":Ljava/lang/String;
    invoke-static/range {v16 .. v16}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_12

    .line 4671
    nop

    .line 4672
    invoke-static/range {v16 .. v16}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->translateToImConferenceDisconnectionReason(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;

    move-result-object v0

    iput-object v0, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mDisconnectionReason:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;

    .line 4674
    :cond_12
    invoke-virtual {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUser;->endpoint()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserEndpoint;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserEndpoint;->joininginfo()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserJoiningInfo;

    move-result-object v19

    .line 4675
    .local v19, "joiningInfo":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserJoiningInfo;
    if-eqz v19, :cond_14

    .line 4676
    invoke-virtual/range {v19 .. v19}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserJoiningInfo;->when()Ljava/lang/String;

    move-result-object v15

    .line 4677
    .local v15, "when":Ljava/lang/String;
    invoke-static {v15}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_13

    .line 4679
    :try_start_2
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;
    :try_end_2
    .catch Ljava/text/ParseException; {:try_start_2 .. :try_end_2} :catch_4

    move/from16 v22, v11

    .end local v11    # "confUsersCount":I
    .local v22, "confUsersCount":I
    :try_start_3
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_3
    .catch Ljava/text/ParseException; {:try_start_3 .. :try_end_3} :catch_3

    move/from16 v23, v4

    .end local v4    # "sessionHandle":I
    .local v23, "sessionHandle":I
    :try_start_4
    const-string/jumbo v4, "parsing joiningInfo timestamp failed : "

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4680
    invoke-static {v15}, Lcom/sec/internal/ims/util/Iso8601;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0

    iput-object v0, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mJoiningTime:Ljava/util/Date;
    :try_end_4
    .catch Ljava/text/ParseException; {:try_start_4 .. :try_end_4} :catch_2

    .line 4684
    goto :goto_c

    .line 4681
    :catch_2
    move-exception v0

    goto :goto_b

    .end local v23    # "sessionHandle":I
    .restart local v4    # "sessionHandle":I
    :catch_3
    move-exception v0

    move/from16 v23, v4

    .end local v4    # "sessionHandle":I
    .restart local v23    # "sessionHandle":I
    goto :goto_b

    .end local v22    # "confUsersCount":I
    .end local v23    # "sessionHandle":I
    .restart local v4    # "sessionHandle":I
    .restart local v11    # "confUsersCount":I
    :catch_4
    move-exception v0

    move/from16 v23, v4

    move/from16 v22, v11

    .line 4682
    .end local v4    # "sessionHandle":I
    .end local v11    # "confUsersCount":I
    .local v0, "e":Ljava/text/ParseException;
    .restart local v22    # "confUsersCount":I
    .restart local v23    # "sessionHandle":I
    :goto_b
    invoke-virtual {v0}, Ljava/text/ParseException;->printStackTrace()V

    .line 4683
    new-instance v4, Ljava/util/Date;

    invoke-direct {v4}, Ljava/util/Date;-><init>()V

    iput-object v4, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mJoiningTime:Ljava/util/Date;

    goto :goto_c

    .line 4677
    .end local v0    # "e":Ljava/text/ParseException;
    .end local v22    # "confUsersCount":I
    .end local v23    # "sessionHandle":I
    .restart local v4    # "sessionHandle":I
    .restart local v11    # "confUsersCount":I
    :cond_13
    move/from16 v23, v4

    move/from16 v22, v11

    .end local v4    # "sessionHandle":I
    .end local v11    # "confUsersCount":I
    .restart local v22    # "confUsersCount":I
    .restart local v23    # "sessionHandle":I
    goto :goto_c

    .line 4675
    .end local v15    # "when":Ljava/lang/String;
    .end local v22    # "confUsersCount":I
    .end local v23    # "sessionHandle":I
    .restart local v4    # "sessionHandle":I
    .restart local v11    # "confUsersCount":I
    :cond_14
    move/from16 v23, v4

    move/from16 v22, v11

    .line 4687
    .end local v4    # "sessionHandle":I
    .end local v11    # "confUsersCount":I
    .restart local v22    # "confUsersCount":I
    .restart local v23    # "sessionHandle":I
    :goto_c
    invoke-virtual {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUser;->endpoint()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserEndpoint;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserEndpoint;->disconnectioninfo()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserDisconnectionInfo;

    move-result-object v4

    .line 4688
    .local v4, "disconnectionInfo":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserDisconnectionInfo;
    if-eqz v4, :cond_16

    .line 4689
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserDisconnectionInfo;->when()Ljava/lang/String;

    move-result-object v11

    .line 4690
    .local v11, "when":Ljava/lang/String;
    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_15

    .line 4692
    :try_start_5
    invoke-static {v11}, Lcom/sec/internal/ims/util/Iso8601;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0

    iput-object v0, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mDisconnectionTime:Ljava/util/Date;
    :try_end_5
    .catch Ljava/text/ParseException; {:try_start_5 .. :try_end_5} :catch_5

    .line 4696
    move-object/from16 v25, v10

    goto :goto_d

    .line 4693
    :catch_5
    move-exception v0

    .line 4694
    .restart local v0    # "e":Ljava/text/ParseException;
    iget-object v15, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    move-object/from16 v24, v0

    .end local v0    # "e":Ljava/text/ParseException;
    .local v24, "e":Ljava/text/ParseException;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v25, v10

    .end local v10    # "iconData":Lcom/sec/internal/ims/im/ImIconData;
    .local v25, "iconData":Lcom/sec/internal/ims/im/ImIconData;
    const-string/jumbo v10, "parsing disconnectionInfo timestamp failed : "

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4695
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    iput-object v0, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mDisconnectionTime:Ljava/util/Date;

    goto :goto_d

    .line 4690
    .end local v24    # "e":Ljava/text/ParseException;
    .end local v25    # "iconData":Lcom/sec/internal/ims/im/ImIconData;
    .restart local v10    # "iconData":Lcom/sec/internal/ims/im/ImIconData;
    :cond_15
    move-object/from16 v25, v10

    .line 4698
    .end local v10    # "iconData":Lcom/sec/internal/ims/im/ImIconData;
    .restart local v25    # "iconData":Lcom/sec/internal/ims/im/ImIconData;
    :goto_d
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserDisconnectionInfo;->reason()Ljava/lang/String;

    move-result-object v0

    .line 4699
    .local v0, "reason":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_17

    .line 4700
    invoke-direct {v1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->parseReasonHeader(Ljava/lang/String;)I

    move-result v10

    .line 4701
    .local v10, "cause":I
    const/4 v15, 0x0

    invoke-static {v10, v15}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateSIPError(ILcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;)Lcom/sec/internal/ims/im/ImError;

    move-result-object v15

    iput-object v15, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mDisconnectionCause:Lcom/sec/internal/ims/im/ImError;

    goto :goto_e

    .line 4688
    .end local v0    # "reason":Ljava/lang/String;
    .end local v11    # "when":Ljava/lang/String;
    .end local v25    # "iconData":Lcom/sec/internal/ims/im/ImIconData;
    .local v10, "iconData":Lcom/sec/internal/ims/im/ImIconData;
    :cond_16
    move-object/from16 v25, v10

    .line 4706
    .end local v10    # "iconData":Lcom/sec/internal/ims/im/ImIconData;
    .restart local v25    # "iconData":Lcom/sec/internal/ims/im/ImIconData;
    :cond_17
    :goto_e
    invoke-virtual {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUser;->roles()Ljava/lang/String;

    move-result-object v0

    .line 4707
    .local v0, "roles":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_1a

    .line 4708
    const-string v10, "chairman"

    invoke-virtual {v10, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_19

    .line 4709
    const-string v10, "Administrator"

    invoke-virtual {v10, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_18

    goto :goto_f

    :cond_18
    const/4 v10, 0x0

    goto :goto_10

    :cond_19
    :goto_f
    const/4 v10, 0x1

    :goto_10
    iput-boolean v10, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mIsChairman:Z

    .line 4711
    :cond_1a
    invoke-virtual {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUser;->userAlias()Ljava/lang/String;

    move-result-object v10

    iput-object v10, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mDispName:Ljava/lang/String;

    .line 4712
    invoke-interface {v8, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_11

    .line 4662
    .end local v0    # "roles":Ljava/lang/String;
    .end local v14    # "info":Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;
    .end local v16    # "disconnectMethod":Ljava/lang/String;
    .end local v19    # "joiningInfo":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUserJoiningInfo;
    .end local v22    # "confUsersCount":I
    .end local v23    # "sessionHandle":I
    .end local v25    # "iconData":Lcom/sec/internal/ims/im/ImIconData;
    .local v4, "sessionHandle":I
    .restart local v10    # "iconData":Lcom/sec/internal/ims/im/ImIconData;
    .local v11, "confUsersCount":I
    :cond_1b
    move/from16 v23, v4

    move-object/from16 v25, v10

    move/from16 v22, v11

    .line 4660
    .end local v4    # "sessionHandle":I
    .end local v10    # "iconData":Lcom/sec/internal/ims/im/ImIconData;
    .end local v11    # "confUsersCount":I
    .end local v13    # "user":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImConfUser;
    .restart local v22    # "confUsersCount":I
    .restart local v23    # "sessionHandle":I
    .restart local v25    # "iconData":Lcom/sec/internal/ims/im/ImIconData;
    :goto_11
    add-int/lit8 v12, v12, 0x1

    move/from16 v11, v22

    move/from16 v4, v23

    move-object/from16 v10, v25

    goto/16 :goto_a

    .end local v22    # "confUsersCount":I
    .end local v23    # "sessionHandle":I
    .end local v25    # "iconData":Lcom/sec/internal/ims/im/ImIconData;
    .restart local v4    # "sessionHandle":I
    .restart local v10    # "iconData":Lcom/sec/internal/ims/im/ImIconData;
    .restart local v11    # "confUsersCount":I
    :cond_1c
    move/from16 v23, v4

    move-object/from16 v25, v10

    move/from16 v22, v11

    const/4 v15, 0x0

    .line 4716
    .end local v4    # "sessionHandle":I
    .end local v10    # "iconData":Lcom/sec/internal/ims/im/ImIconData;
    .end local v11    # "confUsersCount":I
    .end local v12    # "index":I
    .restart local v22    # "confUsersCount":I
    .restart local v23    # "sessionHandle":I
    .restart local v25    # "iconData":Lcom/sec/internal/ims/im/ImIconData;
    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 4717
    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPhoneId()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    .line 4718
    const-string v4, "confinfo_update_not_allowed"

    invoke-interface {v0, v4}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 4719
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v4, "imConferenceInfoUpdate: Drop the invalid info"

    invoke-static {v0, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 4720
    return-void

    .line 4723
    :cond_1d
    new-instance v0, Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;

    .line 4724
    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2800(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated;->maxUserCnt()J

    move-result-wide v10

    long-to-int v4, v10

    .line 4725
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated;->sessionId()J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v18

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getImsiByUserAgent(Lcom/sec/internal/ims/imsservice/UserAgent;)Ljava/lang/String;

    move-result-object v19

    move-object v12, v0

    move-object v14, v9

    move-object v10, v15

    move-object v15, v8

    move/from16 v16, v4

    move-object/from16 v17, v2

    move-object/from16 v20, v25

    invoke-direct/range {v12 .. v20}, Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent$ImConferenceInfoType;Ljava/util/List;ILcom/sec/internal/ims/im/ImSubjectData;Ljava/lang/Object;Ljava/lang/String;Lcom/sec/internal/ims/im/ImIconData;)V

    .line 4726
    .local v0, "event":Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;
    iget-object v4, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mConferenceInfoUpdateRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v11, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {v11, v10, v0, v10}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v4, v11}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 4728
    return-void

    .line 4562
    .end local v0    # "event":Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;
    .end local v2    # "subjectData":Lcom/sec/internal/ims/im/ImSubjectData;
    .end local v6    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .end local v7    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .end local v8    # "participantsInfo":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;>;"
    .end local v9    # "infoType":Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent$ImConferenceInfoType;
    .end local v21    # "subjectExt":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/SubjectExt;
    .end local v22    # "confUsersCount":I
    .end local v23    # "sessionHandle":I
    .end local v25    # "iconData":Lcom/sec/internal/ims/im/ImIconData;
    .end local v28    # "state":Ljava/lang/String;
    .end local v30    # "icon":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImConfInfoUpdated_/Icon;
    .restart local v4    # "sessionHandle":I
    :cond_1e
    move/from16 v23, v4

    .line 4563
    .end local v4    # "sessionHandle":I
    .restart local v23    # "sessionHandle":I
    :goto_12
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unknown sessionId - "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v4, v23

    .end local v23    # "sessionHandle":I
    .restart local v4    # "sessionHandle":I
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4564
    return-void
.end method

.method private handleImMessageReceivedNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 9
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 3523
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v0

    const/16 v1, 0x1e

    if-eq v0, v1, :cond_0

    .line 3524
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleImMessageReceivedNotify(): invalid notify"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3525
    return-void

    .line 3528
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImMessageReceived;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImMessageReceived;-><init>()V

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImMessageReceived;

    .line 3529
    .local v0, "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImMessageReceived;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImMessageReceived;->sessionData()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;

    move-result-object v1

    .line 3530
    .local v1, "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImMessageReceived;->messageParam()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;

    move-result-object v2

    .line 3532
    .local v2, "imMessageParam":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;
    if-eqz v1, :cond_4

    if-nez v2, :cond_1

    goto :goto_0

    .line 3537
    :cond_1
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->sessionHandle()J

    move-result-wide v3

    long-to-int v3, v3

    .line 3539
    .local v3, "sessionHandle":I
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "handleImMessageReceivedNotify(): sessionId = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3541
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessions:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 3542
    .local v4, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    if-nez v4, :cond_2

    .line 3543
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "handleImMessageReceivedNotify(): Unknown session handle - "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3545
    return-void

    .line 3548
    :cond_2
    invoke-direct {p0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->parseImMessageParam(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;)Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;

    move-result-object v5

    .line 3549
    .local v5, "event":Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;
    if-eqz v5, :cond_3

    .line 3550
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iput-object v6, v5, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mRawHandle:Ljava/lang/Object;

    .line 3551
    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2800(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mChatId:Ljava/lang/String;

    .line 3552
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "handleImMessageReceivedNotify(): "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 3553
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mIncomingMessageRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v7, Lcom/sec/internal/ims/util/AsyncResult;

    const/4 v8, 0x0

    invoke-direct {v7, v8, v5, v8}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 3555
    :cond_3
    return-void

    .line 3533
    .end local v3    # "sessionHandle":I
    .end local v4    # "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    .end local v5    # "event":Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;
    :cond_4
    :goto_0
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v4, "handleImMessageReceivedNotify(): invalid message notify data"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3534
    return-void
.end method

.method private handleImMessageReportReceivedNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 12
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 4126
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v0

    const/16 v1, 0x22

    if-eq v0, v1, :cond_0

    .line 4127
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleImMessageReportReceivedNotify(): invalid notify"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4128
    return-void

    .line 4131
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImMessageReportReceived;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImMessageReportReceived;-><init>()V

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImMessageReportReceived;

    .line 4132
    .local v0, "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImMessageReportReceived;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImMessageReportReceived;->sessionId()J

    move-result-wide v1

    long-to-int v1, v1

    .line 4133
    .local v1, "sessionId":I
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessions:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 4134
    .local v2, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2800(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/lang/String;

    move-result-object v3

    .line 4135
    .local v3, "chatId":Ljava/lang/String;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImMessageReportReceived;->imdnMessageId()Ljava/lang/String;

    move-result-object v4

    .line 4136
    .local v4, "imdnId":Ljava/lang/String;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImMessageReportReceived;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v5

    const/4 v6, 0x0

    invoke-static {v5, v6}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateImResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v5

    .line 4137
    .local v5, "result":Lcom/sec/internal/ims/im/event/Result;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImMessageReportReceived;->isChat()Z

    move-result v7

    .line 4138
    .local v7, "isChat":Z
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "handleImMessageReportReceivedNotify(): sessionId = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " chatId = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " imdnId = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " result = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v10, " isChat = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 4144
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v8

    sget-object v9, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    if-eq v8, v9, :cond_2

    .line 4145
    if-eqz v7, :cond_1

    .line 4146
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mMessageFailedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v9, Lcom/sec/internal/ims/util/AsyncResult;

    new-instance v10, Lcom/sec/internal/ims/im/event/SendMessageFailedEvent;

    .line 4147
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-direct {v10, v11, v3, v4, v5}, Lcom/sec/internal/ims/im/event/SendMessageFailedEvent;-><init>(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/im/event/Result;)V

    invoke-direct {v9, v6, v10, v6}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 4146
    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    goto :goto_0

    .line 4149
    :cond_1
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mImdnFailedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v9, Lcom/sec/internal/ims/util/AsyncResult;

    new-instance v10, Lcom/sec/internal/ims/im/event/SendImdnFailedEvent;

    .line 4150
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-direct {v10, v11, v3, v4, v5}, Lcom/sec/internal/ims/im/event/SendImdnFailedEvent;-><init>(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/im/event/Result;)V

    invoke-direct {v9, v6, v10, v6}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 4149
    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 4153
    :cond_2
    :goto_0
    return-void
.end method

.method private handleImSessionClosedNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 17
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 3402
    move-object/from16 v0, p0

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v1

    const/16 v2, 0x1b

    if-eq v1, v2, :cond_0

    .line 3403
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleImSessionClosedNotify(): invalid notify"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3404
    return-void

    .line 3406
    :cond_0
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleImSessionClosedNotify"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3408
    new-instance v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;

    invoke-direct {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;-><init>()V

    move-object/from16 v2, p1

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;

    .line 3409
    .local v1, "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;->sessionHandle()J

    move-result-wide v3

    long-to-int v3, v3

    .line 3412
    .local v3, "sessionHandle":I
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v4

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;->reasonHdr()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ReasonHdr;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateImResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v4

    .line 3413
    .local v4, "result":Lcom/sec/internal/ims/im/event/Result;
    invoke-virtual {v4}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v5

    .line 3415
    .local v5, "imError":Lcom/sec/internal/ims/im/ImError;
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;->referredBy()Ljava/lang/String;

    move-result-object v6

    .line 3416
    .local v6, "referredBy":Ljava/lang/String;
    const/4 v7, 0x0

    .line 3417
    .local v7, "referredByUri":Lcom/sec/ims/util/ImsUri;
    if-eqz v6, :cond_1

    .line 3418
    const-string v8, "\\<|\\>"

    const-string v9, ""

    invoke-virtual {v6, v8, v9}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 3419
    iget-object v8, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "handleImSessionClosedNotify() Referred By ="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3420
    invoke-static {v6}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 3419
    invoke-static {v8, v9}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 3421
    invoke-static {v6}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v7

    .line 3425
    :cond_1
    iget-object v8, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessions:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 3426
    .local v8, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    const-string v9, ", error = "

    if-nez v8, :cond_2

    .line 3427
    iget-object v10, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "handleImSessionClosedNotify(): no session found sessionHandle = "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v10, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3430
    return-void

    .line 3432
    :cond_2
    iget-object v10, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "handleImSessionClosedNotify(): sessionHandle = "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, ", chat id = "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3433
    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2800(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v9, ", referredBy = "

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 3432
    invoke-static {v10, v9}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 3439
    sget-object v9, Lcom/sec/internal/ims/im/ImError;->NORMAL_RELEASE:Lcom/sec/internal/ims/im/ImError;

    const/4 v10, 0x0

    if-eq v5, v9, :cond_7

    sget-object v9, Lcom/sec/internal/ims/im/ImError;->NORMAL_RELEASE_GONE:Lcom/sec/internal/ims/im/ImError;

    if-eq v5, v9, :cond_7

    sget-object v9, Lcom/sec/internal/ims/im/ImError;->CONFERENCE_PARTY_BOOTED:Lcom/sec/internal/ims/im/ImError;

    if-eq v5, v9, :cond_7

    sget-object v9, Lcom/sec/internal/ims/im/ImError;->CONFERENCE_CALL_COMPLETED:Lcom/sec/internal/ims/im/ImError;

    if-eq v5, v9, :cond_7

    .line 3443
    iget-object v9, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v11, "handleImSessionClosedNotify(): abnormal close"

    invoke-static {v9, v11}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3445
    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2500(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v9

    if-eqz v9, :cond_3

    .line 3446
    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2500(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v9

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-direct {v0, v9, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 3447
    invoke-static {v8, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2502(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;Landroid/os/Message;)Landroid/os/Message;

    .line 3449
    :cond_3
    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2700(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v9

    if-eqz v9, :cond_4

    .line 3450
    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2700(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v9

    new-instance v11, Lcom/sec/internal/ims/im/event/StartImSessionResult;

    .line 3451
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-direct {v11, v4, v10, v12}, Lcom/sec/internal/ims/im/event/StartImSessionResult;-><init>(Lcom/sec/internal/ims/im/event/Result;Lcom/sec/ims/util/ImsUri;Ljava/lang/Object;)V

    .line 3450
    invoke-direct {v0, v9, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 3452
    invoke-static {v8, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2702(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;Landroid/os/Message;)Landroid/os/Message;

    .line 3455
    :cond_4
    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2300(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v9

    if-eqz v9, :cond_5

    sget-object v9, Lcom/sec/internal/ims/im/ImError;->DEVICE_UNREGISTERED:Lcom/sec/internal/ims/im/ImError;

    if-ne v5, v9, :cond_5

    .line 3456
    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2300(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v9

    new-instance v11, Lcom/sec/internal/ims/im/event/SendMessageResult;

    .line 3457
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-direct {v11, v12, v4}, Lcom/sec/internal/ims/im/event/SendMessageResult;-><init>(Ljava/lang/Object;Lcom/sec/internal/ims/im/event/Result;)V

    .line 3456
    invoke-direct {v0, v9, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 3458
    invoke-static {v8, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2302(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;Landroid/os/Message;)Landroid/os/Message;

    goto :goto_0

    .line 3459
    :cond_5
    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2300(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v9

    if-eqz v9, :cond_6

    .line 3460
    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2300(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v9

    new-instance v11, Lcom/sec/internal/ims/im/event/SendMessageResult;

    .line 3461
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    sget-object v13, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    .line 3462
    invoke-static {v13, v4}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v13

    invoke-direct {v11, v12, v13}, Lcom/sec/internal/ims/im/event/SendMessageResult;-><init>(Ljava/lang/Object;Lcom/sec/internal/ims/im/event/Result;)V

    .line 3460
    invoke-direct {v0, v9, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 3463
    invoke-static {v8, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2302(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;Landroid/os/Message;)Landroid/os/Message;

    .line 3467
    :cond_6
    :goto_0
    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2900(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v9

    if-eqz v9, :cond_7

    .line 3468
    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2900(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v9

    new-instance v11, Lcom/sec/internal/ims/im/event/StartImSessionResult;

    .line 3469
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-direct {v11, v4, v10, v12}, Lcom/sec/internal/ims/im/event/StartImSessionResult;-><init>(Lcom/sec/internal/ims/im/event/Result;Lcom/sec/ims/util/ImsUri;Ljava/lang/Object;)V

    .line 3468
    invoke-direct {v0, v9, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 3470
    invoke-static {v8, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2902(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;Landroid/os/Message;)Landroid/os/Message;

    .line 3474
    :cond_7
    new-instance v9, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;

    .line 3475
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2800(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v9, v11, v12, v4, v7}, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;-><init>(Ljava/lang/Object;Ljava/lang/String;Lcom/sec/internal/ims/im/event/Result;Lcom/sec/ims/util/ImsUri;)V

    .line 3476
    .local v9, "event":Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;
    iget-object v11, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessionClosedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v12, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {v12, v10, v9, v10}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v11, v12}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 3478
    iget-object v10, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessions:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v10, v11}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 3480
    .local v10, "removedSession":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    if-eqz v10, :cond_15

    .line 3481
    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$3400(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/util/Map;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_9

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/os/Message;

    .line 3482
    .local v12, "callback":Landroid/os/Message;
    if-eqz v12, :cond_8

    .line 3483
    new-instance v13, Lcom/sec/internal/ims/im/event/SendMessageResult;

    .line 3484
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    sget-object v15, Lcom/sec/internal/ims/im/ImError;->NETWORK_ERROR:Lcom/sec/internal/ims/im/ImError;

    move-object/from16 v16, v1

    .end local v1    # "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;
    .local v16, "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;
    sget-object v1, Lcom/sec/internal/ims/im/event/Result$Type;->NETWORK_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 3485
    invoke-static {v15, v1}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v1

    invoke-direct {v13, v14, v1}, Lcom/sec/internal/ims/im/event/SendMessageResult;-><init>(Ljava/lang/Object;Lcom/sec/internal/ims/im/event/Result;)V

    .line 3483
    invoke-direct {v0, v12, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    goto :goto_2

    .line 3482
    .end local v16    # "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;
    .restart local v1    # "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;
    :cond_8
    move-object/from16 v16, v1

    .line 3487
    .end local v1    # "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;
    .end local v12    # "callback":Landroid/os/Message;
    .restart local v16    # "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;
    :goto_2
    move-object/from16 v1, v16

    goto :goto_1

    .line 3488
    .end local v16    # "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;
    .restart local v1    # "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;
    :cond_9
    move-object/from16 v16, v1

    .end local v1    # "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;
    .restart local v16    # "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;
    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$3600(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/os/Message;

    .line 3489
    .local v11, "callback":Landroid/os/Message;
    if-eqz v11, :cond_a

    .line 3490
    sget-object v12, Lcom/sec/internal/ims/im/ImError;->NETWORK_ERROR:Lcom/sec/internal/ims/im/ImError;

    invoke-direct {v0, v11, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 3492
    .end local v11    # "callback":Landroid/os/Message;
    :cond_a
    goto :goto_3

    .line 3493
    :cond_b
    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$3700(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/os/Message;

    .line 3494
    .restart local v11    # "callback":Landroid/os/Message;
    if-eqz v11, :cond_c

    .line 3495
    sget-object v12, Lcom/sec/internal/ims/im/ImError;->NETWORK_ERROR:Lcom/sec/internal/ims/im/ImError;

    invoke-direct {v0, v11, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 3497
    .end local v11    # "callback":Landroid/os/Message;
    :cond_c
    goto :goto_4

    .line 3498
    :cond_d
    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$4100(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/os/Message;

    .line 3499
    .restart local v11    # "callback":Landroid/os/Message;
    if-eqz v11, :cond_e

    .line 3500
    sget-object v12, Lcom/sec/internal/ims/im/ImError;->NETWORK_ERROR:Lcom/sec/internal/ims/im/ImError;

    invoke-direct {v0, v11, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 3502
    .end local v11    # "callback":Landroid/os/Message;
    :cond_e
    goto :goto_5

    .line 3503
    :cond_f
    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$3800(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_11

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/os/Message;

    .line 3504
    .restart local v11    # "callback":Landroid/os/Message;
    if-eqz v11, :cond_10

    .line 3505
    sget-object v12, Lcom/sec/internal/ims/im/ImError;->NETWORK_ERROR:Lcom/sec/internal/ims/im/ImError;

    invoke-direct {v0, v11, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 3507
    .end local v11    # "callback":Landroid/os/Message;
    :cond_10
    goto :goto_6

    .line 3508
    :cond_11
    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$3900(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_13

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/os/Message;

    .line 3509
    .restart local v11    # "callback":Landroid/os/Message;
    if-eqz v11, :cond_12

    .line 3510
    sget-object v12, Lcom/sec/internal/ims/im/ImError;->NETWORK_ERROR:Lcom/sec/internal/ims/im/ImError;

    invoke-direct {v0, v11, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 3512
    .end local v11    # "callback":Landroid/os/Message;
    :cond_12
    goto :goto_7

    .line 3513
    :cond_13
    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$4000(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_16

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/os/Message;

    .line 3514
    .restart local v11    # "callback":Landroid/os/Message;
    if-eqz v11, :cond_14

    .line 3515
    sget-object v12, Lcom/sec/internal/ims/im/ImError;->NETWORK_ERROR:Lcom/sec/internal/ims/im/ImError;

    invoke-direct {v0, v11, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 3517
    .end local v11    # "callback":Landroid/os/Message;
    :cond_14
    goto :goto_8

    .line 3480
    .end local v16    # "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;
    .restart local v1    # "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;
    :cond_15
    move-object/from16 v16, v1

    .line 3519
    .end local v1    # "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;
    .restart local v16    # "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionClosed;
    :cond_16
    return-void
.end method

.method private handleImSessionEstablishedNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 11
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 3707
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v0

    const/16 v1, 0x1c

    if-eq v0, v1, :cond_0

    .line 3708
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleImSessionEstablishedNotify(): invalid notify"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3709
    return-void

    .line 3713
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionEstablished;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionEstablished;-><init>()V

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionEstablished;

    .line 3714
    .local v0, "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionEstablished;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionEstablished;->sessionHandle()J

    move-result-wide v1

    long-to-int v1, v1

    .line 3717
    .local v1, "sessionHandle":I
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionEstablished;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateImResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v2

    .line 3718
    .local v2, "result":Lcom/sec/internal/ims/im/event/Result;
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v4

    .line 3721
    .local v4, "imError":Lcom/sec/internal/ims/im/ImError;
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessions:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 3722
    .local v5, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    const-string v6, ", error = "

    if-nez v5, :cond_1

    .line 3723
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "handleImSessionEstablishedNotify(): no session found sessionHandle = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3726
    return-void

    .line 3728
    :cond_1
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "handleImSessionEstablishedNotify(): sessionHandle = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, ", chat id = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3729
    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2800(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 3728
    invoke-static {v7, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 3734
    sget-object v6, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    if-eq v4, v6, :cond_2

    .line 3735
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v6, "handleImSessionEstablishedNotify(): failed"

    invoke-static {v3, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3736
    return-void

    .line 3739
    :cond_2
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 3740
    .local v6, "acceptContent":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_0
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionEstablished;->acceptContentLength()I

    move-result v8

    const-string v9, " "

    if-ge v7, v8, :cond_4

    .line 3741
    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionEstablished;->acceptContent(I)Ljava/lang/String;

    move-result-object v8

    .line 3742
    .local v8, "content":Ljava/lang/String;
    if-eqz v8, :cond_3

    .line 3743
    invoke-virtual {v8, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    invoke-interface {v6, v9}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 3740
    .end local v8    # "content":Ljava/lang/String;
    :cond_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 3746
    .end local v7    # "i":I
    :cond_4
    const/4 v7, 0x0

    .restart local v7    # "i":I
    :goto_1
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionEstablished;->acceptWrappedContentLength()I

    move-result v8

    if-ge v7, v8, :cond_6

    .line 3747
    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionEstablished;->acceptWrappedContent(I)Ljava/lang/String;

    move-result-object v8

    .line 3748
    .restart local v8    # "content":Ljava/lang/String;
    if-eqz v8, :cond_5

    .line 3749
    invoke-virtual {v8, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v10

    invoke-interface {v6, v10}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 3746
    .end local v8    # "content":Ljava/lang/String;
    :cond_5
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 3753
    .end local v7    # "i":I
    :cond_6
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "handleStartImMediaResponse(): acceptContent = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 3755
    const-class v7, Lcom/sec/internal/ims/im/SupportedFeature;

    invoke-static {v7}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v7

    .line 3756
    .local v7, "supportedFeatures":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Lcom/sec/internal/ims/im/SupportedFeature;>;"
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_8

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 3757
    .local v9, "property":Ljava/lang/String;
    invoke-static {v9}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateAcceptContent(Ljava/lang/String;)Lcom/sec/internal/ims/im/SupportedFeature;

    move-result-object v10

    .line 3758
    .local v10, "feature":Lcom/sec/internal/ims/im/SupportedFeature;
    if-eqz v10, :cond_7

    .line 3759
    invoke-virtual {v7, v10}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 3761
    .end local v9    # "property":Ljava/lang/String;
    .end local v10    # "feature":Lcom/sec/internal/ims/im/SupportedFeature;
    :cond_7
    goto :goto_2

    .line 3762
    :cond_8
    invoke-direct {p0, v1, v3, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->imSessionEstablished(ILjava/lang/String;Ljava/util/EnumSet;)V

    .line 3763
    return-void
.end method

.method private handleImSessionProvisionalResponseNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 11
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 1248
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v0

    const/16 v1, 0x1a

    if-eq v0, v1, :cond_0

    .line 1249
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleImSessionProvisionalResponseNotify(): invalid notify"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1250
    return-void

    .line 1254
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionStarted;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionStarted;-><init>()V

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionStarted;

    .line 1255
    .local v0, "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionStarted;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionStarted;->sessionHandle()J

    move-result-wide v1

    long-to-int v1, v1

    .line 1258
    .local v1, "sessionHandle":I
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionStarted;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateImResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v2

    .line 1259
    .local v2, "result":Lcom/sec/internal/ims/im/event/Result;
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v4

    .line 1261
    .local v4, "imError":Lcom/sec/internal/ims/im/ImError;
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "handleImSessionProvisionalResponseNotify(): sessionHandle = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", response = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1266
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessions:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 1267
    .local v5, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    if-nez v5, :cond_1

    .line 1268
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "handleImSessionProvisionalResponseNotify(): Unknown session handle: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1270
    return-void

    .line 1274
    :cond_1
    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2500(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v6

    if-eqz v6, :cond_2

    .line 1275
    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2500(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-direct {p0, v6, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1276
    invoke-static {v5, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2502(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;Landroid/os/Message;)Landroid/os/Message;

    .line 1280
    :cond_2
    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2600(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v6

    const/4 v8, 0x1

    if-eqz v6, :cond_3

    .line 1281
    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2600(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v6

    invoke-static {v6}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v6

    .line 1282
    .local v6, "message":Landroid/os/Message;
    new-instance v9, Lcom/sec/internal/ims/im/event/StartImSessionResult;

    .line 1283
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-direct {v9, v2, v3, v10, v8}, Lcom/sec/internal/ims/im/event/StartImSessionResult;-><init>(Lcom/sec/internal/ims/im/event/Result;Lcom/sec/ims/util/ImsUri;Ljava/lang/Object;Z)V

    .line 1282
    invoke-direct {p0, v6, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1286
    .end local v6    # "message":Landroid/os/Message;
    :cond_3
    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2300(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v3

    if-eqz v3, :cond_4

    .line 1287
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "handleImSessionProvisionalResponseNotify(): handle provisional response as SUCCESS for the message in INVITE. sessionHandle = "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1291
    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2300(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v3

    invoke-static {v3}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v3

    .line 1292
    .local v3, "message":Landroid/os/Message;
    new-instance v6, Lcom/sec/internal/ims/im/event/SendMessageResult;

    .line 1293
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    sget-object v9, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    .line 1294
    invoke-static {v9, v2}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v9

    invoke-direct {v6, v7, v9, v8}, Lcom/sec/internal/ims/im/event/SendMessageResult;-><init>(Ljava/lang/Object;Lcom/sec/internal/ims/im/event/Result;Z)V

    .line 1292
    invoke-direct {p0, v3, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1296
    .end local v3    # "message":Landroid/os/Message;
    :cond_4
    return-void
.end method

.method private handleImSessionStartedNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 23
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 1182
    move-object/from16 v0, p0

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v1

    const/16 v2, 0x1a

    if-eq v1, v2, :cond_0

    .line 1183
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleImSessionStartedNotify(): invalid notify"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1184
    return-void

    .line 1188
    :cond_0
    new-instance v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionStarted;

    invoke-direct {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionStarted;-><init>()V

    move-object/from16 v2, p1

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionStarted;

    .line 1189
    .local v1, "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionStarted;
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionStarted;->sessionHandle()J

    move-result-wide v3

    long-to-int v3, v3

    .line 1190
    .local v3, "sessionHandle":I
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionStarted;->sessionUri()Ljava/lang/String;

    move-result-object v4

    .line 1191
    .local v4, "sessionUri":Ljava/lang/String;
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionStarted;->displayName()Ljava/lang/String;

    move-result-object v5

    .line 1194
    .local v5, "displayName":Ljava/lang/String;
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionStarted;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v6

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionStarted;->warningHdr()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateImResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v6

    .line 1195
    .local v6, "result":Lcom/sec/internal/ims/im/event/Result;
    invoke-virtual {v6}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v7

    .line 1197
    .local v7, "imError":Lcom/sec/internal/ims/im/ImError;
    iget-object v8, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "handleImSessionStartedNotify(): sessionHandle = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, ", error = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v10, ", sessionUri = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ", displayName = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1203
    iget-object v8, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessions:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    move-object v15, v8

    check-cast v15, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 1204
    .local v15, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    if-nez v15, :cond_1

    .line 1205
    iget-object v8, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "handleImSessionStartedNotify(): Unknown session handle: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1207
    return-void

    .line 1211
    :cond_1
    invoke-static {v15}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2500(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v8

    const/4 v14, 0x0

    if-eqz v8, :cond_2

    .line 1212
    invoke-static {v15}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2500(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v8

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-direct {v0, v8, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1213
    invoke-static {v15, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2502(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;Landroid/os/Message;)Landroid/os/Message;

    .line 1217
    :cond_2
    invoke-static {v15}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2700(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v8

    if-eqz v8, :cond_6

    .line 1218
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionStarted;->retryHdr()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/RetryHdr;

    move-result-object v17

    .line 1219
    .local v17, "retryHdr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/RetryHdr;
    invoke-static {v15}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2700(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v13

    new-instance v12, Lcom/sec/internal/ims/im/event/StartImSessionResult;

    .line 1220
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_3

    move-object v10, v14

    goto :goto_0

    :cond_3
    invoke-static {v4}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v8

    move-object v10, v8

    .line 1221
    :goto_0
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    if-eqz v17, :cond_4

    invoke-virtual/range {v17 .. v17}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/RetryHdr;->retryTimer()I

    move-result v8

    goto :goto_1

    :cond_4
    const/4 v8, 0x0

    :goto_1
    move/from16 v16, v8

    .line 1222
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionStarted;->isMsgRevokeSupported()Z

    move-result v18

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionStarted;->isMsgFallbackSupported()Z

    move-result v19

    .line 1223
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionStarted;->isChatbotRole()Z

    move-result v20

    .line 1224
    if-nez v5, :cond_5

    const-string v8, ""

    move-object/from16 v21, v8

    goto :goto_2

    :cond_5
    move-object/from16 v21, v5

    :goto_2
    move-object v8, v12

    move-object v9, v6

    move-object/from16 v22, v1

    move-object v1, v12

    .end local v1    # "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionStarted;
    .local v22, "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionStarted;
    move/from16 v12, v16

    move-object v2, v13

    move/from16 v13, v18

    move-object/from16 v18, v4

    move-object v4, v14

    .end local v4    # "sessionUri":Ljava/lang/String;
    .local v18, "sessionUri":Ljava/lang/String;
    move/from16 v14, v19

    move-object v4, v15

    .end local v15    # "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    .local v4, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    move/from16 v15, v20

    move-object/from16 v16, v21

    invoke-direct/range {v8 .. v16}, Lcom/sec/internal/ims/im/event/StartImSessionResult;-><init>(Lcom/sec/internal/ims/im/event/Result;Lcom/sec/ims/util/ImsUri;Ljava/lang/Object;IZZZLjava/lang/String;)V

    .line 1219
    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1225
    const/4 v1, 0x0

    invoke-static {v4, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2702(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;Landroid/os/Message;)Landroid/os/Message;

    goto :goto_3

    .line 1217
    .end local v17    # "retryHdr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/RetryHdr;
    .end local v18    # "sessionUri":Ljava/lang/String;
    .end local v22    # "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionStarted;
    .restart local v1    # "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionStarted;
    .local v4, "sessionUri":Ljava/lang/String;
    .restart local v15    # "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    :cond_6
    move-object/from16 v22, v1

    move-object/from16 v18, v4

    move-object v4, v15

    .line 1228
    .end local v1    # "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionStarted;
    .end local v15    # "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    .local v4, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    .restart local v18    # "sessionUri":Ljava/lang/String;
    .restart local v22    # "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SessionStarted;
    :goto_3
    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2300(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v1

    if-eqz v1, :cond_8

    .line 1229
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->BUSY_HERE:Lcom/sec/internal/ims/im/ImError;

    if-ne v7, v1, :cond_7

    .line 1230
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handle 486 response as SUCCESS for the message in INVITE."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1231
    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2300(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v1

    new-instance v2, Lcom/sec/internal/ims/im/event/SendMessageResult;

    .line 1232
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    sget-object v9, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    .line 1233
    invoke-static {v9, v6}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v9

    invoke-direct {v2, v8, v9}, Lcom/sec/internal/ims/im/event/SendMessageResult;-><init>(Ljava/lang/Object;Lcom/sec/internal/ims/im/event/Result;)V

    .line 1231
    invoke-direct {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    goto :goto_4

    .line 1235
    :cond_7
    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2300(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v1

    new-instance v2, Lcom/sec/internal/ims/im/event/SendMessageResult;

    .line 1236
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-direct {v2, v8, v6}, Lcom/sec/internal/ims/im/event/SendMessageResult;-><init>(Ljava/lang/Object;Lcom/sec/internal/ims/im/event/Result;)V

    .line 1235
    invoke-direct {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1238
    :goto_4
    const/4 v1, 0x0

    invoke-static {v4, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2302(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;Landroid/os/Message;)Landroid/os/Message;

    .line 1241
    :cond_8
    sget-object v1, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    if-eq v7, v1, :cond_9

    .line 1242
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessions:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1244
    :cond_9
    return-void
.end method

.method private handleIncomingSessionNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 17
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 3254
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleIncomingSessionNotify()"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3255
    const/4 v1, 0x0

    .line 3257
    .local v1, "isTokenUsed":Z
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v2

    const/16 v3, 0x1d

    if-eq v2, v3, :cond_0

    .line 3258
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v3, "handleIncomingSessionNotify(): invalid notify"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3259
    return-void

    .line 3263
    :cond_0
    new-instance v2, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImSessionInvited;

    invoke-direct {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImSessionInvited;-><init>()V

    move-object/from16 v3, p1

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImSessionInvited;

    .line 3267
    .local v2, "invite":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImSessionInvited;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 3269
    .local v4, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImSessionInvited;->userHandle()J

    move-result-wide v5

    long-to-int v5, v5

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v5

    .line 3270
    .local v5, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v5, :cond_1

    .line 3271
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "handleIncomingSessionNotify(): UserAgent not found. UserHandle = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3272
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImSessionInvited;->userHandle()J

    move-result-wide v8

    long-to-int v8, v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 3271
    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3273
    return-void

    .line 3276
    :cond_1
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImSessionInvited;->session()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImSessionParam;

    move-result-object v6

    .line 3277
    .local v6, "imSessionParam":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImSessionParam;
    const-string v7, "handleIncomingSessionNotify(): invalid notify data"

    if-nez v6, :cond_2

    .line 3278
    iget-object v8, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    invoke-static {v8, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3279
    return-void

    .line 3281
    :cond_2
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImSessionParam;->baseSessionData()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;

    move-result-object v8

    .line 3282
    .local v8, "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImSessionInvited;->messageParam()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;

    move-result-object v9

    .line 3283
    .local v9, "imMessageParam":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;
    if-nez v8, :cond_3

    .line 3284
    iget-object v10, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    invoke-static {v10, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3285
    return-void

    .line 3289
    :cond_3
    new-instance v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;

    invoke-direct {v7}, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;-><init>()V

    .line 3290
    .local v7, "event":Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->sessionHandle()J

    move-result-wide v10

    long-to-int v10, v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    .line 3291
    .local v10, "sessionHandle":Ljava/lang/Integer;
    iput-object v10, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mRawHandle:Ljava/lang/Object;

    .line 3292
    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getImsiByUserAgent(Lcom/sec/internal/ims/imsservice/UserAgent;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mOwnImsi:Ljava/lang/String;

    .line 3293
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImSessionInvited;->isDeferred()Z

    move-result v11

    iput-boolean v11, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mIsDeferred:Z

    .line 3294
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImSessionInvited;->isForStoredNoti()Z

    move-result v11

    iput-boolean v11, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mIsForStoredNoti:Z

    .line 3295
    iget-object v11, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessions:Ljava/util/Map;

    new-instance v12, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 3296
    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v13

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImSessionInvited;->isDeferred()Z

    move-result v14

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/UserAgent;->getHandle()I

    move-result v15

    move/from16 v16, v1

    .end local v1    # "isTokenUsed":Z
    .local v16, "isTokenUsed":Z
    const/4 v1, 0x0

    invoke-direct {v12, v13, v14, v15, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;-><init>(IZILcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$1;)V

    .line 3295
    invoke-interface {v11, v10, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3297
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImSessionParam;->isMsgRevokeSupported()Z

    move-result v11

    iput-boolean v11, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mIsMsgRevokeSupported:Z

    .line 3298
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImSessionParam;->isMsgFallbackSupported()Z

    move-result v11

    iput-boolean v11, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mIsMsgFallbackSupported:Z

    .line 3299
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImSessionParam;->isSendOnly()Z

    move-result v11

    iput-boolean v11, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mIsSendOnly:Z

    .line 3300
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->isChatbotParticipant()Z

    move-result v11

    iput-boolean v11, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mIsChatbotRole:Z

    .line 3305
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImSessionParam;->sender()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v11

    iput-object v11, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mInitiator:Lcom/sec/ims/util/ImsUri;

    .line 3307
    iget-boolean v11, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mIsChatbotRole:Z

    if-eqz v11, :cond_4

    iget-object v11, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mInitiator:Lcom/sec/ims/util/ImsUri;

    if-eqz v11, :cond_4

    iget-object v11, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mInitiator:Lcom/sec/ims/util/ImsUri;

    const-string/jumbo v12, "tk"

    invoke-virtual {v11, v12}, Lcom/sec/ims/util/ImsUri;->getParam(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_4

    iget-object v11, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mInitiator:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v11, v12}, Lcom/sec/ims/util/ImsUri;->getParam(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v12, "on"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_4

    .line 3308
    const/4 v11, 0x1

    .end local v16    # "isTokenUsed":Z
    .local v11, "isTokenUsed":Z
    goto :goto_0

    .line 3310
    .end local v11    # "isTokenUsed":Z
    .restart local v16    # "isTokenUsed":Z
    :cond_4
    move/from16 v11, v16

    .end local v16    # "isTokenUsed":Z
    .restart local v11    # "isTokenUsed":Z
    :goto_0
    iput-boolean v11, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mIsTokenUsed:Z

    .line 3312
    iget-boolean v12, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mIsDeferred:Z

    if-eqz v12, :cond_5

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->isConference()Z

    move-result v12

    if-nez v12, :cond_5

    .line 3313
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    iput-object v12, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mRecipients:Ljava/util/List;

    .line 3314
    iget-object v12, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mRecipients:Ljava/util/List;

    iget-object v13, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mInitiator:Lcom/sec/ims/util/ImsUri;

    invoke-interface {v12, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 3316
    :cond_5
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    iput-object v12, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mRecipients:Ljava/util/List;

    .line 3317
    const/4 v12, 0x0

    .local v12, "i":I
    :goto_1
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->receiversLength()I

    move-result v13

    if-ge v12, v13, :cond_6

    .line 3318
    iget-object v13, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mRecipients:Ljava/util/List;

    invoke-virtual {v8, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->receivers(I)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v14

    invoke-interface {v13, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3317
    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    .line 3322
    .end local v12    # "i":I
    :cond_6
    :goto_2
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->isConference()Z

    move-result v12

    if-eqz v12, :cond_7

    .line 3323
    sget-object v12, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;->CONFERENCE:Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;

    iput-object v12, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mSessionType:Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;

    .line 3324
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImSessionParam;->isClosedGroupchat()Z

    move-result v12

    iput-boolean v12, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mIsClosedGroupChat:Z

    .line 3325
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->sessionUri()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v12

    iput-object v12, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mSessionUri:Lcom/sec/ims/util/ImsUri;

    .line 3326
    iget-object v12, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "handleIncomingSessionNotify(): session uri = "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v14, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mSessionUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 3328
    :cond_7
    sget-object v12, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;->SINGLE:Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;

    iput-object v12, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mSessionType:Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;

    .line 3329
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->userAlias()Ljava/lang/String;

    move-result-object v12

    iput-object v12, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mInitiatorAlias:Ljava/lang/String;

    .line 3330
    iput-object v1, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mSessionUri:Lcom/sec/ims/util/ImsUri;

    .line 3333
    :goto_3
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->sdpContentType()Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_8

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->sdpContentType()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_8

    .line 3334
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->sdpContentType()Ljava/lang/String;

    move-result-object v12

    iput-object v12, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mSdpContentType:Ljava/lang/String;

    .line 3337
    :cond_8
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->serviceId()Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_9

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->serviceId()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_9

    .line 3338
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->serviceId()Ljava/lang/String;

    move-result-object v12

    iput-object v12, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mServiceId:Ljava/lang/String;

    .line 3341
    :cond_9
    if-eqz v9, :cond_a

    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v12

    if-eqz v12, :cond_a

    .line 3342
    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v12

    invoke-virtual {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->deviceId()Ljava/lang/String;

    move-result-object v12

    iput-object v12, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mDeviceId:Ljava/lang/String;

    .line 3346
    :cond_a
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImSessionParam;->subject()Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_b

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImSessionParam;->subject()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_b

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImSessionParam;->subject()Ljava/lang/String;

    move-result-object v12

    goto :goto_4

    :cond_b
    move-object v12, v1

    :goto_4
    iput-object v12, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mWelcomeNote:Ljava/lang/String;

    .line 3348
    sget-object v12, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImServiceType;->NORMAL:Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImServiceType;

    iput-object v12, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mServiceType:Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImServiceType;

    .line 3351
    const/4 v12, 0x0

    iput-boolean v12, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mIsParticipantNtfy:Z

    .line 3353
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->conversationId()Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_c

    .line 3354
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->conversationId()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_c

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->conversationId()Ljava/lang/String;

    move-result-object v12

    goto :goto_5

    :cond_c
    move-object v12, v1

    :goto_5
    iput-object v12, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mConversationId:Ljava/lang/String;

    .line 3355
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->contributionId()Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_d

    .line 3356
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->contributionId()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_d

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->contributionId()Ljava/lang/String;

    move-result-object v12

    goto :goto_6

    :cond_d
    move-object v12, v1

    :goto_6
    iput-object v12, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mContributionId:Ljava/lang/String;

    .line 3357
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->sessionReplaces()Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_e

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->sessionReplaces()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_e

    .line 3358
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->sessionReplaces()Ljava/lang/String;

    move-result-object v12

    iput-object v12, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mPrevContributionId:Ljava/lang/String;

    goto :goto_7

    .line 3360
    :cond_e
    iput-object v1, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mPrevContributionId:Ljava/lang/String;

    .line 3363
    :goto_7
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->inReplyToContributionId()Ljava/lang/String;

    move-result-object v12

    iput-object v12, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mInReplyToContributionId:Ljava/lang/String;

    .line 3365
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImSessionInvited;->remoteMsrpAddr()Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_f

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImSessionInvited;->remoteMsrpAddr()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_f

    .line 3366
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImSessionInvited;->remoteMsrpAddr()Ljava/lang/String;

    move-result-object v12

    goto :goto_8

    .line 3367
    :cond_f
    move-object v12, v1

    :goto_8
    iput-object v12, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mRemoteMsrpAddress:Ljava/lang/String;

    .line 3369
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->preferredLineUri()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_10

    .line 3370
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->preferredLineUri()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v12

    iput-object v12, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    .line 3373
    :cond_10
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImSessionInvited;->messageParam()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;

    move-result-object v12

    const-string v13, "handleIncomingSessionNotify(): "

    if-eqz v12, :cond_12

    .line 3374
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImSessionInvited;->messageParam()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;

    move-result-object v12

    invoke-direct {v0, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->parseImMessageParam(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;)Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;

    move-result-object v12

    .line 3376
    .local v12, "msgEvent":Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;
    if-eqz v12, :cond_11

    .line 3377
    iput-object v10, v12, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mRawHandle:Ljava/lang/Object;

    .line 3378
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->userAlias()Ljava/lang/String;

    move-result-object v14

    iput-object v14, v12, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mUserAlias:Ljava/lang/String;

    .line 3379
    iget-object v14, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-static {v14, v15}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3382
    :cond_11
    iput-object v12, v7, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mReceivedMessage:Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;

    .line 3385
    .end local v12    # "msgEvent":Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;
    :cond_12
    new-instance v12, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {v12, v1, v7, v1}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 3386
    .local v12, "result":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v14, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mIncomingSessionRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v14}, Lcom/sec/internal/ims/util/RegistrantList;->size()I

    move-result v14

    if-eqz v14, :cond_13

    .line 3387
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mIncomingSessionRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v1, v12}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    goto :goto_9

    .line 3391
    :cond_13
    iget-object v14, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleIncomingSessionNotify(): Empty registrants, reject handle="

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v14, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3393
    new-instance v1, Lcom/sec/internal/ims/im/event/RejectImSessionParams;

    sget-object v14, Lcom/sec/internal/ims/im/ImSessionRejectReason;->FORBIDDEN:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    const/4 v15, 0x0

    invoke-direct {v1, v15, v10, v14, v15}, Lcom/sec/internal/ims/im/event/RejectImSessionParams;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/sec/internal/ims/im/ImSessionRejectReason;Landroid/os/Message;)V

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleRejectImSessionRequest(Lcom/sec/internal/ims/im/event/RejectImSessionParams;)V

    .line 3397
    :goto_9
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v1, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3398
    return-void
.end method

.method private handleMessageRevokeResponseReceivedNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 7
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 4334
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v0

    const/16 v1, 0x2c

    if-eq v0, v1, :cond_0

    .line 4335
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleMessageRevokeResponseReceivedNotify(): invalid notify"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4336
    return-void

    .line 4338
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/MessageRevokeResponseReceived;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/MessageRevokeResponseReceived;-><init>()V

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/MessageRevokeResponseReceived;

    .line 4340
    .local v0, "response":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/MessageRevokeResponseReceived;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/MessageRevokeResponseReceived;->uri()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    .line 4341
    .local v1, "remoteUri":Lcom/sec/ims/util/ImsUri;
    if-nez v1, :cond_1

    .line 4342
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Invalid remote uri, return. uri="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/MessageRevokeResponseReceived;->uri()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4343
    return-void

    .line 4346
    :cond_1
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/MessageRevokeResponseReceived;->preferredLineUri()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    .line 4348
    .local v2, "preferredLineUri":Lcom/sec/ims/util/ImsUri;
    new-instance v3, Lcom/sec/internal/ims/im/event/MessageRevokeResponse;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/MessageRevokeResponseReceived;->imdnMessageId()Ljava/lang/String;

    move-result-object v4

    .line 4349
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/MessageRevokeResponseReceived;->result()Z

    move-result v5

    invoke-direct {v3, v1, v4, v5, v2}, Lcom/sec/internal/ims/im/event/MessageRevokeResponse;-><init>(Lcom/sec/ims/util/ImsUri;Ljava/lang/String;ZLcom/sec/ims/util/ImsUri;)V

    .line 4351
    .local v3, "event":Lcom/sec/internal/ims/im/event/MessageRevokeResponse;
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "handleMessageRevokeResponseReceivedNotify: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 4352
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mMessageRevokeResponseRegistransts:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v5, Lcom/sec/internal/ims/util/AsyncResult;

    const/4 v6, 0x0

    invoke-direct {v5, v6, v3, v6}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 4353
    return-void
.end method

.method private handleNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 2
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 3181
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notifyid()I

    move-result v0

    const/16 v1, 0x4a38

    if-eq v0, v1, :cond_0

    packed-switch v0, :pswitch_data_0

    packed-switch v0, :pswitch_data_1

    packed-switch v0, :pswitch_data_2

    packed-switch v0, :pswitch_data_3

    .line 3249
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleNotify(): unexpected id"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 3243
    :pswitch_0
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleRequestChatbotAnonymizeNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 3244
    goto :goto_0

    .line 3240
    :pswitch_1
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleRequestChatbotAnonymizeResp(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 3241
    goto :goto_0

    .line 3246
    :pswitch_2
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleReportChatbotAsSpamResponseNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 3247
    goto :goto_0

    .line 3204
    :pswitch_3
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleFtIncomingSessionNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 3205
    goto :goto_0

    .line 3201
    :pswitch_4
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleFtProgressNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 3202
    goto :goto_0

    .line 3210
    :pswitch_5
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleFtSessionEstablishedNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 3211
    goto :goto_0

    .line 3213
    :pswitch_6
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleFtSessionClosedNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 3214
    goto :goto_0

    .line 3198
    :pswitch_7
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleFtSessionStartedNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 3199
    goto :goto_0

    .line 3237
    :pswitch_8
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleSendMessageRevokeResponseNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 3238
    goto :goto_0

    .line 3234
    :pswitch_9
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleMessageRevokeResponseReceivedNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 3235
    goto :goto_0

    .line 3231
    :pswitch_a
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleImSessionProvisionalResponseNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 3232
    goto :goto_0

    .line 3228
    :pswitch_b
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleGroupChatInfoNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 3229
    goto :goto_0

    .line 3225
    :pswitch_c
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleGroupChatListNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 3226
    goto :goto_0

    .line 3222
    :pswitch_d
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleGroupChatSubscribeStatusNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 3223
    goto :goto_0

    .line 3219
    :pswitch_e
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleImMessageReportReceivedNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 3220
    goto :goto_0

    .line 3195
    :pswitch_f
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleImComposingStatusReceivedNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 3196
    goto :goto_0

    .line 3192
    :pswitch_10
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleImMessageReceivedNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 3193
    goto :goto_0

    .line 3183
    :pswitch_11
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleIncomingSessionNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 3184
    goto :goto_0

    .line 3207
    :pswitch_12
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleImSessionEstablishedNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 3208
    goto :goto_0

    .line 3189
    :pswitch_13
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleImSessionClosedNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 3190
    goto :goto_0

    .line 3186
    :pswitch_14
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleImSessionStartedNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 3187
    goto :goto_0

    .line 3216
    :cond_0
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleImConferenceInfoUpdateNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 3217
    nop

    .line 3251
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x2af9
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x2aff
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x2ee1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x4e2c
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private handleRejectFtSessionRequest(Lcom/sec/internal/ims/im/event/RejectFtSessionParams;)V
    .locals 17
    .param p1, "rejectParams"    # Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    .line 2979
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleRejectFtSessionRequest: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2981
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mRawHandle:Ljava/lang/Object;

    move-object v8, v0

    check-cast v8, Ljava/lang/Integer;

    .line 2982
    .local v8, "sessionHandle":Ljava/lang/Integer;
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mFtSessions:Ljava/util/Map;

    invoke-interface {v0, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;

    .line 2983
    .local v9, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;
    const/4 v0, 0x0

    if-nez v9, :cond_1

    .line 2984
    iget-object v1, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleRejectFtSessionRequest: no session in map, return reject failure id="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2987
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mCallback:Landroid/os/Message;

    if-eqz v1, :cond_0

    .line 2988
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mCallback:Landroid/os/Message;

    new-instance v2, Lcom/sec/internal/ims/im/event/FtResult;

    sget-object v3, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    sget-object v4, Lcom/sec/internal/ims/im/event/Result$Type;->ENGINE_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 2989
    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v3

    invoke-direct {v2, v3, v0}, Lcom/sec/internal/ims/im/event/FtResult;-><init>(Lcom/sec/internal/ims/im/event/Result;Ljava/lang/Object;)V

    .line 2988
    invoke-direct {v6, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 2992
    :cond_0
    return-void

    .line 2995
    :cond_1
    iput-object v7, v9, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mCancelParams:Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    .line 2997
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mRejectReason:Lcom/sec/internal/ims/im/FtRejectReason;

    if-eqz v1, :cond_2

    .line 2998
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mRejectReason:Lcom/sec/internal/ims/im/FtRejectReason;

    goto :goto_0

    :cond_2
    sget-object v1, Lcom/sec/internal/ims/im/FtRejectReason;->DECLINE:Lcom/sec/internal/ims/im/FtRejectReason;

    :goto_0
    move-object v10, v1

    .line 3001
    .local v10, "reason":Lcom/sec/internal/ims/im/FtRejectReason;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 3002
    .local v11, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    iget v1, v9, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mUaHandle:I

    invoke-virtual {v11, v1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v12

    .line 3003
    .local v12, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v12, :cond_4

    .line 3004
    iget-object v1, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleRejectFtSessionRequest(): User Agent not found!"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3005
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mCallback:Landroid/os/Message;

    if-eqz v1, :cond_3

    .line 3006
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mCallback:Landroid/os/Message;

    new-instance v2, Lcom/sec/internal/ims/im/event/FtResult;

    sget-object v3, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    sget-object v4, Lcom/sec/internal/ims/im/event/Result$Type;->ENGINE_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 3007
    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v3

    invoke-direct {v2, v3, v0}, Lcom/sec/internal/ims/im/event/FtResult;-><init>(Lcom/sec/internal/ims/im/event/Result;Ljava/lang/Object;)V

    .line 3006
    invoke-direct {v6, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 3009
    iput-object v0, v7, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mCallback:Landroid/os/Message;

    .line 3011
    :cond_3
    return-void

    .line 3014
    :cond_4
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    move-object v13, v0

    .line 3015
    .local v13, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-virtual {v10}, Lcom/sec/internal/ims/im/FtRejectReason;->getWarningText()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v6, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v13, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v14

    .line 3018
    .local v14, "warningTxtOffset":I
    invoke-static {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;->startWarningHdr(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3019
    invoke-virtual {v10}, Lcom/sec/internal/ims/im/FtRejectReason;->getWarningCode()I

    move-result v0

    invoke-static {v13, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;->addCode(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3020
    invoke-static {v13, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;->addText(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3021
    invoke-static {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;->endWarningHdr(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v15

    .line 3023
    .local v15, "warningHdrOffset":I
    invoke-static {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestCancelFtSession;->startRequestCancelFtSession(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3024
    iget v0, v9, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mHandle:I

    int-to-long v0, v0

    invoke-static {v13, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestCancelFtSession;->addSessionHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3025
    invoke-virtual {v10}, Lcom/sec/internal/ims/im/FtRejectReason;->getSipCode()I

    move-result v0

    invoke-static {v13, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestCancelFtSession;->addSipCode(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3026
    invoke-static {v13, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestCancelFtSession;->addWarningHdr(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3027
    invoke-static {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestCancelFtSession;->endRequestCancelFtSession(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v0

    .line 3029
    .local v0, "offset":I
    invoke-static {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3030
    const/16 v1, 0x228

    invoke-static {v13, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3031
    const/16 v1, 0x2f

    invoke-static {v13, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 3032
    invoke-static {v13, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3033
    invoke-static {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v16

    .line 3035
    .end local v0    # "offset":I
    .local v16, "offset":I
    const/16 v1, 0x228

    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mStackResponseHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;

    const/4 v2, 0x7

    .line 3036
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v4

    .line 3035
    move-object/from16 v0, p0

    move-object v2, v13

    move/from16 v3, v16

    move-object v5, v12

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 3037
    return-void
.end method

.method private handleRejectFtSessionResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;)V
    .locals 8
    .param p1, "response"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;

    .line 3041
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;->sessionHandle()J

    move-result-wide v0

    long-to-int v0, v0

    .line 3044
    .local v0, "sessionHandle":I
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateFtResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v1

    .line 3047
    .local v1, "reason":Lcom/sec/internal/ims/im/event/Result;
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mFtSessions:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;

    .line 3048
    .local v3, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;
    const-string v4, ", result = "

    if-nez v3, :cond_0

    .line 3049
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "handleRejectFtSessionResponse(): cannot find session sessionHandle = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3052
    return-void

    .line 3054
    :cond_0
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "handleRejectFtSessionResponse(): sessionHandle = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3059
    iget-object v4, v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mCancelParams:Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    if-eqz v4, :cond_1

    iget-object v4, v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mCancelParams:Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    iget-object v4, v4, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mCallback:Landroid/os/Message;

    if-eqz v4, :cond_1

    .line 3060
    iget-object v4, v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mCancelParams:Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    iget-object v4, v4, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mCallback:Landroid/os/Message;

    new-instance v5, Lcom/sec/internal/ims/im/event/FtResult;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-direct {v5, v1, v6}, Lcom/sec/internal/ims/im/event/FtResult;-><init>(Lcom/sec/internal/ims/im/event/Result;Ljava/lang/Object;)V

    invoke-direct {p0, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 3061
    iget-object v4, v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mCancelParams:Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    iput-object v2, v4, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mCallback:Landroid/os/Message;

    .line 3063
    :cond_1
    return-void
.end method

.method private handleRejectImSessionRequest(Lcom/sec/internal/ims/im/event/RejectImSessionParams;)V
    .locals 13
    .param p1, "rejectParams"    # Lcom/sec/internal/ims/im/event/RejectImSessionParams;

    .line 1395
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleRejectImSessionRequest: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1397
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/RejectImSessionParams;->mRawHandle:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 1398
    .local v0, "sessionHandle":I
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessions:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 1399
    .local v1, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    const/4 v2, 0x0

    if-nez v1, :cond_1

    .line 1400
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v4, "handleRejectImSessionRequest: no session in map, return reject failure"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1402
    iget-object v3, p1, Lcom/sec/internal/ims/im/event/RejectImSessionParams;->mCallback:Landroid/os/Message;

    if-eqz v3, :cond_0

    .line 1403
    iget-object v3, p1, Lcom/sec/internal/ims/im/event/RejectImSessionParams;->mCallback:Landroid/os/Message;

    new-instance v4, Lcom/sec/internal/ims/im/event/RejectImSessionResult;

    .line 1404
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    sget-object v6, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    invoke-direct {v4, v5, v6}, Lcom/sec/internal/ims/im/event/RejectImSessionResult;-><init>(Ljava/lang/Object;Lcom/sec/internal/ims/im/ImError;)V

    .line 1403
    invoke-direct {p0, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1405
    iput-object v2, p1, Lcom/sec/internal/ims/im/event/RejectImSessionParams;->mCallback:Landroid/os/Message;

    .line 1407
    :cond_0
    return-void

    .line 1410
    :cond_1
    iget-object v3, p1, Lcom/sec/internal/ims/im/event/RejectImSessionParams;->mCallback:Landroid/os/Message;

    invoke-static {v1, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$3202(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;Landroid/os/Message;)Landroid/os/Message;

    .line 1413
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 1414
    .local v3, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$3100(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v4

    .line 1415
    .local v4, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v4, :cond_3

    .line 1416
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v6, "handleRejectImSessionRequest: User Agent not found"

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1418
    iget-object v5, p1, Lcom/sec/internal/ims/im/event/RejectImSessionParams;->mCallback:Landroid/os/Message;

    if-eqz v5, :cond_2

    .line 1419
    iget-object v5, p1, Lcom/sec/internal/ims/im/event/RejectImSessionParams;->mCallback:Landroid/os/Message;

    new-instance v6, Lcom/sec/internal/ims/im/event/RejectImSessionResult;

    .line 1420
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    sget-object v8, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    invoke-direct {v6, v7, v8}, Lcom/sec/internal/ims/im/event/RejectImSessionResult;-><init>(Ljava/lang/Object;Lcom/sec/internal/ims/im/ImError;)V

    .line 1419
    invoke-direct {p0, v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1421
    iput-object v2, p1, Lcom/sec/internal/ims/im/event/RejectImSessionParams;->mCallback:Landroid/os/Message;

    .line 1423
    :cond_2
    return-void

    .line 1427
    :cond_3
    new-instance v2, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v5, 0x0

    invoke-direct {v2, v5}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 1428
    .local v2, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    iget-object v5, p1, Lcom/sec/internal/ims/im/event/RejectImSessionParams;->mSessionRejectReason:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImSessionRejectReason;->getWarningText()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v11

    .line 1430
    .local v11, "warningTextOffset":I
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;->startWarningHdr(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1431
    iget-object v5, p1, Lcom/sec/internal/ims/im/event/RejectImSessionParams;->mSessionRejectReason:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImSessionRejectReason;->getWarningCode()I

    move-result v5

    invoke-static {v2, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;->addCode(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1432
    invoke-static {v2, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;->addText(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1433
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;->endWarningHdr(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v5

    .line 1436
    .local v5, "offset":I
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRejectImSession;->startRequestRejectImSession(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1437
    int-to-long v6, v0

    invoke-static {v2, v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRejectImSession;->addSessionHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1438
    iget-object v6, p1, Lcom/sec/internal/ims/im/event/RejectImSessionParams;->mSessionRejectReason:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    invoke-virtual {v6}, Lcom/sec/internal/ims/im/ImSessionRejectReason;->getSipCode()I

    move-result v6

    int-to-long v6, v6

    invoke-static {v2, v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRejectImSession;->addSipCode(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1439
    invoke-static {v2, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRejectImSession;->addWarningHdr(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1440
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRejectImSession;->endRequestRejectImSession(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v5

    .line 1442
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1443
    const/16 v6, 0x1fc

    invoke-static {v2, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1444
    const/16 v6, 0x33

    invoke-static {v2, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 1445
    invoke-static {v2, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1446
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v12

    .line 1448
    .end local v5    # "offset":I
    .local v12, "offset":I
    const/16 v6, 0x1fc

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mStackResponseHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;

    const/16 v7, 0x11

    .line 1449
    invoke-virtual {v5, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v9

    .line 1448
    move-object v5, p0

    move-object v7, v2

    move v8, v12

    move-object v10, v4

    invoke-direct/range {v5 .. v10}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 1451
    return-void
.end method

.method private handleRejectImSessionResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;)V
    .locals 9
    .param p1, "response"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;

    .line 1455
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;->sessionHandle()J

    move-result-wide v0

    long-to-int v0, v0

    .line 1458
    .local v0, "sessionHandle":I
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateImResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v1

    .line 1459
    .local v1, "result":Lcom/sec/internal/ims/im/event/Result;
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v3

    .line 1462
    .local v3, "imError":Lcom/sec/internal/ims/im/ImError;
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessions:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 1463
    .local v4, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    const-string v5, ", error = "

    if-nez v4, :cond_0

    .line 1464
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "handleRejectImSessionResponse(): no session found sessionHandle = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1467
    return-void

    .line 1469
    :cond_0
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "handleRejectImSessionResponse(): sessionHandle = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ", chat id = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1470
    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2800(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1469
    invoke-static {v6, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1475
    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$3200(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v5

    if-eqz v5, :cond_1

    .line 1476
    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$3200(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v5

    new-instance v6, Lcom/sec/internal/ims/im/event/RejectImSessionResult;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-direct {v6, v7, v3}, Lcom/sec/internal/ims/im/event/RejectImSessionResult;-><init>(Ljava/lang/Object;Lcom/sec/internal/ims/im/ImError;)V

    invoke-direct {p0, v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1477
    invoke-static {v4, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$3202(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;Landroid/os/Message;)Landroid/os/Message;

    .line 1479
    :cond_1
    return-void
.end method

.method private handleRemoveParticipantsRequest(Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;)V
    .locals 19
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;

    .line 2039
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleRemoveParticipantsRequest: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2041
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessions:Ljava/util/Map;

    iget-object v1, v7, Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;->mRawHandle:Ljava/lang/Object;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 2042
    .local v8, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    if-nez v8, :cond_1

    .line 2043
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleRemoveParticipantsRequest: Session not exist."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2044
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;->mCallback:Landroid/os/Message;

    if-eqz v0, :cond_0

    .line 2045
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;->mCallback:Landroid/os/Message;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->TRANSACTION_DOESNT_EXIST:Lcom/sec/internal/ims/im/ImError;

    invoke-direct {v6, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 2047
    :cond_0
    return-void

    .line 2050
    :cond_1
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;->mCallback:Landroid/os/Message;

    if-eqz v0, :cond_2

    .line 2051
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;->mCallback:Landroid/os/Message;

    iget-object v1, v7, Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;->mRemovedParticipants:Ljava/util/List;

    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 2052
    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$3700(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, v7, Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;->mReqKey:Ljava/lang/String;

    iget-object v2, v7, Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;->mCallback:Landroid/os/Message;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2056
    :cond_2
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 2057
    .local v9, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$3100(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)I

    move-result v0

    invoke-virtual {v9, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v10

    .line 2058
    .local v10, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v10, :cond_4

    .line 2059
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleRemoveParticipantsRequest: User agent not found."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2060
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;->mCallback:Landroid/os/Message;

    if-eqz v0, :cond_3

    .line 2061
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;->mCallback:Landroid/os/Message;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    invoke-direct {v6, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 2063
    :cond_3
    return-void

    .line 2067
    :cond_4
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    move-object v11, v0

    .line 2068
    .local v11, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;->mRemovedParticipants:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-array v12, v0, [I

    .line 2069
    .local v12, "receiversOffsets":[I
    const/4 v0, 0x0

    .line 2070
    .local v0, "index":I
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;->mRemovedParticipants:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v13, v0

    .end local v0    # "index":I
    .local v13, "index":I
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/ims/util/ImsUri;

    .line 2071
    .local v0, "recipient":Lcom/sec/ims/util/ImsUri;
    add-int/lit8 v2, v13, 0x1

    .end local v13    # "index":I
    .local v2, "index":I
    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_5
    const-string v3, ""

    :goto_1
    invoke-virtual {v11, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v3

    aput v3, v12, v13

    .line 2072
    .end local v0    # "recipient":Lcom/sec/ims/util/ImsUri;
    move v13, v2

    goto :goto_0

    .line 2074
    .end local v2    # "index":I
    .restart local v13    # "index":I
    :cond_6
    const/4 v0, -0x1

    .line 2075
    .local v0, "ReqKeyOffset":I
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;->mReqKey:Ljava/lang/String;

    if-eqz v1, :cond_7

    .line 2076
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;->mReqKey:Ljava/lang/String;

    invoke-virtual {v11, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v0

    move v14, v0

    goto :goto_2

    .line 2075
    :cond_7
    move v14, v0

    .line 2078
    .end local v0    # "ReqKeyOffset":I
    .local v14, "ReqKeyOffset":I
    :goto_2
    const/4 v0, -0x1

    .line 2079
    .local v0, "PreferredUriOffset":I
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;->mPreferredUri:Lcom/sec/ims/util/ImsUri;

    if-eqz v1, :cond_8

    .line 2080
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;->mPreferredUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v0

    move v15, v0

    goto :goto_3

    .line 2079
    :cond_8
    move v15, v0

    .line 2083
    .end local v0    # "PreferredUriOffset":I
    .local v15, "PreferredUriOffset":I
    :goto_3
    invoke-static {v11, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->createReceiverVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v5

    .line 2084
    .local v5, "receiverOffset":I
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->startRequestUpdateParticipants(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2085
    invoke-static {v11, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->addReceiver(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2086
    const/4 v0, -0x1

    if-eq v14, v0, :cond_9

    .line 2087
    invoke-static {v11, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->addReqKey(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2089
    :cond_9
    if-eq v15, v0, :cond_a

    .line 2090
    invoke-static {v11, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->addPreferredLineUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2092
    :cond_a
    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2400(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-long v0, v0

    invoke-static {v11, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->addSessionHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2093
    const/4 v0, 0x1

    invoke-static {v11, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2094
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateParticipants;->endRequestUpdateParticipants(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v4

    .line 2096
    .local v4, "requestUpdateParticipantOffset":I
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2097
    const/16 v0, 0x1fe

    invoke-static {v11, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2098
    const/16 v0, 0x36

    invoke-static {v11, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 2099
    invoke-static {v11, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2100
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v16

    .line 2102
    .local v16, "offset":I
    const/16 v1, 0x1fe

    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mStackResponseHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;

    const/16 v2, 0x15

    .line 2103
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v17

    .line 2102
    move-object/from16 v0, p0

    move-object v2, v11

    move/from16 v3, v16

    move/from16 v18, v4

    .end local v4    # "requestUpdateParticipantOffset":I
    .local v18, "requestUpdateParticipantOffset":I
    move-object/from16 v4, v17

    move/from16 v17, v5

    .end local v5    # "receiverOffset":I
    .local v17, "receiverOffset":I
    move-object v5, v10

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 2105
    return-void
.end method

.method private handleRemoveParticipantsResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;)V
    .locals 7
    .param p1, "response"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;

    .line 2108
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleRemoveParticipantsResponse: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2110
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;->sessionHandle()J

    move-result-wide v0

    long-to-int v0, v0

    .line 2111
    .local v0, "sessionHandle":I
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessions:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 2112
    .local v1, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    if-nez v1, :cond_0

    .line 2113
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v3, "handleRemoveParticipantsResponse(): no session found"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2114
    return-void

    .line 2115
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;->reqKey()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 2116
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v3, "handleRemoveParticipantsResponse(): response has no request key"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2117
    return-void

    .line 2120
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v2

    .line 2121
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;->warningHdr()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;

    move-result-object v3

    .line 2120
    invoke-static {v2, v3}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateImResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v2

    .line 2122
    .local v2, "result":Lcom/sec/internal/ims/im/event/Result;
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v3

    .line 2123
    .local v3, "imError":Lcom/sec/internal/ims/im/ImError;
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$3700(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/util/Map;

    move-result-object v4

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/UpdateParticipantsResponse;->reqKey()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Message;

    .line 2124
    .local v4, "callback":Landroid/os/Message;
    if-eqz v4, :cond_2

    .line 2125
    invoke-direct {p0, v4, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    goto :goto_0

    .line 2127
    :cond_2
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v6, "handleRemoveParticipantsResponse(): no callback set"

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2129
    :goto_0
    return-void
.end method

.method private handleReportChatbotAsSpam(Lcom/sec/internal/ims/im/event/ReportChatbotAsSpamParams;)V
    .locals 18
    .param p1, "param"    # Lcom/sec/internal/ims/im/event/ReportChatbotAsSpamParams;

    .line 3097
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleReportChatbotAsSpam"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3098
    iget-object v8, v7, Lcom/sec/internal/ims/im/event/ReportChatbotAsSpamParams;->mChatbotUri:Lcom/sec/ims/util/ImsUri;

    .line 3099
    .local v8, "chatbotUrl":Lcom/sec/ims/util/ImsUri;
    iget-object v9, v7, Lcom/sec/internal/ims/im/event/ReportChatbotAsSpamParams;->mSpamInfo:Ljava/lang/String;

    .line 3100
    .local v9, "xmlInfo":Ljava/lang/String;
    iget-object v10, v7, Lcom/sec/internal/ims/im/event/ReportChatbotAsSpamParams;->mRequestId:Ljava/lang/String;

    .line 3102
    .local v10, "request_id":Ljava/lang/String;
    invoke-virtual {v8}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3103
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleReportChatbotAsSpam - Invalid ChatBotUrl"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3104
    return-void

    .line 3108
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 3109
    .local v11, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    iget v0, v7, Lcom/sec/internal/ims/im/event/ReportChatbotAsSpamParams;->mPhoneId:I

    const-string v1, "chatbot-communication"

    invoke-virtual {v11, v1, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(Ljava/lang/String;I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v12

    .line 3110
    .local v12, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v12, :cond_1

    .line 3111
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleReportChatbotAsSpam(): User Agent not found!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3112
    return-void

    .line 3115
    :cond_1
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    move-object v13, v0

    .line 3116
    .local v13, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-virtual {v8}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v13, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v14

    .line 3117
    .local v14, "urlOffset":I
    invoke-virtual {v13, v9}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v15

    .line 3118
    .local v15, "xmlOffset":I
    invoke-virtual {v13, v10}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v5

    .line 3120
    .local v5, "reuestOffset":I
    invoke-static {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestReportChatbotAsSpam;->startRequestReportChatbotAsSpam(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3121
    invoke-virtual {v12}, Lcom/sec/internal/ims/imsservice/UserAgent;->getHandle()I

    move-result v0

    int-to-long v0, v0

    invoke-static {v13, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestReportChatbotAsSpam;->addRegistrationHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3122
    invoke-static {v13, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestReportChatbotAsSpam;->addChatbotUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3123
    invoke-static {v13, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestReportChatbotAsSpam;->addSpamInfo(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3124
    invoke-static {v13, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestReportChatbotAsSpam;->addRequestId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3125
    invoke-static {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestReportChatbotAsSpam;->endRequestReportChatbotAsSpam(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v0

    .line 3127
    .local v0, "offset":I
    invoke-static {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3128
    const/16 v1, 0x578

    invoke-static {v13, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3129
    const/16 v1, 0x35

    invoke-static {v13, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 3130
    invoke-static {v13, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3131
    invoke-static {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v16

    .line 3133
    .end local v0    # "offset":I
    .local v16, "offset":I
    const/16 v1, 0x578

    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mStackResponseHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;

    const/16 v2, 0x1f

    .line 3134
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v4

    .line 3133
    move-object/from16 v0, p0

    move-object v2, v13

    move/from16 v3, v16

    move/from16 v17, v5

    .end local v5    # "reuestOffset":I
    .local v17, "reuestOffset":I
    move-object v5, v12

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 3136
    return-void
.end method

.method private handleReportChatbotAsSpamResponseNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 8
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 4421
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v0

    const/16 v1, 0x30

    if-eq v0, v1, :cond_0

    .line 4422
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleChatbotAsSpamResp(): invalid notify"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4423
    return-void

    .line 4426
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ReportChatbotAsSpamResponse;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ReportChatbotAsSpamResponse;-><init>()V

    .line 4427
    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ReportChatbotAsSpamResponse;

    .line 4428
    .local v0, "response":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ReportChatbotAsSpamResponse;
    if-nez v0, :cond_1

    .line 4429
    return-void

    .line 4431
    :cond_1
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ReportChatbotAsSpamResponse;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateImResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v1

    .line 4432
    .local v1, "result":Lcom/sec/internal/ims/im/event/Result;
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v3

    .line 4433
    .local v3, "imError":Lcom/sec/internal/ims/im/ImError;
    new-instance v4, Lcom/sec/internal/ims/im/event/ReportChatbotAsSpamRespEvent;

    .line 4434
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ReportChatbotAsSpamResponse;->uri()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ReportChatbotAsSpamResponse;->requestId()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v5, v6, v3}, Lcom/sec/internal/ims/im/event/ReportChatbotAsSpamRespEvent;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/im/ImError;)V

    .line 4435
    .local v4, "event":Lcom/sec/internal/ims/im/event/ReportChatbotAsSpamRespEvent;
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "handleReportChatbotAsSpamResponseNotify: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 4436
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mReportChatbotAsSpamRespRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v6, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {v6, v2, v4, v2}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 4437
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 4438
    return-void
.end method

.method private handleRequestChatbotAnonymize(Lcom/sec/internal/ims/im/event/ChatbotAnonymizeParams;)V
    .locals 18
    .param p1, "param"    # Lcom/sec/internal/ims/im/event/ChatbotAnonymizeParams;

    .line 3144
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleRequestChatbotAnonymize"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3145
    iget-object v8, v7, Lcom/sec/internal/ims/im/event/ChatbotAnonymizeParams;->mChatbotUri:Lcom/sec/ims/util/ImsUri;

    .line 3146
    .local v8, "chatbotUri":Lcom/sec/ims/util/ImsUri;
    iget-object v9, v7, Lcom/sec/internal/ims/im/event/ChatbotAnonymizeParams;->mAliasXml:Ljava/lang/String;

    .line 3147
    .local v9, "aliasXml":Ljava/lang/String;
    iget-object v10, v7, Lcom/sec/internal/ims/im/event/ChatbotAnonymizeParams;->mCommandId:Ljava/lang/String;

    .line 3148
    .local v10, "commandId":Ljava/lang/String;
    invoke-virtual {v8}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3149
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleRequestChatbotAnonymize - Invalid ChatBotUrl"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3150
    return-void

    .line 3153
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 3154
    .local v11, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    iget v0, v7, Lcom/sec/internal/ims/im/event/ChatbotAnonymizeParams;->mPhoneId:I

    const-string v1, "chatbot-communication"

    invoke-virtual {v11, v1, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(Ljava/lang/String;I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v12

    .line 3155
    .local v12, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v12, :cond_1

    .line 3156
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleRequestChatbotAnonymize(): User Agent not found!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3157
    return-void

    .line 3159
    :cond_1
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    move-object v13, v0

    .line 3160
    .local v13, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-virtual {v8}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v13, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v14

    .line 3161
    .local v14, "urlOffset":I
    invoke-virtual {v13, v9}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v15

    .line 3162
    .local v15, "xmlOffset":I
    invoke-virtual {v13, v10}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v5

    .line 3164
    .local v5, "commandIdOffset":I
    invoke-static {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestChatbotAnonymize;->startRequestChatbotAnonymize(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3165
    invoke-virtual {v12}, Lcom/sec/internal/ims/imsservice/UserAgent;->getHandle()I

    move-result v0

    int-to-long v0, v0

    invoke-static {v13, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestChatbotAnonymize;->addRegistrationHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 3166
    invoke-static {v13, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestChatbotAnonymize;->addChatbotUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3167
    invoke-static {v13, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestChatbotAnonymize;->addAnonymizeInfo(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3168
    invoke-static {v13, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestChatbotAnonymize;->addCommandId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3169
    invoke-static {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestChatbotAnonymize;->endRequestChatbotAnonymize(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v0

    .line 3171
    .local v0, "offset":I
    invoke-static {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3172
    const/16 v1, 0x579

    invoke-static {v13, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3173
    const/16 v1, 0x34

    invoke-static {v13, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 3174
    invoke-static {v13, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3175
    invoke-static {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v16

    .line 3176
    .end local v0    # "offset":I
    .local v16, "offset":I
    const/16 v1, 0x579

    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mStackResponseHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;

    const/16 v2, 0x20

    .line 3177
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v4

    .line 3176
    move-object/from16 v0, p0

    move-object v2, v13

    move/from16 v3, v16

    move/from16 v17, v5

    .end local v5    # "commandIdOffset":I
    .local v17, "commandIdOffset":I
    move-object v5, v12

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 3178
    return-void
.end method

.method private handleRequestChatbotAnonymizeNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 11
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 4396
    const-string v0, ""

    .line 4397
    .local v0, "aliasResult":Ljava/lang/String;
    const-string v1, ""

    .line 4398
    .local v1, "aliasCommandId":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v2

    const/16 v3, 0x2f

    if-eq v2, v3, :cond_0

    .line 4399
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v3, "handleSetChatbotAnonymizeResponseNotify(): invalid notify"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4400
    return-void

    .line 4403
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 4404
    .local v2, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    new-instance v3, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RequestChatbotAnonymizeResponseReceived;

    invoke-direct {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RequestChatbotAnonymizeResponseReceived;-><init>()V

    invoke-virtual {p1, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RequestChatbotAnonymizeResponseReceived;

    .line 4405
    .local v3, "response":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RequestChatbotAnonymizeResponseReceived;
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RequestChatbotAnonymizeResponseReceived;->uri()Ljava/lang/String;

    move-result-object v4

    .line 4406
    .local v4, "chatbotUri":Ljava/lang/String;
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RequestChatbotAnonymizeResponseReceived;->result()Ljava/lang/String;

    move-result-object v5

    .line 4407
    .local v5, "resultXml":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/im/ChatbotXmlUtils;->getInstance()Lcom/sec/internal/ims/im/IChatbotXmlUtils;

    move-result-object v6

    .line 4409
    .local v6, "mUtils":Lcom/sec/internal/ims/im/IChatbotXmlUtils;
    :try_start_0
    const-string v7, "AM/result"

    invoke-interface {v6, v5, v7}, Lcom/sec/internal/ims/im/IChatbotXmlUtils;->parseXml(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    move-object v0, v7

    .line 4410
    const-string v7, "AM/Command-ID"

    invoke-interface {v6, v5, v7}, Lcom/sec/internal/ims/im/IChatbotXmlUtils;->parseXml(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v7

    .line 4413
    goto :goto_0

    .line 4411
    :catch_0
    move-exception v7

    .line 4412
    .local v7, "e":Ljava/lang/Exception;
    invoke-virtual {v7}, Ljava/lang/Exception;->printStackTrace()V

    .line 4415
    .end local v7    # "e":Ljava/lang/Exception;
    :goto_0
    new-instance v7, Lcom/sec/internal/ims/im/event/ChatbotAnonymizeNotifyEvent;

    invoke-direct {v7, v4, v0, v1}, Lcom/sec/internal/ims/im/event/ChatbotAnonymizeNotifyEvent;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 4416
    .local v7, "event":Lcom/sec/internal/ims/im/event/ChatbotAnonymizeNotifyEvent;
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "ChatbotAnonymizeNotifyEvent: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 4417
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mChatbotAnonymizeNotifyRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v9, Lcom/sec/internal/ims/util/AsyncResult;

    const/4 v10, 0x0

    invoke-direct {v9, v10, v7, v10}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 4418
    return-void
.end method

.method private handleRequestChatbotAnonymizeResp(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 11
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 4376
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v0

    const/16 v1, 0x2e

    if-eq v0, v1, :cond_0

    .line 4377
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleRequestChatbotAnonymizeResp(): invalid notify"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4378
    return-void

    .line 4381
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 4382
    .local v0, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    new-instance v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RequestChatbotAnonymizeResponse;

    invoke-direct {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RequestChatbotAnonymizeResponse;-><init>()V

    invoke-virtual {p1, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RequestChatbotAnonymizeResponse;

    .line 4383
    .local v1, "response":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RequestChatbotAnonymizeResponse;
    if-nez v1, :cond_1

    .line 4384
    return-void

    .line 4386
    :cond_1
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RequestChatbotAnonymizeResponse;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateImResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v2

    .line 4387
    .local v2, "result":Lcom/sec/internal/ims/im/event/Result;
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v4

    .line 4388
    .local v4, "imError":Lcom/sec/internal/ims/im/ImError;
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RequestChatbotAnonymizeResponse;->uri()Ljava/lang/String;

    move-result-object v5

    .line 4389
    .local v5, "chatbotUri":Ljava/lang/String;
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RequestChatbotAnonymizeResponse;->commandId()Ljava/lang/String;

    move-result-object v6

    .line 4390
    .local v6, "commandId":Ljava/lang/String;
    new-instance v7, Lcom/sec/internal/ims/im/event/ChatbotAnonymizeRespEvent;

    invoke-direct {v7, v5, v4, v6}, Lcom/sec/internal/ims/im/event/ChatbotAnonymizeRespEvent;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/im/ImError;Ljava/lang/String;)V

    .line 4391
    .local v7, "event":Lcom/sec/internal/ims/im/event/ChatbotAnonymizeRespEvent;
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "ChatbotAnonymizeRespEvent: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 4392
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mChatbotAnonymizeResponseRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v9, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {v9, v3, v7, v3}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 4393
    return-void
.end method

.method private handleSendComposingNotification(Lcom/sec/internal/ims/im/event/ImSendComposingParams;)V
    .locals 14
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/ImSendComposingParams;

    .line 1641
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleSendComposingNotification(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1643
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessions:Ljava/util/Map;

    iget-object v1, p1, Lcom/sec/internal/ims/im/event/ImSendComposingParams;->mRawHandle:Ljava/lang/Object;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 1644
    .local v0, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    if-nez v0, :cond_0

    .line 1645
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleSendComposingNotification(): invalid session handle!"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1646
    return-void

    .line 1650
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 1651
    .local v1, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$3100(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v2

    .line 1652
    .local v2, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v2, :cond_1

    .line 1653
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v4, "handleSendComposingNotification(): user agent not found"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1654
    return-void

    .line 1657
    :cond_1
    iget-object v3, p1, Lcom/sec/internal/ims/im/event/ImSendComposingParams;->mUserAlias:Ljava/lang/String;

    if-nez v3, :cond_2

    const-string v3, ""

    goto :goto_0

    :cond_2
    iget-object v3, p1, Lcom/sec/internal/ims/im/event/ImSendComposingParams;->mUserAlias:Ljava/lang/String;

    :goto_0
    move-object v9, v3

    .line 1658
    .local v9, "userAlias":Ljava/lang/String;
    new-instance v3, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    move-object v10, v3

    .line 1659
    .local v10, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    const-string/jumbo v3, "text/plain"

    invoke-virtual {v10, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v11

    .line 1660
    .local v11, "contentTypeOffset":I
    invoke-virtual {v10, v9}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v12

    .line 1662
    .local v12, "aliasOffset":I
    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImComposingStatus;->startImComposingStatus(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1663
    invoke-static {v10, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImComposingStatus;->addContentType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1664
    iget v3, p1, Lcom/sec/internal/ims/im/event/ImSendComposingParams;->mInterval:I

    int-to-long v3, v3

    invoke-static {v10, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImComposingStatus;->addInterval(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1665
    iget-boolean v3, p1, Lcom/sec/internal/ims/im/event/ImSendComposingParams;->mIsComposing:Z

    invoke-static {v10, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImComposingStatus;->addIsActive(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 1666
    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImComposingStatus;->endImComposingStatus(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 1668
    .local v3, "offset":I
    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendImComposingStatus;->startRequestSendImComposingStatus(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1669
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2400(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    int-to-long v4, v4

    invoke-static {v10, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendImComposingStatus;->addSessionId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1670
    invoke-static {v10, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendImComposingStatus;->addStatus(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1671
    invoke-static {v10, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendImComposingStatus;->addUserAlias(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1672
    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendImComposingStatus;->endRequestSendImComposingStatus(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 1675
    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1676
    const/16 v4, 0x1f9

    invoke-static {v10, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1677
    const/16 v4, 0x2c

    invoke-static {v10, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 1678
    invoke-static {v10, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1679
    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v13

    .line 1681
    .end local v3    # "offset":I
    .local v13, "offset":I
    const/16 v4, 0x1f9

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mStackResponseHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;

    const/16 v5, 0x9

    .line 1682
    invoke-virtual {v3, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v7

    .line 1681
    move-object v3, p0

    move-object v5, v10

    move v6, v13

    move-object v8, v2

    invoke-direct/range {v3 .. v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 1683
    return-void
.end method

.method private handleSendDispositionNotification(Lcom/sec/internal/ims/im/event/SendImdnParams;)V
    .locals 4
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/SendImdnParams;

    .line 1882
    const/4 v0, 0x0

    .line 1883
    .local v0, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    iget-object v1, p1, Lcom/sec/internal/ims/im/event/SendImdnParams;->mRawHandle:Ljava/lang/Object;

    if-eqz v1, :cond_0

    .line 1884
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessions:Ljava/util/Map;

    iget-object v2, p1, Lcom/sec/internal/ims/im/event/SendImdnParams;->mRawHandle:Ljava/lang/Object;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v0, v1

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 1886
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mImdnHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;

    const/4 v2, 0x1

    .line 1887
    if-eqz v0, :cond_1

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2400(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    goto :goto_0

    :cond_1
    const/4 v3, -0x1

    .line 1886
    :goto_0
    invoke-virtual {v1, p1, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->sendDispositionNotification(Lcom/sec/internal/ims/im/event/SendImdnParams;II)V

    .line 1888
    return-void
.end method

.method private handleSendFtDispositionNotification(Lcom/sec/internal/ims/im/event/SendImdnParams;)V
    .locals 3
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/SendImdnParams;

    .line 1891
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mImdnHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;

    const/4 v1, 0x2

    const/4 v2, -0x1

    invoke-virtual {v0, p1, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->sendDispositionNotification(Lcom/sec/internal/ims/im/event/SendImdnParams;II)V

    .line 1892
    return-void
.end method

.method private handleSendMessageRequest(Lcom/sec/internal/ims/im/event/SendMessageParams;)V
    .locals 31
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/SendMessageParams;

    .line 1686
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleSendMessageRequest(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1688
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessions:Ljava/util/Map;

    iget-object v1, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mRawHandle:Ljava/lang/Object;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 1689
    .local v8, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    if-nez v8, :cond_1

    .line 1690
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleSendMessageRequest(): invalid session handle!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1691
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mCallback:Landroid/os/Message;

    if-eqz v0, :cond_0

    .line 1692
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mCallback:Landroid/os/Message;

    new-instance v1, Lcom/sec/internal/ims/im/event/SendMessageResult;

    iget-object v2, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mRawHandle:Ljava/lang/Object;

    sget-object v3, Lcom/sec/internal/ims/im/ImError;->TRANSACTION_DOESNT_EXIST:Lcom/sec/internal/ims/im/ImError;

    sget-object v4, Lcom/sec/internal/ims/im/event/Result$Type;->ENGINE_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 1694
    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/im/event/SendMessageResult;-><init>(Ljava/lang/Object;Lcom/sec/internal/ims/im/event/Result;)V

    .line 1692
    invoke-direct {v6, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1697
    :cond_0
    return-void

    .line 1700
    :cond_1
    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$3400(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mImdnMessageId:Ljava/lang/String;

    iget-object v2, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mCallback:Landroid/os/Message;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1703
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 1704
    .local v9, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$3100(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)I

    move-result v0

    invoke-virtual {v9, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v10

    .line 1705
    .local v10, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v10, :cond_3

    .line 1706
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleSendMessageRequest(): user agent not found"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1707
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mCallback:Landroid/os/Message;

    if-eqz v0, :cond_2

    .line 1708
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mCallback:Landroid/os/Message;

    new-instance v1, Lcom/sec/internal/ims/im/event/SendMessageResult;

    iget-object v2, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mRawHandle:Ljava/lang/Object;

    sget-object v3, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    sget-object v4, Lcom/sec/internal/ims/im/event/Result$Type;->ENGINE_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 1710
    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/im/event/SendMessageResult;-><init>(Ljava/lang/Object;Lcom/sec/internal/ims/im/event/Result;)V

    .line 1708
    invoke-direct {v6, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1711
    const/4 v0, 0x0

    iput-object v0, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mCallback:Landroid/os/Message;

    .line 1713
    :cond_2
    return-void

    .line 1716
    :cond_3
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mContentType:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "charset="

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 1717
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleSendMessageRequest(): missed charset, use utf8!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1718
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mContentType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ";charset=UTF-8"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mContentType:Ljava/lang/String;

    .line 1721
    :cond_4
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mDispositionNotification:Ljava/util/Set;

    invoke-static {v0}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateFwImdnNoti(Ljava/util/Set;)[I

    move-result-object v11

    .line 1725
    .local v11, "imdnNotification":[I
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    move-object v12, v0

    .line 1727
    .local v12, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v12, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->createNotiVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v13

    .line 1728
    .local v13, "imdnNotiVectorOffset":I
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mImdnMessageId:Ljava/lang/String;

    invoke-direct {v6, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v14

    .line 1729
    .local v14, "imdnMsgIdOffset":I
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mImdnTime:Ljava/util/Date;

    const-string v2, ""

    if-eqz v0, :cond_5

    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mImdnTime:Ljava/util/Date;

    invoke-static {v0}, Lcom/sec/internal/ims/util/Iso8601;->formatMillis(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_5
    move-object v0, v2

    :goto_0
    invoke-virtual {v12, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v15

    .line 1731
    .local v15, "dateTimeOffset":I
    invoke-static {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->startImdnParams(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1732
    invoke-static {v12, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->addMessageId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1733
    invoke-static {v12, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->addDatetime(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1734
    invoke-static {v12, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->addNoti(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1735
    invoke-static {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->endImdnParams(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v5

    .line 1737
    .local v5, "imdnParamsOffset":I
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v4, v0

    .line 1738
    .local v4, "cpimNamespacesOffsetIntegers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v0, -0x1

    .line 1740
    .local v0, "cpimNamespacesVectorOffset":I
    iget-object v3, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mMaapTrafficType:Ljava/lang/String;

    if-eqz v3, :cond_7

    .line 1741
    const-string v3, "maap"

    invoke-virtual {v12, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v3

    .line 1742
    .local v3, "cpimNamespaceNameOffset":I
    const-string v1, "<http://www.gsma.com/rcs/maap/>"

    invoke-virtual {v12, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v1

    .line 1743
    .local v1, "cpimNamespaceUriOffset":I
    move/from16 v17, v0

    .end local v0    # "cpimNamespacesVectorOffset":I
    .local v17, "cpimNamespacesVectorOffset":I
    const-string v0, "Traffic-Type"

    invoke-virtual {v12, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v0

    .line 1744
    .local v0, "cpimNamespaceKeyOffset":I
    move-object/from16 v18, v2

    iget-object v2, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mMaapTrafficType:Ljava/lang/String;

    invoke-virtual {v12, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v2

    .line 1746
    .local v2, "cpimNamespaceValueOffset":I
    nop

    .line 1747
    invoke-static {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;->startPair(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1748
    nop

    .line 1749
    invoke-static {v12, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;->addKey(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1750
    nop

    .line 1751
    invoke-static {v12, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;->addValue(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1752
    nop

    .line 1753
    invoke-static {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;->endPair(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v19

    .line 1754
    .local v19, "headersPairOffset":I
    move/from16 v20, v0

    .end local v0    # "cpimNamespaceKeyOffset":I
    .local v20, "cpimNamespaceKeyOffset":I
    const/4 v0, 0x1

    new-array v0, v0, [I

    const/16 v16, 0x0

    aput v19, v0, v16

    .line 1755
    .local v0, "headersOffset":[I
    move/from16 v16, v2

    .end local v2    # "cpimNamespaceValueOffset":I
    .local v16, "cpimNamespaceValueOffset":I
    invoke-static {v12, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->createHeadersVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v2

    .line 1757
    .local v2, "headersVectorOffset":I
    invoke-static {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->startCpimNamespace(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1758
    invoke-static {v12, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->addName(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1759
    invoke-static {v12, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->addUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1760
    invoke-static {v12, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->addHeaders(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1761
    invoke-static {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->endCpimNamespace(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v21

    move-object/from16 v22, v0

    .end local v0    # "headersOffset":[I
    .local v22, "headersOffset":[I
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1763
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [I

    .line 1764
    .local v0, "cpimNamespacesOffset":[I
    const/16 v21, 0x0

    move/from16 v23, v1

    move/from16 v1, v21

    .local v1, "i":I
    .local v23, "cpimNamespaceUriOffset":I
    :goto_1
    move/from16 v21, v2

    .end local v2    # "headersVectorOffset":I
    .local v21, "headersVectorOffset":I
    array-length v2, v0

    if-ge v1, v2, :cond_6

    .line 1766
    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aput v2, v0, v1

    .line 1764
    add-int/lit8 v1, v1, 0x1

    move/from16 v2, v21

    goto :goto_1

    .line 1768
    .end local v1    # "i":I
    :cond_6
    invoke-static {v12, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->createCpimNamespacesVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v1

    move v3, v1

    .end local v17    # "cpimNamespacesVectorOffset":I
    .local v1, "cpimNamespacesVectorOffset":I
    goto :goto_2

    .line 1740
    .end local v1    # "cpimNamespacesVectorOffset":I
    .end local v3    # "cpimNamespaceNameOffset":I
    .end local v16    # "cpimNamespaceValueOffset":I
    .end local v19    # "headersPairOffset":I
    .end local v20    # "cpimNamespaceKeyOffset":I
    .end local v21    # "headersVectorOffset":I
    .end local v22    # "headersOffset":[I
    .end local v23    # "cpimNamespaceUriOffset":I
    .local v0, "cpimNamespacesVectorOffset":I
    :cond_7
    move/from16 v17, v0

    move-object/from16 v18, v2

    .end local v0    # "cpimNamespacesVectorOffset":I
    .restart local v17    # "cpimNamespacesVectorOffset":I
    move/from16 v3, v17

    .line 1771
    .end local v17    # "cpimNamespacesVectorOffset":I
    .local v3, "cpimNamespacesVectorOffset":I
    :goto_2
    const/4 v0, -0x1

    .line 1772
    .local v0, "ccParticipantsOffset":I
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mGroupCcList:Ljava/util/Set;

    if-eqz v1, :cond_8

    .line 1773
    iget-object v1, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v16, v0

    .end local v0    # "ccParticipantsOffset":I
    .local v16, "ccParticipantsOffset":I
    const-string v0, "handleSendMessageRequest, params.mGroupCcList="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mGroupCcList:Ljava/util/Set;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1775
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mGroupCcList:Ljava/util/Set;

    iget-object v1, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mGroupCcList:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    invoke-direct {v6, v12, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->getImsUriOffsetArray(Lcom/google/flatbuffers/FlatBufferBuilder;Ljava/lang/Iterable;I)[I

    move-result-object v0

    .line 1776
    .local v0, "ccParticipantsArray":[I
    invoke-static {v12, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->createCcParticipantsVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v1

    move v2, v1

    .end local v16    # "ccParticipantsOffset":I
    .local v1, "ccParticipantsOffset":I
    goto :goto_3

    .line 1772
    .end local v1    # "ccParticipantsOffset":I
    .local v0, "ccParticipantsOffset":I
    :cond_8
    move/from16 v16, v0

    .end local v0    # "ccParticipantsOffset":I
    .restart local v16    # "ccParticipantsOffset":I
    move/from16 v2, v16

    .line 1778
    .end local v16    # "ccParticipantsOffset":I
    .local v2, "ccParticipantsOffset":I
    :goto_3
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mBody:Ljava/lang/String;

    invoke-direct {v6, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v1

    .line 1779
    .local v1, "bodyOffset":I
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mContentType:Ljava/lang/String;

    invoke-direct {v6, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v0

    .line 1780
    .local v0, "contentTypeOffset":I
    const/16 v16, -0x1

    .line 1781
    .local v16, "deviceNameOffset":I
    move-object/from16 v17, v4

    .end local v4    # "cpimNamespacesOffsetIntegers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .local v17, "cpimNamespacesOffsetIntegers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v4, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mDeviceName:Ljava/lang/String;

    if-eqz v4, :cond_9

    .line 1782
    iget-object v4, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mDeviceName:Ljava/lang/String;

    invoke-virtual {v12, v4}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v16

    move/from16 v4, v16

    goto :goto_4

    .line 1781
    :cond_9
    move/from16 v4, v16

    .line 1784
    .end local v16    # "deviceNameOffset":I
    .local v4, "deviceNameOffset":I
    :goto_4
    const/16 v16, -0x1

    .line 1785
    .local v16, "reliableMsgOffset":I
    move-object/from16 v19, v9

    .end local v9    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .local v19, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    iget-object v9, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mReliableMessage:Ljava/lang/String;

    if-eqz v9, :cond_a

    .line 1786
    iget-object v9, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mReliableMessage:Ljava/lang/String;

    invoke-virtual {v12, v9}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v16

    move/from16 v9, v16

    goto :goto_5

    .line 1785
    :cond_a
    move/from16 v9, v16

    .line 1788
    .end local v16    # "reliableMsgOffset":I
    .local v9, "reliableMsgOffset":I
    :goto_5
    const/16 v16, -0x1

    .line 1789
    .local v16, "xmsMsgOffset":I
    move-object/from16 v20, v11

    .end local v11    # "imdnNotification":[I
    .local v20, "imdnNotification":[I
    iget-object v11, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mXmsMessage:Ljava/lang/String;

    if-eqz v11, :cond_b

    .line 1790
    iget-object v11, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mXmsMessage:Ljava/lang/String;

    invoke-virtual {v12, v11}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v16

    move/from16 v11, v16

    goto :goto_6

    .line 1789
    :cond_b
    move/from16 v11, v16

    .line 1793
    .end local v16    # "xmsMsgOffset":I
    .local v11, "xmsMsgOffset":I
    :goto_6
    move/from16 v16, v13

    .end local v13    # "imdnNotiVectorOffset":I
    .local v16, "imdnNotiVectorOffset":I
    iget-object v13, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mUserAlias:Ljava/lang/String;

    if-nez v13, :cond_c

    goto :goto_7

    :cond_c
    iget-object v13, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mUserAlias:Ljava/lang/String;

    move-object/from16 v18, v13

    :goto_7
    move-object/from16 v13, v18

    .line 1794
    .local v13, "userAlias":Ljava/lang/String;
    move/from16 v18, v14

    .end local v14    # "imdnMsgIdOffset":I
    .local v18, "imdnMsgIdOffset":I
    invoke-direct {v6, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v14}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v14

    .line 1796
    .local v14, "userAliasOffset":I
    invoke-static {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->startImMessageParam(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1797
    invoke-static {v12, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->addBody(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1798
    invoke-static {v12, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->addUserAlias(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1799
    invoke-static {v12, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->addContentType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1800
    invoke-static {v12, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->addImdn(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1802
    move/from16 v21, v0

    .end local v0    # "contentTypeOffset":I
    .local v21, "contentTypeOffset":I
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mMaapTrafficType:Ljava/lang/String;

    if-eqz v0, :cond_d

    .line 1803
    invoke-static {v12, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->addCpimNamespaces(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1806
    :cond_d
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mDeviceName:Ljava/lang/String;

    if-eqz v0, :cond_e

    .line 1807
    invoke-static {v12, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->addDeviceName(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1810
    :cond_e
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mReliableMessage:Ljava/lang/String;

    if-eqz v0, :cond_f

    .line 1811
    invoke-static {v12, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->addReliableMessage(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1814
    :cond_f
    iget-boolean v0, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mExtraFt:Z

    invoke-static {v12, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->addExtraFt(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 1816
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mXmsMessage:Ljava/lang/String;

    if-eqz v0, :cond_10

    .line 1817
    invoke-static {v12, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->addXmsMessage(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1821
    :cond_10
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendMessageParams;->mGroupCcList:Ljava/util/Set;

    if-eqz v0, :cond_11

    .line 1822
    invoke-static {v12, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->addCcParticipants(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1825
    :cond_11
    invoke-static {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->endImMessageParam(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v0

    .line 1827
    .local v0, "imMessageParamOffset":I
    invoke-static {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->startBaseSessionData(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1828
    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2400(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/lang/Integer;

    move-result-object v22

    move/from16 v23, v1

    .end local v1    # "bodyOffset":I
    .local v23, "bodyOffset":I
    invoke-virtual/range {v22 .. v22}, Ljava/lang/Integer;->intValue()I

    move-result v1

    move/from16 v22, v2

    .end local v2    # "ccParticipantsOffset":I
    .local v22, "ccParticipantsOffset":I
    int-to-long v1, v1

    invoke-static {v12, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->addSessionHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1829
    invoke-static {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->endBaseSessionData(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 1831
    .local v2, "baseSessionDataOffset":I
    invoke-static {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendImMessage;->startRequestSendImMessage(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1832
    invoke-static {v12, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendImMessage;->addSessionData(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1833
    invoke-static {v12, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendImMessage;->addMessageParam(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1834
    invoke-static {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendImMessage;->endRequestSendImMessage(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 1836
    .local v1, "requestSendImMessageOffset":I
    invoke-static {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1837
    move/from16 v24, v0

    .end local v0    # "imMessageParamOffset":I
    .local v24, "imMessageParamOffset":I
    const/16 v0, 0x1f8

    invoke-static {v12, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1838
    const/16 v0, 0x2b

    invoke-static {v12, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 1839
    invoke-static {v12, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1840
    invoke-static {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v25

    .line 1842
    .local v25, "offset":I
    const/16 v26, 0x1f8

    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mStackResponseHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;

    move/from16 v27, v1

    .end local v1    # "requestSendImMessageOffset":I
    .local v27, "requestSendImMessageOffset":I
    const/4 v1, 0x4

    .line 1843
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v28

    .line 1842
    move-object/from16 v0, p0

    move/from16 v1, v26

    move/from16 v26, v22

    move/from16 v22, v2

    .end local v2    # "baseSessionDataOffset":I
    .local v22, "baseSessionDataOffset":I
    .local v26, "ccParticipantsOffset":I
    move-object v2, v12

    move/from16 v29, v3

    .end local v3    # "cpimNamespacesVectorOffset":I
    .local v29, "cpimNamespacesVectorOffset":I
    move/from16 v3, v25

    move/from16 v30, v4

    .end local v4    # "deviceNameOffset":I
    .local v30, "deviceNameOffset":I
    move-object/from16 v4, v28

    move/from16 v28, v5

    .end local v5    # "imdnParamsOffset":I
    .local v28, "imdnParamsOffset":I
    move-object v5, v10

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 1844
    return-void
.end method

.method private handleSendMessageResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendImMessageResponse;)V
    .locals 6
    .param p1, "response"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendImMessageResponse;

    .line 1847
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleSendMessageResponse()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1849
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendImMessageResponse;->sessionId()J

    move-result-wide v0

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1850
    .local v0, "sessionHandle":Ljava/lang/Integer;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessions:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 1851
    .local v1, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    if-nez v1, :cond_0

    .line 1852
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "handleSendMessageResponse(): no session found sessionHandle="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1854
    return-void

    .line 1856
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendImMessageResponse;->imdnMessageId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$3500(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;Ljava/lang/String;)Landroid/os/Message;

    move-result-object v2

    .line 1857
    .local v2, "sendMessageCallback":Landroid/os/Message;
    if-nez v2, :cond_1

    .line 1858
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "handleSendMessageResponse(): no response callback set. sessionHandle = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " imdnid = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1861
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendImMessageResponse;->imdnMessageId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1858
    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1862
    return-void

    .line 1865
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendImMessageResponse;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateImResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v3

    .line 1866
    .local v3, "result":Lcom/sec/internal/ims/im/event/Result;
    new-instance v4, Lcom/sec/internal/ims/im/event/SendMessageResult;

    invoke-direct {v4, v0, v3}, Lcom/sec/internal/ims/im/event/SendMessageResult;-><init>(Ljava/lang/Object;Lcom/sec/internal/ims/im/event/Result;)V

    invoke-direct {p0, v2, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1867
    const/4 v2, 0x0

    .line 1868
    return-void
.end method

.method private handleSendMessageRevokeInternalResponse(Landroid/os/Message;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendMessageRevokeInternalResponse;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;
    .param p2, "response"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendMessageRevokeInternalResponse;

    .line 1871
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleSendMessageRevokeInternalResponse() msg : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "response : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1872
    if-nez p2, :cond_0

    .line 1873
    return-void

    .line 1874
    :cond_0
    invoke-virtual {p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendMessageRevokeInternalResponse;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateImResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v0

    .line 1875
    .local v0, "result":Lcom/sec/internal/ims/im/event/Result;
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v1

    .line 1876
    .local v1, "imError":Lcom/sec/internal/ims/im/ImError;
    if-eqz p1, :cond_1

    .line 1877
    invoke-direct {p0, p1, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1879
    :cond_1
    return-void
.end method

.method private handleSendMessageRevokeRequest(Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;)V
    .locals 19
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;

    .line 1895
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    iget-object v0, v7, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SendMessageRevokeRequest - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1898
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 1899
    .local v9, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    iget-object v0, v8, Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;->mOwnImsi:Ljava/lang/String;

    const-string v1, "im"

    invoke-virtual {v9, v1, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgentByImsi(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v10

    .line 1901
    .local v10, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    const/4 v0, 0x0

    if-nez v10, :cond_0

    .line 1903
    iget-object v1, v7, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "sendDispositionNotification(): UserAgent not found."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1904
    iget-object v1, v8, Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;->mCallback:Landroid/os/Message;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    invoke-static {v1, v2, v0}, Lcom/sec/internal/ims/util/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Lcom/sec/internal/ims/util/AsyncResult;

    .line 1905
    iget-object v0, v8, Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;->mCallback:Landroid/os/Message;

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 1907
    return-void

    .line 1909
    :cond_0
    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/UserAgent;->getHandle()I

    move-result v11

    .line 1911
    .local v11, "registrationHandle":I
    new-instance v1, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    move-object v12, v1

    .line 1913
    .local v12, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    iget-object v1, v8, Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;->mUri:Lcom/sec/ims/util/ImsUri;

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, v8, Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;->mUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v0}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    move-object v13, v0

    .line 1914
    .local v13, "mUri":Ljava/lang/String;
    iget-object v0, v8, Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;->mImdnId:Ljava/lang/String;

    invoke-direct {v7, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v14

    .line 1915
    .local v14, "imdnIdOffset":I
    invoke-virtual {v12, v13}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v15

    .line 1916
    .local v15, "uriOffset":I
    iget-object v0, v8, Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;->mConversationId:Ljava/lang/String;

    invoke-direct {v7, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v6

    .line 1917
    .local v6, "convIdOffset":I
    iget-object v0, v8, Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;->mContributionId:Ljava/lang/String;

    invoke-direct {v7, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v5

    .line 1918
    .local v5, "contIdOffset":I
    iget-object v0, v8, Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    if-eqz v0, :cond_2

    iget-object v0, v8, Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v0}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_2
    const-string v0, ""

    :goto_1
    invoke-virtual {v12, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v4

    .line 1922
    .local v4, "plUOffset":I
    :try_start_0
    invoke-static {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendMessageRevokeRequest;->startRequestSendMessageRevokeRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1923
    invoke-static {v12, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendMessageRevokeRequest;->addImdnMessageId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1924
    int-to-long v0, v11

    invoke-static {v12, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendMessageRevokeRequest;->addRegistrationHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1925
    const/4 v0, 0x1

    invoke-static {v12, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendMessageRevokeRequest;->addService(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1926
    invoke-static {v12, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendMessageRevokeRequest;->addUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1931
    nop

    .line 1932
    iget-object v0, v8, Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;->mConversationId:Ljava/lang/String;

    if-eqz v0, :cond_3

    .line 1933
    invoke-static {v12, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendMessageRevokeRequest;->addConversationId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1936
    :cond_3
    iget-object v0, v8, Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;->mContributionId:Ljava/lang/String;

    if-eqz v0, :cond_4

    .line 1937
    invoke-static {v12, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendMessageRevokeRequest;->addContributionId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1939
    :cond_4
    iget-object v0, v8, Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    if-eqz v0, :cond_5

    .line 1940
    invoke-static {v12, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendMessageRevokeRequest;->addPreferredLineUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1943
    :cond_5
    invoke-static {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendMessageRevokeRequest;->endRequestSendMessageRevokeRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v0

    .line 1945
    .local v0, "offset":I
    invoke-static {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1946
    const/16 v1, 0x1fd

    invoke-static {v12, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1947
    const/16 v1, 0x62

    invoke-static {v12, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 1948
    invoke-static {v12, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1949
    invoke-static {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v0

    .line 1951
    iget-object v1, v7, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mStackResponseHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;

    const/16 v3, 0x1c

    iget-object v2, v8, Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;->mCallback:Landroid/os/Message;

    .line 1952
    invoke-virtual {v1, v3, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v17

    .line 1951
    move-object/from16 v1, p0

    const/16 v2, 0x1fd

    move-object v3, v12

    move/from16 v16, v4

    .end local v4    # "plUOffset":I
    .local v16, "plUOffset":I
    move v4, v0

    move/from16 v18, v5

    .end local v5    # "contIdOffset":I
    .local v18, "contIdOffset":I
    move-object/from16 v5, v17

    move/from16 v17, v6

    .end local v6    # "convIdOffset":I
    .local v17, "convIdOffset":I
    move-object v6, v10

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 1954
    return-void

    .line 1928
    .end local v0    # "offset":I
    .end local v16    # "plUOffset":I
    .end local v17    # "convIdOffset":I
    .end local v18    # "contIdOffset":I
    .restart local v4    # "plUOffset":I
    .restart local v5    # "contIdOffset":I
    .restart local v6    # "convIdOffset":I
    :catch_0
    move-exception v0

    move/from16 v16, v4

    move/from16 v18, v5

    move/from16 v17, v6

    .line 1929
    .end local v4    # "plUOffset":I
    .end local v5    # "contIdOffset":I
    .end local v6    # "convIdOffset":I
    .local v0, "e":Ljava/lang/NullPointerException;
    .restart local v16    # "plUOffset":I
    .restart local v17    # "convIdOffset":I
    .restart local v18    # "contIdOffset":I
    iget-object v1, v7, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Discard handleSendMessageRevokeRequest() :"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1930
    return-void
.end method

.method private handleSendMessageRevokeResponseNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 8
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 4356
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v0

    const/16 v1, 0x2d

    if-eq v0, v1, :cond_0

    .line 4357
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleSendMessageRevokeResponseNotify(): invalid notify"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4358
    return-void

    .line 4360
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SendMessageRevokeResponse;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SendMessageRevokeResponse;-><init>()V

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SendMessageRevokeResponse;

    .line 4361
    .local v0, "response":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SendMessageRevokeResponse;
    if-nez v0, :cond_1

    .line 4362
    return-void

    .line 4364
    :cond_1
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SendMessageRevokeResponse;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateImResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v1

    .line 4365
    .local v1, "result":Lcom/sec/internal/ims/im/event/Result;
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v3

    .line 4367
    .local v3, "imError":Lcom/sec/internal/ims/im/ImError;
    new-instance v4, Lcom/sec/internal/ims/im/event/MessageRevokeResponse;

    .line 4368
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SendMessageRevokeResponse;->imdnMessageId()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    if-ne v3, v6, :cond_2

    const/4 v6, 0x1

    goto :goto_0

    :cond_2
    const/4 v6, 0x0

    :goto_0
    invoke-direct {v4, v2, v5, v6, v2}, Lcom/sec/internal/ims/im/event/MessageRevokeResponse;-><init>(Lcom/sec/ims/util/ImsUri;Ljava/lang/String;ZLcom/sec/ims/util/ImsUri;)V

    .line 4370
    .local v4, "event":Lcom/sec/internal/ims/im/event/MessageRevokeResponse;
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "handleSendMessageRevokeResponseNotify: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 4371
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSendMessageRevokeResponseRegistransts:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v6, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {v6, v2, v4, v2}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 4372
    return-void
.end method

.method private handleSetMoreInfoToSipUARequest(Ljava/lang/String;I)V
    .locals 11
    .param p1, "info"    # Ljava/lang/String;
    .param p2, "uaHandle"    # I

    .line 3066
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleSetMoreInfoToSipUARequest: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3067
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3068
    return-void

    .line 3072
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 3073
    .local v0, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v7

    .line 3074
    .local v7, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v7, :cond_1

    .line 3075
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleSetMoreInfoToSipUARequest(): User Agent not found!"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3076
    return-void

    .line 3079
    :cond_1
    new-instance v1, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    move-object v8, v1

    .line 3080
    .local v8, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    if-eqz p1, :cond_2

    move-object v1, p1

    goto :goto_0

    :cond_2
    const-string v1, ""

    :goto_0
    invoke-virtual {v8, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v9

    .line 3082
    .local v9, "valueOffset":I
    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestImSetMoreInfoToSipUA;->startRequestImSetMoreInfoToSipUA(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3083
    invoke-static {v8, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestImSetMoreInfoToSipUA;->addValue(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3084
    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestImSetMoreInfoToSipUA;->endRequestImSetMoreInfoToSipUA(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 3086
    .local v1, "offset":I
    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 3087
    const/16 v2, 0x20d

    invoke-static {v8, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3088
    const/16 v2, 0x3b

    invoke-static {v8, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 3089
    invoke-static {v8, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 3090
    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v10

    .line 3092
    .end local v1    # "offset":I
    .local v10, "offset":I
    const/16 v2, 0x20d

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mStackResponseHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;

    const/16 v3, 0x1d

    .line 3093
    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v5

    .line 3092
    move-object v1, p0

    move-object v3, v8

    move v4, v10

    move-object v6, v7

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 3094
    return-void
.end method

.method private handleSetMoreInfoToSipUAResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;)V
    .locals 3
    .param p1, "response"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;

    .line 3140
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleSetMoreInfoToSipUAResponse: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3141
    return-void
.end method

.method private handleStartFtMediaRequest(I)V
    .locals 11
    .param p1, "sessionHandle"    # I

    .line 2731
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleStartFtMediaRequest(): file transdfer session handle = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2734
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mFtSessions:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;

    .line 2736
    .local v0, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 2737
    .local v1, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    iget v2, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mUaHandle:I

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v2

    .line 2738
    .local v2, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v2, :cond_1

    .line 2739
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "handleStartFtMediaRequest(): UserAgent not found. UaHandle = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mUaHandle:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2741
    new-instance v3, Lcom/sec/internal/ims/im/event/FtResult;

    sget-object v4, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    sget-object v5, Lcom/sec/internal/ims/im/event/Result$Type;->ENGINE_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    invoke-static {v4, v5}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v4

    const/4 v5, 0x0

    invoke-direct {v3, v4, v5}, Lcom/sec/internal/ims/im/event/FtResult;-><init>(Lcom/sec/internal/ims/im/event/Result;Ljava/lang/Object;)V

    .line 2743
    .local v3, "result":Lcom/sec/internal/ims/im/event/FtResult;
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mStartCallback:Landroid/os/Message;

    if-eqz v4, :cond_0

    .line 2744
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mStartCallback:Landroid/os/Message;

    invoke-direct {p0, v4, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 2746
    :cond_0
    return-void

    .line 2750
    .end local v3    # "result":Lcom/sec/internal/ims/im/event/FtResult;
    :cond_1
    new-instance v3, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    move-object v9, v3

    .line 2752
    .local v9, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStartMedia;->startRequestStartMedia(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2753
    int-to-long v3, p1

    invoke-static {v9, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStartMedia;->addSessionId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2754
    invoke-static {v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStartMedia;->endRequestStartMedia(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 2756
    .local v3, "offset":I
    invoke-static {v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2757
    const/16 v4, 0x22a

    invoke-static {v9, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2758
    const/16 v4, 0x2a

    invoke-static {v9, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 2759
    invoke-static {v9, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2760
    invoke-static {v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v10

    .line 2762
    .end local v3    # "offset":I
    .local v10, "offset":I
    const/16 v4, 0x22a

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mStackResponseHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;

    const/16 v5, 0x12

    .line 2763
    invoke-virtual {v3, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v7

    .line 2762
    move-object v3, p0

    move-object v5, v9

    move v6, v10

    move-object v8, v2

    invoke-direct/range {v3 .. v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 2764
    return-void
.end method

.method private handleStartFtSessionRequest(Lcom/sec/internal/ims/im/event/SendFtSessionParams;)V
    .locals 43
    .param p1, "sendParams"    # Lcom/sec/internal/ims/im/event/SendFtSessionParams;

    .line 2488
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleStartFtSessionRequest: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2491
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 2492
    .local v8, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mOwnImsi:Ljava/lang/String;

    const-string v1, "ft"

    invoke-virtual {v8, v1, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgentByImsi(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v9

    .line 2493
    .local v9, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    const/4 v0, 0x0

    if-nez v9, :cond_1

    .line 2494
    iget-object v1, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleStartFtSessionRequest(): UserAgent not found."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2495
    new-instance v1, Lcom/sec/internal/ims/im/event/FtResult;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    sget-object v3, Lcom/sec/internal/ims/im/event/Result$Type;->ENGINE_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lcom/sec/internal/ims/im/event/FtResult;-><init>(Lcom/sec/internal/ims/im/event/Result;Ljava/lang/Object;)V

    move-object v0, v1

    .line 2497
    .local v0, "result":Lcom/sec/internal/ims/im/event/FtResult;
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mCallback:Landroid/os/Message;

    if-eqz v1, :cond_0

    .line 2498
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mCallback:Landroid/os/Message;

    invoke-direct {v6, v1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 2500
    :cond_0
    return-void

    .line 2504
    .end local v0    # "result":Lcom/sec/internal/ims/im/event/FtResult;
    :cond_1
    new-instance v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;-><init>(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$1;)V

    move-object v10, v1

    .line 2505
    .local v10, "ftSession":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;
    iget v0, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mMessageId:I

    iput v0, v10, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mId:I

    .line 2506
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mCallback:Landroid/os/Message;

    iput-object v0, v10, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mStartCallback:Landroid/os/Message;

    .line 2507
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mSessionHandleCallback:Landroid/os/Message;

    iput-object v0, v10, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mStartSessionHandleCallback:Landroid/os/Message;

    .line 2508
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mFileTransferID:Ljava/lang/String;

    iput-object v0, v10, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mFileTransferId:Ljava/lang/String;

    .line 2509
    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/UserAgent;->getHandle()I

    move-result v0

    iput v0, v10, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mUaHandle:I

    .line 2510
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mPendingFtSessions:Ljava/util/Map;

    iget-object v1, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mFileTransferID:Ljava/lang/String;

    invoke-interface {v0, v1, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2513
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    move-object v11, v0

    .line 2515
    .local v11, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mFileTransferID:Ljava/lang/String;

    invoke-direct {v6, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v12

    .line 2516
    .local v12, "fileTransferIdOffset":I
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mUserAlias:Ljava/lang/String;

    invoke-direct {v6, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v13

    .line 2517
    .local v13, "userAliasOffset":I
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mPreferredLine:Lcom/sec/ims/util/ImsUri;

    const-string v2, ""

    if-eqz v0, :cond_2

    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mPreferredLine:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v0}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    move-object v0, v2

    :goto_0
    invoke-virtual {v11, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v14

    .line 2518
    .local v14, "preferredLineOffset":I
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mContributionId:Ljava/lang/String;

    invoke-direct {v6, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v15

    .line 2519
    .local v15, "contributionIdOffset":I
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mConversationId:Ljava/lang/String;

    invoke-direct {v6, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v5

    .line 2520
    .local v5, "conversationIdOffset":I
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mInReplyToContributionId:Ljava/lang/String;

    invoke-direct {v6, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v4

    .line 2521
    .local v4, "inReplyToContributionIdOffset":I
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mFileName:Ljava/lang/String;

    invoke-direct {v6, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v3

    .line 2522
    .local v3, "fileNameOffset":I
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mFilePath:Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->adjustFilePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v6, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v0

    .line 2523
    .local v0, "filePathOffset":I
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mContentType:Ljava/lang/String;

    invoke-direct {v6, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v1

    .line 2524
    .local v1, "contentTypeOffset":I
    move-object/from16 v17, v2

    iget-object v2, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mFileFingerPrint:Ljava/lang/String;

    invoke-direct {v6, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v2

    .line 2525
    .local v2, "fileFingerprintOffset":I
    move-object/from16 v18, v8

    .end local v8    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .local v18, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    iget-object v8, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mDeviceName:Ljava/lang/String;

    invoke-direct {v6, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v11, v8}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v8

    .line 2526
    .local v8, "deviceNameOffset":I
    move-object/from16 v19, v10

    .end local v10    # "ftSession":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;
    .local v19, "ftSession":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;
    iget-object v10, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mReliableMessage:Ljava/lang/String;

    invoke-direct {v6, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v11, v10}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v10

    .line 2527
    .local v10, "reliableMessageOffset":I
    move-object/from16 v20, v9

    .end local v9    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .local v20, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    iget-object v9, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mReportMsgParams:Lcom/sec/internal/ims/im/event/SendReportMsgParams;

    if-eqz v9, :cond_3

    .line 2528
    iget-object v9, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mReportMsgParams:Lcom/sec/internal/ims/im/event/SendReportMsgParams;

    invoke-virtual {v9}, Lcom/sec/internal/ims/im/event/SendReportMsgParams;->getSpamFrom()Lcom/sec/ims/util/ImsUri;

    move-result-object v9

    invoke-virtual {v9}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_1

    :cond_3
    move-object/from16 v9, v17

    .line 2527
    :goto_1
    invoke-virtual {v11, v9}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v9

    .line 2529
    .local v9, "spamFromOffset":I
    move/from16 v21, v10

    .end local v10    # "reliableMessageOffset":I
    .local v21, "reliableMessageOffset":I
    iget-object v10, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mReportMsgParams:Lcom/sec/internal/ims/im/event/SendReportMsgParams;

    if-eqz v10, :cond_4

    .line 2530
    iget-object v10, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mReportMsgParams:Lcom/sec/internal/ims/im/event/SendReportMsgParams;

    invoke-virtual {v10}, Lcom/sec/internal/ims/im/event/SendReportMsgParams;->getSpamTo()Lcom/sec/ims/util/ImsUri;

    move-result-object v10

    invoke-virtual {v10}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_2

    :cond_4
    move-object/from16 v10, v17

    .line 2529
    :goto_2
    invoke-virtual {v11, v10}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v10

    .line 2531
    .local v10, "spamToOffset":I
    move/from16 v22, v8

    .end local v8    # "deviceNameOffset":I
    .local v22, "deviceNameOffset":I
    iget-object v8, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mReportMsgParams:Lcom/sec/internal/ims/im/event/SendReportMsgParams;

    if-eqz v8, :cond_5

    .line 2532
    iget-object v8, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mReportMsgParams:Lcom/sec/internal/ims/im/event/SendReportMsgParams;

    invoke-virtual {v8}, Lcom/sec/internal/ims/im/event/SendReportMsgParams;->getSpamDate()Ljava/lang/String;

    move-result-object v8

    goto :goto_3

    :cond_5
    move-object/from16 v8, v17

    .line 2531
    :goto_3
    invoke-virtual {v11, v8}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v8

    .line 2533
    .local v8, "spamDateOffset":I
    move/from16 v23, v2

    .end local v2    # "fileFingerprintOffset":I
    .local v23, "fileFingerprintOffset":I
    iget-object v2, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mImdnId:Ljava/lang/String;

    invoke-virtual {v11, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v2

    .line 2534
    .local v2, "imdnIdOffset":I
    move/from16 v24, v2

    .end local v2    # "imdnIdOffset":I
    .local v24, "imdnIdOffset":I
    iget-object v2, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mDispositionNotification:Ljava/util/Set;

    invoke-static {v2}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateFwImdnNoti(Ljava/util/Set;)[I

    move-result-object v2

    invoke-static {v11, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->createNotiVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v2

    .line 2536
    .local v2, "imdnNotiVectorOffset":I
    move/from16 v25, v2

    .end local v2    # "imdnNotiVectorOffset":I
    .local v25, "imdnNotiVectorOffset":I
    iget-object v2, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mImdnTime:Ljava/util/Date;

    invoke-static {v2}, Lcom/sec/internal/ims/util/Iso8601;->formatMillis(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v2

    .line 2537
    .local v2, "dateTimeOffset":I
    const/16 v26, -0x1

    .local v26, "confUriOffset":I
    const/16 v27, -0x1

    .local v27, "receiversOffset":I
    const/16 v28, -0x1

    .local v28, "baseSessionDataOffset":I
    const/16 v29, -0x1

    .local v29, "imFileAttrOffset":I
    const/16 v30, -0x1

    .line 2538
    .local v30, "iconAttrOffset":I
    const/16 v31, -0x1

    .local v31, "reportMsgHdrOffset":I
    const/16 v32, -0x1

    .local v32, "imdnParamsOffset":I
    const/16 v33, -0x1

    .local v33, "ftPayloadOffset":I
    const/16 v34, -0x1

    .local v34, "rsfsOffset":I
    const/16 v35, -0x1

    .line 2540
    .local v35, "offset":I
    move/from16 v36, v2

    .end local v2    # "dateTimeOffset":I
    .local v36, "dateTimeOffset":I
    iget-object v2, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mConfUri:Lcom/sec/ims/util/ImsUri;

    if-eqz v2, :cond_7

    .line 2541
    iget-object v2, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mConfUri:Lcom/sec/ims/util/ImsUri;

    if-eqz v2, :cond_6

    iget-object v2, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mConfUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v2}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_4

    :cond_6
    move-object/from16 v2, v17

    :goto_4
    invoke-virtual {v11, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v26

    move/from16 v38, v8

    move/from16 v2, v26

    move/from16 v8, v27

    goto :goto_7

    .line 2543
    :cond_7
    iget-object v2, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mRecipients:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [I

    .local v2, "receiversVector":[I
    const/16 v37, 0x0

    .line 2544
    .local v37, "i":I
    move/from16 v38, v8

    .end local v8    # "spamDateOffset":I
    .local v38, "spamDateOffset":I
    iget-object v8, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mRecipients:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_5
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v39

    if-eqz v39, :cond_9

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v39

    check-cast v39, Lcom/sec/ims/util/ImsUri;

    .line 2545
    .local v39, "recipient":Lcom/sec/ims/util/ImsUri;
    add-int/lit8 v40, v37, 0x1

    .end local v37    # "i":I
    .local v40, "i":I
    if-eqz v39, :cond_8

    invoke-virtual/range {v39 .. v39}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v41

    move-object/from16 v42, v41

    move-object/from16 v41, v8

    move-object/from16 v8, v42

    goto :goto_6

    :cond_8
    move-object/from16 v41, v8

    move-object/from16 v8, v17

    :goto_6
    invoke-virtual {v11, v8}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v8

    aput v8, v2, v37

    .line 2546
    .end local v39    # "recipient":Lcom/sec/ims/util/ImsUri;
    move/from16 v37, v40

    move-object/from16 v8, v41

    goto :goto_5

    .line 2547
    .end local v40    # "i":I
    .restart local v37    # "i":I
    :cond_9
    invoke-static {v11, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->createReceiversVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v27

    move/from16 v2, v26

    move/from16 v8, v27

    .line 2550
    .end local v26    # "confUriOffset":I
    .end local v27    # "receiversOffset":I
    .end local v37    # "i":I
    .local v2, "confUriOffset":I
    .local v8, "receiversOffset":I
    :goto_7
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->startBaseSessionData(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2551
    invoke-static {v11, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->addId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2552
    move/from16 v17, v12

    .end local v12    # "fileTransferIdOffset":I
    .local v17, "fileTransferIdOffset":I
    iget-object v12, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mConfUri:Lcom/sec/ims/util/ImsUri;

    const/16 v26, 0x1

    if-eqz v12, :cond_a

    move/from16 v12, v26

    goto :goto_8

    :cond_a
    const/4 v12, 0x0

    :goto_8
    invoke-static {v11, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->addIsConference(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 2554
    iget-object v12, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mConfUri:Lcom/sec/ims/util/ImsUri;

    if-eqz v12, :cond_b

    .line 2555
    invoke-static {v11, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->addSessionUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    goto :goto_9

    .line 2557
    :cond_b
    invoke-static {v11, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->addReceivers(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2560
    :goto_9
    iget-object v12, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mUserAlias:Ljava/lang/String;

    if-eqz v12, :cond_c

    .line 2561
    invoke-static {v11, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->addUserAlias(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2563
    :cond_c
    iget-object v12, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mPreferredLine:Lcom/sec/ims/util/ImsUri;

    if-eqz v12, :cond_d

    .line 2564
    invoke-static {v11, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->addPreferredLineUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2566
    :cond_d
    iget-object v12, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mContributionId:Ljava/lang/String;

    if-eqz v12, :cond_e

    .line 2567
    invoke-static {v11, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->addContributionId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2569
    :cond_e
    iget-object v12, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mConversationId:Ljava/lang/String;

    if-eqz v12, :cond_f

    .line 2570
    invoke-static {v11, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->addConversationId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2572
    :cond_f
    iget-object v12, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mInReplyToContributionId:Ljava/lang/String;

    if-eqz v12, :cond_10

    .line 2573
    invoke-static {v11, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->addInReplyToContributionId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2576
    :cond_10
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->endBaseSessionData(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v12

    .line 2578
    .end local v28    # "baseSessionDataOffset":I
    .local v12, "baseSessionDataOffset":I
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->startImFileAttr(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2579
    invoke-static {v11, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->addName(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2580
    invoke-static {v11, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->addPath(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2581
    invoke-static {v11, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->addContentType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2582
    move/from16 v27, v0

    move/from16 v28, v1

    .end local v0    # "filePathOffset":I
    .end local v1    # "contentTypeOffset":I
    .local v27, "filePathOffset":I
    .local v28, "contentTypeOffset":I
    iget-wide v0, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mFileSize:J

    long-to-int v0, v0

    int-to-long v0, v0

    invoke-static {v11, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->addSize(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2583
    iget-boolean v0, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mIsResuming:Z

    if-eqz v0, :cond_12

    .line 2584
    iget-wide v0, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mTransferredBytes:J

    const-wide/16 v39, 0x1

    add-long v0, v0, v39

    move/from16 v41, v2

    move/from16 v37, v3

    .end local v2    # "confUriOffset":I
    .end local v3    # "fileNameOffset":I
    .local v37, "fileNameOffset":I
    .local v41, "confUriOffset":I
    iget-wide v2, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mFileSize:J

    cmp-long v0, v0, v2

    if-lez v0, :cond_11

    .line 2585
    iget-wide v0, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mFileSize:J

    goto :goto_a

    .line 2586
    :cond_11
    iget-wide v0, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mTransferredBytes:J

    add-long v0, v0, v39

    .line 2584
    :goto_a
    invoke-static {v11, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->addStart(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2587
    iget-wide v0, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mFileSize:J

    invoke-static {v11, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->addEnd(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    goto :goto_b

    .line 2589
    .end local v37    # "fileNameOffset":I
    .end local v41    # "confUriOffset":I
    .restart local v2    # "confUriOffset":I
    .restart local v3    # "fileNameOffset":I
    :cond_12
    move/from16 v41, v2

    move/from16 v37, v3

    .end local v2    # "confUriOffset":I
    .end local v3    # "fileNameOffset":I
    .restart local v37    # "fileNameOffset":I
    .restart local v41    # "confUriOffset":I
    const-wide/16 v0, 0x0

    invoke-static {v11, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->addStart(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2590
    invoke-static {v11, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->addEnd(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2592
    :goto_b
    iget v0, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mTimeDuration:I

    int-to-long v0, v0

    invoke-static {v11, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->addTimeDuration(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2594
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->endImFileAttr(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 2597
    .end local v29    # "imFileAttrOffset":I
    .local v3, "imFileAttrOffset":I
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mThumbPath:Ljava/lang/String;

    if-eqz v0, :cond_15

    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    sget-object v1, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v0, v1, :cond_15

    .line 2599
    const-string v0, ""

    .line 2600
    .local v0, "mimetype":Ljava/lang/String;
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mThumbPath:Ljava/lang/String;

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    .line 2601
    .local v1, "extPos":I
    if-ltz v1, :cond_13

    .line 2602
    iget-object v2, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mThumbPath:Ljava/lang/String;

    move-object/from16 v29, v0

    .end local v0    # "mimetype":Ljava/lang/String;
    .local v29, "mimetype":Ljava/lang/String;
    add-int/lit8 v0, v1, 0x1

    move/from16 v39, v1

    .end local v1    # "extPos":I
    .local v39, "extPos":I
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mThumbPath:Ljava/lang/String;

    .line 2603
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    .line 2602
    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 2604
    .local v0, "extension":Ljava/lang/String;
    invoke-static {v0}, Lcom/sec/internal/ims/translate/ContentTypeTranslator;->isTranslationDefined(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_14

    .line 2605
    invoke-static {v0}, Lcom/sec/internal/ims/translate/ContentTypeTranslator;->translate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .end local v29    # "mimetype":Ljava/lang/String;
    .local v1, "mimetype":Ljava/lang/String;
    goto :goto_c

    .line 2601
    .end local v39    # "extPos":I
    .local v0, "mimetype":Ljava/lang/String;
    .local v1, "extPos":I
    :cond_13
    move-object/from16 v29, v0

    move/from16 v39, v1

    .line 2609
    .end local v0    # "mimetype":Ljava/lang/String;
    .end local v1    # "extPos":I
    .restart local v29    # "mimetype":Ljava/lang/String;
    .restart local v39    # "extPos":I
    :cond_14
    move-object/from16 v1, v29

    .end local v29    # "mimetype":Ljava/lang/String;
    .local v1, "mimetype":Ljava/lang/String;
    :goto_c
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mThumbPath:Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->adjustFilePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v6, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v0

    .line 2610
    .end local v27    # "filePathOffset":I
    .local v0, "filePathOffset":I
    invoke-direct {v6, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v2

    .line 2612
    .end local v28    # "contentTypeOffset":I
    .local v2, "contentTypeOffset":I
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->startImFileAttr(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2613
    invoke-static {v11, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->addPath(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2614
    invoke-static {v11, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->addContentType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2615
    move/from16 v27, v0

    .end local v0    # "filePathOffset":I
    .restart local v27    # "filePathOffset":I
    new-instance v0, Ljava/io/File;

    move-object/from16 v29, v1

    .end local v1    # "mimetype":Ljava/lang/String;
    .restart local v29    # "mimetype":Ljava/lang/String;
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mThumbPath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    invoke-static {v11, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->addSize(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2617
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->endImFileAttr(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v30

    move/from16 v28, v2

    move/from16 v2, v30

    goto :goto_d

    .line 2622
    .end local v2    # "contentTypeOffset":I
    .end local v29    # "mimetype":Ljava/lang/String;
    .end local v39    # "extPos":I
    .restart local v28    # "contentTypeOffset":I
    :cond_15
    move/from16 v2, v30

    .end local v30    # "iconAttrOffset":I
    .local v2, "iconAttrOffset":I
    :goto_d
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ReportMessageHdr;->startReportMessageHdr(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2623
    invoke-static {v11, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ReportMessageHdr;->addSpamFrom(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2624
    invoke-static {v11, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ReportMessageHdr;->addSpamTo(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2625
    move/from16 v1, v38

    .end local v38    # "spamDateOffset":I
    .local v1, "spamDateOffset":I
    invoke-static {v11, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ReportMessageHdr;->addSpamDate(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2627
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ReportMessageHdr;->endReportMessageHdr(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v0

    .line 2628
    .end local v31    # "reportMsgHdrOffset":I
    .local v0, "reportMsgHdrOffset":I
    nop

    .end local v1    # "spamDateOffset":I
    .restart local v38    # "spamDateOffset":I
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mReportMsgParams:Lcom/sec/internal/ims/im/event/SendReportMsgParams;

    if-eqz v1, :cond_16

    .line 2629
    iget-object v1, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    move/from16 v29, v4

    .end local v4    # "inReplyToContributionIdOffset":I
    .local v29, "inReplyToContributionIdOffset":I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v30, v5

    .end local v5    # "conversationIdOffset":I
    .local v30, "conversationIdOffset":I
    const-string v5, "andleStartFtSessionRequest, mReportMsgParams="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mReportMsgParams:Lcom/sec/internal/ims/im/event/SendReportMsgParams;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_e

    .line 2628
    .end local v29    # "inReplyToContributionIdOffset":I
    .end local v30    # "conversationIdOffset":I
    .restart local v4    # "inReplyToContributionIdOffset":I
    .restart local v5    # "conversationIdOffset":I
    :cond_16
    move/from16 v29, v4

    move/from16 v30, v5

    .line 2633
    .end local v4    # "inReplyToContributionIdOffset":I
    .end local v5    # "conversationIdOffset":I
    .restart local v29    # "inReplyToContributionIdOffset":I
    .restart local v30    # "conversationIdOffset":I
    :goto_e
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->startImdnParams(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2634
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mImdnId:Ljava/lang/String;

    if-eqz v1, :cond_17

    .line 2635
    move/from16 v4, v24

    .end local v24    # "imdnIdOffset":I
    .local v4, "imdnIdOffset":I
    invoke-static {v11, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->addMessageId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    goto :goto_f

    .line 2634
    .end local v4    # "imdnIdOffset":I
    .restart local v24    # "imdnIdOffset":I
    :cond_17
    move/from16 v4, v24

    .line 2638
    .end local v24    # "imdnIdOffset":I
    .restart local v4    # "imdnIdOffset":I
    :goto_f
    move/from16 v5, v25

    .end local v25    # "imdnNotiVectorOffset":I
    .local v5, "imdnNotiVectorOffset":I
    invoke-static {v11, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->addNoti(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2639
    move/from16 v1, v36

    .end local v36    # "dateTimeOffset":I
    .local v1, "dateTimeOffset":I
    invoke-static {v11, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->addDatetime(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2640
    nop

    .end local v1    # "dateTimeOffset":I
    .restart local v36    # "dateTimeOffset":I
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->endImdnParams(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 2642
    .end local v32    # "imdnParamsOffset":I
    .local v1, "imdnParamsOffset":I
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->startFtPayloadParam(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2643
    move/from16 v24, v4

    .end local v4    # "imdnIdOffset":I
    .restart local v24    # "imdnIdOffset":I
    iget-object v4, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    .end local v5    # "imdnNotiVectorOffset":I
    .restart local v25    # "imdnNotiVectorOffset":I
    sget-object v5, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v4, v5, :cond_18

    move/from16 v4, v26

    goto :goto_10

    :cond_18
    const/4 v4, 0x0

    :goto_10
    invoke-static {v11, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->addIsPush(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 2644
    iget-boolean v4, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mExtraFt:Z

    invoke-static {v11, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->addExtraFt(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 2645
    iget-boolean v4, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mIsPublicAccountMsg:Z

    invoke-static {v11, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->addIsPublicAccountMsg(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 2646
    move/from16 v4, v23

    .end local v23    # "fileFingerprintOffset":I
    .local v4, "fileFingerprintOffset":I
    invoke-static {v11, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->addFileFingerPrint(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2648
    iget-object v5, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mDeviceName:Ljava/lang/String;

    if-eqz v5, :cond_19

    .line 2649
    move/from16 v5, v22

    .end local v22    # "deviceNameOffset":I
    .local v5, "deviceNameOffset":I
    invoke-static {v11, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->addDeviceName(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    goto :goto_11

    .line 2648
    .end local v5    # "deviceNameOffset":I
    .restart local v22    # "deviceNameOffset":I
    :cond_19
    move/from16 v5, v22

    .line 2651
    .end local v22    # "deviceNameOffset":I
    .restart local v5    # "deviceNameOffset":I
    :goto_11
    move/from16 v23, v4

    .end local v4    # "fileFingerprintOffset":I
    .restart local v23    # "fileFingerprintOffset":I
    iget-object v4, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mReliableMessage:Ljava/lang/String;

    if-eqz v4, :cond_1a

    .line 2652
    move/from16 v4, v21

    .end local v21    # "reliableMessageOffset":I
    .local v4, "reliableMessageOffset":I
    invoke-static {v11, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->addReliableMessage(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    goto :goto_12

    .line 2651
    .end local v4    # "reliableMessageOffset":I
    .restart local v21    # "reliableMessageOffset":I
    :cond_1a
    move/from16 v4, v21

    .line 2655
    .end local v21    # "reliableMessageOffset":I
    .restart local v4    # "reliableMessageOffset":I
    :goto_12
    invoke-static {v11, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->addFileAttr(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2657
    move/from16 v16, v3

    .end local v3    # "imFileAttrOffset":I
    .local v16, "imFileAttrOffset":I
    iget-object v3, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mThumbPath:Ljava/lang/String;

    if-eqz v3, :cond_1b

    iget-object v3, v7, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    move/from16 v21, v4

    .end local v4    # "reliableMessageOffset":I
    .restart local v21    # "reliableMessageOffset":I
    sget-object v4, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v3, v4, :cond_1c

    .line 2659
    invoke-static {v11, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->addIconAttr(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    goto :goto_13

    .line 2657
    .end local v21    # "reliableMessageOffset":I
    .restart local v4    # "reliableMessageOffset":I
    :cond_1b
    move/from16 v21, v4

    .line 2662
    .end local v4    # "reliableMessageOffset":I
    .restart local v21    # "reliableMessageOffset":I
    :cond_1c
    :goto_13
    invoke-static {v11, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->addImdn(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2664
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->endFtPayloadParam(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v4

    .line 2666
    .end local v33    # "ftPayloadOffset":I
    .local v4, "ftPayloadOffset":I
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStartFtSession;->startRequestStartFtSession(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2667
    invoke-virtual/range {v20 .. v20}, Lcom/sec/internal/ims/imsservice/UserAgent;->getHandle()I

    move-result v3

    move/from16 v26, v1

    move/from16 v22, v2

    .end local v1    # "imdnParamsOffset":I
    .end local v2    # "iconAttrOffset":I
    .local v22, "iconAttrOffset":I
    .local v26, "imdnParamsOffset":I
    int-to-long v1, v3

    invoke-static {v11, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStartFtSession;->addRegistrationHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2668
    invoke-static {v11, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStartFtSession;->addSessionData(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2669
    invoke-static {v11, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStartFtSession;->addReportData(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2670
    invoke-static {v11, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStartFtSession;->addPayload(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2671
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStartFtSession;->endRequestStartFtSession(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 2673
    .end local v34    # "rsfsOffset":I
    .local v3, "rsfsOffset":I
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2674
    const/16 v1, 0x226

    invoke-static {v11, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2675
    const/16 v1, 0x2e

    invoke-static {v11, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 2676
    invoke-static {v11, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2678
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v31

    .line 2680
    .end local v35    # "offset":I
    .local v31, "offset":I
    iget-object v2, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mStackResponseHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;

    const/16 v1, 0x8

    .line 2681
    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v33

    .line 2680
    move/from16 v34, v0

    .end local v0    # "reportMsgHdrOffset":I
    .local v34, "reportMsgHdrOffset":I
    move-object/from16 v0, p0

    move/from16 v32, v26

    move/from16 v2, v36

    move/from16 v26, v38

    const/16 v1, 0x226

    .end local v36    # "dateTimeOffset":I
    .end local v38    # "spamDateOffset":I
    .local v2, "dateTimeOffset":I
    .local v26, "spamDateOffset":I
    .restart local v32    # "imdnParamsOffset":I
    move/from16 v36, v22

    move/from16 v22, v23

    move/from16 v23, v24

    move/from16 v24, v25

    move/from16 v35, v41

    move/from16 v25, v2

    .end local v2    # "dateTimeOffset":I
    .end local v41    # "confUriOffset":I
    .local v22, "fileFingerprintOffset":I
    .local v23, "imdnIdOffset":I
    .local v24, "imdnNotiVectorOffset":I
    .local v25, "dateTimeOffset":I
    .local v35, "confUriOffset":I
    .local v36, "iconAttrOffset":I
    move-object v2, v11

    move/from16 v38, v3

    move/from16 v42, v37

    move/from16 v37, v16

    move/from16 v16, v42

    .end local v3    # "rsfsOffset":I
    .local v16, "fileNameOffset":I
    .local v37, "imFileAttrOffset":I
    .local v38, "rsfsOffset":I
    move/from16 v3, v31

    move/from16 v39, v4

    move/from16 v42, v29

    move/from16 v29, v21

    move/from16 v21, v42

    .end local v4    # "ftPayloadOffset":I
    .local v21, "inReplyToContributionIdOffset":I
    .local v29, "reliableMessageOffset":I
    .local v39, "ftPayloadOffset":I
    move-object/from16 v4, v33

    move/from16 v33, v5

    .end local v5    # "deviceNameOffset":I
    .local v33, "deviceNameOffset":I
    move-object/from16 v5, v20

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 2682
    return-void
.end method

.method private handleStartFtSessionResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;)V
    .locals 8
    .param p1, "response"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;

    .line 2685
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;->sessionHandle()J

    move-result-wide v0

    long-to-int v0, v0

    .line 2686
    .local v0, "sessionHandle":I
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;->fwSessionId()Ljava/lang/String;

    move-result-object v1

    .line 2689
    .local v1, "fileTransferId":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateFtResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v2

    .line 2691
    .local v2, "reason":Lcom/sec/internal/ims/im/event/Result;
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "handleStartFtSessionResponse(): sessionHandle = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", FT id = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", error = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2696
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mPendingFtSessions:Ljava/util/Map;

    invoke-interface {v4, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;

    .line 2697
    .local v4, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;
    if-nez v4, :cond_0

    .line 2698
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v5, "handleStartFtSessionResponse: cannot find session!"

    invoke-static {v3, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2699
    return-void

    .line 2703
    :cond_0
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v5

    sget-object v6, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    if-ne v5, v6, :cond_2

    .line 2706
    iput v0, v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mHandle:I

    .line 2707
    iget-object v5, v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mStartSessionHandleCallback:Landroid/os/Message;

    if-eqz v5, :cond_1

    .line 2708
    iget-object v5, v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mStartSessionHandleCallback:Landroid/os/Message;

    new-instance v6, Lcom/sec/internal/ims/im/event/FtResult;

    .line 2709
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-direct {v6, v2, v7}, Lcom/sec/internal/ims/im/event/FtResult;-><init>(Lcom/sec/internal/ims/im/event/Result;Ljava/lang/Object;)V

    .line 2708
    invoke-direct {p0, v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 2710
    iput-object v3, v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mStartSessionHandleCallback:Landroid/os/Message;

    .line 2712
    :cond_1
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mFtSessions:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2716
    iget-object v3, v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mCancelParams:Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    if-eqz v3, :cond_3

    .line 2717
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v5, "handleStartFtSessionResponse(): send postponed cancel request"

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2718
    invoke-direct {p0, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendFtCancelRequestToStack(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;)V

    goto :goto_0

    .line 2722
    :cond_2
    iget-object v5, v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mStartCallback:Landroid/os/Message;

    if-eqz v5, :cond_3

    .line 2723
    iget-object v5, v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mStartCallback:Landroid/os/Message;

    new-instance v6, Lcom/sec/internal/ims/im/event/FtResult;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-direct {v6, v2, v7}, Lcom/sec/internal/ims/im/event/FtResult;-><init>(Lcom/sec/internal/ims/im/event/Result;Ljava/lang/Object;)V

    invoke-direct {p0, v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 2724
    iput-object v3, v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mStartCallback:Landroid/os/Message;

    .line 2728
    :cond_3
    :goto_0
    return-void
.end method

.method private handleStartImSessionRequest(Lcom/sec/internal/ims/im/event/StartImSessionParams;)V
    .locals 40
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/StartImSessionParams;

    .line 872
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleStartImSessionRequest: params = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 873
    const-string v0, ""

    .line 874
    .local v0, "fwSessionId":Ljava/lang/String;
    const/4 v1, 0x0

    .line 875
    .local v1, "isError":Z
    iget-object v2, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mSynchronousCallback:Landroid/os/Message;

    if-eqz v2, :cond_0

    .line 876
    iget-object v2, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mSynchronousCallback:Landroid/os/Message;

    iget-object v2, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v0, v2

    check-cast v0, Ljava/lang/String;

    move-object v8, v0

    goto :goto_0

    .line 878
    :cond_0
    const/4 v1, 0x1

    move-object v8, v0

    .line 882
    .end local v0    # "fwSessionId":Ljava/lang/String;
    .local v8, "fwSessionId":Ljava/lang/String;
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 883
    .local v9, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mOwnImsi:Ljava/lang/String;

    const-string v2, "im"

    invoke-virtual {v9, v2, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgentByImsi(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v10

    .line 884
    .local v10, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v10, :cond_1

    .line 885
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleStartImSessionRequest(): UserAgent not found."

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 886
    const/4 v1, 0x1

    .line 890
    :cond_1
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mReceivers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_2

    .line 891
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v3, "handleStartImSessionRequest(): receiver.size() = 0 !"

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 892
    const/4 v1, 0x1

    move v11, v1

    goto :goto_1

    .line 893
    :cond_2
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mReceivers:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_3

    .line 894
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v3, "handleStartImSessionRequest(): null receiver!"

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 895
    const/4 v1, 0x1

    move v11, v1

    goto :goto_1

    .line 893
    :cond_3
    move v11, v1

    .line 898
    .end local v1    # "isError":Z
    .local v11, "isError":Z
    :goto_1
    if-eqz v11, :cond_7

    .line 899
    sget-object v0, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    .line 900
    .local v0, "imError":Lcom/sec/internal/ims/im/ImError;
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mSynchronousCallback:Landroid/os/Message;

    const/4 v2, 0x0

    if-eqz v1, :cond_4

    .line 901
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mSynchronousCallback:Landroid/os/Message;

    invoke-direct {v6, v1, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 902
    iput-object v2, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mSynchronousCallback:Landroid/os/Message;

    .line 904
    :cond_4
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mCallback:Landroid/os/Message;

    if-eqz v1, :cond_5

    .line 905
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mCallback:Landroid/os/Message;

    new-instance v3, Lcom/sec/internal/ims/im/event/StartImSessionResult;

    sget-object v4, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    sget-object v5, Lcom/sec/internal/ims/im/event/Result$Type;->ENGINE_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 906
    invoke-static {v4, v5}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v4

    invoke-direct {v3, v4, v2, v8}, Lcom/sec/internal/ims/im/event/StartImSessionResult;-><init>(Lcom/sec/internal/ims/im/event/Result;Lcom/sec/ims/util/ImsUri;Ljava/lang/Object;)V

    .line 905
    invoke-direct {v6, v1, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 908
    iput-object v2, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mCallback:Landroid/os/Message;

    .line 910
    :cond_5
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mSendMessageParams:Lcom/sec/internal/ims/im/event/SendMessageParams;

    if-eqz v1, :cond_6

    iget-object v1, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mSendMessageParams:Lcom/sec/internal/ims/im/event/SendMessageParams;

    iget-object v1, v1, Lcom/sec/internal/ims/im/event/SendMessageParams;->mCallback:Landroid/os/Message;

    if-eqz v1, :cond_6

    .line 911
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mSendMessageParams:Lcom/sec/internal/ims/im/event/SendMessageParams;

    iget-object v1, v1, Lcom/sec/internal/ims/im/event/SendMessageParams;->mCallback:Landroid/os/Message;

    new-instance v3, Lcom/sec/internal/ims/im/event/SendMessageResult;

    sget-object v4, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    sget-object v5, Lcom/sec/internal/ims/im/event/Result$Type;->ENGINE_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 913
    invoke-static {v4, v5}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v4

    invoke-direct {v3, v8, v4}, Lcom/sec/internal/ims/im/event/SendMessageResult;-><init>(Ljava/lang/Object;Lcom/sec/internal/ims/im/event/Result;)V

    .line 911
    invoke-direct {v6, v1, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 914
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mSendMessageParams:Lcom/sec/internal/ims/im/event/SendMessageParams;

    iput-object v2, v1, Lcom/sec/internal/ims/im/event/SendMessageParams;->mCallback:Landroid/os/Message;

    .line 916
    :cond_6
    return-void

    .line 921
    .end local v0    # "imError":Lcom/sec/internal/ims/im/ImError;
    :cond_7
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    iget-object v13, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mChatId:Ljava/lang/String;

    iget-object v14, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mCallback:Landroid/os/Message;

    iget-object v15, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mSynchronousCallback:Landroid/os/Message;

    iget-object v1, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mDedicatedBearerCallback:Landroid/os/Message;

    const/16 v17, 0x0

    .line 923
    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/UserAgent;->getHandle()I

    move-result v18

    const/16 v19, 0x0

    move-object v12, v0

    move-object/from16 v16, v1

    invoke-direct/range {v12 .. v19}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;-><init>(Ljava/lang/String;Landroid/os/Message;Landroid/os/Message;Landroid/os/Message;ZILcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$1;)V

    .line 924
    .local v12, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mPendingSessions:Ljava/util/Map;

    invoke-interface {v0, v8, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 927
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    invoke-direct {v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    move-object v13, v0

    .line 929
    .local v13, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mReceivers:Ljava/util/List;

    iget-object v1, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mReceivers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v6, v13, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->getImsUriOffsetArray(Lcom/google/flatbuffers/FlatBufferBuilder;Ljava/lang/Iterable;I)[I

    move-result-object v0

    invoke-static {v13, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->createReceiversVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v14

    .line 930
    .local v14, "receiversVectorOffset":I
    const-string v0, ""

    if-eqz v8, :cond_8

    move-object v1, v8

    goto :goto_2

    :cond_8
    move-object v1, v0

    :goto_2
    invoke-virtual {v13, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v15

    .line 931
    .local v15, "fwSessionIdOffset":I
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mSdpContentType:Ljava/lang/String;

    if-eqz v1, :cond_9

    iget-object v1, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mSdpContentType:Ljava/lang/String;

    goto :goto_3

    :cond_9
    move-object v1, v0

    :goto_3
    invoke-virtual {v13, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v5

    .line 932
    .local v5, "contentTypeOffset":I
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mUserAlias:Ljava/lang/String;

    if-eqz v1, :cond_a

    iget-object v1, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mUserAlias:Ljava/lang/String;

    goto :goto_4

    :cond_a
    move-object v1, v0

    :goto_4
    invoke-virtual {v13, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v4

    .line 933
    .local v4, "userAliasOffset":I
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mContributionId:Ljava/lang/String;

    if-eqz v1, :cond_b

    iget-object v1, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mContributionId:Ljava/lang/String;

    goto :goto_5

    :cond_b
    move-object v1, v0

    :goto_5
    invoke-virtual {v13, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v3

    .line 934
    .local v3, "contributionIdOffset":I
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mConversationId:Ljava/lang/String;

    if-eqz v1, :cond_c

    iget-object v1, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mConversationId:Ljava/lang/String;

    goto :goto_6

    :cond_c
    move-object v1, v0

    :goto_6
    invoke-virtual {v13, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v1

    .line 935
    .local v1, "conversationIdOffset":I
    iget-object v2, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mInReplyToContributionId:Ljava/lang/String;

    if-eqz v2, :cond_d

    iget-object v2, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mInReplyToContributionId:Ljava/lang/String;

    goto :goto_7

    :cond_d
    move-object v2, v0

    :goto_7
    invoke-virtual {v13, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v2

    .line 936
    .local v2, "inReplyToContributionIdOffset":I
    move-object/from16 v17, v0

    iget-object v0, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mPrevContributionId:Ljava/lang/String;

    if-eqz v0, :cond_e

    iget-object v0, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mPrevContributionId:Ljava/lang/String;

    goto :goto_8

    :cond_e
    move-object/from16 v0, v17

    :goto_8
    invoke-virtual {v13, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v0

    .line 937
    .local v0, "sessionReplacesOffset":I
    move-object/from16 v18, v8

    .end local v8    # "fwSessionId":Ljava/lang/String;
    .local v18, "fwSessionId":Ljava/lang/String;
    iget-object v8, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mPreferredLine:Lcom/sec/ims/util/ImsUri;

    if-eqz v8, :cond_f

    iget-object v8, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mPreferredLine:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v8}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_9

    :cond_f
    move-object/from16 v8, v17

    :goto_9
    invoke-virtual {v13, v8}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v8

    .line 938
    .local v8, "prefferedLineOffset":I
    move-object/from16 v19, v9

    .end local v9    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .local v19, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    iget-object v9, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mServiceId:Ljava/lang/String;

    if-eqz v9, :cond_10

    iget-object v9, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mServiceId:Ljava/lang/String;

    goto :goto_a

    :cond_10
    move-object/from16 v9, v17

    :goto_a
    invoke-virtual {v13, v9}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v9

    .line 940
    .local v9, "serviceIdOffset":I
    invoke-static {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->startBaseSessionData(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 941
    invoke-static {v13, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->addId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 942
    move/from16 v20, v11

    .end local v11    # "isError":Z
    .local v20, "isError":Z
    iget-boolean v11, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mIsConf:Z

    invoke-static {v13, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->addIsConference(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 943
    iget-boolean v11, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mIsChatbotParticipant:Z

    invoke-static {v13, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->addIsChatbotParticipant(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 945
    invoke-static {v13, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->addSdpContentType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 947
    invoke-static {v13, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->addReceivers(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 950
    iget-object v11, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mUserAlias:Ljava/lang/String;

    if-eqz v11, :cond_11

    .line 951
    invoke-static {v13, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->addUserAlias(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 953
    :cond_11
    iget-object v11, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mContributionId:Ljava/lang/String;

    if-eqz v11, :cond_12

    .line 954
    invoke-static {v13, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->addContributionId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 956
    :cond_12
    iget-object v11, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mConversationId:Ljava/lang/String;

    if-eqz v11, :cond_13

    .line 957
    invoke-static {v13, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->addConversationId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 959
    :cond_13
    iget-object v11, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mInReplyToContributionId:Ljava/lang/String;

    if-eqz v11, :cond_14

    .line 960
    invoke-static {v13, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->addInReplyToContributionId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 962
    :cond_14
    iget-object v11, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mPrevContributionId:Ljava/lang/String;

    if-eqz v11, :cond_15

    .line 963
    invoke-static {v13, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->addSessionReplaces(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 966
    :cond_15
    iget-object v11, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mPreferredLine:Lcom/sec/ims/util/ImsUri;

    if-eqz v11, :cond_16

    .line 967
    invoke-static {v13, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->addPreferredLineUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 970
    :cond_16
    iget-object v11, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mServiceId:Ljava/lang/String;

    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_17

    .line 971
    invoke-static {v13, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->addServiceId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 974
    :cond_17
    invoke-static {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->endBaseSessionData(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v11

    .line 976
    .local v11, "baseSessionDataOffset":I
    const/16 v21, -0x1

    .local v21, "acceptTypesOffset":I
    const/16 v22, -0x1

    .line 977
    .local v22, "acceptWrappedTypesOffset":I
    move/from16 v23, v0

    .end local v0    # "sessionReplacesOffset":I
    .local v23, "sessionReplacesOffset":I
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mAcceptTypes:Ljava/util/List;

    if-eqz v0, :cond_18

    iget-object v0, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mAcceptTypes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_18

    .line 978
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mAcceptTypes:Ljava/util/List;

    move/from16 v24, v1

    .end local v1    # "conversationIdOffset":I
    .local v24, "conversationIdOffset":I
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mAcceptTypes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v6, v13, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->getStringOffsetArray(Lcom/google/flatbuffers/FlatBufferBuilder;Ljava/lang/Iterable;I)[I

    move-result-object v0

    .line 979
    .local v0, "acceptTypesListOffset":[I
    invoke-static {v13, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImSessionParam;->createAcceptTypesVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v21

    move/from16 v1, v21

    goto :goto_b

    .line 977
    .end local v0    # "acceptTypesListOffset":[I
    .end local v24    # "conversationIdOffset":I
    .restart local v1    # "conversationIdOffset":I
    :cond_18
    move/from16 v24, v1

    .line 981
    .end local v1    # "conversationIdOffset":I
    .restart local v24    # "conversationIdOffset":I
    move/from16 v1, v21

    .end local v21    # "acceptTypesOffset":I
    .local v1, "acceptTypesOffset":I
    :goto_b
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mAcceptWrappedTypes:Ljava/util/List;

    if-eqz v0, :cond_19

    iget-object v0, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mAcceptWrappedTypes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_19

    .line 982
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mAcceptWrappedTypes:Ljava/util/List;

    move/from16 v21, v2

    .end local v2    # "inReplyToContributionIdOffset":I
    .local v21, "inReplyToContributionIdOffset":I
    iget-object v2, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mAcceptWrappedTypes:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v6, v13, v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->getStringOffsetArray(Lcom/google/flatbuffers/FlatBufferBuilder;Ljava/lang/Iterable;I)[I

    move-result-object v0

    .line 983
    .local v0, "acceptWrappedTypesListOffset":[I
    invoke-static {v13, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImSessionParam;->createAcceptWrappedTypesVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v22

    move/from16 v2, v22

    goto :goto_c

    .line 981
    .end local v0    # "acceptWrappedTypesListOffset":[I
    .end local v21    # "inReplyToContributionIdOffset":I
    .restart local v2    # "inReplyToContributionIdOffset":I
    :cond_19
    move/from16 v21, v2

    .line 986
    .end local v2    # "inReplyToContributionIdOffset":I
    .restart local v21    # "inReplyToContributionIdOffset":I
    move/from16 v2, v22

    .end local v22    # "acceptWrappedTypesOffset":I
    .local v2, "acceptWrappedTypesOffset":I
    :goto_c
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mSubject:Ljava/lang/String;

    if-eqz v0, :cond_1a

    iget-object v0, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mSubject:Ljava/lang/String;

    goto :goto_d

    :cond_1a
    move-object/from16 v0, v17

    :goto_d
    invoke-virtual {v13, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v0

    .line 988
    .local v0, "subjectOffset":I
    invoke-static {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImSessionParam;->startImSessionParam(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 989
    move/from16 v22, v3

    .end local v3    # "contributionIdOffset":I
    .local v22, "contributionIdOffset":I
    iget-boolean v3, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mIsRejoin:Z

    invoke-static {v13, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImSessionParam;->addIsRejoin(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 990
    iget-boolean v3, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mIsClosedGroupChat:Z

    invoke-static {v13, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImSessionParam;->addIsClosedGroupchat(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 991
    iget-boolean v3, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mIsInviteForBye:Z

    invoke-static {v13, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImSessionParam;->addIsInviteforbye(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 992
    iget-boolean v3, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mIsGeolocationPush:Z

    invoke-static {v13, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImSessionParam;->addIsGeolocationPush(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 995
    iget-object v3, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mSubject:Ljava/lang/String;

    if-eqz v3, :cond_1b

    .line 996
    invoke-static {v13, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImSessionParam;->addSubject(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 999
    :cond_1b
    iget-object v3, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mAcceptTypes:Ljava/util/List;

    if-eqz v3, :cond_1c

    iget-object v3, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mAcceptTypes:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1c

    .line 1000
    invoke-static {v13, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImSessionParam;->addAcceptTypes(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1003
    :cond_1c
    iget-object v3, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mServiceId:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    move/from16 v25, v0

    .end local v0    # "subjectOffset":I
    .local v25, "subjectOffset":I
    const/4 v0, 0x1

    if-nez v3, :cond_1d

    .line 1004
    invoke-static {v13, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImSessionParam;->addIsExtension(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 1007
    :cond_1d
    iget-object v3, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mAcceptWrappedTypes:Ljava/util/List;

    if-eqz v3, :cond_1e

    iget-object v3, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mAcceptWrappedTypes:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1e

    .line 1008
    invoke-static {v13, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImSessionParam;->addAcceptWrappedTypes(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1011
    :cond_1e
    invoke-static {v13, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImSessionParam;->addBaseSessionData(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1012
    invoke-static {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImSessionParam;->endImSessionParam(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 1013
    .local v3, "imSessionParamOffset":I
    const/16 v26, -0x1

    .line 1015
    .local v26, "imMessageParamOffset":I
    move/from16 v27, v1

    .end local v1    # "acceptTypesOffset":I
    .local v27, "acceptTypesOffset":I
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mSendMessageParams:Lcom/sec/internal/ims/im/event/SendMessageParams;

    .line 1017
    .local v1, "msgParams":Lcom/sec/internal/ims/im/event/SendMessageParams;
    if-eqz v1, :cond_29

    .line 1018
    const-string v0, ";charset=UTF-8"

    .line 1019
    .local v0, "charSet":Ljava/lang/String;
    new-instance v29, Ljava/util/ArrayList;

    invoke-direct/range {v29 .. v29}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v30, v29

    .line 1020
    .local v30, "cpimNamespacesOffsetIntegers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    move/from16 v29, v2

    .end local v2    # "acceptWrappedTypesOffset":I
    .local v29, "acceptWrappedTypesOffset":I
    iget-object v2, v1, Lcom/sec/internal/ims/im/event/SendMessageParams;->mContentType:Ljava/lang/String;

    if-eqz v2, :cond_1f

    iget-object v2, v1, Lcom/sec/internal/ims/im/event/SendMessageParams;->mContentType:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1f

    iget-object v2, v1, Lcom/sec/internal/ims/im/event/SendMessageParams;->mContentType:Ljava/lang/String;

    move/from16 v31, v4

    .end local v4    # "userAliasOffset":I
    .local v31, "userAliasOffset":I
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 1021
    invoke-virtual {v2, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "charset="

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_20

    .line 1022
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v1, Lcom/sec/internal/ims/im/event/SendMessageParams;->mContentType:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/sec/internal/ims/im/event/SendMessageParams;->mContentType:Ljava/lang/String;

    goto :goto_e

    .line 1020
    .end local v31    # "userAliasOffset":I
    .restart local v4    # "userAliasOffset":I
    :cond_1f
    move/from16 v31, v4

    .line 1024
    .end local v4    # "userAliasOffset":I
    .restart local v31    # "userAliasOffset":I
    :cond_20
    :goto_e
    const/4 v2, -0x1

    .line 1025
    .local v2, "cpimNamespacesVectorOffset":I
    iget-object v4, v1, Lcom/sec/internal/ims/im/event/SendMessageParams;->mMaapTrafficType:Ljava/lang/String;

    if-eqz v4, :cond_22

    .line 1026
    const-string v4, "maap"

    invoke-virtual {v13, v4}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v4

    .line 1027
    .local v4, "cpimNamespaceNameOffset":I
    move-object/from16 v32, v0

    .end local v0    # "charSet":Ljava/lang/String;
    .local v32, "charSet":Ljava/lang/String;
    const-string v0, "<http://www.gsma.com/rcs/maap/>"

    invoke-virtual {v13, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v0

    .line 1028
    .local v0, "cpimNamespaceUriOffset":I
    move/from16 v33, v2

    .end local v2    # "cpimNamespacesVectorOffset":I
    .local v33, "cpimNamespacesVectorOffset":I
    const-string v2, "Traffic-Type"

    invoke-virtual {v13, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v2

    .line 1029
    .local v2, "cpimNamespaceKeyOffset":I
    move/from16 v34, v5

    .end local v5    # "contentTypeOffset":I
    .local v34, "contentTypeOffset":I
    iget-object v5, v1, Lcom/sec/internal/ims/im/event/SendMessageParams;->mMaapTrafficType:Ljava/lang/String;

    invoke-virtual {v13, v5}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v5

    .line 1031
    .local v5, "cpimNamespaceValueOffset":I
    nop

    .line 1032
    invoke-static {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;->startPair(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1033
    nop

    .line 1034
    invoke-static {v13, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;->addKey(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1035
    nop

    .line 1036
    invoke-static {v13, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;->addValue(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1037
    nop

    .line 1038
    invoke-static {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;->endPair(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v35

    .line 1039
    .local v35, "headersPairOffset":I
    move/from16 v36, v2

    move/from16 v37, v5

    const/4 v2, 0x1

    .end local v2    # "cpimNamespaceKeyOffset":I
    .end local v5    # "cpimNamespaceValueOffset":I
    .local v36, "cpimNamespaceKeyOffset":I
    .local v37, "cpimNamespaceValueOffset":I
    new-array v5, v2, [I

    const/4 v2, 0x0

    aput v35, v5, v2

    move-object v2, v5

    .line 1040
    .local v2, "headersOffset":[I
    invoke-static {v13, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->createHeadersVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v5

    .line 1042
    .local v5, "headersVectorOffset":I
    invoke-static {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->startCpimNamespace(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1043
    invoke-static {v13, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->addName(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1044
    invoke-static {v13, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->addUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1045
    invoke-static {v13, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->addHeaders(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1046
    invoke-static {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->endCpimNamespace(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v16

    move/from16 v38, v0

    .end local v0    # "cpimNamespaceUriOffset":I
    .local v38, "cpimNamespaceUriOffset":I
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object/from16 v16, v2

    move-object/from16 v2, v30

    .end local v30    # "cpimNamespacesOffsetIntegers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .local v2, "cpimNamespacesOffsetIntegers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .local v16, "headersOffset":[I
    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1048
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [I

    .line 1049
    .local v0, "cpimNamespacesOffset":[I
    const/16 v30, 0x0

    move/from16 v39, v4

    move/from16 v4, v30

    .local v4, "i":I
    .local v39, "cpimNamespaceNameOffset":I
    :goto_f
    move/from16 v30, v5

    .end local v5    # "headersVectorOffset":I
    .local v30, "headersVectorOffset":I
    array-length v5, v0

    if-ge v4, v5, :cond_21

    .line 1051
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    aput v5, v0, v4

    .line 1049
    add-int/lit8 v4, v4, 0x1

    move/from16 v5, v30

    goto :goto_f

    .line 1053
    .end local v4    # "i":I
    :cond_21
    invoke-static {v13, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->createCpimNamespacesVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v4

    .end local v33    # "cpimNamespacesVectorOffset":I
    .local v4, "cpimNamespacesVectorOffset":I
    goto :goto_10

    .line 1025
    .end local v4    # "cpimNamespacesVectorOffset":I
    .end local v16    # "headersOffset":[I
    .end local v32    # "charSet":Ljava/lang/String;
    .end local v34    # "contentTypeOffset":I
    .end local v35    # "headersPairOffset":I
    .end local v36    # "cpimNamespaceKeyOffset":I
    .end local v37    # "cpimNamespaceValueOffset":I
    .end local v38    # "cpimNamespaceUriOffset":I
    .end local v39    # "cpimNamespaceNameOffset":I
    .local v0, "charSet":Ljava/lang/String;
    .local v2, "cpimNamespacesVectorOffset":I
    .local v5, "contentTypeOffset":I
    .local v30, "cpimNamespacesOffsetIntegers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    :cond_22
    move-object/from16 v32, v0

    move/from16 v33, v2

    move/from16 v34, v5

    move-object/from16 v2, v30

    .end local v0    # "charSet":Ljava/lang/String;
    .end local v5    # "contentTypeOffset":I
    .end local v30    # "cpimNamespacesOffsetIntegers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .local v2, "cpimNamespacesOffsetIntegers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .restart local v32    # "charSet":Ljava/lang/String;
    .restart local v33    # "cpimNamespacesVectorOffset":I
    .restart local v34    # "contentTypeOffset":I
    move/from16 v4, v33

    .line 1056
    .end local v33    # "cpimNamespacesVectorOffset":I
    .restart local v4    # "cpimNamespacesVectorOffset":I
    :goto_10
    iget-object v0, v1, Lcom/sec/internal/ims/im/event/SendMessageParams;->mCallback:Landroid/os/Message;

    invoke-static {v12, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2302(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;Landroid/os/Message;)Landroid/os/Message;

    .line 1057
    iget-object v0, v1, Lcom/sec/internal/ims/im/event/SendMessageParams;->mDispositionNotification:Ljava/util/Set;

    invoke-static {v0}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateFwImdnNoti(Ljava/util/Set;)[I

    move-result-object v0

    invoke-static {v13, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->createNotiVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v0

    .line 1059
    .local v0, "notiVectorOffset":I
    iget-object v5, v1, Lcom/sec/internal/ims/im/event/SendMessageParams;->mImdnMessageId:Ljava/lang/String;

    if-eqz v5, :cond_23

    iget-object v5, v1, Lcom/sec/internal/ims/im/event/SendMessageParams;->mImdnMessageId:Ljava/lang/String;

    goto :goto_11

    :cond_23
    move-object/from16 v5, v17

    :goto_11
    invoke-virtual {v13, v5}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v5

    .line 1060
    .local v5, "msgIdOffset":I
    move-object/from16 v16, v2

    .end local v2    # "cpimNamespacesOffsetIntegers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .local v16, "cpimNamespacesOffsetIntegers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v2, v1, Lcom/sec/internal/ims/im/event/SendMessageParams;->mImdnTime:Ljava/util/Date;

    if-eqz v2, :cond_24

    .line 1061
    iget-object v2, v1, Lcom/sec/internal/ims/im/event/SendMessageParams;->mImdnTime:Ljava/util/Date;

    invoke-static {v2}, Lcom/sec/internal/ims/util/Iso8601;->formatMillis(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    goto :goto_12

    :cond_24
    move-object/from16 v2, v17

    .line 1060
    :goto_12
    invoke-virtual {v13, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v2

    .line 1062
    .local v2, "dateTimeOffset":I
    iget-object v7, v1, Lcom/sec/internal/ims/im/event/SendMessageParams;->mBody:Ljava/lang/String;

    if-eqz v7, :cond_25

    iget-object v7, v1, Lcom/sec/internal/ims/im/event/SendMessageParams;->mBody:Ljava/lang/String;

    goto :goto_13

    :cond_25
    move-object/from16 v7, v17

    :goto_13
    invoke-virtual {v13, v7}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v7

    .line 1063
    .local v7, "bodyOffset":I
    move/from16 v30, v8

    .end local v8    # "prefferedLineOffset":I
    .local v30, "prefferedLineOffset":I
    iget-object v8, v1, Lcom/sec/internal/ims/im/event/SendMessageParams;->mContentType:Ljava/lang/String;

    if-eqz v8, :cond_26

    iget-object v8, v1, Lcom/sec/internal/ims/im/event/SendMessageParams;->mContentType:Ljava/lang/String;

    goto :goto_14

    :cond_26
    move-object/from16 v8, v17

    :goto_14
    invoke-virtual {v13, v8}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v8

    .line 1064
    .local v8, "contentTypeStrOffset":I
    move/from16 v33, v9

    .end local v9    # "serviceIdOffset":I
    .local v33, "serviceIdOffset":I
    iget-object v9, v1, Lcom/sec/internal/ims/im/event/SendMessageParams;->mXmsMessage:Ljava/lang/String;

    if-nez v9, :cond_27

    move-object/from16 v9, v17

    goto :goto_15

    :cond_27
    iget-object v9, v1, Lcom/sec/internal/ims/im/event/SendMessageParams;->mXmsMessage:Ljava/lang/String;

    :goto_15
    invoke-virtual {v13, v9}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v9

    .line 1066
    .local v9, "xmsMsgOffset":I
    invoke-static {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->startImdnParams(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1067
    invoke-static {v13, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->addMessageId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1068
    invoke-static {v13, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->addDatetime(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1070
    invoke-static {v13, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->addNoti(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1071
    move/from16 v17, v0

    .end local v0    # "notiVectorOffset":I
    .local v17, "notiVectorOffset":I
    invoke-static {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->endImdnParams(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v0

    .line 1073
    .local v0, "imdnParamsOffset":I
    invoke-static {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->startImMessageParam(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1074
    invoke-static {v13, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->addBody(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1075
    invoke-static {v13, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->addContentType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1076
    invoke-static {v13, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->addImdn(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1077
    invoke-static {v13, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->addXmsMessage(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1078
    move/from16 v35, v0

    .end local v0    # "imdnParamsOffset":I
    .local v35, "imdnParamsOffset":I
    iget-boolean v0, v1, Lcom/sec/internal/ims/im/event/SendMessageParams;->mExtraFt:Z

    invoke-static {v13, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->addExtraFt(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 1080
    iget-object v0, v1, Lcom/sec/internal/ims/im/event/SendMessageParams;->mMaapTrafficType:Ljava/lang/String;

    if-eqz v0, :cond_28

    .line 1081
    invoke-static {v13, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->addCpimNamespaces(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1083
    :cond_28
    invoke-static {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->endImMessageParam(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v26

    move/from16 v7, v26

    goto :goto_16

    .line 1017
    .end local v7    # "bodyOffset":I
    .end local v16    # "cpimNamespacesOffsetIntegers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .end local v17    # "notiVectorOffset":I
    .end local v29    # "acceptWrappedTypesOffset":I
    .end local v30    # "prefferedLineOffset":I
    .end local v31    # "userAliasOffset":I
    .end local v32    # "charSet":Ljava/lang/String;
    .end local v33    # "serviceIdOffset":I
    .end local v34    # "contentTypeOffset":I
    .end local v35    # "imdnParamsOffset":I
    .local v2, "acceptWrappedTypesOffset":I
    .local v4, "userAliasOffset":I
    .local v5, "contentTypeOffset":I
    .local v8, "prefferedLineOffset":I
    .local v9, "serviceIdOffset":I
    :cond_29
    move/from16 v29, v2

    move/from16 v31, v4

    move/from16 v34, v5

    move/from16 v30, v8

    move/from16 v33, v9

    .end local v2    # "acceptWrappedTypesOffset":I
    .end local v4    # "userAliasOffset":I
    .end local v5    # "contentTypeOffset":I
    .end local v8    # "prefferedLineOffset":I
    .end local v9    # "serviceIdOffset":I
    .restart local v29    # "acceptWrappedTypesOffset":I
    .restart local v30    # "prefferedLineOffset":I
    .restart local v31    # "userAliasOffset":I
    .restart local v33    # "serviceIdOffset":I
    .restart local v34    # "contentTypeOffset":I
    move/from16 v7, v26

    .line 1087
    .end local v26    # "imMessageParamOffset":I
    .local v7, "imMessageParamOffset":I
    :goto_16
    invoke-static {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStartImSession;->startRequestStartImSession(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1088
    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/UserAgent;->getHandle()I

    move-result v0

    int-to-long v4, v0

    invoke-static {v13, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStartImSession;->addRegistrationHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1089
    invoke-static {v13, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStartImSession;->addSession(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1091
    if-eqz v1, :cond_2a

    .line 1092
    invoke-static {v13, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStartImSession;->addMessageParam(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1095
    :cond_2a
    invoke-static {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestStartImSession;->endRequestStartImSession(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v0

    .line 1097
    .local v0, "offset":I
    invoke-static {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1098
    const/16 v2, 0x1f5

    invoke-static {v13, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1099
    const/16 v2, 0x27

    invoke-static {v13, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 1100
    invoke-static {v13, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1101
    invoke-static {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v8

    .line 1103
    .end local v0    # "offset":I
    .local v8, "offset":I
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleStartImSessionRequest(): Armaan: sending to stack!"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1105
    const/16 v2, 0x1f5

    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mStackResponseHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;

    .line 1106
    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v4

    .line 1105
    move/from16 v9, v23

    move/from16 v16, v25

    .end local v23    # "sessionReplacesOffset":I
    .end local v25    # "subjectOffset":I
    .local v9, "sessionReplacesOffset":I
    .local v16, "subjectOffset":I
    move-object/from16 v0, p0

    move/from16 v17, v24

    move/from16 v23, v27

    move-object/from16 v24, v1

    .end local v1    # "msgParams":Lcom/sec/internal/ims/im/event/SendMessageParams;
    .end local v27    # "acceptTypesOffset":I
    .local v17, "conversationIdOffset":I
    .local v23, "acceptTypesOffset":I
    .local v24, "msgParams":Lcom/sec/internal/ims/im/event/SendMessageParams;
    move v1, v2

    move/from16 v25, v29

    .end local v29    # "acceptWrappedTypesOffset":I
    .local v25, "acceptWrappedTypesOffset":I
    move-object v2, v13

    move/from16 v26, v3

    .end local v3    # "imSessionParamOffset":I
    .local v26, "imSessionParamOffset":I
    move v3, v8

    move/from16 v27, v31

    .end local v31    # "userAliasOffset":I
    .local v27, "userAliasOffset":I
    move/from16 v28, v34

    .end local v34    # "contentTypeOffset":I
    .local v28, "contentTypeOffset":I
    move-object v5, v10

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 1107
    return-void
.end method

.method private handleStartImSessionResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;)V
    .locals 11
    .param p1, "response"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;

    .line 1111
    if-nez p1, :cond_0

    .line 1112
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "response object is null!!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1113
    return-void

    .line 1116
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;->sessionHandle()J

    move-result-wide v0

    long-to-int v0, v0

    .line 1117
    .local v0, "sessionHandle":I
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;->fwSessionId()Ljava/lang/String;

    move-result-object v1

    .line 1120
    .local v1, "fwSessionId":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateImResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v2

    .line 1121
    .local v2, "result":Lcom/sec/internal/ims/im/event/Result;
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v4

    .line 1123
    .local v4, "imError":Lcom/sec/internal/ims/im/ImError;
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "handleStartImSessionResponse(): sessionHandle = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ", fwSessionId = "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ", error = "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1128
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mPendingSessions:Ljava/util/Map;

    invoke-interface {v5, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 1129
    .local v5, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    if-nez v5, :cond_1

    .line 1130
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v6, "handleStartImSessionResponse(): cannot find session!"

    invoke-static {v3, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1131
    return-void

    .line 1135
    :cond_1
    sget-object v6, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    if-ne v4, v6, :cond_2

    .line 1138
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2402(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;Ljava/lang/Integer;)Ljava/lang/Integer;

    .line 1139
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessions:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v6, v10, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1140
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1143
    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2500(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v6

    if-eqz v6, :cond_6

    .line 1144
    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2500(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v6

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-direct {p0, v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1145
    invoke-static {v5, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2502(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;Landroid/os/Message;)Landroid/os/Message;

    goto :goto_1

    .line 1150
    :cond_2
    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2500(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v6

    if-eqz v6, :cond_3

    .line 1151
    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2500(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v6

    invoke-direct {p0, v6, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1152
    invoke-static {v5, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2502(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;Landroid/os/Message;)Landroid/os/Message;

    .line 1155
    :cond_3
    invoke-static {v5, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2602(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;Landroid/os/Message;)Landroid/os/Message;

    .line 1158
    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2700(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v6

    if-eqz v6, :cond_4

    .line 1159
    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2700(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v6

    new-instance v7, Lcom/sec/internal/ims/im/event/StartImSessionResult;

    invoke-direct {v7, v2, v3, v1}, Lcom/sec/internal/ims/im/event/StartImSessionResult;-><init>(Lcom/sec/internal/ims/im/event/Result;Lcom/sec/ims/util/ImsUri;Ljava/lang/Object;)V

    invoke-direct {p0, v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1161
    invoke-static {v5, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2702(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;Landroid/os/Message;)Landroid/os/Message;

    .line 1164
    :cond_4
    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2300(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v6

    if-eqz v6, :cond_6

    .line 1165
    sget-object v6, Lcom/sec/internal/ims/im/ImError;->BUSY_HERE:Lcom/sec/internal/ims/im/ImError;

    if-ne v4, v6, :cond_5

    .line 1166
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v7, "handle 486 response as SUCCESS for the message in INVITE."

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1167
    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2300(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v6

    new-instance v7, Lcom/sec/internal/ims/im/event/SendMessageResult;

    .line 1168
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    sget-object v9, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    .line 1169
    invoke-static {v9, v2}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v9

    invoke-direct {v7, v8, v9}, Lcom/sec/internal/ims/im/event/SendMessageResult;-><init>(Ljava/lang/Object;Lcom/sec/internal/ims/im/event/Result;)V

    .line 1167
    invoke-direct {p0, v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    goto :goto_0

    .line 1171
    :cond_5
    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2300(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Landroid/os/Message;

    move-result-object v6

    new-instance v7, Lcom/sec/internal/ims/im/event/SendMessageResult;

    .line 1172
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-direct {v7, v8, v2}, Lcom/sec/internal/ims/im/event/SendMessageResult;-><init>(Ljava/lang/Object;Lcom/sec/internal/ims/im/event/Result;)V

    .line 1171
    invoke-direct {p0, v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1174
    :goto_0
    invoke-static {v5, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2302(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;Landroid/os/Message;)Landroid/os/Message;

    .line 1177
    :cond_6
    :goto_1
    return-void
.end method

.method private handleSubscribeGroupChatInfoResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;)V
    .locals 3
    .param p1, "response"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;

    .line 2461
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleSubscribeGroupChatInfoResponse: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2462
    return-void
.end method

.method private handleSubscribeGroupChatListResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;)V
    .locals 3
    .param p1, "response"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;

    .line 2457
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleSubscribeGroupChatListResponse: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2458
    return-void
.end method

.method private imSessionEstablished(ILjava/lang/String;Ljava/util/EnumSet;)V
    .locals 7
    .param p1, "sessionHandle"    # I
    .param p2, "sessionUri"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/util/EnumSet<",
            "Lcom/sec/internal/ims/im/SupportedFeature;",
            ">;)V"
        }
    .end annotation

    .line 4443
    .local p3, "supportedFeatures":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Lcom/sec/internal/ims/im/SupportedFeature;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "imSessionEstablished(): sessionHandle = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", session uri = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", features = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 4447
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessions:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 4449
    .local v0, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;
    if-nez v0, :cond_0

    .line 4450
    return-void

    .line 4453
    :cond_0
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2800(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/lang/String;

    move-result-object v1

    .line 4455
    .local v1, "chatId":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "imSessionEstablished(): chatid = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 4457
    if-nez v1, :cond_1

    .line 4458
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v3, "imSessionEstablished(): Failed to find chat id."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4459
    return-void

    .line 4462
    :cond_1
    const/4 v2, 0x0

    if-nez p2, :cond_2

    move-object v3, v2

    goto :goto_0

    :cond_2
    invoke-static {p2}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    .line 4463
    .local v3, "uri":Lcom/sec/ims/util/ImsUri;
    :goto_0
    new-instance v4, Lcom/sec/internal/ims/im/event/ImSessionEstablishedEvent;

    .line 4464
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-direct {v4, v5, v1, v3, p3}, Lcom/sec/internal/ims/im/event/ImSessionEstablishedEvent;-><init>(Ljava/lang/Object;Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Ljava/util/EnumSet;)V

    .line 4465
    .local v4, "event":Lcom/sec/internal/ims/im/event/ImSessionEstablishedEvent;
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessionEstablishedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v6, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {v6, v2, v4, v2}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 4466
    return-void
.end method

.method private onSubscribeGroupChatInfo(Lcom/sec/internal/ims/im/event/GroupChatInfoParams;)V
    .locals 12
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/GroupChatInfoParams;

    .line 1531
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onSubscribeGroupChatInfo() uri:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/event/GroupChatInfoParams;->getUri()Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1534
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 1535
    .local v0, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/event/GroupChatInfoParams;->getOwnImsi()Ljava/lang/String;

    move-result-object v1

    const-string v2, "im"

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgentByImsi(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v1

    .line 1537
    .local v1, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v1, :cond_0

    .line 1538
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "onSubscribeGroupChatList(): UserAgent not found."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1539
    return-void

    .line 1542
    :cond_0
    new-instance v2, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 1543
    .local v2, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SubscribeGroupChatInfo"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/event/GroupChatInfoParams;->getUri()Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v4}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v9

    .line 1544
    .local v9, "subscriptionIdOffset":I
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/event/GroupChatInfoParams;->getUri()Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v10

    .line 1546
    .local v10, "uriOffset":I
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestGroupInfoSubscribe;->startRequestGroupInfoSubscribe(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1547
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getHandle()I

    move-result v3

    int-to-long v3, v3

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestGroupInfoSubscribe;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1548
    invoke-static {v2, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestGroupInfoSubscribe;->addSubscriptionId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1549
    invoke-static {v2, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestGroupInfoSubscribe;->addUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1550
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestGroupInfoSubscribe;->endRequestGroupInfoSubscribe(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 1552
    .local v3, "offset":I
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1553
    const/16 v4, 0x231

    invoke-static {v2, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1554
    const/16 v4, 0x38

    invoke-static {v2, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 1555
    invoke-static {v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1556
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v11

    .line 1558
    .end local v3    # "offset":I
    .local v11, "offset":I
    const/16 v4, 0x231

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mStackResponseHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;

    const/16 v5, 0x19

    const/4 v6, 0x0

    .line 1559
    invoke-virtual {v3, v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v7

    .line 1558
    move-object v3, p0

    move-object v5, v2

    move v6, v11

    move-object v8, v1

    invoke-direct/range {v3 .. v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 1560
    return-void
.end method

.method private onSubscribeGroupChatList(Lcom/sec/internal/ims/im/event/GroupChatListParams;)V
    .locals 11
    .param p1, "settings"    # Lcom/sec/internal/ims/im/event/GroupChatListParams;

    .line 1499
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "onSubscribeGroupChatList()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1502
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 1503
    .local v0, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/event/GroupChatListParams;->getOwnImsi()Ljava/lang/String;

    move-result-object v1

    const-string v2, "im"

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgentByImsi(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v1

    .line 1505
    .local v1, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v1, :cond_0

    .line 1506
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "onSubscribeGroupChatList(): UserAgent not found."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1507
    return-void

    .line 1510
    :cond_0
    new-instance v2, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 1511
    .local v2, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    const-string v3, "SubscribeGroupChatList"

    invoke-virtual {v2, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v9

    .line 1513
    .local v9, "subscriptionIdOffset":I
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestGroupListSubscribe;->startRequestGroupListSubscribe(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1514
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getHandle()I

    move-result v3

    int-to-long v3, v3

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestGroupListSubscribe;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1515
    invoke-static {v2, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestGroupListSubscribe;->addSubscriptionId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1516
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/event/GroupChatListParams;->getVersion()I

    move-result v3

    int-to-long v3, v3

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestGroupListSubscribe;->addVersion(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1517
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/event/GroupChatListParams;->getIncreaseMode()Z

    move-result v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestGroupListSubscribe;->addIsIncrease(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 1518
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestGroupListSubscribe;->endRequestGroupListSubscribe(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 1520
    .local v3, "offset":I
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1521
    const/16 v4, 0x230

    invoke-static {v2, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1522
    const/16 v4, 0x37

    invoke-static {v2, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 1523
    invoke-static {v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1524
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v10

    .line 1526
    .end local v3    # "offset":I
    .local v10, "offset":I
    const/16 v4, 0x230

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mStackResponseHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;

    const/16 v5, 0x18

    .line 1527
    invoke-virtual {v3, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v7

    .line 1526
    move-object v3, p0

    move-object v5, v2

    move v6, v10

    move-object v8, v1

    invoke-direct/range {v3 .. v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 1528
    return-void
.end method

.method private parseImMessageParam(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;)Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;
    .locals 10
    .param p1, "param"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;

    .line 3558
    new-instance v0, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;

    invoke-direct {v0}, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;-><init>()V

    .line 3560
    .local v0, "event":Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;
    if-nez p1, :cond_0

    .line 3561
    return-object v0

    .line 3565
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 3566
    .local v1, "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 3567
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->messageId()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mImdnMessageId:Ljava/lang/String;

    .line 3568
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->notiLength()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 3569
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->noti(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3568
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 3571
    .end local v2    # "i":I
    :cond_1
    nop

    .line 3572
    invoke-static {v1}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateStackImdnNoti(Ljava/util/List;)Ljava/util/Set;

    move-result-object v2

    iput-object v2, v0, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mDispositionNotification:Ljava/util/Set;

    .line 3575
    :try_start_0
    iget-object v2, v0, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mImdnMessageId:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 3576
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->datetime()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/internal/ims/util/Iso8601;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v2

    iput-object v2, v0, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mImdnTime:Ljava/util/Date;
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    .line 3580
    :cond_2
    goto :goto_1

    .line 3578
    :catch_0
    move-exception v2

    .line 3579
    .local v2, "e":Ljava/text/ParseException;
    invoke-virtual {v2}, Ljava/text/ParseException;->printStackTrace()V

    .line 3582
    .end local v2    # "e":Ljava/text/ParseException;
    :goto_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->originalToHdr()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 3583
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->originalToHdr()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mOriginalToHdr:Ljava/lang/String;

    .line 3585
    :cond_3
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->recRouteLength()I

    move-result v2

    if-lez v2, :cond_5

    .line 3586
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v0, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mImdnRecRouteList:Ljava/util/List;

    .line 3587
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_2
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->recRouteLength()I

    move-result v3

    if-ge v2, v3, :cond_5

    .line 3588
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->recRoute(I)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnRecRoute;

    move-result-object v3

    .line 3589
    .local v3, "route":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnRecRoute;
    if-eqz v3, :cond_4

    .line 3590
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "imdn route: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnRecRoute;->uri()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 3591
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "mImdnMessageId: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mImdnMessageId:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 3592
    iget-object v4, v0, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mImdnRecRouteList:Ljava/util/List;

    new-instance v5, Lcom/sec/internal/ims/im/ImImdnRecRoute;

    iget-object v6, v0, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mImdnMessageId:Ljava/lang/String;

    .line 3593
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnRecRoute;->uri()Ljava/lang/String;

    move-result-object v7

    .line 3594
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnRecRoute;->name()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lcom/sec/internal/ims/im/ImImdnRecRoute;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3592
    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3587
    .end local v3    # "route":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnRecRoute;
    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 3602
    .end local v2    # "i":I
    :cond_5
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->contentType()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mContentType:Ljava/lang/String;

    .line 3603
    nop

    .line 3604
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->body()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mContentType:Ljava/lang/String;

    .line 3603
    invoke-static {v2, v3}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->adjustMessageBody(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mBody:Ljava/lang/String;

    .line 3605
    iget-object v2, v0, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mBody:Ljava/lang/String;

    if-nez v2, :cond_6

    .line 3606
    const/4 v2, 0x0

    return-object v2

    .line 3609
    :cond_6
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->sender()Ljava/lang/String;

    move-result-object v2

    .line 3612
    .local v2, "sender":Ljava/lang/String;
    if-eqz v2, :cond_7

    .line 3613
    const-string v3, "\\<|\\>"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 3614
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "parseImMessageParam sender="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 3615
    invoke-static {v2}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    iput-object v3, v0, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mSender:Lcom/sec/ims/util/ImsUri;

    .line 3617
    :cond_7
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->silenceSupported()Z

    move-result v3

    iput-boolean v3, v0, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mIsRoutingMsg:Z

    .line 3618
    iget-boolean v3, v0, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mIsRoutingMsg:Z

    if-eqz v3, :cond_8

    .line 3619
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "parseImMessageParam -> routing message"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3620
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->requestUri()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    iput-object v3, v0, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mRequestUri:Lcom/sec/ims/util/ImsUri;

    .line 3621
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->pAssertedId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    iput-object v3, v0, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mPAssertedId:Lcom/sec/ims/util/ImsUri;

    .line 3622
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->receiver()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    iput-object v3, v0, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mReceiver:Lcom/sec/ims/util/ImsUri;

    .line 3624
    :cond_8
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->userAlias()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mUserAlias:Ljava/lang/String;

    .line 3626
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->deviceName()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_9

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->deviceName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_9

    .line 3627
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->deviceName()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mDeviceName:Ljava/lang/String;

    .line 3630
    :cond_9
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->reliableMessage()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_a

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->reliableMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_a

    .line 3631
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->reliableMessage()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mReliableMessage:Ljava/lang/String;

    .line 3634
    :cond_a
    new-instance v3, Lcom/sec/internal/ims/im/ImCpimNamespaces;

    invoke-direct {v3}, Lcom/sec/internal/ims/im/ImCpimNamespaces;-><init>()V

    iput-object v3, v0, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mCpimNamespaces:Lcom/sec/internal/ims/im/ImCpimNamespaces;

    .line 3635
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_3
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->cpimNamespacesLength()I

    move-result v4

    if-ge v3, v4, :cond_d

    .line 3638
    invoke-virtual {p1, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->cpimNamespaces(I)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;

    move-result-object v4

    .line 3639
    .local v4, "protoNamespace":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;
    if-eqz v4, :cond_c

    .line 3640
    iget-object v5, v0, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mCpimNamespaces:Lcom/sec/internal/ims/im/ImCpimNamespaces;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->name()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->uri()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lcom/sec/internal/ims/im/ImCpimNamespaces;->addNamespace(Ljava/lang/String;Ljava/lang/String;)V

    .line 3641
    const/4 v5, 0x0

    .local v5, "j":I
    :goto_4
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->headersLength()I

    move-result v6

    if-ge v5, v6, :cond_c

    .line 3643
    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->headers(I)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;

    move-result-object v6

    .line 3644
    .local v6, "header":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;
    if-eqz v6, :cond_b

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;->key()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_b

    .line 3645
    iget-object v7, v0, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mCpimNamespaces:Lcom/sec/internal/ims/im/ImCpimNamespaces;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->name()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/im/ImCpimNamespaces;->getNamespace(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImCpimNamespaces$CpimNamespace;

    move-result-object v7

    .line 3646
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;->key()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;->value()Ljava/lang/String;

    move-result-object v9

    .line 3645
    invoke-virtual {v7, v8, v9}, Lcom/sec/internal/ims/im/ImCpimNamespaces$CpimNamespace;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 3641
    .end local v6    # "header":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;
    :cond_b
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 3635
    .end local v4    # "protoNamespace":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;
    .end local v5    # "j":I
    :cond_c
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 3652
    .end local v3    # "i":I
    :cond_d
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->extraFt()Z

    move-result v3

    iput-boolean v3, v0, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mExtraFt:Z

    .line 3654
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->ccParticipantsLength()I

    move-result v3

    if-lez v3, :cond_f

    .line 3655
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mCcParticipants:Ljava/util/List;

    .line 3656
    const/4 v3, 0x0

    .restart local v3    # "i":I
    :goto_5
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->ccParticipantsLength()I

    move-result v4

    if-ge v3, v4, :cond_e

    .line 3657
    iget-object v4, v0, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mCcParticipants:Ljava/util/List;

    invoke-virtual {p1, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->ccParticipants(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3656
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 3659
    .end local v3    # "i":I
    :cond_e
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "parseImMessageParam event.mCcParticipants="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mCcParticipants:Ljava/util/List;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 3662
    :cond_f
    return-object v0
.end method

.method private parseReasonHeader(Ljava/lang/String;)I
    .locals 6
    .param p1, "header"    # Ljava/lang/String;

    .line 4731
    const/4 v0, 0x0

    .line 4732
    .local v0, "cause":I
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 4734
    :try_start_0
    const-string v1, "cause="

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 4735
    .local v1, "index":I
    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    add-int/lit8 v2, v1, 0x9

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-gt v2, v3, :cond_0

    .line 4736
    add-int/lit8 v2, v1, 0x6

    add-int/lit8 v3, v1, 0x9

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 4737
    .local v2, "code":Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "parseReasonHeader : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 4738
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v3

    .line 4742
    .end local v1    # "index":I
    .end local v2    # "code":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 4740
    :catch_0
    move-exception v1

    .line 4741
    .local v1, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {v1}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .line 4744
    .end local v1    # "e":Ljava/lang/NumberFormatException;
    :cond_1
    :goto_0
    return v0
.end method

.method private parseStr(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "str"    # Ljava/lang/String;

    .line 4777
    if-eqz p1, :cond_0

    move-object v0, p1

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    return-object v0
.end method

.method private sendCallback(Landroid/os/Message;Ljava/lang/Object;)V
    .locals 1
    .param p1, "callback"    # Landroid/os/Message;
    .param p2, "object"    # Ljava/lang/Object;

    .line 4752
    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lcom/sec/internal/ims/util/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Lcom/sec/internal/ims/util/AsyncResult;

    .line 4753
    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    .line 4754
    return-void
.end method

.method private sendFtCancelRequestToStack(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;)V
    .locals 14
    .param p1, "session"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;

    .line 2901
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mCancelParams:Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    .line 2902
    .local v0, "params":Lcom/sec/internal/ims/im/event/RejectFtSessionParams;
    if-nez v0, :cond_0

    .line 2903
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "sendFtCancelRequestToStack(): null reject params!"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2904
    return-void

    .line 2908
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 2909
    .local v1, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    iget v2, p1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mUaHandle:I

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v2

    .line 2910
    .local v2, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v2, :cond_2

    .line 2911
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "sendFtCancelRequestToStack(): User agent not found!"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2912
    iget-object v3, p1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mCancelParams:Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    iget-object v3, v3, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mCallback:Landroid/os/Message;

    if-eqz v3, :cond_1

    .line 2913
    iget-object v3, p1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mCancelParams:Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    iget-object v3, v3, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mCallback:Landroid/os/Message;

    new-instance v4, Lcom/sec/internal/ims/im/event/FtResult;

    sget-object v5, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    sget-object v6, Lcom/sec/internal/ims/im/event/Result$Type;->ENGINE_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 2914
    invoke-static {v5, v6}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v5

    const/4 v6, 0x0

    invoke-direct {v4, v5, v6}, Lcom/sec/internal/ims/im/event/FtResult;-><init>(Lcom/sec/internal/ims/im/event/Result;Ljava/lang/Object;)V

    .line 2913
    invoke-direct {p0, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 2916
    iget-object v3, p1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mCancelParams:Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    iput-object v6, v3, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mCallback:Landroid/os/Message;

    .line 2918
    :cond_1
    return-void

    .line 2921
    :cond_2
    iget-object v3, v0, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mRejectReason:Lcom/sec/internal/ims/im/FtRejectReason;

    if-eqz v3, :cond_3

    .line 2922
    iget-object v3, v0, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mRejectReason:Lcom/sec/internal/ims/im/FtRejectReason;

    goto :goto_0

    :cond_3
    sget-object v3, Lcom/sec/internal/ims/im/FtRejectReason;->DECLINE:Lcom/sec/internal/ims/im/FtRejectReason;

    :goto_0
    move-object v9, v3

    .line 2923
    .local v9, "reason":Lcom/sec/internal/ims/im/FtRejectReason;
    new-instance v3, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    move-object v10, v3

    .line 2924
    .local v10, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-virtual {v9}, Lcom/sec/internal/ims/im/FtRejectReason;->getWarningText()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v11

    .line 2927
    .local v11, "warningTxtOffset":I
    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;->startWarningHdr(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2928
    invoke-virtual {v9}, Lcom/sec/internal/ims/im/FtRejectReason;->getWarningCode()I

    move-result v3

    invoke-static {v10, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;->addCode(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2929
    invoke-static {v10, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;->addText(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2930
    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;->endWarningHdr(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v12

    .line 2932
    .local v12, "warningHdrOffset":I
    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestCancelFtSession;->startRequestCancelFtSession(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2933
    iget v3, p1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mHandle:I

    int-to-long v3, v3

    invoke-static {v10, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestCancelFtSession;->addSessionHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 2934
    invoke-virtual {v9}, Lcom/sec/internal/ims/im/FtRejectReason;->getSipCode()I

    move-result v3

    invoke-static {v10, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestCancelFtSession;->addSipCode(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2935
    invoke-static {v10, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestCancelFtSession;->addWarningHdr(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2936
    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestCancelFtSession;->endRequestCancelFtSession(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 2938
    .local v3, "offset":I
    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 2939
    const/16 v4, 0x228

    invoke-static {v10, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2940
    const/16 v4, 0x2f

    invoke-static {v10, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 2941
    invoke-static {v10, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 2942
    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v13

    .line 2944
    .end local v3    # "offset":I
    .local v13, "offset":I
    const/16 v4, 0x228

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mStackResponseHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;

    const/4 v5, 0x6

    .line 2945
    invoke-virtual {v3, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v7

    .line 2944
    move-object v3, p0

    move-object v5, v10

    move v6, v13

    move-object v8, v2

    invoke-direct/range {v3 .. v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 2946
    return-void
.end method

.method private sendImCancelRequestToStack(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)V
    .locals 12
    .param p1, "session"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;

    .line 1563
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$3300(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Lcom/sec/internal/ims/im/event/StopImSessionParams;

    move-result-object v0

    .line 1564
    .local v0, "params":Lcom/sec/internal/ims/im/event/StopImSessionParams;
    if-nez v0, :cond_0

    .line 1565
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "sendImCancelRequestToStack(): null stop params!"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1566
    return-void

    .line 1570
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 1571
    .local v1, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$3100(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v2

    .line 1573
    .local v2, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v2, :cond_2

    .line 1574
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "sendImCancelRequestToStack: UserAgent not found. UaHandle = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1575
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$3100(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1574
    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1576
    iget-object v3, v0, Lcom/sec/internal/ims/im/event/StopImSessionParams;->mCallback:Landroid/os/Message;

    if-eqz v3, :cond_1

    .line 1577
    iget-object v3, v0, Lcom/sec/internal/ims/im/event/StopImSessionParams;->mCallback:Landroid/os/Message;

    new-instance v4, Lcom/sec/internal/ims/im/event/StopImSessionResult;

    iget-object v5, v0, Lcom/sec/internal/ims/im/event/StopImSessionParams;->mRawHandle:Ljava/lang/Object;

    sget-object v6, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    invoke-direct {v4, v5, v6}, Lcom/sec/internal/ims/im/event/StopImSessionResult;-><init>(Ljava/lang/Object;Lcom/sec/internal/ims/im/ImError;)V

    invoke-direct {p0, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1579
    const/4 v3, 0x0

    iput-object v3, v0, Lcom/sec/internal/ims/im/event/StopImSessionParams;->mCallback:Landroid/os/Message;

    .line 1581
    :cond_1
    return-void

    .line 1584
    :cond_2
    new-instance v3, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    move-object v9, v3

    .line 1585
    .local v9, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    const/4 v3, -0x1

    .line 1586
    .local v3, "textOffset":I
    iget-object v4, v0, Lcom/sec/internal/ims/im/event/StopImSessionParams;->mSessionStopReason:Lcom/sec/internal/ims/im/ImSessionStopReason;

    if-eqz v4, :cond_3

    .line 1587
    iget-object v4, v0, Lcom/sec/internal/ims/im/event/StopImSessionParams;->mSessionStopReason:Lcom/sec/internal/ims/im/ImSessionStopReason;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ImSessionStopReason;->getReasonText()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v9, v4}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v3

    move v10, v3

    goto :goto_0

    .line 1586
    :cond_3
    move v10, v3

    .line 1589
    .end local v3    # "textOffset":I
    .local v10, "textOffset":I
    :goto_0
    invoke-static {v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ReasonHdr;->startReasonHdr(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1590
    iget-object v3, v0, Lcom/sec/internal/ims/im/event/StopImSessionParams;->mSessionStopReason:Lcom/sec/internal/ims/im/ImSessionStopReason;

    if-eqz v3, :cond_4

    .line 1591
    iget-object v3, v0, Lcom/sec/internal/ims/im/event/StopImSessionParams;->mSessionStopReason:Lcom/sec/internal/ims/im/ImSessionStopReason;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImSessionStopReason;->getCauseCode()I

    move-result v3

    int-to-long v3, v3

    invoke-static {v9, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ReasonHdr;->addCode(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1592
    invoke-static {v9, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ReasonHdr;->addText(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1594
    :cond_4
    invoke-static {v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ReasonHdr;->endReasonHdr(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 1596
    .local v3, "offset":I
    invoke-static {v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestCloseImSession;->startRequestCloseImSession(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1597
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;->access$2400(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$ImSession;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    int-to-long v4, v4

    invoke-static {v9, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestCloseImSession;->addSessionId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1598
    invoke-static {v9, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestCloseImSession;->addReasonHdr(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1599
    invoke-static {v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestCloseImSession;->endRequestCloseImSession(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 1601
    invoke-static {v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1602
    const/16 v4, 0x1f7

    invoke-static {v9, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1603
    const/16 v4, 0x29

    invoke-static {v9, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 1604
    invoke-static {v9, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1605
    invoke-static {v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v11

    .line 1607
    .end local v3    # "offset":I
    .local v11, "offset":I
    const/16 v4, 0x1f7

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mStackResponseHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;

    const/4 v5, 0x3

    iget-object v6, v0, Lcom/sec/internal/ims/im/event/StopImSessionParams;->mCallback:Landroid/os/Message;

    .line 1608
    invoke-virtual {v3, v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$StackIFHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v7

    .line 1607
    move-object v3, p0

    move-object v5, v9

    move v6, v11

    move-object v8, v2

    invoke-direct/range {v3 .. v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 1609
    return-void
.end method

.method private sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V
    .locals 8
    .param p1, "id"    # I
    .param p2, "request"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p3, "offset"    # I
    .param p4, "callback"    # Landroid/os/Message;

    .line 4473
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 4474
    .local v0, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    const-string v1, "im"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v1

    .line 4475
    .local v1, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v1, :cond_0

    .line 4476
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "sendRequestToStack(): UserAgent not found."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4477
    return-void

    .line 4479
    :cond_0
    move-object v2, p0

    move v3, p1

    move-object v4, p2

    move v5, p3

    move-object v6, p4

    move-object v7, v1

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 4480
    return-void
.end method

.method private sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V
    .locals 2
    .param p1, "id"    # I
    .param p2, "request"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p3, "offset"    # I
    .param p4, "callback"    # Landroid/os/Message;
    .param p5, "ua"    # Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 4484
    if-nez p5, :cond_0

    .line 4485
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "sendRequestToStack(): UserAgent not found."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4486
    return-void

    .line 4488
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipStackRequest;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipStackRequest;-><init>(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    invoke-virtual {p5, v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->sendRequestToStack(Lcom/sec/internal/ims/imsservice/handler/secims/ResipStackRequest;)V

    .line 4489
    return-void
.end method

.method private static translateImConferenceUserElemState(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceUserElemState;
    .locals 4
    .param p0, "state"    # Ljava/lang/String;

    .line 4537
    if-nez p0, :cond_0

    .line 4538
    sget-object v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceUserElemState;->FULL:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceUserElemState;

    return-object v0

    .line 4540
    :cond_0
    const/4 v0, -0x1

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const v2, -0x2f43367f

    const/4 v3, 0x1

    if-eq v1, v2, :cond_3

    const v2, 0x5c6a3019

    if-eq v1, v2, :cond_2

    :cond_1
    goto :goto_0

    :cond_2
    const-string v1, "deleted"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_3
    const-string/jumbo v1, "partial"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move v0, v3

    :goto_0
    if-eqz v0, :cond_5

    if-eq v0, v3, :cond_4

    .line 4546
    sget-object v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceUserElemState;->FULL:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceUserElemState;

    return-object v0

    .line 4544
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceUserElemState;->PARTIAL:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceUserElemState;

    return-object v0

    .line 4542
    :cond_5
    sget-object v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceUserElemState;->DELETED:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceUserElemState;

    return-object v0
.end method

.method private static translateToImConferenceDisconnectionReason(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;
    .locals 4
    .param p0, "reason"    # Ljava/lang/String;

    .line 4521
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x1

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "departed"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v3

    goto :goto_1

    :sswitch_1
    const-string v0, "busy"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_1

    :sswitch_2
    const-string v0, "failed"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_1

    :sswitch_3
    const-string v0, "booted"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    if-eqz v0, :cond_4

    if-eq v0, v3, :cond_3

    if-eq v0, v2, :cond_2

    if-eq v0, v1, :cond_1

    .line 4531
    const/4 v0, 0x0

    return-object v0

    .line 4529
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;->FAILED:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;

    return-object v0

    .line 4527
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;->BUSY:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;

    return-object v0

    .line 4525
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;->DEPARTED:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;

    return-object v0

    .line 4523
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;->BOOTED:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;

    return-object v0

    :sswitch_data_0
    .sparse-switch
        -0x5274acef -> :sswitch_3
        -0x4c696bc3 -> :sswitch_2
        0x2e51f9 -> :sswitch_1
        0x37762793 -> :sswitch_0
    .end sparse-switch
.end method

.method private static translateToImConferenceParticipantStatus(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;
    .locals 1
    .param p0, "status"    # Ljava/lang/String;

    .line 4495
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "alerting"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :sswitch_1
    const-string v0, "disconnecting"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto :goto_1

    :sswitch_2
    const-string v0, "muted-via-focus"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x6

    goto :goto_1

    :sswitch_3
    const-string v0, "connected"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_4
    const-string/jumbo v0, "pending"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    goto :goto_1

    :sswitch_5
    const-string v0, "dialing-out"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :sswitch_6
    const-string v0, "on-hold"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x7

    goto :goto_1

    :sswitch_7
    const-string v0, "disconnected"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_8
    const-string v0, "dialing-in"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 4515
    sget-object v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;->INVALID:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    return-object v0

    .line 4513
    :pswitch_0
    sget-object v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;->PENDING:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    return-object v0

    .line 4511
    :pswitch_1
    sget-object v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;->ON_HOLD:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    return-object v0

    .line 4509
    :pswitch_2
    sget-object v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;->MUTED_VIA_FOCUS:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    return-object v0

    .line 4507
    :pswitch_3
    sget-object v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;->DISCONNECTING:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    return-object v0

    .line 4505
    :pswitch_4
    sget-object v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;->DIALING_OUT:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    return-object v0

    .line 4503
    :pswitch_5
    sget-object v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;->DIALING_IN:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    return-object v0

    .line 4501
    :pswitch_6
    sget-object v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;->ALERTING:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    return-object v0

    .line 4499
    :pswitch_7
    sget-object v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;->DISCONNECTED:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    return-object v0

    .line 4497
    :pswitch_8
    sget-object v0, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;->CONNECTED:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceParticipantStatus;

    return-object v0

    :sswitch_data_0
    .sparse-switch
        -0x5c60cda0 -> :sswitch_8
        -0x525651c5 -> :sswitch_7
        -0x51cc2413 -> :sswitch_6
        -0x2fb8ce8d -> :sswitch_5
        -0x28af7669 -> :sswitch_4
        -0x22860cf7 -> :sswitch_3
        0x43bb877 -> :sswitch_2
        0x78c29c6 -> :sswitch_1
        0x60494106 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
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


# virtual methods
.method public acceptFtSession(Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;

    .line 522
    const/4 v0, 0x5

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendMessage(Landroid/os/Message;)Z

    .line 523
    return-void
.end method

.method public acceptImSession(Lcom/sec/internal/ims/im/event/AcceptImSessionParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/AcceptImSessionParams;

    .line 502
    const/4 v0, 0x2

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendMessage(Landroid/os/Message;)Z

    .line 503
    return-void
.end method

.method public addImParticipants(Lcom/sec/internal/ims/im/event/AddParticipantsParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/AddParticipantsParams;

    .line 597
    const/16 v0, 0xc

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendMessage(Landroid/os/Message;)Z

    .line 599
    return-void
.end method

.method public cancelFtSession(Lcom/sec/internal/ims/im/event/RejectFtSessionParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    .line 532
    const/4 v0, 0x6

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendMessage(Landroid/os/Message;)Z

    .line 533
    return-void
.end method

.method public changeGroupAlias(Lcom/sec/internal/ims/im/event/ChangeGroupAliasParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/ChangeGroupAliasParams;

    .line 572
    const/16 v0, 0x17

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendMessage(Landroid/os/Message;)Z

    .line 573
    return-void
.end method

.method public changeGroupChatIcon(Lcom/sec/internal/ims/im/event/ChangeGroupChatIconParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/ChangeGroupChatIconParams;

    .line 567
    const/16 v0, 0x1e

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendMessage(Landroid/os/Message;)Z

    .line 568
    return-void
.end method

.method public changeGroupChatLeader(Lcom/sec/internal/ims/im/event/ChangeGroupChatLeaderParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/ChangeGroupChatLeaderParams;

    .line 557
    const/16 v0, 0x13

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendMessage(Landroid/os/Message;)Z

    .line 558
    return-void
.end method

.method public changeGroupChatSubject(Lcom/sec/internal/ims/im/event/ChangeGroupChatSubjectParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/ChangeGroupChatSubjectParams;

    .line 562
    const/16 v0, 0x16

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendMessage(Landroid/os/Message;)Z

    .line 563
    return-void
.end method

.method public extendToGroupChat(Lcom/sec/internal/ims/im/event/StartImSessionParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/StartImSessionParams;

    .line 603
    const/16 v0, 0xd

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendMessage(Landroid/os/Message;)Z

    .line 605
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 2
    .param p1, "msg"    # Landroid/os/Message;

    .line 751
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    .line 867
    :pswitch_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleMessage: Undefined message."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 857
    :pswitch_1
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/im/event/ChatbotAnonymizeParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleRequestChatbotAnonymize(Lcom/sec/internal/ims/im/event/ChatbotAnonymizeParams;)V

    .line 858
    goto/16 :goto_0

    .line 862
    :pswitch_2
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/im/event/ReportChatbotAsSpamParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleReportChatbotAsSpam(Lcom/sec/internal/ims/im/event/ReportChatbotAsSpamParams;)V

    .line 863
    goto/16 :goto_0

    .line 802
    :pswitch_3
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/im/event/ChangeGroupChatIconParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleChangeGroupChatIconRequest(Lcom/sec/internal/ims/im/event/ChangeGroupChatIconParams;)V

    .line 803
    goto/16 :goto_0

    .line 853
    :pswitch_4
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleSetMoreInfoToSipUARequest(Ljava/lang/String;I)V

    .line 854
    goto/16 :goto_0

    .line 777
    :pswitch_5
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleSendMessageRevokeRequest(Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;)V

    .line 778
    goto/16 :goto_0

    .line 849
    :pswitch_6
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/im/event/GroupChatInfoParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->onSubscribeGroupChatInfo(Lcom/sec/internal/ims/im/event/GroupChatInfoParams;)V

    .line 850
    goto/16 :goto_0

    .line 846
    :pswitch_7
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/im/event/GroupChatListParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->onSubscribeGroupChatList(Lcom/sec/internal/ims/im/event/GroupChatListParams;)V

    .line 847
    goto/16 :goto_0

    .line 806
    :pswitch_8
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/im/event/ChangeGroupAliasParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleChangeGroupChatAliasRequest(Lcom/sec/internal/ims/im/event/ChangeGroupAliasParams;)V

    .line 807
    goto/16 :goto_0

    .line 798
    :pswitch_9
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/im/event/ChangeGroupChatSubjectParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleChangeGroupChatSubjectRequest(Lcom/sec/internal/ims/im/event/ChangeGroupChatSubjectParams;)V

    .line 799
    goto/16 :goto_0

    .line 785
    :pswitch_a
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleRemoveParticipantsRequest(Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;)V

    .line 786
    goto/16 :goto_0

    .line 834
    :pswitch_b
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/im/event/RejectImSessionParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleRejectImSessionRequest(Lcom/sec/internal/ims/im/event/RejectImSessionParams;)V

    .line 835
    goto/16 :goto_0

    .line 794
    :pswitch_c
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/im/event/ChangeGroupChatLeaderParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleChangeGroupChatLeaderRequest(Lcom/sec/internal/ims/im/event/ChangeGroupChatLeaderParams;)V

    .line 795
    goto/16 :goto_0

    .line 826
    :pswitch_d
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleStartFtMediaRequest(I)V

    .line 827
    goto/16 :goto_0

    .line 830
    :pswitch_e
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/im/event/RejectImSessionParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleRejectImSessionRequest(Lcom/sec/internal/ims/im/event/RejectImSessionParams;)V

    .line 831
    goto/16 :goto_0

    .line 843
    :pswitch_f
    goto/16 :goto_0

    .line 838
    :pswitch_10
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/im/event/SendImdnParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleSendFtDispositionNotification(Lcom/sec/internal/ims/im/event/SendImdnParams;)V

    .line 839
    goto :goto_0

    .line 790
    :pswitch_11
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/im/event/StartImSessionParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleStartImSessionRequest(Lcom/sec/internal/ims/im/event/StartImSessionParams;)V

    .line 791
    goto :goto_0

    .line 781
    :pswitch_12
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/im/event/AddParticipantsParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleAddParticipantsRequest(Lcom/sec/internal/ims/im/event/AddParticipantsParams;)V

    .line 782
    goto :goto_0

    .line 773
    :pswitch_13
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/im/event/SendImdnParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleSendDispositionNotification(Lcom/sec/internal/ims/im/event/SendImdnParams;)V

    .line 774
    goto :goto_0

    .line 769
    :pswitch_14
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/im/event/ImSendComposingParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleSendComposingNotification(Lcom/sec/internal/ims/im/event/ImSendComposingParams;)V

    .line 770
    goto :goto_0

    .line 810
    :pswitch_15
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleStartFtSessionRequest(Lcom/sec/internal/ims/im/event/SendFtSessionParams;)V

    .line 811
    goto :goto_0

    .line 822
    :pswitch_16
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleRejectFtSessionRequest(Lcom/sec/internal/ims/im/event/RejectFtSessionParams;)V

    .line 823
    goto :goto_0

    .line 818
    :pswitch_17
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleCancelFtSessionRequest(Lcom/sec/internal/ims/im/event/RejectFtSessionParams;)V

    .line 819
    goto :goto_0

    .line 814
    :pswitch_18
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleAcceptFtSessionRequest(Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;)V

    .line 815
    goto :goto_0

    .line 753
    :pswitch_19
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/im/event/SendMessageParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleSendMessageRequest(Lcom/sec/internal/ims/im/event/SendMessageParams;)V

    .line 754
    goto :goto_0

    .line 765
    :pswitch_1a
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/im/event/StopImSessionParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleCloseImSessionRequest(Lcom/sec/internal/ims/im/event/StopImSessionParams;)V

    .line 766
    goto :goto_0

    .line 761
    :pswitch_1b
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/im/event/AcceptImSessionParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleAcceptImSessionRequest(Lcom/sec/internal/ims/im/event/AcceptImSessionParams;)V

    .line 762
    goto :goto_0

    .line 757
    :pswitch_1c
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/im/event/StartImSessionParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->handleStartImSessionRequest(Lcom/sec/internal/ims/im/event/StartImSessionParams;)V

    .line 758
    nop

    .line 869
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_0
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_0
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
        :pswitch_0
        :pswitch_0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public registerForChatbotAnonymizeNotify(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 4858
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mChatbotAnonymizeNotifyRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->add(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 4859
    return-void
.end method

.method public registerForChatbotAnonymizeResp(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 4847
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mChatbotAnonymizeResponseRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->add(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 4848
    return-void
.end method

.method public registerForChatbotAsSpamNotify(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 4873
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mReportChatbotAsSpamRespRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->add(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 4874
    return-void
.end method

.method public registerForComposingNotification(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 609
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mComposingRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 610
    return-void
.end method

.method public registerForConferenceInfoUpdate(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 661
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mConferenceInfoUpdateRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 663
    return-void
.end method

.method public registerForGroupChatInfoUpdate(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 4807
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mGroupChatInfoRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 4808
    return-void
.end method

.method public registerForGroupChatListUpdate(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 4797
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mGroupChatListRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 4798
    return-void
.end method

.method public registerForImIncomingFileTransfer(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 705
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mIncomingFileTransferRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 706
    return-void
.end method

.method public registerForImIncomingMessage(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 715
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mIncomingMessageRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 716
    return-void
.end method

.method public registerForImIncomingSession(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 3
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 694
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "registerForImIncomingSession(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 695
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mIncomingSessionRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 696
    return-void
.end method

.method public registerForImSessionClosed(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 684
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessionClosedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 685
    return-void
.end method

.method public registerForImSessionEstablished(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 674
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessionEstablishedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 675
    return-void
.end method

.method public registerForImdnFailed(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 650
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mImdnFailedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 651
    return-void
.end method

.method public registerForImdnNotification(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 620
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mImdnHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->registerForImdnNotification(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 621
    return-void
.end method

.method public registerForImdnResponse(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 635
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mImdnHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->registerForImdnResponse(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 636
    return-void
.end method

.method public registerForMessageFailed(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 630
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mMessageFailedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 631
    return-void
.end method

.method public registerForMessageRevokeResponse(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 4817
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mMessageRevokeResponseRegistransts:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 4818
    return-void
.end method

.method public registerForSendMessageRevokeDone(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 4827
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSendMessageRevokeResponseRegistransts:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 4828
    return-void
.end method

.method public registerForTransferProgress(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 725
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mTransferProgressRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 726
    return-void
.end method

.method public rejectFtSession(Lcom/sec/internal/ims/im/event/RejectFtSessionParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    .line 527
    const/4 v0, 0x7

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendMessage(Landroid/os/Message;)Z

    .line 528
    return-void
.end method

.method public rejectImSession(Lcom/sec/internal/ims/im/event/RejectImSessionParams;)V
    .locals 1
    .param p1, "rejectParams"    # Lcom/sec/internal/ims/im/event/RejectImSessionParams;

    .line 512
    const/16 v0, 0x11

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendMessage(Landroid/os/Message;)Z

    .line 513
    return-void
.end method

.method public removeImParticipants(Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;

    .line 552
    const/16 v0, 0x15

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendMessage(Landroid/os/Message;)Z

    .line 553
    return-void
.end method

.method public reportChatbotAsSpam(Lcom/sec/internal/ims/im/event/ReportChatbotAsSpamParams;)V
    .locals 1
    .param p1, "param"    # Lcom/sec/internal/ims/im/event/ReportChatbotAsSpamParams;

    .line 4868
    const/16 v0, 0x1f

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendMessage(Landroid/os/Message;)Z

    .line 4869
    return-void
.end method

.method public requestChatbotAnonymize(Lcom/sec/internal/ims/im/event/ChatbotAnonymizeParams;)V
    .locals 1
    .param p1, "param"    # Lcom/sec/internal/ims/im/event/ChatbotAnonymizeParams;

    .line 4842
    const/16 v0, 0x20

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendMessage(Landroid/os/Message;)Z

    .line 4843
    return-void
.end method

.method public sendComposingNotification(Lcom/sec/internal/ims/im/event/ImSendComposingParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/ImSendComposingParams;

    .line 577
    const/16 v0, 0x9

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendMessage(Landroid/os/Message;)Z

    .line 578
    return-void
.end method

.method public sendDeliveredNotification(Lcom/sec/internal/ims/im/event/SendImdnParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/SendImdnParams;

    .line 582
    const/16 v0, 0xa

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendMessage(Landroid/os/Message;)Z

    .line 583
    return-void
.end method

.method public sendDisplayedNotification(Lcom/sec/internal/ims/im/event/SendImdnParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/SendImdnParams;

    .line 587
    const/16 v0, 0xa

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendMessage(Landroid/os/Message;)Z

    .line 588
    return-void
.end method

.method public sendFtDeliveredNotification(Lcom/sec/internal/ims/im/event/SendImdnParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/SendImdnParams;

    .line 542
    const/16 v0, 0xe

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendMessage(Landroid/os/Message;)Z

    .line 543
    return-void
.end method

.method public sendFtDisplayedNotification(Lcom/sec/internal/ims/im/event/SendImdnParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/SendImdnParams;

    .line 547
    const/16 v0, 0xe

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendMessage(Landroid/os/Message;)Z

    .line 548
    return-void
.end method

.method public sendFtSession(Lcom/sec/internal/ims/im/event/SendFtSessionParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/SendFtSessionParams;

    .line 537
    const/16 v0, 0x8

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendMessage(Landroid/os/Message;)Z

    .line 538
    return-void
.end method

.method public sendImMessage(Lcom/sec/internal/ims/im/event/SendMessageParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/SendMessageParams;

    .line 517
    const/4 v0, 0x4

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendMessage(Landroid/os/Message;)Z

    .line 518
    return-void
.end method

.method public sendMessageRevokeRequest(Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;

    .line 592
    const/16 v0, 0x1c

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendMessage(Landroid/os/Message;)Z

    .line 593
    return-void
.end method

.method public setFtMessageId(Ljava/lang/Object;I)V
    .locals 5
    .param p1, "rawHandle"    # Ljava/lang/Object;
    .param p2, "msgId"    # I

    .line 735
    move-object v0, p1

    check-cast v0, Ljava/lang/Integer;

    .line 737
    .local v0, "sessionHandle":Ljava/lang/Integer;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "setFtMessageId():  sessionHandle = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", msgId:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 740
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mFtSessions:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;

    .line 741
    .local v1, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;
    if-nez v1, :cond_0

    .line 742
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "setFtMessageId(): no session in map, id = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 744
    return-void

    .line 746
    :cond_0
    iput p2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mId:I

    .line 747
    return-void
.end method

.method public setMoreInfoToSipUserAgent(Ljava/lang/String;I)V
    .locals 2
    .param p1, "info"    # Ljava/lang/String;
    .param p2, "uaHandle"    # I

    .line 4837
    const/16 v0, 0x1d

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p2, v1, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendMessage(Landroid/os/Message;)Z

    .line 4838
    return-void
.end method

.method public startImSession(Lcom/sec/internal/ims/im/event/StartImSessionParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/StartImSessionParams;

    .line 497
    const/4 v0, 0x1

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendMessage(Landroid/os/Message;)Z

    .line 498
    return-void
.end method

.method public stopImSession(Lcom/sec/internal/ims/im/event/StopImSessionParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/StopImSessionParams;

    .line 507
    const/4 v0, 0x3

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendMessage(Landroid/os/Message;)Z

    .line 508
    return-void
.end method

.method public subscribeGroupChatInfo(Landroid/net/Uri;Ljava/lang/String;)V
    .locals 3
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "ownImsi"    # Ljava/lang/String;

    .line 4790
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "subscribeGroupChatInfo() uri:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4791
    new-instance v0, Lcom/sec/internal/ims/im/event/GroupChatInfoParams;

    invoke-direct {v0, p1, p2}, Lcom/sec/internal/ims/im/event/GroupChatInfoParams;-><init>(Landroid/net/Uri;Ljava/lang/String;)V

    .line 4792
    .local v0, "params":Lcom/sec/internal/ims/im/event/GroupChatInfoParams;
    const/16 v1, 0x19

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendMessage(Landroid/os/Message;)Z

    .line 4793
    return-void
.end method

.method public subscribeGroupChatList(IZLjava/lang/String;)V
    .locals 2
    .param p1, "version"    # I
    .param p2, "increaseMode"    # Z
    .param p3, "ownImsi"    # Ljava/lang/String;

    .line 4782
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "subscribeGroupChatList()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4784
    new-instance v0, Lcom/sec/internal/ims/im/event/GroupChatListParams;

    invoke-direct {v0, p1, p2, p3}, Lcom/sec/internal/ims/im/event/GroupChatListParams;-><init>(IZLjava/lang/String;)V

    .line 4785
    .local v0, "settings":Lcom/sec/internal/ims/im/event/GroupChatListParams;
    const/16 v1, 0x18

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->sendMessage(Landroid/os/Message;)Z

    .line 4786
    return-void
.end method

.method public unRegisterForGroupChatInfoUpdate(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 4812
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mGroupChatInfoRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 4813
    return-void
.end method

.method public unRegisterForGroupChatListUpdate(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 4802
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mGroupChatListRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 4803
    return-void
.end method

.method public unregisterAllFileTransferProgress()V
    .locals 0

    .line 493
    return-void
.end method

.method public unregisterForChatbotAnonymizeNotify(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 4863
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mChatbotAnonymizeNotifyRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 4864
    return-void
.end method

.method public unregisterForChatbotAnonymizeResp(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 4852
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mChatbotAnonymizeResponseRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 4853
    return-void
.end method

.method public unregisterForChatbotAsSpamNotify(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 4878
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mReportChatbotAsSpamRespRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 4879
    return-void
.end method

.method public unregisterForComposingNotification(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 614
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mComposingRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 615
    return-void
.end method

.method public unregisterForConferenceInfoUpdate(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 667
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mConferenceInfoUpdateRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 669
    return-void
.end method

.method public unregisterForImIncomingFileTransfer(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 710
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mIncomingFileTransferRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 711
    return-void
.end method

.method public unregisterForImIncomingMessage(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 720
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mIncomingMessageRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 721
    return-void
.end method

.method public unregisterForImIncomingSession(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 700
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mIncomingSessionRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 701
    return-void
.end method

.method public unregisterForImSessionClosed(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 689
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessionClosedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 690
    return-void
.end method

.method public unregisterForImSessionEstablished(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 679
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSessionEstablishedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 680
    return-void
.end method

.method public unregisterForImdnFailed(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 655
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mImdnFailedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 656
    return-void
.end method

.method public unregisterForImdnNotification(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 625
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mImdnHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->unregisterForImdnNotification(Landroid/os/Handler;)V

    .line 626
    return-void
.end method

.method public unregisterForImdnResponse(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 640
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mImdnHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->unregisterForImdnResponse(Landroid/os/Handler;)V

    .line 641
    return-void
.end method

.method public unregisterForMessageFailed(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 645
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mMessageFailedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 646
    return-void
.end method

.method public unregisterForMessageRevokeResponse(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 4822
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mMessageRevokeResponseRegistransts:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 4823
    return-void
.end method

.method public unregisterForSendMessageRevokeDone(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 4832
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mSendMessageRevokeResponseRegistransts:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 4833
    return-void
.end method

.method public unregisterForTransferProgress(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 730
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;->mTransferProgressRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 731
    return-void
.end method
