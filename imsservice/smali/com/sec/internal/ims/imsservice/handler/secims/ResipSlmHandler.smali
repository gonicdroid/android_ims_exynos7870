.class public Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;
.super Lcom/sec/internal/ims/imsservice/handler/SlmHandler;
.source "ResipSlmHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;,
        Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StackIFHandler;
    }
.end annotation


# static fields
.field private static final EVENT_ACCEPT_FT_SLM_MESSAGE:I = 0x2

.field private static final EVENT_ACCEPT_SLM_LMM_SESSION:I = 0x7

.field private static final EVENT_CANCEL_FT_SLM_MESSAGE:I = 0x3

.field private static final EVENT_REJECT_FT_SLM_MESSAGE:I = 0x4

.field private static final EVENT_REJECT_SLM_LMM_SESSION:I = 0x8

.field private static final EVENT_SEND_DISPOSITION_NOTIFICATION:I = 0x6

.field private static final EVENT_SEND_FT_SLM_MESSAGE:I = 0x5

.field private static final EVENT_SEND_SLM_MESSAGE:I = 0x1

.field private static final EVENT_STACK_NOTIFY:I = 0x64

.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final mImdnHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;

.field private final mIncomingFileTransferRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mIncomingMessageRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mIncomingSlmLMMSessionRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mMessageSendRequests:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;",
            ">;"
        }
    .end annotation
.end field

.field private final mMessages:Ljava/util/Map;
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "UseSparseArrays"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;",
            ">;"
        }
    .end annotation
.end field

.field private final mStackResponseHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StackIFHandler;

.field private final mTransferProgressRegistrants:Lcom/sec/internal/ims/util/RegistrantList;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 102
    const-class v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;)V
    .locals 4
    .param p1, "looper"    # Landroid/os/Looper;

    .line 195
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/SlmHandler;-><init>(Landroid/os/Looper;)V

    .line 120
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mIncomingMessageRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 121
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mIncomingFileTransferRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 122
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mTransferProgressRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 123
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mIncomingSlmLMMSessionRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 167
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mMessages:Ljava/util/Map;

    .line 172
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mMessageSendRequests:Ljava/util/Map;

    .line 196
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StackIFHandler;

    invoke-direct {v0, p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StackIFHandler;-><init>(Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mStackResponseHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StackIFHandler;

    .line 197
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;

    invoke-direct {v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mImdnHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;

    .line 200
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getInstance()Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mStackResponseHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StackIFHandler;

    const/16 v2, 0x64

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->registerSlmHandler(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 201
    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendSlmResponse;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;
    .param p1, "x1"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendSlmResponse;

    .line 100
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->handleSendMessageResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendSlmResponse;)V

    return-void
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendSlmResponse;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;
    .param p1, "x1"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendSlmResponse;

    .line 100
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->handleSendFileResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendSlmResponse;)V

    return-void
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;
    .param p1, "x1"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;

    .line 100
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->handleCancelResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;)V

    return-void
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;
    .param p1, "x1"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 100
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->handleNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    return-void
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;
    .param p1, "x1"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;

    .line 100
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->handleAcceptSlmLMMSessionResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;)V

    return-void
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;
    .param p1, "x1"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;

    .line 100
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->handleRejectSlmLMMSessionResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;)V

    return-void
.end method

.method static synthetic access$600()Ljava/lang/String;
    .locals 1

    .line 100
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method private couldBeEmailGateway(Ljava/lang/String;)Z
    .locals 6
    .param p1, "address"    # Ljava/lang/String;

    .line 1522
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "couldBeEmailGateway("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ") = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x4

    if-gt v2, v5, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    move v2, v4

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1523
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-gt v0, v5, :cond_1

    goto :goto_1

    :cond_1
    move v3, v4

    :goto_1
    return v3
.end method

.method private handleAcceptFileRequest(Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;)V
    .locals 26
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;

    .line 672
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    sget-object v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "handleAcceptFileRequest(): "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 674
    iget-object v2, v1, Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;->mRawHandle:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 677
    .local v2, "sessionHandle":I
    iget-object v3, v1, Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;->mCallback:Landroid/os/Message;

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    .line 678
    iget-object v3, v1, Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;->mCallback:Landroid/os/Message;

    new-instance v5, Lcom/sec/internal/ims/im/event/FtResult;

    sget-object v6, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    sget-object v7, Lcom/sec/internal/ims/im/event/Result$Type;->SUCCESS:Lcom/sec/internal/ims/im/event/Result$Type;

    invoke-static {v6, v7}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v6

    .line 679
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-direct {v5, v6, v7}, Lcom/sec/internal/ims/im/event/FtResult;-><init>(Lcom/sec/internal/ims/im/event/Result;Ljava/lang/Object;)V

    .line 678
    invoke-direct {v0, v3, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 680
    iput-object v4, v1, Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;->mCallback:Landroid/os/Message;

    .line 683
    :cond_0
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mMessages:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;

    .line 685
    .local v3, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;
    const-string v5, "handleAcceptFileRequest(): no listener!"

    if-nez v3, :cond_2

    .line 686
    sget-object v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v7, "handleAcceptFileRequest(): session not found!"

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 687
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mTransferProgressRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v6}, Lcom/sec/internal/ims/util/RegistrantList;->size()I

    move-result v6

    if-eqz v6, :cond_1

    .line 688
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mTransferProgressRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v6, Lcom/sec/internal/ims/util/AsyncResult;

    new-instance v15, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;

    .line 689
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget v9, v1, Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;->mMessageId:I

    const-wide/16 v10, 0x0

    const-wide/16 v12, 0x0

    sget-object v14, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;->CANCELED:Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;

    const/16 v16, 0x0

    move-object v7, v15

    move-object v4, v15

    move-object/from16 v15, v16

    invoke-direct/range {v7 .. v15}, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;-><init>(Ljava/lang/Object;IJJLcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;Lcom/sec/internal/ims/im/event/Result;)V

    const/4 v7, 0x0

    invoke-direct {v6, v7, v4, v7}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 688
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    goto :goto_0

    .line 692
    :cond_1
    sget-object v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 694
    :goto_0
    return-void

    .line 698
    :cond_2
    iget-object v4, v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mIncomingFtSession:Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;

    .line 699
    .local v4, "notify":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;->payload()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;

    move-result-object v6

    .line 700
    .local v6, "ftPayload":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;
    if-nez v6, :cond_3

    .line 701
    sget-object v5, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v7, "handleAcceptFileRequest(): ftpayload is null"

    invoke-static {v5, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 702
    return-void

    .line 704
    :cond_3
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->fileAttr()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;

    move-result-object v7

    .line 705
    .local v7, "fileAttr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v8

    .line 706
    .local v8, "imdnParams":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;
    if-nez v7, :cond_4

    .line 707
    sget-object v5, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v9, "handleAcceptFileRequest(): fileAttr is null"

    invoke-static {v5, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 708
    return-void

    .line 711
    :cond_4
    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->path()Ljava/lang/String;

    move-result-object v9

    .line 712
    .local v9, "filePath":Ljava/lang/String;
    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->contentType()Ljava/lang/String;

    move-result-object v10

    .line 713
    .local v10, "contentType":Ljava/lang/String;
    if-nez v9, :cond_5

    .line 714
    sget-object v5, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v11, "handleAcceptFileRequest(): file info is null"

    invoke-static {v5, v11}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 715
    return-void

    .line 718
    :cond_5
    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object v11

    .line 719
    .local v11, "mimeTypeMap":Landroid/webkit/MimeTypeMap;
    if-eqz v10, :cond_6

    invoke-virtual {v11, v10}, Landroid/webkit/MimeTypeMap;->hasMimeType(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_6

    .line 720
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, "."

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Landroid/webkit/MimeTypeMap;->getExtensionFromMimeType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 723
    :cond_6
    new-instance v12, Ljava/io/File;

    invoke-direct {v12, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 724
    .local v12, "in":Ljava/io/File;
    new-instance v13, Ljava/io/File;

    iget-object v14, v1, Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;->mFilePath:Ljava/lang/String;

    invoke-direct {v13, v14}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 725
    .local v13, "out":Ljava/io/File;
    invoke-static {v12, v13}, Lcom/sec/internal/ims/util/FileUtils;->copyFile(Ljava/io/File;Ljava/io/File;)Z

    move-result v14

    .line 726
    .local v14, "isCopied":Z
    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    .line 730
    iget-object v15, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mTransferProgressRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v15}, Lcom/sec/internal/ims/util/RegistrantList;->size()I

    move-result v15

    if-eqz v15, :cond_8

    .line 731
    new-instance v5, Lcom/sec/internal/ims/util/AsyncResult;

    new-instance v15, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;

    .line 732
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move/from16 v16, v2

    .end local v2    # "sessionHandle":I
    .local v16, "sessionHandle":I
    iget v2, v1, Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;->mMessageId:I

    .line 733
    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->size()J

    move-result-wide v20

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->size()J

    move-result-wide v22

    .line 734
    if-eqz v14, :cond_7

    sget-object v17, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;->COMPLETED:Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;

    move-object/from16 v24, v17

    goto :goto_1

    .line 735
    :cond_7
    sget-object v17, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;->CANCELED:Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;

    move-object/from16 v24, v17

    :goto_1
    const/16 v25, 0x0

    move-object/from16 v17, v15

    move/from16 v19, v2

    invoke-direct/range {v17 .. v25}, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;-><init>(Ljava/lang/Object;IJJLcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;Lcom/sec/internal/ims/im/event/Result;)V

    const/4 v2, 0x0

    invoke-direct {v5, v2, v15, v2}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    move-object v2, v5

    .line 737
    .local v2, "result":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mTransferProgressRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v5, v2}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 738
    .end local v2    # "result":Lcom/sec/internal/ims/util/AsyncResult;
    goto :goto_2

    .line 739
    .end local v16    # "sessionHandle":I
    .local v2, "sessionHandle":I
    :cond_8
    move/from16 v16, v2

    .end local v2    # "sessionHandle":I
    .restart local v16    # "sessionHandle":I
    sget-object v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    invoke-static {v2, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 742
    :goto_2
    return-void
.end method

.method private handleAcceptSlmLMMSessionRequest(Lcom/sec/internal/ims/im/event/AcceptSlmLMMSessionParams;)V
    .locals 12
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/AcceptSlmLMMSessionParams;

    .line 745
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleAcceptSlmLMMSessionRequest(): params "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 747
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/AcceptSlmLMMSessionParams;->mRawHandle:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 749
    .local v0, "sessionHandle":I
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 750
    .local v1, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    iget-object v2, p1, Lcom/sec/internal/ims/im/event/AcceptSlmLMMSessionParams;->mOwnImsi:Ljava/lang/String;

    const-string/jumbo v3, "slm"

    invoke-virtual {v1, v3, v2}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgentByImsi(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v2

    .line 751
    .local v2, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v2, :cond_1

    .line 752
    sget-object v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v4, "handleAcceptSlmLMMSessionRequest(): User agent not found!"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 753
    iget-object v3, p1, Lcom/sec/internal/ims/im/event/AcceptSlmLMMSessionParams;->mCallback:Landroid/os/Message;

    if-eqz v3, :cond_0

    .line 754
    iget-object v3, p1, Lcom/sec/internal/ims/im/event/AcceptSlmLMMSessionParams;->mCallback:Landroid/os/Message;

    sget-object v4, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    invoke-direct {p0, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 755
    const/4 v3, 0x0

    iput-object v3, p1, Lcom/sec/internal/ims/im/event/AcceptSlmLMMSessionParams;->mCallback:Landroid/os/Message;

    .line 757
    :cond_0
    return-void

    .line 760
    :cond_1
    new-instance v3, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 761
    .local v3, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    iget-object v4, p1, Lcom/sec/internal/ims/im/event/AcceptSlmLMMSessionParams;->mUserAlias:Ljava/lang/String;

    if-nez v4, :cond_2

    const-string v4, ""

    goto :goto_0

    :cond_2
    iget-object v4, p1, Lcom/sec/internal/ims/im/event/AcceptSlmLMMSessionParams;->mUserAlias:Ljava/lang/String;

    :goto_0
    invoke-virtual {v3, v4}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v10

    .line 764
    .local v10, "uaOffset":I
    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestAcceptSlmLMMSession;->startRequestAcceptSlmLMMSession(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 765
    int-to-long v4, v0

    invoke-static {v3, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestAcceptSlmLMMSession;->addSessionId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 766
    invoke-static {v3, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestAcceptSlmLMMSession;->addUserAlias(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 767
    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestAcceptSlmLMMSession;->endRequestAcceptSlmLMMSession(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v4

    .line 769
    .local v4, "offset":I
    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 770
    const/16 v5, 0x20b

    invoke-static {v3, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 771
    const/16 v5, 0x39

    invoke-static {v3, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 772
    invoke-static {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 773
    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v11

    .line 776
    .end local v4    # "offset":I
    .local v11, "offset":I
    const/16 v5, 0x20b

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mStackResponseHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StackIFHandler;

    const/4 v6, 0x7

    .line 777
    invoke-virtual {v4, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StackIFHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v8

    .line 776
    move-object v4, p0

    move-object v6, v3

    move v7, v11

    move-object v9, v2

    invoke-direct/range {v4 .. v9}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 778
    return-void
.end method

.method private handleAcceptSlmLMMSessionResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;)V
    .locals 6
    .param p1, "response"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;

    .line 828
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;->sessionHandle()J

    move-result-wide v0

    long-to-int v0, v0

    .line 831
    .local v0, "sessionHandle":I
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/StartSessionResponse;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateImResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v1

    .line 832
    .local v1, "result":Lcom/sec/internal/ims/im/event/Result;
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v2

    .line 834
    .local v2, "imError":Lcom/sec/internal/ims/im/ImError;
    sget-object v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "handleAcceptSlmLMMSessionResponse() sessionHandle = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", error = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 837
    return-void
.end method

.method private handleCancelFileTransfer(Lcom/sec/internal/ims/im/event/RejectFtSessionParams;)V
    .locals 7
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    .line 1332
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleCancelFileTransfer(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1334
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mRawHandle:Ljava/lang/Object;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 1335
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleCancelFileTransfer: params.mRawHandle is null!"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1336
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mCallback:Landroid/os/Message;

    if-eqz v0, :cond_0

    .line 1337
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mCallback:Landroid/os/Message;

    new-instance v2, Lcom/sec/internal/ims/im/event/FtResult;

    sget-object v3, Lcom/sec/internal/ims/im/ImError;->UNKNOWN_ERROR:Lcom/sec/internal/ims/im/ImError;

    sget-object v4, Lcom/sec/internal/ims/im/event/Result$Type;->UNKNOWN_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v3

    invoke-direct {v2, v3, v1}, Lcom/sec/internal/ims/im/event/FtResult;-><init>(Lcom/sec/internal/ims/im/event/Result;Ljava/lang/Object;)V

    invoke-direct {p0, v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1339
    iput-object v1, p1, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mCallback:Landroid/os/Message;

    .line 1341
    :cond_0
    return-void

    .line 1346
    :cond_1
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mRawHandle:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 1347
    .local v0, "sessionHandle":I
    const/4 v2, 0x0

    .line 1348
    .local v2, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;
    iget-object v3, p1, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mImdnMessageId:Ljava/lang/String;

    if-eqz v3, :cond_2

    .line 1349
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mMessageSendRequests:Ljava/util/Map;

    iget-object v4, p1, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mImdnMessageId:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v2, v3

    check-cast v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;

    .line 1352
    :cond_2
    if-eqz v2, :cond_3

    .line 1353
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v3, "handleCancelFileTransfer(): pending message - postpone"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1355
    iput-object p1, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mCancelParams:Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    .line 1356
    return-void

    .line 1359
    :cond_3
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mMessageSendRequests:Ljava/util/Map;

    iget-object v4, p1, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mImdnMessageId:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v2, v3

    check-cast v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;

    .line 1360
    if-nez v2, :cond_5

    .line 1361
    sget-object v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v4, "handleCancelFileTransfer(): unknown session!"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1362
    iget-object v3, p1, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mCallback:Landroid/os/Message;

    if-eqz v3, :cond_4

    .line 1363
    iget-object v3, p1, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mCallback:Landroid/os/Message;

    new-instance v4, Lcom/sec/internal/ims/im/event/FtResult;

    sget-object v5, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    sget-object v6, Lcom/sec/internal/ims/im/event/Result$Type;->UNKNOWN_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 1364
    invoke-static {v5, v6}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v5

    .line 1365
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Lcom/sec/internal/ims/im/event/FtResult;-><init>(Lcom/sec/internal/ims/im/event/Result;Ljava/lang/Object;)V

    .line 1363
    invoke-direct {p0, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1366
    iput-object v1, p1, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mCallback:Landroid/os/Message;

    .line 1368
    :cond_4
    return-void

    .line 1372
    :cond_5
    iget-object v1, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mCancelParams:Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    if-eqz v1, :cond_6

    .line 1373
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v3, "handleCancelFileTransfer(): cancel already in progress!"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1375
    return-void

    .line 1378
    :cond_6
    iput-object p1, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mCancelParams:Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    .line 1379
    invoke-direct {p0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->sendCancelRequestToStack(Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;)V

    .line 1380
    return-void
.end method

.method private handleCancelResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;)V
    .locals 7
    .param p1, "response"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;

    .line 1433
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;->sessionHandle()J

    move-result-wide v0

    long-to-int v0, v0

    .line 1434
    .local v0, "sessionHandle":I
    nop

    .line 1435
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v1

    .line 1434
    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateImResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v1

    .line 1437
    .local v1, "reason":Lcom/sec/internal/ims/im/event/Result;
    sget-object v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "handleCancelResponse(): sessionHandle = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", error = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1441
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mMessages:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;

    .line 1443
    .local v3, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;
    if-nez v3, :cond_0

    .line 1444
    sget-object v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v4, "handleCancelResponse(): cannot find ftsession"

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1445
    return-void

    .line 1448
    :cond_0
    iget-object v4, v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mCancelParams:Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    if-eqz v4, :cond_1

    iget-object v4, v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mCancelParams:Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    iget-object v4, v4, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mCallback:Landroid/os/Message;

    if-eqz v4, :cond_1

    .line 1449
    iget-object v4, v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mCancelParams:Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    iget-object v4, v4, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mCallback:Landroid/os/Message;

    new-instance v5, Lcom/sec/internal/ims/im/event/FtResult;

    .line 1450
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-direct {v5, v1, v6}, Lcom/sec/internal/ims/im/event/FtResult;-><init>(Lcom/sec/internal/ims/im/event/Result;Ljava/lang/Object;)V

    .line 1449
    invoke-direct {p0, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1451
    iget-object v4, v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mCancelParams:Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    iput-object v2, v4, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mCallback:Landroid/os/Message;

    goto :goto_0

    .line 1453
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v4, "handleCancelResponse(): no callback set"

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1455
    :goto_0
    return-void
.end method

.method private handleIncomingSlmFileNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 20
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 1008
    move-object/from16 v1, p0

    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleIncomingSlmFileNotify()"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1011
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v0

    const/16 v2, 0x28

    if-eq v0, v2, :cond_0

    .line 1012
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleIncomingSlmFileNotify(): invalid notify"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1013
    return-void

    .line 1016
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;-><init>()V

    move-object/from16 v2, p1

    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;

    .line 1017
    .local v3, "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;->session()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;

    move-result-object v4

    .line 1018
    .local v4, "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;->payload()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;

    move-result-object v5

    .line 1019
    .local v5, "ftPayload":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;
    if-eqz v4, :cond_17

    if-nez v5, :cond_1

    move-object/from16 v16, v3

    move-object/from16 v18, v4

    goto/16 :goto_c

    .line 1023
    :cond_1
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->fileAttr()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;

    move-result-object v6

    .line 1024
    .local v6, "fileAttr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;
    if-nez v6, :cond_2

    .line 1025
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v7, "handleIncomingSlmFileNotify(): fileAttr is null"

    invoke-static {v0, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1026
    return-void

    .line 1030
    :cond_2
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 1031
    .local v7, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;->userHandle()J

    move-result-wide v8

    long-to-int v0, v8

    invoke-virtual {v7, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v8

    .line 1032
    .local v8, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v8, :cond_3

    .line 1033
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v9, "handleIncomingSlmFileNotify(): User agent not found!"

    invoke-static {v0, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1034
    return-void

    .line 1037
    :cond_3
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->sessionHandle()J

    move-result-wide v9

    long-to-int v9, v9

    .line 1038
    .local v9, "sessionHandle":I
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;-><init>()V

    move-object v10, v0

    .line 1041
    .local v10, "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, v10, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mSessionHandle:Ljava/lang/Integer;

    .line 1042
    iput-object v3, v10, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mIncomingFtSession:Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;

    .line 1043
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mMessages:Ljava/util/Map;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v0, v11, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1044
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;->userHandle()J

    move-result-wide v11

    long-to-int v0, v11

    iput v0, v10, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mUaHandle:I

    .line 1047
    new-instance v0, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;

    invoke-direct {v0}, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;-><init>()V

    move-object v11, v0

    .line 1048
    .local v11, "event":Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mRawHandle:Ljava/lang/Object;

    .line 1049
    const/4 v0, 0x1

    iput-boolean v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mIsSlmSvcMsg:Z

    .line 1050
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;->isLmm()Z

    move-result v0

    iput-boolean v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mIsLMM:Z

    .line 1051
    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getImsiByUserAgent(Lcom/sec/internal/ims/imsservice/UserAgent;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mOwnImsi:Ljava/lang/String;

    .line 1055
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->sessionUri()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mSenderUri:Lcom/sec/ims/util/ImsUri;

    .line 1056
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->userAlias()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mUserAlias:Ljava/lang/String;

    .line 1058
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mParticipants:Ljava/util/List;

    .line 1059
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->receiversLength()I

    move-result v12

    if-ge v0, v12, :cond_5

    .line 1060
    invoke-virtual {v4, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->receivers(I)Ljava/lang/String;

    move-result-object v12

    .line 1061
    .local v12, "participant":Ljava/lang/String;
    invoke-static {v12}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v13

    .line 1062
    .local v13, "parti":Lcom/sec/ims/util/ImsUri;
    if-nez v13, :cond_4

    .line 1063
    sget-object v14, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v15, "participant has Wrong Uri."

    invoke-static {v14, v15}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 1065
    :cond_4
    iget-object v14, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mParticipants:Ljava/util/List;

    invoke-interface {v14, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1059
    .end local v12    # "participant":Ljava/lang/String;
    .end local v13    # "parti":Lcom/sec/ims/util/ImsUri;
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1069
    .end local v0    # "i":I
    :cond_5
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->preferredLineUri()Ljava/lang/String;

    move-result-object v12

    .line 1070
    .local v12, "preferredLineUri":Ljava/lang/String;
    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6

    const/4 v0, 0x0

    goto :goto_2

    :cond_6
    invoke-static {v12}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    :goto_2
    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    .line 1072
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->contentType()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mContentType:Ljava/lang/String;

    .line 1073
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->sdpContentType()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mSdpContentType:Ljava/lang/String;

    .line 1074
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->deviceName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 1075
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->deviceName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mDeviceName:Ljava/lang/String;

    .line 1077
    :cond_7
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->reliableMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 1078
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->reliableMessage()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mReliableMessage:Ljava/lang/String;

    .line 1080
    :cond_8
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->extraFt()Z

    move-result v0

    iput-boolean v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mExtraFt:Z

    .line 1083
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->name()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mFileName:Ljava/lang/String;

    .line 1084
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->path()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mFilePath:Ljava/lang/String;

    .line 1085
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->size()J

    move-result-wide v14

    iput-wide v14, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mFileSize:J

    .line 1087
    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object v14

    .line 1088
    .local v14, "mimeTypeMap":Landroid/webkit/MimeTypeMap;
    iget-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mContentType:Ljava/lang/String;

    invoke-virtual {v14, v0}, Landroid/webkit/MimeTypeMap;->hasMimeType(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 1089
    new-instance v0, Ljava/io/File;

    iget-object v15, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mFilePath:Ljava/lang/String;

    invoke-direct {v0, v15}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1090
    .local v0, "from":Ljava/io/File;
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v13, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mFilePath:Ljava/lang/String;

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, "."

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v13, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mContentType:Ljava/lang/String;

    invoke-virtual {v14, v13}, Landroid/webkit/MimeTypeMap;->getExtensionFromMimeType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    iput-object v13, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mFilePath:Ljava/lang/String;

    .line 1091
    new-instance v13, Ljava/io/File;

    iget-object v15, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mFilePath:Ljava/lang/String;

    invoke-direct {v13, v15}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1092
    .local v13, "to":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v15

    if-eqz v15, :cond_a

    .line 1093
    invoke-virtual {v0, v13}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v15

    if-nez v15, :cond_9

    .line 1094
    sget-object v15, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v3

    .end local v3    # "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    .local v16, "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    const-string v3, "handleIncomingSlmFileNotify(): failed to rename! "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1095
    invoke-virtual {v13}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1094
    invoke-static {v15, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 1093
    .end local v16    # "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    .restart local v3    # "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    :cond_9
    move-object/from16 v16, v3

    .end local v3    # "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    .restart local v16    # "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    goto :goto_3

    .line 1098
    .end local v16    # "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    .restart local v3    # "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    :cond_a
    move-object/from16 v16, v3

    .end local v3    # "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    .restart local v16    # "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    sget-object v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "handleIncomingSlmFileNotify(): file doesn\'t exist! "

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1099
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1098
    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 1088
    .end local v0    # "from":Ljava/io/File;
    .end local v13    # "to":Ljava/io/File;
    .end local v16    # "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    .restart local v3    # "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    :cond_b
    move-object/from16 v16, v3

    .line 1104
    .end local v3    # "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    .restart local v16    # "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    :goto_3
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->contributionId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mContributionId:Ljava/lang/String;

    .line 1105
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->conversationId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_c

    .line 1106
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->conversationId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mConversationId:Ljava/lang/String;

    .line 1108
    :cond_c
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->inReplyToContributionId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_d

    .line 1109
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->inReplyToContributionId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mInReplyToConversationId:Ljava/lang/String;

    .line 1112
    :cond_d
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->start()J

    move-result-wide v2

    long-to-int v0, v2

    iput v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mStart:I

    .line 1113
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->end()J

    move-result-wide v2

    long-to-int v0, v2

    iput v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mEnd:I

    .line 1114
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->isPush()Z

    move-result v0

    iput-boolean v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mPush:Z

    .line 1117
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v0

    if-eqz v0, :cond_12

    .line 1118
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->messageId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mImdnId:Ljava/lang/String;

    .line 1119
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v2, v0

    .line 1120
    .local v2, "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_4
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->notiLength()I

    move-result v3

    if-ge v0, v3, :cond_e

    .line 1121
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v3

    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->noti(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1120
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 1123
    .end local v0    # "i":I
    :cond_e
    invoke-static {v2}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateStackImdnNoti(Ljava/util/List;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mDisposition:Ljava/util/Set;

    .line 1124
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->deviceId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mDeviceId:Ljava/lang/String;

    .line 1125
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->originalToHdr()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mOriginalToHdr:Ljava/lang/String;

    .line 1127
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mRecRouteList:Ljava/util/List;

    .line 1128
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_5
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->recRouteLength()I

    move-result v3

    if-ge v0, v3, :cond_10

    .line 1129
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v3

    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->recRoute(I)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnRecRoute;

    move-result-object v3

    .line 1130
    .local v3, "route":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnRecRoute;
    if-eqz v3, :cond_f

    .line 1131
    iget-object v13, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mRecRouteList:Ljava/util/List;

    new-instance v15, Lcom/sec/internal/ims/im/ImImdnRecRoute;

    move-object/from16 v17, v2

    .end local v2    # "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .local v17, "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    iget-object v2, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mImdnId:Ljava/lang/String;

    .line 1132
    move-object/from16 v18, v4

    .end local v4    # "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    .local v18, "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnRecRoute;->uri()Ljava/lang/String;

    move-result-object v4

    move-object/from16 v19, v6

    .end local v6    # "fileAttr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;
    .local v19, "fileAttr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnRecRoute;->name()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v15, v2, v4, v6}, Lcom/sec/internal/ims/im/ImImdnRecRoute;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1131
    invoke-interface {v13, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 1130
    .end local v17    # "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v18    # "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    .end local v19    # "fileAttr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;
    .restart local v2    # "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .restart local v4    # "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    .restart local v6    # "fileAttr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;
    :cond_f
    move-object/from16 v17, v2

    move-object/from16 v18, v4

    move-object/from16 v19, v6

    .line 1128
    .end local v2    # "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v3    # "route":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnRecRoute;
    .end local v4    # "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    .end local v6    # "fileAttr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;
    .restart local v17    # "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .restart local v18    # "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    .restart local v19    # "fileAttr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;
    :goto_6
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v2, v17

    move-object/from16 v4, v18

    move-object/from16 v6, v19

    goto :goto_5

    .end local v17    # "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v18    # "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    .end local v19    # "fileAttr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;
    .restart local v2    # "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .restart local v4    # "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    .restart local v6    # "fileAttr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;
    :cond_10
    move-object/from16 v17, v2

    move-object/from16 v18, v4

    move-object/from16 v19, v6

    .line 1136
    .end local v0    # "i":I
    .end local v2    # "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v4    # "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    .end local v6    # "fileAttr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;
    .restart local v17    # "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .restart local v18    # "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    .restart local v19    # "fileAttr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;
    :try_start_0
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->datetime()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 1137
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->datetime()Ljava/lang/String;

    move-result-object v0

    .line 1136
    invoke-static {v0}, Lcom/sec/internal/ims/util/Iso8601;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0

    goto :goto_7

    .line 1137
    :cond_11
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    :goto_7
    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mImdnTime:Ljava/util/Date;
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1141
    goto :goto_8

    .line 1138
    :catch_0
    move-exception v0

    .line 1139
    .local v0, "e":Ljava/text/ParseException;
    invoke-virtual {v0}, Ljava/text/ParseException;->printStackTrace()V

    .line 1140
    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    iput-object v2, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mImdnTime:Ljava/util/Date;

    goto :goto_8

    .line 1117
    .end local v0    # "e":Ljava/text/ParseException;
    .end local v17    # "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v18    # "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    .end local v19    # "fileAttr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;
    .restart local v4    # "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    .restart local v6    # "fileAttr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;
    :cond_12
    move-object/from16 v18, v4

    move-object/from16 v19, v6

    .line 1144
    .end local v4    # "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    .end local v6    # "fileAttr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;
    .restart local v18    # "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    .restart local v19    # "fileAttr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;
    :goto_8
    new-instance v0, Lcom/sec/internal/ims/im/ImCpimNamespaces;

    invoke-direct {v0}, Lcom/sec/internal/ims/im/ImCpimNamespaces;-><init>()V

    iput-object v0, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mCpimNamespaces:Lcom/sec/internal/ims/im/ImCpimNamespaces;

    .line 1145
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_9
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->cpimNamespacesLength()I

    move-result v2

    if-ge v0, v2, :cond_15

    .line 1147
    invoke-virtual {v5, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->cpimNamespaces(I)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;

    move-result-object v2

    .line 1148
    .local v2, "protoNamespace":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;
    if-eqz v2, :cond_14

    .line 1149
    iget-object v3, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mCpimNamespaces:Lcom/sec/internal/ims/im/ImCpimNamespaces;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->name()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->uri()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Lcom/sec/internal/ims/im/ImCpimNamespaces;->addNamespace(Ljava/lang/String;Ljava/lang/String;)V

    .line 1150
    const/4 v3, 0x0

    .local v3, "j":I
    :goto_a
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->headersLength()I

    move-result v4

    if-ge v3, v4, :cond_14

    .line 1152
    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->headers(I)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;

    move-result-object v4

    .line 1153
    .local v4, "header":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;
    if-eqz v4, :cond_13

    .line 1154
    iget-object v6, v11, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mCpimNamespaces:Lcom/sec/internal/ims/im/ImCpimNamespaces;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->name()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v6, v13}, Lcom/sec/internal/ims/im/ImCpimNamespaces;->getNamespace(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImCpimNamespaces$CpimNamespace;

    move-result-object v6

    .line 1155
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;->key()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;->value()Ljava/lang/String;

    move-result-object v15

    .line 1154
    invoke-virtual {v6, v13, v15}, Lcom/sec/internal/ims/im/ImCpimNamespaces$CpimNamespace;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 1150
    .end local v4    # "header":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;
    :cond_13
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    .line 1145
    .end local v2    # "protoNamespace":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;
    .end local v3    # "j":I
    :cond_14
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 1161
    .end local v0    # "i":I
    :cond_15
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleIncomingSlmFileNotify(): "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1163
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mIncomingFileTransferRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    if-eqz v0, :cond_16

    .line 1164
    new-instance v2, Lcom/sec/internal/ims/util/AsyncResult;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v11, v3}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    goto :goto_b

    .line 1166
    :cond_16
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleIncomingSlmFileNotify(): no listener!"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1168
    :goto_b
    return-void

    .line 1019
    .end local v7    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .end local v8    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .end local v9    # "sessionHandle":I
    .end local v10    # "session":Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;
    .end local v11    # "event":Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;
    .end local v12    # "preferredLineUri":Ljava/lang/String;
    .end local v14    # "mimeTypeMap":Landroid/webkit/MimeTypeMap;
    .end local v16    # "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    .end local v18    # "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    .end local v19    # "fileAttr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;
    .local v3, "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    .local v4, "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    :cond_17
    move-object/from16 v16, v3

    move-object/from16 v18, v4

    .line 1020
    .end local v3    # "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    .end local v4    # "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    .restart local v16    # "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;
    .restart local v18    # "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    :goto_c
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleIncomingSlmFileNotify(): invalid data"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1021
    return-void
.end method

.method private handleIncomingSlmMessageNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 17
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 854
    move-object/from16 v1, p0

    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleIncomingSlmMessageNotify()"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 856
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v0

    const/16 v2, 0x44

    if-eq v0, v2, :cond_0

    .line 857
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleIncomingSlmMessageNotify(): invalid notify!"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 858
    return-void

    .line 861
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmMessageIncoming;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmMessageIncoming;-><init>()V

    move-object/from16 v2, p1

    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmMessageIncoming;

    .line 863
    .local v3, "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmMessageIncoming;
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmMessageIncoming;->msg()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;

    move-result-object v4

    .line 864
    .local v4, "message":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmMessageIncoming;->sessionData()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;

    move-result-object v5

    .line 865
    .local v5, "baseSessionData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;
    if-eqz v4, :cond_18

    if-nez v5, :cond_1

    goto/16 :goto_b

    .line 870
    :cond_1
    new-instance v0, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;

    invoke-direct {v0}, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;-><init>()V

    move-object v6, v0

    .line 873
    .local v6, "event":Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 874
    .local v7, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmMessageIncoming;->userHandle()J

    move-result-wide v8

    long-to-int v0, v8

    invoke-virtual {v7, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v8

    .line 875
    .local v8, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v8, :cond_2

    .line 876
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v9, "handleIncomingSlmMessageNotify(): User agent not found!"

    invoke-static {v0, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 877
    return-void

    .line 880
    :cond_2
    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getImsiByUserAgent(Lcom/sec/internal/ims/imsservice/UserAgent;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mOwnImsi:Ljava/lang/String;

    .line 881
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->sender()Ljava/lang/String;

    move-result-object v0

    const-string v9, "Invalid sender uri, return. uri="

    if-nez v0, :cond_3

    .line 882
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->sender()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 883
    return-void

    .line 885
    :cond_3
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->sender()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    iput-object v0, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mSender:Lcom/sec/ims/util/ImsUri;

    .line 886
    iget-object v0, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mSender:Lcom/sec/ims/util/ImsUri;

    if-nez v0, :cond_4

    .line 887
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->sender()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 888
    return-void

    .line 890
    :cond_4
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->userAlias()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mUserAlias:Ljava/lang/String;

    .line 891
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->isPublicAccountMsg()Z

    move-result v0

    iput-boolean v0, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mIsPublicAccountMsg:Z

    .line 893
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->preferredLineUri()Ljava/lang/String;

    move-result-object v9

    .line 894
    .local v9, "preferredLineUri":Ljava/lang/String;
    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 v0, 0x0

    goto :goto_0

    :cond_5
    invoke-static {v9}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    :goto_0
    iput-object v0, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mPrefUri:Lcom/sec/ims/util/ImsUri;

    .line 897
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mParticipants:Ljava/util/List;

    .line 898
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->receiversLength()I

    move-result v11

    if-ge v0, v11, :cond_6

    .line 899
    iget-object v11, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mParticipants:Ljava/util/List;

    invoke-virtual {v5, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->receivers(I)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v12

    invoke-interface {v11, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 898
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 902
    .end local v0    # "i":I
    :cond_6
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->contentType()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mContentType:Ljava/lang/String;

    .line 903
    nop

    .line 904
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->body()Ljava/lang/String;

    move-result-object v0

    iget-object v11, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mContentType:Ljava/lang/String;

    .line 903
    invoke-static {v0, v11}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->adjustMessageBody(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mBody:Ljava/lang/String;

    .line 905
    iget-object v0, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mBody:Ljava/lang/String;

    if-nez v0, :cond_7

    .line 906
    return-void

    .line 909
    :cond_7
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->silenceSupported()Z

    move-result v0

    iput-boolean v0, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mIsRoutingMsg:Z

    .line 910
    iget-boolean v0, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mIsRoutingMsg:Z

    if-eqz v0, :cond_8

    .line 911
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v11, "handleIncomingSlmMessageNotify -> routing message"

    invoke-static {v0, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 912
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->requestUri()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    iput-object v0, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mRequestUri:Lcom/sec/ims/util/ImsUri;

    .line 913
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->pAssertedId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    iput-object v0, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mPAssertedId:Lcom/sec/ims/util/ImsUri;

    .line 914
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->receiver()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    iput-object v0, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mReceiver:Lcom/sec/ims/util/ImsUri;

    .line 917
    :cond_8
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v0

    if-eqz v0, :cond_9

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->messageId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 918
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->messageId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mImdnMessageId:Ljava/lang/String;

    .line 920
    :cond_9
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v0

    if-eqz v0, :cond_a

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->originalToHdr()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_a

    .line 921
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->originalToHdr()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mOriginalToHdr:Ljava/lang/String;

    .line 925
    :cond_a
    :try_start_0
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->datetime()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 926
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->datetime()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/Iso8601;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0

    goto :goto_2

    :cond_b
    const/4 v0, 0x0

    :goto_2
    iput-object v0, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mImdnTime:Ljava/util/Date;
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    .line 929
    goto :goto_3

    .line 927
    :catch_0
    move-exception v0

    .line 928
    .local v0, "e":Ljava/text/ParseException;
    invoke-virtual {v0}, Ljava/text/ParseException;->printStackTrace()V

    .line 931
    .end local v0    # "e":Ljava/text/ParseException;
    :goto_3
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 932
    .local v0, "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v11

    if-eqz v11, :cond_c

    .line 933
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_4
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v12

    invoke-virtual {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->notiLength()I

    move-result v12

    if-ge v11, v12, :cond_c

    .line 934
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v12

    invoke-virtual {v12, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->noti(I)I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v0, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 933
    add-int/lit8 v11, v11, 0x1

    goto :goto_4

    .line 938
    .end local v11    # "i":I
    :cond_c
    nop

    .line 939
    invoke-static {v0}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateStackImdnNoti(Ljava/util/List;)Ljava/util/Set;

    move-result-object v11

    iput-object v11, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mDispositionNotification:Ljava/util/Set;

    .line 940
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->contributionId()Ljava/lang/String;

    move-result-object v11

    iput-object v11, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mContributionId:Ljava/lang/String;

    .line 941
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->conversationId()Ljava/lang/String;

    move-result-object v11

    iput-object v11, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mConversationId:Ljava/lang/String;

    .line 942
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->deviceName()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_d

    .line 943
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->deviceName()Ljava/lang/String;

    move-result-object v11

    iput-object v11, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mDeviceName:Ljava/lang/String;

    .line 946
    :cond_d
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->reliableMessage()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_e

    .line 947
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->reliableMessage()Ljava/lang/String;

    move-result-object v11

    iput-object v11, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mReliableMessage:Ljava/lang/String;

    .line 950
    :cond_e
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->extraFt()Z

    move-result v11

    iput-boolean v11, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mExtraFt:Z

    .line 952
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v11

    if-eqz v11, :cond_11

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v11

    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->recRouteLength()I

    move-result v11

    if-lez v11, :cond_11

    .line 953
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    iput-object v11, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mImdnRecRouteList:Ljava/util/List;

    .line 954
    const/4 v11, 0x0

    .restart local v11    # "i":I
    :goto_5
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v12

    invoke-virtual {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->recRouteLength()I

    move-result v12

    if-ge v11, v12, :cond_10

    .line 955
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->imdn()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;

    move-result-object v12

    invoke-virtual {v12, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->recRoute(I)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnRecRoute;

    move-result-object v12

    .line 956
    .local v12, "route":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnRecRoute;
    if-eqz v12, :cond_f

    .line 957
    sget-object v13, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "imdn route: "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnRecRoute;->uri()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 958
    iget-object v13, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mImdnRecRouteList:Ljava/util/List;

    new-instance v14, Lcom/sec/internal/ims/im/ImImdnRecRoute;

    iget-object v15, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mImdnMessageId:Ljava/lang/String;

    .line 959
    invoke-virtual {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnRecRoute;->uri()Ljava/lang/String;

    move-result-object v10

    move-object/from16 v16, v0

    .end local v0    # "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .local v16, "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-virtual {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnRecRoute;->name()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v14, v15, v10, v0}, Lcom/sec/internal/ims/im/ImImdnRecRoute;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 958
    invoke-interface {v13, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 956
    .end local v16    # "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .restart local v0    # "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    :cond_f
    move-object/from16 v16, v0

    .line 954
    .end local v0    # "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v12    # "route":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnRecRoute;
    .restart local v16    # "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    :goto_6
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v0, v16

    goto :goto_5

    .end local v16    # "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .restart local v0    # "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    :cond_10
    move-object/from16 v16, v0

    .end local v0    # "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .restart local v16    # "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    goto :goto_7

    .line 952
    .end local v11    # "i":I
    .end local v16    # "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .restart local v0    # "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    :cond_11
    move-object/from16 v16, v0

    .line 964
    .end local v0    # "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .restart local v16    # "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    :goto_7
    new-instance v0, Lcom/sec/internal/ims/im/ImCpimNamespaces;

    invoke-direct {v0}, Lcom/sec/internal/ims/im/ImCpimNamespaces;-><init>()V

    iput-object v0, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mCpimNamespaces:Lcom/sec/internal/ims/im/ImCpimNamespaces;

    .line 965
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_8
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->cpimNamespacesLength()I

    move-result v10

    if-ge v0, v10, :cond_14

    .line 966
    invoke-virtual {v4, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->cpimNamespaces(I)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;

    move-result-object v10

    .line 967
    .local v10, "nameSpace":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;
    if-eqz v10, :cond_13

    .line 968
    iget-object v11, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mCpimNamespaces:Lcom/sec/internal/ims/im/ImCpimNamespaces;

    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->name()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->uri()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v12, v13}, Lcom/sec/internal/ims/im/ImCpimNamespaces;->addNamespace(Ljava/lang/String;Ljava/lang/String;)V

    .line 969
    const/4 v11, 0x0

    .local v11, "j":I
    :goto_9
    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->headersLength()I

    move-result v12

    if-ge v11, v12, :cond_13

    .line 971
    invoke-virtual {v10, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->headers(I)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;

    move-result-object v12

    .line 972
    .local v12, "header":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;
    if-eqz v12, :cond_12

    .line 973
    iget-object v13, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mCpimNamespaces:Lcom/sec/internal/ims/im/ImCpimNamespaces;

    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->name()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Lcom/sec/internal/ims/im/ImCpimNamespaces;->getNamespace(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImCpimNamespaces$CpimNamespace;

    move-result-object v13

    .line 974
    invoke-virtual {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;->key()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;->value()Ljava/lang/String;

    move-result-object v15

    .line 973
    invoke-virtual {v13, v14, v15}, Lcom/sec/internal/ims/im/ImCpimNamespaces$CpimNamespace;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 969
    .end local v12    # "header":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;
    :cond_12
    add-int/lit8 v11, v11, 0x1

    goto :goto_9

    .line 965
    .end local v10    # "nameSpace":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;
    .end local v11    # "j":I
    :cond_13
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 981
    .end local v0    # "i":I
    :cond_14
    iget-object v0, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mSender:Lcom/sec/ims/util/ImsUri;

    iget-object v10, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mBody:Ljava/lang/String;

    invoke-direct {v1, v0, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->parseEmailOverSlm(Lcom/sec/ims/util/ImsUri;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 982
    .local v0, "email":[Ljava/lang/String;
    if-eqz v0, :cond_15

    .line 983
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v11, "sip:"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v11, 0x0

    aget-object v11, v0, v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v10

    iput-object v10, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mSender:Lcom/sec/ims/util/ImsUri;

    .line 984
    const-string v10, ""

    iput-object v10, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mUserAlias:Ljava/lang/String;

    .line 985
    const/4 v10, 0x1

    aget-object v10, v0, v10

    iput-object v10, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mBody:Ljava/lang/String;

    .line 989
    :cond_15
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmMessageIncoming;->extension()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImExtension;

    move-result-object v10

    if-eqz v10, :cond_16

    .line 990
    nop

    .line 992
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmMessageIncoming;->extension()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImExtension;

    move-result-object v10

    .line 991
    invoke-static {v10}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateFwImExtensionHeaders(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImExtension;)Ljava/util/Map;

    move-result-object v10

    iput-object v10, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mImExtensionMNOHeaders:Ljava/util/Map;

    .line 995
    :cond_16
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmMessageIncoming;->isLmm()Z

    move-result v10

    iput-boolean v10, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mIsLMM:Z

    .line 996
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->isChatbotParticipant()Z

    move-result v10

    iput-boolean v10, v6, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mIsChatbotRole:Z

    .line 998
    sget-object v10, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "handleIncomingSlmMessageNotify(): "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1000
    iget-object v10, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mIncomingMessageRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    if-eqz v10, :cond_17

    .line 1001
    new-instance v11, Lcom/sec/internal/ims/util/AsyncResult;

    const/4 v12, 0x0

    invoke-direct {v11, v12, v6, v12}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v10, v11}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    goto :goto_a

    .line 1003
    :cond_17
    sget-object v10, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v11, "handleIncomingSlmMessageNotify(): no listener!"

    invoke-static {v10, v11}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1005
    :goto_a
    return-void

    .line 866
    .end local v0    # "email":[Ljava/lang/String;
    .end local v6    # "event":Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;
    .end local v7    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .end local v8    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .end local v9    # "preferredLineUri":Ljava/lang/String;
    .end local v16    # "notiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    :cond_18
    :goto_b
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v6, "handleIncomingSlmMessageNotify(): invalid data."

    invoke-static {v0, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 867
    return-void
.end method

.method private handleNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 2
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 1458
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notifyid()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 1475
    :pswitch_0
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleNotify(): unexpected id"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 1469
    :pswitch_1
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->handleSlmSipResponseReceived(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 1470
    goto :goto_0

    .line 1472
    :pswitch_2
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->handleSlmLMMIncomingSession(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 1473
    goto :goto_0

    .line 1466
    :pswitch_3
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->handleSlmProgress(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 1467
    goto :goto_0

    .line 1463
    :pswitch_4
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->handleIncomingSlmFileNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 1464
    goto :goto_0

    .line 1460
    :pswitch_5
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->handleIncomingSlmMessageNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 1461
    nop

    .line 1477
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x4650
        :pswitch_5
        :pswitch_4
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private handleRejectSlmLMMSessionRequest(Lcom/sec/internal/ims/im/event/RejectSlmLMMSessionParams;)V
    .locals 13
    .param p1, "rejectParams"    # Lcom/sec/internal/ims/im/event/RejectSlmLMMSessionParams;

    .line 781
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleRejectSlmLMMSessionRequest: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 783
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/RejectSlmLMMSessionParams;->mRawHandle:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 785
    .local v0, "sessionHandle":I
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 786
    .local v1, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    iget-object v2, p1, Lcom/sec/internal/ims/im/event/RejectSlmLMMSessionParams;->mOwnImsi:Ljava/lang/String;

    const-string/jumbo v3, "slm"

    invoke-virtual {v1, v3, v2}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgentByImsi(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v2

    .line 787
    .local v2, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v2, :cond_1

    .line 788
    sget-object v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v4, "handleRejectSlmLMMSessionRequest(): User agent not found!"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 789
    iget-object v3, p1, Lcom/sec/internal/ims/im/event/RejectSlmLMMSessionParams;->mCallback:Landroid/os/Message;

    if-eqz v3, :cond_0

    .line 790
    iget-object v3, p1, Lcom/sec/internal/ims/im/event/RejectSlmLMMSessionParams;->mCallback:Landroid/os/Message;

    sget-object v4, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    invoke-direct {p0, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 791
    const/4 v3, 0x0

    iput-object v3, p1, Lcom/sec/internal/ims/im/event/RejectSlmLMMSessionParams;->mCallback:Landroid/os/Message;

    .line 793
    :cond_0
    return-void

    .line 796
    :cond_1
    new-instance v3, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 797
    .local v3, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    iget-object v4, p1, Lcom/sec/internal/ims/im/event/RejectSlmLMMSessionParams;->mSessionRejectReason:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    if-eqz v4, :cond_2

    .line 798
    iget-object v4, p1, Lcom/sec/internal/ims/im/event/RejectSlmLMMSessionParams;->mSessionRejectReason:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ImSessionRejectReason;->getWarningText()Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    :cond_2
    const-string v4, ""

    .line 797
    :goto_0
    invoke-virtual {v3, v4}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v10

    .line 801
    .local v10, "wTxtOffset":I
    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;->startWarningHdr(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 802
    iget-object v4, p1, Lcom/sec/internal/ims/im/event/RejectSlmLMMSessionParams;->mSessionRejectReason:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    if-eqz v4, :cond_3

    .line 803
    iget-object v4, p1, Lcom/sec/internal/ims/im/event/RejectSlmLMMSessionParams;->mSessionRejectReason:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ImSessionRejectReason;->getWarningCode()I

    move-result v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;->addCode(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 804
    invoke-static {v3, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;->addText(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 806
    :cond_3
    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;->endWarningHdr(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v11

    .line 808
    .local v11, "whOffset":I
    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRejectSlmLMMSession;->startRequestRejectSlmLMMSession(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 809
    int-to-long v4, v0

    invoke-static {v3, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRejectSlmLMMSession;->addSessionHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 810
    iget-object v4, p1, Lcom/sec/internal/ims/im/event/RejectSlmLMMSessionParams;->mSessionRejectReason:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    if-eqz v4, :cond_4

    .line 811
    iget-object v4, p1, Lcom/sec/internal/ims/im/event/RejectSlmLMMSessionParams;->mSessionRejectReason:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ImSessionRejectReason;->getSipCode()I

    move-result v4

    int-to-long v4, v4

    invoke-static {v3, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRejectSlmLMMSession;->addSipCode(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 813
    :cond_4
    invoke-static {v3, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRejectSlmLMMSession;->addWarningHdr(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 814
    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestRejectSlmLMMSession;->endRequestRejectSlmLMMSession(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v4

    .line 816
    .local v4, "offset":I
    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 817
    invoke-static {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 818
    const/16 v5, 0x20c

    invoke-static {v3, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 819
    const/16 v5, 0x3a

    invoke-static {v3, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 820
    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v12

    .line 822
    .end local v4    # "offset":I
    .local v12, "offset":I
    const/16 v5, 0x20c

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mStackResponseHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StackIFHandler;

    const/16 v6, 0x8

    .line 823
    invoke-virtual {v4, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StackIFHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v8

    .line 822
    move-object v4, p0

    move-object v6, v3

    move v7, v12

    move-object v9, v2

    invoke-direct/range {v4 .. v9}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 824
    return-void
.end method

.method private handleRejectSlmLMMSessionResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;)V
    .locals 6
    .param p1, "response"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;

    .line 841
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;->sessionHandle()J

    move-result-wide v0

    long-to-int v0, v0

    .line 844
    .local v0, "sessionHandle":I
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CloseSessionResponse;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateImResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v1

    .line 845
    .local v1, "result":Lcom/sec/internal/ims/im/event/Result;
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v2

    .line 847
    .local v2, "imError":Lcom/sec/internal/ims/im/ImError;
    sget-object v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "handleRejectSlmLMMSessionResponse() sessionHandle = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", error = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 851
    return-void
.end method

.method private handleSendFileRequest(Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;)V
    .locals 34
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;

    .line 507
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleSendFileRequest(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 510
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 511
    .local v8, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mOwnImsi:Ljava/lang/String;

    const-string/jumbo v1, "slm"

    invoke-virtual {v8, v1, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgentByImsi(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v9

    .line 512
    .local v9, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v9, :cond_1

    .line 513
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleSendMessageRequest(): UserAgent not found!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 514
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mCallback:Landroid/os/Message;

    if-eqz v0, :cond_0

    .line 515
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mCallback:Landroid/os/Message;

    new-instance v1, Lcom/sec/internal/ims/im/event/FtResult;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    sget-object v3, Lcom/sec/internal/ims/im/event/Result$Type;->ENGINE_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/im/event/FtResult;-><init>(Lcom/sec/internal/ims/im/event/Result;Ljava/lang/Object;)V

    invoke-direct {v6, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 517
    iput-object v3, v7, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mCallback:Landroid/os/Message;

    .line 519
    :cond_0
    return-void

    .line 522
    :cond_1
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;-><init>()V

    move-object v10, v0

    .line 523
    .local v10, "message":Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;
    iget v0, v7, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mMessageId:I

    iput v0, v10, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mId:I

    .line 524
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mCallback:Landroid/os/Message;

    iput-object v0, v10, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mStatusCallback:Landroid/os/Message;

    .line 525
    const/4 v0, 0x1

    iput-boolean v0, v10, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->isFile:Z

    .line 526
    iget-wide v0, v7, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mFileSize:J

    iput-wide v0, v10, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mFileSize:J

    .line 527
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mMessageSendRequests:Ljava/util/Map;

    iget-object v1, v7, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mImdnMsgId:Ljava/lang/String;

    invoke-interface {v0, v1, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 528
    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/UserAgent;->getHandle()I

    move-result v0

    iput v0, v10, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mUaHandle:I

    .line 530
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    move-object v11, v0

    .line 533
    .local v11, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mUserAlias:Ljava/lang/String;

    const-string v1, ""

    if-eqz v0, :cond_2

    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mUserAlias:Ljava/lang/String;

    goto :goto_0

    :cond_2
    move-object v0, v1

    :goto_0
    invoke-virtual {v11, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v12

    .line 534
    .local v12, "uaOffset":I
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mConfUri:Ljava/lang/String;

    if-eqz v0, :cond_3

    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mConfUri:Ljava/lang/String;

    goto :goto_1

    :cond_3
    move-object v0, v1

    :goto_1
    invoke-virtual {v11, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v13

    .line 535
    .local v13, "sessionUriOffset":I
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mInReplyToContributionId:Ljava/lang/String;

    if-eqz v0, :cond_4

    .line 536
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mInReplyToContributionId:Ljava/lang/String;

    goto :goto_2

    :cond_4
    move-object v0, v1

    .line 535
    :goto_2
    invoke-virtual {v11, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v14

    .line 537
    .local v14, "irtcOffset":I
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mPrefUri:Lcom/sec/ims/util/ImsUri;

    if-eqz v0, :cond_5

    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mPrefUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v0}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_5
    move-object v0, v1

    :goto_3
    invoke-virtual {v11, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v15

    .line 538
    .local v15, "pluOffset":I
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mSdpContentType:Ljava/lang/String;

    invoke-direct {v6, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v5

    .line 539
    .local v5, "sdpctOffset":I
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mContributionId:Ljava/lang/String;

    if-eqz v0, :cond_6

    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mContributionId:Ljava/lang/String;

    goto :goto_4

    :cond_6
    move-object v0, v1

    :goto_4
    invoke-virtual {v11, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v4

    .line 540
    .local v4, "contIdOffset":I
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mConversationId:Ljava/lang/String;

    invoke-direct {v6, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v3

    .line 541
    .local v3, "convIdOffset":I
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mFileName:Ljava/lang/String;

    invoke-direct {v6, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v2

    .line 542
    .local v2, "fnameOffset":I
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mFilePath:Ljava/lang/String;

    invoke-direct {v6, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v0

    .line 543
    .local v0, "pathOffset":I
    move-object/from16 v16, v1

    iget-object v1, v7, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mContentType:Ljava/lang/String;

    invoke-direct {v6, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v1

    .line 544
    .local v1, "fctOffset":I
    move-object/from16 v17, v8

    .end local v8    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .local v17, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    iget-object v8, v7, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mImdnMsgId:Ljava/lang/String;

    invoke-direct {v6, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v11, v8}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v8

    .line 545
    .local v8, "imdnMsgIdOffset":I
    move-object/from16 v18, v10

    .end local v10    # "message":Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;
    .local v18, "message":Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;
    iget-object v10, v7, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mDispositionNotification:Ljava/util/Set;

    invoke-static {v10}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateFwImdnNoti(Ljava/util/Set;)[I

    move-result-object v10

    invoke-static {v11, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->createNotiVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v10

    .line 547
    .local v10, "notiOffset":I
    move-object/from16 v19, v9

    .end local v9    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .local v19, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    iget-object v9, v7, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mDeviceName:Ljava/lang/String;

    invoke-direct {v6, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v11, v9}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v9

    .line 548
    .local v9, "devNameOffset":I
    move/from16 v20, v9

    .end local v9    # "devNameOffset":I
    .local v20, "devNameOffset":I
    iget-object v9, v7, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mReliableMessage:Ljava/lang/String;

    invoke-direct {v6, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v11, v9}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v9

    .line 549
    .local v9, "relMsgOffset":I
    iget-object v6, v7, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mRecipients:Ljava/util/Set;

    invoke-interface {v6}, Ljava/util/Set;->size()I

    move-result v6

    new-array v6, v6, [I

    .line 550
    .local v6, "pOffsetArr":[I
    const/16 v21, 0x0

    .line 552
    .local v21, "i":I
    move/from16 v22, v9

    .end local v9    # "relMsgOffset":I
    .local v22, "relMsgOffset":I
    iget-object v9, v7, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mRecipients:Ljava/util/Set;

    invoke-interface {v9}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_5
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v23

    if-eqz v23, :cond_9

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v23

    check-cast v23, Lcom/sec/ims/util/ImsUri;

    .line 553
    .local v23, "uri":Lcom/sec/ims/util/ImsUri;
    if-eqz v23, :cond_7

    invoke-virtual/range {v23 .. v23}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v24

    move-object/from16 v33, v24

    move-object/from16 v24, v9

    move-object/from16 v9, v33

    goto :goto_6

    :cond_7
    move-object/from16 v24, v9

    move-object/from16 v9, v16

    :goto_6
    invoke-virtual {v11, v9}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v9

    .line 554
    .local v9, "uriOffset":I
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Participant;->startParticipant(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 555
    invoke-static {v11, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Participant;->addUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 556
    move/from16 v25, v9

    .end local v9    # "uriOffset":I
    .local v25, "uriOffset":I
    iget-boolean v9, v7, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mIsBroadcastMsg:Z

    if-eqz v9, :cond_8

    .line 557
    const/4 v9, 0x2

    invoke-static {v11, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Participant;->addCopyControl(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 559
    :cond_8
    add-int/lit8 v9, v21, 0x1

    .end local v21    # "i":I
    .local v9, "i":I
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Participant;->endParticipant(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v26

    aput v26, v6, v21

    .line 560
    .end local v23    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v25    # "uriOffset":I
    move/from16 v21, v9

    move-object/from16 v9, v24

    goto :goto_5

    .line 561
    .end local v9    # "i":I
    .restart local v21    # "i":I
    :cond_9
    invoke-static {v11, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendImSlmMessage;->createParticipantVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v9

    .line 563
    .local v9, "pOffset":I
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->startBaseSessionData(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 564
    invoke-static {v11, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->addUserAlias(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 565
    invoke-static {v11, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->addSessionUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 566
    invoke-static {v11, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->addInReplyToContributionId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 567
    invoke-static {v11, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->addPreferredLineUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 568
    invoke-static {v11, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->addSdpContentType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 569
    move/from16 v16, v5

    .end local v5    # "sdpctOffset":I
    .local v16, "sdpctOffset":I
    iget-object v5, v7, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mContributionId:Ljava/lang/String;

    if-eqz v5, :cond_a

    .line 570
    invoke-static {v11, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->addContributionId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 572
    :cond_a
    iget-object v5, v7, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mConversationId:Ljava/lang/String;

    if-eqz v5, :cond_b

    .line 573
    invoke-static {v11, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->addConversationId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 575
    :cond_b
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->endBaseSessionData(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v5

    .line 577
    .local v5, "bsdOffset":I
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->startImFileAttr(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 578
    invoke-static {v11, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->addName(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 579
    invoke-static {v11, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->addPath(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 580
    invoke-static {v11, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->addContentType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 581
    move/from16 v23, v0

    move/from16 v24, v1

    .end local v0    # "pathOffset":I
    .end local v1    # "fctOffset":I
    .local v23, "pathOffset":I
    .local v24, "fctOffset":I
    iget-wide v0, v7, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mFileSize:J

    long-to-int v0, v0

    int-to-long v0, v0

    invoke-static {v11, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->addSize(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 582
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImFileAttr;->endImFileAttr(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 584
    .local v1, "fileOffset":I
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->startImdnParams(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 585
    invoke-static {v11, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->addMessageId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 586
    invoke-static {v11, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->addNoti(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 587
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->endImdnParams(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v0

    .line 589
    .local v0, "imdnpOffset":I
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->startFtPayloadParam(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 590
    invoke-static {v11, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->addImdn(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 591
    invoke-static {v11, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->addFileAttr(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 592
    move/from16 v25, v0

    .end local v0    # "imdnpOffset":I
    .local v25, "imdnpOffset":I
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mDeviceName:Ljava/lang/String;

    if-eqz v0, :cond_c

    .line 593
    move/from16 v0, v20

    .end local v20    # "devNameOffset":I
    .local v0, "devNameOffset":I
    invoke-static {v11, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->addDeviceName(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    goto :goto_7

    .line 592
    .end local v0    # "devNameOffset":I
    .restart local v20    # "devNameOffset":I
    :cond_c
    move/from16 v0, v20

    .line 595
    .end local v20    # "devNameOffset":I
    .restart local v0    # "devNameOffset":I
    :goto_7
    move/from16 v20, v0

    .end local v0    # "devNameOffset":I
    .restart local v20    # "devNameOffset":I
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mReliableMessage:Ljava/lang/String;

    if-eqz v0, :cond_d

    .line 596
    move/from16 v0, v22

    .end local v22    # "relMsgOffset":I
    .local v0, "relMsgOffset":I
    invoke-static {v11, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->addReliableMessage(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    goto :goto_8

    .line 595
    .end local v0    # "relMsgOffset":I
    .restart local v22    # "relMsgOffset":I
    :cond_d
    move/from16 v0, v22

    .line 598
    .end local v22    # "relMsgOffset":I
    .restart local v0    # "relMsgOffset":I
    :goto_8
    move/from16 v22, v0

    .end local v0    # "relMsgOffset":I
    .restart local v22    # "relMsgOffset":I
    iget-boolean v0, v7, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mExtraFt:Z

    invoke-static {v11, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->addExtraFt(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 599
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/FtPayloadParam;->endFtPayloadParam(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v0

    .line 601
    .local v0, "ftpOffset":I
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendSlmFile;->startRequestSendSlmFile(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 602
    move/from16 v26, v1

    .end local v1    # "fileOffset":I
    .local v26, "fileOffset":I
    invoke-virtual/range {v19 .. v19}, Lcom/sec/internal/ims/imsservice/UserAgent;->getHandle()I

    move-result v1

    move/from16 v27, v2

    .end local v2    # "fnameOffset":I
    .local v27, "fnameOffset":I
    int-to-long v1, v1

    invoke-static {v11, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendSlmFile;->addRegistrationHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 603
    invoke-static {v11, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendSlmFile;->addParticipant(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 604
    invoke-static {v11, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendSlmFile;->addPayloadParam(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 605
    invoke-static {v11, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendSlmFile;->addSessionData(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 606
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendSlmFile;->endRequestSendSlmFile(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 608
    .local v1, "offset":I
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 609
    invoke-static {v11, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 610
    const/16 v2, 0x209

    invoke-static {v11, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 611
    const/16 v2, 0x32

    invoke-static {v11, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 612
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v28

    .line 614
    .end local v1    # "offset":I
    .local v28, "offset":I
    move-object/from16 v2, p0

    iget-object v1, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mStackResponseHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StackIFHandler;

    move/from16 v30, v0

    .end local v0    # "ftpOffset":I
    .local v30, "ftpOffset":I
    const/4 v0, 0x5

    .line 615
    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StackIFHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v31

    .line 614
    move/from16 v33, v22

    move/from16 v22, v20

    move/from16 v20, v23

    move/from16 v23, v33

    .local v20, "pathOffset":I
    .local v22, "devNameOffset":I
    .local v23, "relMsgOffset":I
    move-object/from16 v0, p0

    const/16 v1, 0x209

    move-object v2, v11

    move/from16 v29, v3

    .end local v3    # "convIdOffset":I
    .local v29, "convIdOffset":I
    move/from16 v3, v28

    move/from16 v32, v4

    .end local v4    # "contIdOffset":I
    .local v32, "contIdOffset":I
    move-object/from16 v4, v31

    move/from16 v31, v5

    .end local v5    # "bsdOffset":I
    .local v31, "bsdOffset":I
    move-object/from16 v5, v19

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 616
    return-void
.end method

.method private handleSendFileResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendSlmResponse;)V
    .locals 13
    .param p1, "response"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendSlmResponse;

    .line 619
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleSendFileResponse()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 621
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mMessageSendRequests:Ljava/util/Map;

    .line 622
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendSlmResponse;->imdnMessageId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;

    .line 624
    .local v0, "message":Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;
    if-nez v0, :cond_0

    .line 625
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleSendFileResponse(): no StandaloneMessage found!"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 626
    return-void

    .line 628
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendSlmResponse;->slmMode()J

    move-result-wide v1

    long-to-int v1, v1

    invoke-static {v1}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateSlmMode(I)Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mMode:Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;

    .line 632
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mCancelParams:Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    if-eqz v1, :cond_1

    .line 633
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleSendFileResponse(): send pending cancel request"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 635
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->sendCancelRequestToStack(Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;)V

    .line 636
    return-void

    .line 638
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendSlmResponse;->sessionHandle()J

    move-result-wide v1

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mSessionHandle:Ljava/lang/Integer;

    .line 639
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendSlmResponse;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateFtResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v1

    .line 641
    .local v1, "reason":Lcom/sec/internal/ims/im/event/Result;
    sget-object v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "handleSendFileResponse(): sessionHandle = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mSessionHandle:Ljava/lang/Integer;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ", result = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 643
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mStatusCallback:Landroid/os/Message;

    if-eqz v3, :cond_2

    .line 644
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mStatusCallback:Landroid/os/Message;

    new-instance v4, Lcom/sec/internal/ims/im/event/FtResult;

    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mSessionHandle:Ljava/lang/Integer;

    invoke-direct {v4, v1, v5}, Lcom/sec/internal/ims/im/event/FtResult;-><init>(Lcom/sec/internal/ims/im/event/Result;Ljava/lang/Object;)V

    invoke-direct {p0, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 646
    iput-object v2, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mStatusCallback:Landroid/os/Message;

    .line 649
    :cond_2
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    if-eq v3, v4, :cond_3

    .line 650
    sget-object v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "request sendFile is failed!"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 651
    return-void

    .line 654
    :cond_3
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mMessages:Ljava/util/Map;

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mSessionHandle:Ljava/lang/Integer;

    invoke-interface {v3, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 655
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mMode:Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;

    sget-object v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;->PAGER:Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;

    if-ne v3, v4, :cond_5

    .line 656
    new-instance v12, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;

    .line 657
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendSlmResponse;->sessionHandle()J

    move-result-wide v3

    long-to-int v3, v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v5, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mId:I

    iget-wide v6, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mFileSize:J

    const-wide/16 v8, 0x0

    sget-object v10, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;->TRANSFERRING:Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;

    move-object v3, v12

    move-object v11, v1

    invoke-direct/range {v3 .. v11}, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;-><init>(Ljava/lang/Object;IJJLcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;Lcom/sec/internal/ims/im/event/Result;)V

    .line 659
    .local v3, "progress":Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;
    new-instance v4, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {v4, v2, v3, v2}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    move-object v2, v4

    .line 660
    .local v2, "result":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mTransferProgressRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/RegistrantList;->size()I

    move-result v4

    if-eqz v4, :cond_4

    .line 661
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mTransferProgressRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v4, v2}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    goto :goto_0

    .line 663
    :cond_4
    sget-object v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v5, "handleSendFileResponse(): no listener!"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 666
    .end local v2    # "result":Lcom/sec/internal/ims/util/AsyncResult;
    .end local v3    # "progress":Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;
    :cond_5
    :goto_0
    return-void
.end method

.method private handleSendMessageRequest(Lcom/sec/internal/ims/im/event/SendSlmMessageParams;)V
    .locals 38
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/SendSlmMessageParams;

    .line 321
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleSendMessageRequest(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 324
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 325
    .local v8, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mOwnImsi:Ljava/lang/String;

    const-string/jumbo v1, "slm"

    invoke-virtual {v8, v1, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgentByImsi(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v9

    .line 326
    .local v9, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v9, :cond_1

    .line 327
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleSendMessageRequest(): UserAgent not found!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 328
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mCallback:Landroid/os/Message;

    if-eqz v0, :cond_0

    .line 329
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mCallback:Landroid/os/Message;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    sget-object v2, Lcom/sec/internal/ims/im/event/Result$Type;->ENGINE_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 330
    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v1

    .line 329
    invoke-direct {v6, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 332
    :cond_0
    return-void

    .line 335
    :cond_1
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;-><init>()V

    move-object v10, v0

    .line 336
    .local v10, "message":Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;
    iget v0, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mMessageId:I

    iput v0, v10, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mId:I

    .line 337
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mCallback:Landroid/os/Message;

    iput-object v0, v10, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mStatusCallback:Landroid/os/Message;

    .line 338
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mMessageSendRequests:Ljava/util/Map;

    iget-object v1, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mImdnMessageId:Ljava/lang/String;

    invoke-interface {v0, v1, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 339
    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/UserAgent;->getHandle()I

    move-result v0

    iput v0, v10, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mUaHandle:I

    .line 340
    iget-boolean v0, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mIsChatbotParticipant:Z

    iput-boolean v0, v10, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mIsChatbotMessage:Z

    .line 342
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mContentType:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "charset="

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 343
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleSendMessageRequest(): missed charset, use utf8!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 344
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mContentType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ";charset=UTF-8"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mContentType:Ljava/lang/String;

    .line 347
    :cond_2
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    move-object v11, v0

    .line 350
    .local v11, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mReceivers:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    new-array v12, v0, [I

    .line 351
    .local v12, "pOffsetArr":[I
    const/4 v0, 0x0

    .line 352
    .local v0, "i":I
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mUserAlias:Ljava/lang/String;

    const-string v2, ""

    if-eqz v1, :cond_3

    iget-object v1, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mUserAlias:Ljava/lang/String;

    goto :goto_0

    :cond_3
    move-object v1, v2

    :goto_0
    invoke-virtual {v11, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v13

    .line 353
    .local v13, "uaOffset":I
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mInReplyToContributionId:Ljava/lang/String;

    if-eqz v1, :cond_4

    .line 354
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mInReplyToContributionId:Ljava/lang/String;

    goto :goto_1

    :cond_4
    move-object v1, v2

    .line 353
    :goto_1
    invoke-virtual {v11, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v14

    .line 355
    .local v14, "irtcOffset":I
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mPrefUri:Lcom/sec/ims/util/ImsUri;

    if-eqz v1, :cond_5

    iget-object v1, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mPrefUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_5
    move-object v1, v2

    :goto_2
    invoke-virtual {v11, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v15

    .line 356
    .local v15, "pluOffset":I
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mContributionId:Ljava/lang/String;

    if-eqz v1, :cond_6

    iget-object v1, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mContributionId:Ljava/lang/String;

    goto :goto_3

    :cond_6
    move-object v1, v2

    :goto_3
    invoke-virtual {v11, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v5

    .line 357
    .local v5, "contIdOffset":I
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mConversationId:Ljava/lang/String;

    invoke-direct {v6, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v4

    .line 358
    .local v4, "convIdOffset":I
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mReportMsgParams:Lcom/sec/internal/ims/im/event/SendReportMsgParams;

    if-eqz v1, :cond_7

    .line 359
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mReportMsgParams:Lcom/sec/internal/ims/im/event/SendReportMsgParams;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/event/SendReportMsgParams;->getSpamFrom()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    :cond_7
    move-object v1, v2

    .line 358
    :goto_4
    invoke-virtual {v11, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v3

    .line 360
    .local v3, "spamFromOffset":I
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mReportMsgParams:Lcom/sec/internal/ims/im/event/SendReportMsgParams;

    if-eqz v1, :cond_8

    .line 361
    iget-object v1, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mReportMsgParams:Lcom/sec/internal/ims/im/event/SendReportMsgParams;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/event/SendReportMsgParams;->getSpamTo()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_5

    :cond_8
    move-object v1, v2

    .line 360
    :goto_5
    invoke-virtual {v11, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v1

    .line 362
    .local v1, "spamToOffset":I
    move/from16 v16, v0

    .end local v0    # "i":I
    .local v16, "i":I
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mReportMsgParams:Lcom/sec/internal/ims/im/event/SendReportMsgParams;

    if-eqz v0, :cond_9

    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mReportMsgParams:Lcom/sec/internal/ims/im/event/SendReportMsgParams;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/event/SendReportMsgParams;->getSpamDate()Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    :cond_9
    move-object v0, v2

    :goto_6
    invoke-virtual {v11, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v0

    .line 363
    .local v0, "spamDOffset":I
    move-object/from16 v17, v2

    iget-object v2, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mImdnMessageId:Ljava/lang/String;

    invoke-direct {v6, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v2

    .line 364
    .local v2, "imdnMsgIdOffset":I
    move-object/from16 v18, v8

    .end local v8    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .local v18, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    iget-object v8, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mDispositionNotification:Ljava/util/Set;

    invoke-static {v8}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateFwImdnNoti(Ljava/util/Set;)[I

    move-result-object v8

    invoke-static {v11, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->createNotiVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v8

    .line 366
    .local v8, "notiOffset":I
    move-object/from16 v19, v10

    .end local v10    # "message":Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;
    .local v19, "message":Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;
    iget-object v10, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mImdnTime:Ljava/util/Date;

    invoke-static {v10}, Lcom/sec/internal/ims/util/Iso8601;->formatMillis(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v11, v10}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v10

    .line 367
    .local v10, "dtOffset":I
    move-object/from16 v20, v9

    .end local v9    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .local v20, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    iget-object v9, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mBody:Ljava/lang/String;

    invoke-direct {v6, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v11, v9}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v9

    .line 368
    .local v9, "bodyOffset":I
    move/from16 v21, v9

    .end local v9    # "bodyOffset":I
    .local v21, "bodyOffset":I
    iget-object v9, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mContentType:Ljava/lang/String;

    invoke-direct {v6, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v11, v9}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v9

    .line 369
    .local v9, "ctOffset":I
    move/from16 v22, v9

    .end local v9    # "ctOffset":I
    .local v22, "ctOffset":I
    iget-object v9, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mDeviceName:Ljava/lang/String;

    invoke-direct {v6, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v11, v9}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v9

    .line 370
    .local v9, "devNameOffset":I
    move/from16 v23, v9

    .end local v9    # "devNameOffset":I
    .local v23, "devNameOffset":I
    iget-object v9, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mReliableMessage:Ljava/lang/String;

    invoke-direct {v6, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v11, v9}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v9

    .line 373
    .local v9, "relMsgOffset":I
    iget-object v6, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mReceivers:Ljava/util/Set;

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_7
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v24

    if-eqz v24, :cond_c

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v24

    check-cast v24, Lcom/sec/ims/util/ImsUri;

    .line 374
    .local v24, "uri":Lcom/sec/ims/util/ImsUri;
    if-eqz v24, :cond_a

    invoke-virtual/range {v24 .. v24}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v25

    move-object/from16 v37, v25

    move-object/from16 v25, v6

    move-object/from16 v6, v37

    goto :goto_8

    :cond_a
    move-object/from16 v25, v6

    move-object/from16 v6, v17

    :goto_8
    invoke-virtual {v11, v6}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v6

    .line 375
    .local v6, "uriOffset":I
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Participant;->startParticipant(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 376
    invoke-static {v11, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Participant;->addUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 377
    move/from16 v26, v6

    .end local v6    # "uriOffset":I
    .local v26, "uriOffset":I
    iget-boolean v6, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mIsBroadcastMsg:Z

    if-eqz v6, :cond_b

    .line 378
    const/4 v6, 0x2

    invoke-static {v11, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Participant;->addCopyControl(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 380
    :cond_b
    add-int/lit8 v6, v16, 0x1

    .end local v16    # "i":I
    .local v6, "i":I
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Participant;->endParticipant(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v27

    aput v27, v12, v16

    .line 381
    .end local v24    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v26    # "uriOffset":I
    move/from16 v16, v6

    move-object/from16 v6, v25

    goto :goto_7

    .line 383
    .end local v6    # "i":I
    .restart local v16    # "i":I
    :cond_c
    invoke-static {v11, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendImSlmMessage;->createParticipantVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v6

    .line 385
    .local v6, "pOffset":I
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->startBaseSessionData(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 386
    invoke-static {v11, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->addUserAlias(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 387
    invoke-static {v11, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->addInReplyToContributionId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 388
    invoke-static {v11, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->addPreferredLineUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 389
    move-object/from16 v17, v12

    .end local v12    # "pOffsetArr":[I
    .local v17, "pOffsetArr":[I
    iget-object v12, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mConversationId:Ljava/lang/String;

    if-eqz v12, :cond_d

    .line 390
    invoke-static {v11, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->addConversationId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 392
    :cond_d
    iget-object v12, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mContributionId:Ljava/lang/String;

    if-eqz v12, :cond_e

    .line 393
    invoke-static {v11, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->addContributionId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 395
    :cond_e
    iget-boolean v12, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mIsChatbotParticipant:Z

    invoke-static {v11, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->addIsChatbotParticipant(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 396
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/BaseSessionData;->endBaseSessionData(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v12

    .line 398
    .local v12, "bsdOffset":I
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ReportMessageHdr;->startReportMessageHdr(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 400
    invoke-static {v11, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ReportMessageHdr;->addSpamFrom(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 401
    invoke-static {v11, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ReportMessageHdr;->addSpamTo(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 402
    invoke-static {v11, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ReportMessageHdr;->addSpamDate(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 403
    move/from16 v24, v1

    .end local v1    # "spamToOffset":I
    .local v24, "spamToOffset":I
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ReportMessageHdr;->endReportMessageHdr(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v1

    .line 405
    .local v1, "rmhOffset":I
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->startImdnParams(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 406
    invoke-static {v11, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->addMessageId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 407
    move/from16 v25, v0

    .end local v0    # "spamDOffset":I
    .local v25, "spamDOffset":I
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mImdnTime:Ljava/util/Date;

    if-eqz v0, :cond_f

    .line 408
    invoke-static {v11, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->addDatetime(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 410
    :cond_f
    invoke-static {v11, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->addNoti(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 411
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnParams;->endImdnParams(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v0

    .line 413
    .local v0, "imdnpOffset":I
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->startImMessageParam(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 414
    invoke-static {v11, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->addUserAlias(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 415
    move/from16 v26, v8

    move/from16 v8, v21

    .end local v21    # "bodyOffset":I
    .local v8, "bodyOffset":I
    .local v26, "notiOffset":I
    invoke-static {v11, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->addBody(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 416
    move/from16 v8, v22

    .end local v22    # "ctOffset":I
    .local v8, "ctOffset":I
    .restart local v21    # "bodyOffset":I
    invoke-static {v11, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->addContentType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 417
    move/from16 v22, v2

    .end local v2    # "imdnMsgIdOffset":I
    .local v22, "imdnMsgIdOffset":I
    iget-object v2, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mDeviceName:Ljava/lang/String;

    if-eqz v2, :cond_10

    .line 418
    move/from16 v2, v23

    .end local v23    # "devNameOffset":I
    .local v2, "devNameOffset":I
    invoke-static {v11, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->addDeviceName(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    goto :goto_9

    .line 417
    .end local v2    # "devNameOffset":I
    .restart local v23    # "devNameOffset":I
    :cond_10
    move/from16 v2, v23

    .line 420
    .end local v23    # "devNameOffset":I
    .restart local v2    # "devNameOffset":I
    :goto_9
    move/from16 v23, v2

    .end local v2    # "devNameOffset":I
    .restart local v23    # "devNameOffset":I
    iget-object v2, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mReliableMessage:Ljava/lang/String;

    if-eqz v2, :cond_11

    .line 421
    invoke-static {v11, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->addReliableMessage(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 423
    :cond_11
    iget-boolean v2, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mExtraFt:Z

    invoke-static {v11, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->addExtraFt(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 424
    iget-boolean v2, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mIsPublicAccountMsg:Z

    invoke-static {v11, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->addIsPublicAccountMsg(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 425
    invoke-static {v11, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->addImdn(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 426
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->endImMessageParam(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 428
    .local v2, "immpOffset":I
    new-instance v27, Ljava/util/ArrayList;

    invoke-direct/range {v27 .. v27}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v28, v27

    .line 429
    .local v28, "cpimNamespacesOffsetIntegers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/16 v27, -0x1

    .line 431
    .local v27, "cpimNamespacesVectorOffset":I
    move/from16 v29, v0

    .end local v0    # "imdnpOffset":I
    .local v29, "imdnpOffset":I
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mMaapTrafficType:Ljava/lang/String;

    if-eqz v0, :cond_13

    .line 432
    const-string v0, "maap"

    invoke-virtual {v11, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v0

    .line 433
    .local v0, "cpimNamespaceNameOffset":I
    move/from16 v30, v3

    .end local v3    # "spamFromOffset":I
    .local v30, "spamFromOffset":I
    const-string v3, "<http://www.gsma.com/rcs/maap/>"

    invoke-virtual {v11, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v3

    .line 434
    .local v3, "cpimNamespaceUriOffset":I
    move/from16 v31, v4

    .end local v4    # "convIdOffset":I
    .local v31, "convIdOffset":I
    const-string v4, "Traffic-Type"

    invoke-virtual {v11, v4}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v4

    .line 435
    .local v4, "cpimNamespaceKeyOffset":I
    move/from16 v32, v5

    .end local v5    # "contIdOffset":I
    .local v32, "contIdOffset":I
    iget-object v5, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mMaapTrafficType:Ljava/lang/String;

    invoke-virtual {v11, v5}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v5

    .line 437
    .local v5, "cpimNamespaceValueOffset":I
    nop

    .line 438
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;->startPair(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 439
    nop

    .line 440
    invoke-static {v11, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;->addKey(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 441
    nop

    .line 442
    invoke-static {v11, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;->addValue(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 443
    nop

    .line 444
    move/from16 v33, v4

    .end local v4    # "cpimNamespaceKeyOffset":I
    .local v33, "cpimNamespaceKeyOffset":I
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace_/Pair;->endPair(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v4

    .line 446
    .local v4, "headersOffset":I
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->startCpimNamespace(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 447
    invoke-static {v11, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->addName(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 448
    invoke-static {v11, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->addUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 449
    invoke-static {v11, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->addHeaders(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 450
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/CpimNamespace;->endCpimNamespace(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v34

    move/from16 v35, v0

    .end local v0    # "cpimNamespaceNameOffset":I
    .local v35, "cpimNamespaceNameOffset":I
    invoke-static/range {v34 .. v34}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move/from16 v34, v8

    move-object/from16 v8, v28

    .end local v28    # "cpimNamespacesOffsetIntegers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .local v8, "cpimNamespacesOffsetIntegers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .local v34, "ctOffset":I
    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 452
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [I

    .line 453
    .local v0, "cpimNamespacesOffset":[I
    const/16 v28, 0x0

    move/from16 v36, v3

    move/from16 v3, v28

    .local v3, "j":I
    .local v36, "cpimNamespaceUriOffset":I
    :goto_a
    move/from16 v28, v4

    .end local v4    # "headersOffset":I
    .local v28, "headersOffset":I
    array-length v4, v0

    if-ge v3, v4, :cond_12

    .line 455
    invoke-virtual {v8, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aput v4, v0, v3

    .line 453
    add-int/lit8 v3, v3, 0x1

    move/from16 v4, v28

    goto :goto_a

    .line 457
    .end local v3    # "j":I
    :cond_12
    invoke-static {v11, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->createCpimNamespacesVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v27

    move/from16 v5, v27

    goto :goto_b

    .line 431
    .end local v0    # "cpimNamespacesOffset":[I
    .end local v30    # "spamFromOffset":I
    .end local v31    # "convIdOffset":I
    .end local v32    # "contIdOffset":I
    .end local v33    # "cpimNamespaceKeyOffset":I
    .end local v34    # "ctOffset":I
    .end local v35    # "cpimNamespaceNameOffset":I
    .end local v36    # "cpimNamespaceUriOffset":I
    .local v3, "spamFromOffset":I
    .local v4, "convIdOffset":I
    .local v5, "contIdOffset":I
    .local v8, "ctOffset":I
    .local v28, "cpimNamespacesOffsetIntegers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    :cond_13
    move/from16 v30, v3

    move/from16 v31, v4

    move/from16 v32, v5

    move/from16 v34, v8

    move-object/from16 v8, v28

    .end local v3    # "spamFromOffset":I
    .end local v4    # "convIdOffset":I
    .end local v5    # "contIdOffset":I
    .end local v28    # "cpimNamespacesOffsetIntegers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .local v8, "cpimNamespacesOffsetIntegers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .restart local v30    # "spamFromOffset":I
    .restart local v31    # "convIdOffset":I
    .restart local v32    # "contIdOffset":I
    .restart local v34    # "ctOffset":I
    move/from16 v5, v27

    .line 460
    .end local v27    # "cpimNamespacesVectorOffset":I
    .local v5, "cpimNamespacesVectorOffset":I
    :goto_b
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendImSlmMessage;->startRequestSendImSlmMessage(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 461
    invoke-virtual/range {v20 .. v20}, Lcom/sec/internal/ims/imsservice/UserAgent;->getHandle()I

    move-result v0

    int-to-long v3, v0

    invoke-static {v11, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendImSlmMessage;->addRegistrationHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 462
    invoke-static {v11, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendImSlmMessage;->addMessageParam(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 463
    iget-object v0, v7, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mMaapTrafficType:Ljava/lang/String;

    if-eqz v0, :cond_14

    .line 464
    invoke-static {v11, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImMessageParam;->addCpimNamespaces(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 466
    :cond_14
    invoke-static {v11, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendImSlmMessage;->addReportData(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 467
    invoke-static {v11, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendImSlmMessage;->addSessionData(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 468
    invoke-static {v11, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendImSlmMessage;->addParticipant(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 469
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendImSlmMessage;->endRequestSendImSlmMessage(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v0

    .line 471
    .local v0, "offset":I
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 472
    invoke-static {v11, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 473
    const/16 v3, 0x208

    invoke-static {v11, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 474
    const/16 v3, 0x31

    invoke-static {v11, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 475
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v27

    .line 478
    .end local v0    # "offset":I
    .local v27, "offset":I
    move-object/from16 v4, p0

    iget-object v0, v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mStackResponseHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StackIFHandler;

    .line 479
    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StackIFHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v33

    .line 478
    move-object/from16 v0, p0

    move/from16 v28, v1

    const/16 v1, 0x208

    .end local v1    # "rmhOffset":I
    .local v28, "rmhOffset":I
    move/from16 v35, v2

    .end local v2    # "immpOffset":I
    .local v35, "immpOffset":I
    move-object v2, v11

    move/from16 v3, v27

    move-object/from16 v4, v33

    move/from16 v33, v5

    .end local v5    # "cpimNamespacesVectorOffset":I
    .local v33, "cpimNamespacesVectorOffset":I
    move-object/from16 v5, v20

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 480
    return-void
.end method

.method private handleSendMessageResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendSlmResponse;)V
    .locals 6
    .param p1, "response"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendSlmResponse;

    .line 483
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleSendMessageResponse()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 485
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mMessageSendRequests:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendSlmResponse;->imdnMessageId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;

    .line 487
    .local v0, "message":Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;
    if-nez v0, :cond_0

    .line 488
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "no message found!"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 489
    return-void

    .line 491
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendSlmResponse;->slmMode()J

    move-result-wide v1

    long-to-int v1, v1

    invoke-static {v1}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateSlmMode(I)Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mMode:Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;

    .line 492
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendSlmResponse;->sessionHandle()J

    move-result-wide v1

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mSessionHandle:Ljava/lang/Integer;

    .line 493
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendSlmResponse;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateImResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v1

    .line 494
    .local v1, "reason":Lcom/sec/internal/ims/im/event/Result;
    sget-object v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "handleSendMessageResponse(): sessionHandle = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mSessionHandle:Ljava/lang/Integer;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ", result = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 496
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mStatusCallback:Landroid/os/Message;

    if-eqz v3, :cond_1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    if-eq v3, v4, :cond_1

    .line 497
    sget-object v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "request sendMessage is failed!"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 498
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mStatusCallback:Landroid/os/Message;

    invoke-direct {p0, v3, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 499
    iput-object v2, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mStatusCallback:Landroid/os/Message;

    .line 500
    return-void

    .line 503
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mMessages:Ljava/util/Map;

    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mSessionHandle:Ljava/lang/Integer;

    invoke-interface {v2, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 504
    return-void
.end method

.method private handleSlmLMMIncomingSession(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 13
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 1287
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleSlmLMMIncomingSession()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1290
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v0

    const/16 v1, 0x26

    if-eq v0, v1, :cond_0

    .line 1291
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleSlmLMMIncomingSession(): invalid notify"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1292
    return-void

    .line 1295
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmLMMInvited;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmLMMInvited;-><init>()V

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmLMMInvited;

    .line 1298
    .local v0, "invite":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmLMMInvited;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 1299
    .local v1, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmLMMInvited;->userHandle()J

    move-result-wide v2

    long-to-int v2, v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v2

    .line 1301
    .local v2, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v2, :cond_1

    .line 1302
    sget-object v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v4, "handleSlmLMMIncomingSession(): UserAgent not found."

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1303
    return-void

    .line 1307
    :cond_1
    new-instance v3, Lcom/sec/internal/ims/im/event/SlmLMMIncomingSessionEvent;

    invoke-direct {v3}, Lcom/sec/internal/ims/im/event/SlmLMMIncomingSessionEvent;-><init>()V

    .line 1309
    .local v3, "event":Lcom/sec/internal/ims/im/event/SlmLMMIncomingSessionEvent;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmLMMInvited;->sessionHandle()J

    move-result-wide v4

    long-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 1310
    .local v4, "sessionHandle":Ljava/lang/Integer;
    iput-object v4, v3, Lcom/sec/internal/ims/im/event/SlmLMMIncomingSessionEvent;->mRawHandle:Ljava/lang/Object;

    .line 1311
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmLMMInvited;->sender()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v5

    iput-object v5, v3, Lcom/sec/internal/ims/im/event/SlmLMMIncomingSessionEvent;->mInitiator:Lcom/sec/ims/util/ImsUri;

    .line 1312
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmLMMInvited;->userAlias()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v3, Lcom/sec/internal/ims/im/event/SlmLMMIncomingSessionEvent;->mInitiatorAlias:Ljava/lang/String;

    .line 1313
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getImsiByUserAgent(Lcom/sec/internal/ims/imsservice/UserAgent;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v3, Lcom/sec/internal/ims/im/event/SlmLMMIncomingSessionEvent;->mOwnImsi:Ljava/lang/String;

    .line 1315
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmLMMInvited;->preferredLineUri()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 1316
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmLMMInvited;->preferredLineUri()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v5

    iput-object v5, v3, Lcom/sec/internal/ims/im/event/SlmLMMIncomingSessionEvent;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    .line 1319
    :cond_2
    new-instance v5, Lcom/sec/internal/ims/util/AsyncResult;

    const/4 v6, 0x0

    invoke-direct {v5, v6, v3, v6}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    move-object v11, v5

    .line 1320
    .local v11, "result":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mIncomingSlmLMMSessionRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v5}, Lcom/sec/internal/ims/util/RegistrantList;->size()I

    move-result v5

    if-eqz v5, :cond_3

    .line 1321
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mIncomingSlmLMMSessionRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v5, v11}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    goto :goto_0

    .line 1325
    :cond_3
    sget-object v5, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "handleSlmLMMIncomingSession(): Empty registrants, reject handle="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1326
    new-instance v12, Lcom/sec/internal/ims/im/event/RejectSlmLMMSessionParams;

    const/4 v6, 0x0

    sget-object v8, Lcom/sec/internal/ims/im/ImSessionRejectReason;->BUSY_HERE:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    const/4 v9, 0x0

    .line 1327
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getImsiByUserAgent(Lcom/sec/internal/ims/imsservice/UserAgent;)Ljava/lang/String;

    move-result-object v10

    move-object v5, v12

    move-object v7, v4

    invoke-direct/range {v5 .. v10}, Lcom/sec/internal/ims/im/event/RejectSlmLMMSessionParams;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/sec/internal/ims/im/ImSessionRejectReason;Landroid/os/Message;Ljava/lang/String;)V

    .line 1326
    invoke-direct {p0, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->handleRejectSlmLMMSessionRequest(Lcom/sec/internal/ims/im/event/RejectSlmLMMSessionParams;)V

    .line 1329
    :goto_0
    return-void
.end method

.method private handleSlmProgress(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 17
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 1172
    move-object/from16 v0, p0

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v1

    const/16 v2, 0x25

    if-eq v1, v2, :cond_0

    .line 1173
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleSlmProgress(): invalid notify"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1174
    return-void

    .line 1177
    :cond_0
    new-instance v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmProgress;

    invoke-direct {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmProgress;-><init>()V

    move-object/from16 v2, p1

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmProgress;

    .line 1179
    .local v1, "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmProgress;
    sget-object v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "handleSlmProgress(): total = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmProgress;->total()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, ", transferred = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1180
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmProgress;->transferred()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, ", imdnMessageId = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1181
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmProgress;->imdnMessageId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", sessionHandle = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1182
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmProgress;->sessionHandle()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1179
    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1184
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mMessages:Ljava/util/Map;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmProgress;->sessionHandle()J

    move-result-wide v4

    long-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;

    .line 1185
    .local v3, "message":Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;
    nop

    .line 1186
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmProgress;->state()J

    move-result-wide v4

    long-to-int v4, v4

    invoke-static {v4}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateFtProgressState(I)Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;

    move-result-object v4

    .line 1188
    .local v4, "state":Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;
    if-nez v3, :cond_1

    .line 1189
    sget-object v5, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v6, "handleSlmProgress(): no StandaloneMessage found!"

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1190
    return-void

    .line 1192
    :cond_1
    sget-object v5, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;->TRANSFERRING:Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;

    if-eq v4, v5, :cond_2

    .line 1193
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mMessages:Ljava/util/Map;

    iget-object v6, v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mSessionHandle:Ljava/lang/Integer;

    invoke-interface {v5, v6}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1195
    :cond_2
    iget-boolean v5, v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->isFile:Z

    const/4 v14, 0x0

    if-eqz v5, :cond_4

    .line 1196
    nop

    .line 1197
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmProgress;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v5

    .line 1196
    invoke-static {v5, v14}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateFtResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v15

    .line 1198
    .local v15, "reason":Lcom/sec/internal/ims/im/event/Result;
    new-instance v16, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;

    .line 1199
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmProgress;->sessionHandle()J

    move-result-wide v5

    long-to-int v5, v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget v7, v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mId:I

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmProgress;->total()J

    move-result-wide v8

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmProgress;->transferred()J

    move-result-wide v10

    move-object/from16 v5, v16

    move-object v12, v4

    move-object v13, v15

    invoke-direct/range {v5 .. v13}, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;-><init>(Ljava/lang/Object;IJJLcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;Lcom/sec/internal/ims/im/event/Result;)V

    .line 1201
    .local v5, "progress":Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;
    new-instance v6, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {v6, v14, v5, v14}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 1202
    .local v6, "result":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mTransferProgressRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v7}, Lcom/sec/internal/ims/util/RegistrantList;->size()I

    move-result v7

    if-eqz v7, :cond_3

    .line 1203
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mTransferProgressRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v7, v6}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    goto :goto_0

    .line 1205
    :cond_3
    sget-object v7, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v8, "handleSlmProgress(): no listener!"

    invoke-static {v7, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1207
    .end local v5    # "progress":Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;
    .end local v6    # "result":Lcom/sec/internal/ims/util/AsyncResult;
    .end local v15    # "reason":Lcom/sec/internal/ims/im/event/Result;
    :goto_0
    goto :goto_1

    .line 1208
    :cond_4
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmProgress;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v5

    invoke-static {v5, v14}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateImResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v5

    .line 1209
    .local v5, "result":Lcom/sec/internal/ims/im/event/Result;
    sget-object v6, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;->COMPLETED:Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;

    if-eq v4, v6, :cond_5

    .line 1210
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v6

    sget-object v7, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    if-eq v6, v7, :cond_6

    .line 1211
    :cond_5
    iget-object v6, v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mStatusCallback:Landroid/os/Message;

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1212
    iput-object v14, v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mStatusCallback:Landroid/os/Message;

    .line 1215
    .end local v5    # "result":Lcom/sec/internal/ims/im/event/Result;
    :cond_6
    :goto_1
    return-void
.end method

.method private handleSlmSipResponseReceived(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 14
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 1218
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "HandleSlmSipResponseReceived() Enter"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1220
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v0

    const/16 v1, 0x24

    if-eq v0, v1, :cond_0

    .line 1221
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handlSlmSipResponseReceived(): invalid notify"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1222
    return-void

    .line 1225
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmSipResponseReceived;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmSipResponseReceived;-><init>()V

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmSipResponseReceived;

    .line 1226
    .local v0, "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmSipResponseReceived;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mMessages:Ljava/util/Map;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmSipResponseReceived;->sessionHandle()J

    move-result-wide v2

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;

    .line 1228
    .local v1, "message":Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;
    if-eqz v1, :cond_a

    .line 1229
    iget-boolean v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->isFile:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_4

    iget-object v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mMode:Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;

    sget-object v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;->PAGER:Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;

    if-ne v2, v4, :cond_4

    .line 1230
    nop

    .line 1231
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmSipResponseReceived;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v2

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmSipResponseReceived;->warningHdr()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;

    move-result-object v4

    .line 1230
    invoke-static {v2, v4}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateFtResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v2

    .line 1233
    .local v2, "reason":Lcom/sec/internal/ims/im/event/Result;
    new-instance v4, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;

    .line 1234
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmSipResponseReceived;->sessionHandle()J

    move-result-wide v5

    long-to-int v5, v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget v7, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mId:I

    iget-wide v8, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mFileSize:J

    .line 1235
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v5

    sget-object v10, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    if-ne v5, v10, :cond_1

    iget-wide v10, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mFileSize:J

    goto :goto_0

    :cond_1
    const-wide/16 v10, 0x0

    .line 1236
    :goto_0
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v5

    sget-object v12, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    if-ne v5, v12, :cond_2

    sget-object v5, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;->COMPLETED:Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;

    move-object v12, v5

    goto :goto_1

    .line 1237
    :cond_2
    sget-object v5, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;->CANCELED:Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;

    move-object v12, v5

    :goto_1
    move-object v5, v4

    move-object v13, v2

    invoke-direct/range {v5 .. v13}, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;-><init>(Ljava/lang/Object;IJJLcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;Lcom/sec/internal/ims/im/event/Result;)V

    .line 1239
    .local v4, "ftTransferProgressEvent":Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;
    new-instance v5, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {v5, v3, v4, v3}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    move-object v3, v5

    .line 1240
    .local v3, "result":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mTransferProgressRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v5}, Lcom/sec/internal/ims/util/RegistrantList;->size()I

    move-result v5

    if-eqz v5, :cond_3

    .line 1241
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mTransferProgressRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v5, v3}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    goto :goto_2

    .line 1243
    :cond_3
    sget-object v5, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v6, "handleSlmSipResponseReceived(): no listener!"

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1245
    :goto_2
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mMessages:Ljava/util/Map;

    iget-object v6, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mSessionHandle:Ljava/lang/Integer;

    invoke-interface {v5, v6}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1246
    .end local v2    # "reason":Lcom/sec/internal/ims/im/event/Result;
    .end local v3    # "result":Lcom/sec/internal/ims/util/AsyncResult;
    .end local v4    # "ftTransferProgressEvent":Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;
    goto/16 :goto_4

    :cond_4
    iget-object v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mMode:Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;

    sget-object v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;->PAGER:Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;

    if-ne v2, v4, :cond_5

    iget-boolean v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->isFile:Z

    if-nez v2, :cond_5

    .line 1247
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmSipResponseReceived;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v2

    .line 1248
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmSipResponseReceived;->warningHdr()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;

    move-result-object v4

    .line 1247
    invoke-static {v2, v4}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateImResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v2

    .line 1249
    .local v2, "result":Lcom/sec/internal/ims/im/event/Result;
    sget-object v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "handleSlmSipResponseReceived(), result= "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1250
    iget-object v4, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mStatusCallback:Landroid/os/Message;

    invoke-direct {p0, v4, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1251
    iput-object v3, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mStatusCallback:Landroid/os/Message;

    .line 1252
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mMessages:Ljava/util/Map;

    iget-object v4, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mSessionHandle:Ljava/lang/Integer;

    invoke-interface {v3, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1253
    .end local v2    # "result":Lcom/sec/internal/ims/im/event/Result;
    goto/16 :goto_4

    :cond_5
    iget-object v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mMode:Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;

    sget-object v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;->LARGE_MESSAGE:Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;

    if-ne v2, v4, :cond_7

    iget-boolean v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->isFile:Z

    if-eqz v2, :cond_7

    .line 1254
    nop

    .line 1255
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmSipResponseReceived;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v2

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmSipResponseReceived;->warningHdr()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;

    move-result-object v4

    .line 1254
    invoke-static {v2, v4}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateFtResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v2

    .line 1256
    .local v2, "reason":Lcom/sec/internal/ims/im/event/Result;
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    if-eq v4, v5, :cond_9

    .line 1257
    new-instance v4, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;

    .line 1258
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmSipResponseReceived;->sessionHandle()J

    move-result-wide v5

    long-to-int v5, v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget v7, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mId:I

    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x0

    sget-object v12, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;->CANCELED:Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;

    move-object v5, v4

    move-object v13, v2

    invoke-direct/range {v5 .. v13}, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;-><init>(Ljava/lang/Object;IJJLcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;Lcom/sec/internal/ims/im/event/Result;)V

    .line 1261
    .restart local v4    # "ftTransferProgressEvent":Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;
    new-instance v5, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {v5, v3, v4, v3}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    move-object v3, v5

    .line 1262
    .restart local v3    # "result":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mMessages:Ljava/util/Map;

    iget-object v6, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mSessionHandle:Ljava/lang/Integer;

    invoke-interface {v5, v6}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1263
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mTransferProgressRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v5}, Lcom/sec/internal/ims/util/RegistrantList;->size()I

    move-result v5

    if-eqz v5, :cond_6

    .line 1264
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mTransferProgressRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v5, v3}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    goto :goto_3

    .line 1266
    :cond_6
    sget-object v5, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v6, "handlSlmSipResponseReceived(): no listener!"

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 1269
    .end local v2    # "reason":Lcom/sec/internal/ims/im/event/Result;
    .end local v3    # "result":Lcom/sec/internal/ims/util/AsyncResult;
    .end local v4    # "ftTransferProgressEvent":Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;
    :cond_7
    iget-object v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mMode:Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;

    sget-object v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;->LARGE_MESSAGE:Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;

    if-ne v2, v4, :cond_9

    iget-boolean v2, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->isFile:Z

    if-nez v2, :cond_9

    .line 1270
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmSipResponseReceived;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v2

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmSipResponseReceived;->warningHdr()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateImResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v2

    .line 1271
    .local v2, "result":Lcom/sec/internal/ims/im/event/Result;
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    if-eq v4, v5, :cond_8

    .line 1272
    sget-object v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "handleSlmSipResponseReceived(): SipResponse is not 200 OK, result= "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1274
    iget-object v4, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mStatusCallback:Landroid/os/Message;

    invoke-direct {p0, v4, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1275
    iput-object v3, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mStatusCallback:Landroid/os/Message;

    .line 1276
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mMessages:Ljava/util/Map;

    iget-object v4, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mSessionHandle:Ljava/lang/Integer;

    invoke-interface {v3, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1278
    .end local v2    # "result":Lcom/sec/internal/ims/im/event/Result;
    :cond_8
    goto :goto_4

    .line 1269
    :cond_9
    :goto_3
    goto :goto_4

    .line 1280
    :cond_a
    sget-object v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "handleSlmSipResponseReceived(): no StandaloneMessage found!, ImdnMessageId : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1281
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmSipResponseReceived;->imdnMessageId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", SessionHandle : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1282
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SlmSipResponseReceived;->sessionHandle()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1280
    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1284
    :goto_4
    return-void
.end method

.method private parseEmailOverSlm(Lcom/sec/ims/util/ImsUri;Ljava/lang/String;)[Ljava/lang/String;
    .locals 10
    .param p1, "originalSender"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "message"    # Ljava/lang/String;

    .line 1489
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "parseEmailOverSlm"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1491
    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/sec/ims/util/ImsUri;->getUser()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1492
    invoke-virtual {p1}, Lcom/sec/ims/util/ImsUri;->getUser()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->couldBeEmailGateway(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1493
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "parseEmailOverSlm: No email gateway"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1494
    return-object v0

    .line 1497
    :cond_0
    const/4 v1, 0x2

    const-string v2, "( /)|( )"

    invoke-virtual {p2, v2, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v2

    .line 1499
    .local v2, "parts":[Ljava/lang/String;
    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_1

    aget-object v6, v2, v5

    .line 1500
    .local v6, "a":Ljava/lang/String;
    sget-object v7, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "parseEmailOverSlm: part: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1499
    .end local v6    # "a":Ljava/lang/String;
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 1503
    :cond_1
    array-length v3, v2

    if-ge v3, v1, :cond_2

    .line 1504
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "parseEmailOverSlm: message type is not email"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1505
    return-object v0

    .line 1508
    :cond_2
    aget-object v1, v2, v4

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipUtils;->validateEmailAddressFormat(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1509
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "parseEmailOverSlm: email type message"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1510
    return-object v2

    .line 1513
    :cond_3
    return-object v0
.end method

.method private parseStr(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "str"    # Ljava/lang/String;

    .line 1532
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

    .line 1527
    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lcom/sec/internal/ims/util/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Lcom/sec/internal/ims/util/AsyncResult;

    .line 1528
    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    .line 1529
    return-void
.end method

.method private sendCancelRequestToStack(Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;)V
    .locals 14
    .param p1, "session"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;

    .line 1383
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "sendCancelRequestToStack(): session handle = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mSessionHandle:Ljava/lang/Integer;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1387
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 1388
    .local v0, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    iget v1, p1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mUaHandle:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v1

    .line 1389
    .local v1, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v1, :cond_1

    .line 1390
    sget-object v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "sendCancelRequestToStack(): UserAgent not found."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1391
    iget-object v2, p1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mStatusCallback:Landroid/os/Message;

    if-eqz v2, :cond_0

    .line 1392
    iget-object v2, p1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mStatusCallback:Landroid/os/Message;

    sget-object v3, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    invoke-direct {p0, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1393
    const/4 v2, 0x0

    iput-object v2, p1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mStatusCallback:Landroid/os/Message;

    .line 1395
    :cond_0
    return-void

    .line 1398
    :cond_1
    iget-object v8, p1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mCancelParams:Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    .line 1399
    .local v8, "params":Lcom/sec/internal/ims/im/event/RejectFtSessionParams;
    if-nez v8, :cond_2

    .line 1400
    sget-object v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "sendCancelRequestToStack(): null reject params!"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1401
    return-void

    .line 1404
    :cond_2
    iget-object v2, v8, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mRejectReason:Lcom/sec/internal/ims/im/FtRejectReason;

    if-eqz v2, :cond_3

    .line 1405
    iget-object v2, v8, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;->mRejectReason:Lcom/sec/internal/ims/im/FtRejectReason;

    goto :goto_0

    :cond_3
    sget-object v2, Lcom/sec/internal/ims/im/FtRejectReason;->DECLINE:Lcom/sec/internal/ims/im/FtRejectReason;

    :goto_0
    move-object v9, v2

    .line 1407
    .local v9, "reason":Lcom/sec/internal/ims/im/FtRejectReason;
    new-instance v2, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    move-object v10, v2

    .line 1408
    .local v10, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-virtual {v9}, Lcom/sec/internal/ims/im/FtRejectReason;->getWarningText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v11

    .line 1411
    .local v11, "wTxtOffset":I
    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;->startWarningHdr(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1412
    invoke-virtual {v9}, Lcom/sec/internal/ims/im/FtRejectReason;->getWarningCode()I

    move-result v2

    invoke-static {v10, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;->addCode(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1413
    invoke-static {v10, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;->addText(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1414
    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/WarningHdr;->endWarningHdr(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v12

    .line 1416
    .local v12, "whOffset":I
    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestCancelFtSession;->startRequestCancelFtSession(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1417
    invoke-virtual {v9}, Lcom/sec/internal/ims/im/FtRejectReason;->getSipCode()I

    move-result v2

    invoke-static {v10, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestCancelFtSession;->addSipCode(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1418
    iget-object v2, p1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mSessionHandle:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    int-to-long v2, v2

    invoke-static {v10, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestCancelFtSession;->addSessionHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 1419
    invoke-static {v10, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestCancelFtSession;->addWarningHdr(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1420
    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestCancelFtSession;->endRequestCancelFtSession(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 1422
    .local v2, "offset":I
    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 1423
    invoke-static {v10, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1424
    const/16 v3, 0x20a

    invoke-static {v10, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 1425
    const/16 v3, 0x2f

    invoke-static {v10, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 1426
    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v13

    .line 1428
    .end local v2    # "offset":I
    .local v13, "offset":I
    const/16 v3, 0x20a

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mStackResponseHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StackIFHandler;

    const/4 v4, 0x3

    .line 1429
    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StackIFHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v6

    .line 1428
    move-object v2, p0

    move-object v4, v10

    move v5, v13

    move-object v7, v1

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 1430
    return-void
.end method

.method private sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V
    .locals 2
    .param p1, "id"    # I
    .param p2, "request"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p3, "offset"    # I
    .param p4, "callback"    # Landroid/os/Message;
    .param p5, "ua"    # Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 1481
    if-nez p5, :cond_0

    .line 1482
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "sendRequestToStack(): UserAgent not found."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1483
    return-void

    .line 1485
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipStackRequest;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipStackRequest;-><init>(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    invoke-virtual {p5, v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->sendRequestToStack(Lcom/sec/internal/ims/imsservice/handler/secims/ResipStackRequest;)V

    .line 1486
    return-void
.end method


# virtual methods
.method public acceptFtSlmMessage(Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;

    .line 225
    const/4 v0, 0x2

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->sendMessage(Landroid/os/Message;)Z

    .line 226
    return-void
.end method

.method public acceptSlmLMMSession(Lcom/sec/internal/ims/im/event/AcceptSlmLMMSessionParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/AcceptSlmLMMSessionParams;

    .line 270
    const/4 v0, 0x7

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->sendMessage(Landroid/os/Message;)Z

    .line 271
    return-void
.end method

.method public cancelFtSlmMessage(Lcom/sec/internal/ims/im/event/RejectFtSessionParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    .line 235
    const/4 v0, 0x3

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->sendMessage(Landroid/os/Message;)Z

    .line 236
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 290
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    .line 316
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleMessage: Undefined message."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 313
    :pswitch_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/im/event/RejectSlmLMMSessionParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->handleRejectSlmLMMSessionRequest(Lcom/sec/internal/ims/im/event/RejectSlmLMMSessionParams;)V

    .line 314
    goto :goto_0

    .line 310
    :pswitch_1
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/im/event/AcceptSlmLMMSessionParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->handleAcceptSlmLMMSessionRequest(Lcom/sec/internal/ims/im/event/AcceptSlmLMMSessionParams;)V

    .line 311
    goto :goto_0

    .line 301
    :pswitch_2
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mImdnHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/event/SendImdnParams;

    const/4 v2, 0x0

    const/4 v3, -0x1

    invoke-virtual {v0, v1, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->sendDispositionNotification(Lcom/sec/internal/ims/im/event/SendImdnParams;II)V

    .line 304
    goto :goto_0

    .line 295
    :pswitch_3
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->handleSendFileRequest(Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;)V

    .line 296
    goto :goto_0

    .line 307
    :pswitch_4
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->handleCancelFileTransfer(Lcom/sec/internal/ims/im/event/RejectFtSessionParams;)V

    .line 308
    goto :goto_0

    .line 298
    :pswitch_5
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->handleAcceptFileRequest(Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;)V

    .line 299
    goto :goto_0

    .line 292
    :pswitch_6
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->handleSendMessageRequest(Lcom/sec/internal/ims/im/event/SendSlmMessageParams;)V

    .line 293
    nop

    .line 318
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public registerForSlmIncomingFileTransfer(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 250
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mIncomingFileTransferRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 251
    return-void
.end method

.method public registerForSlmIncomingMessage(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 240
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mIncomingMessageRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 241
    return-void
.end method

.method public registerForSlmLMMIncomingSession(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 280
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mIncomingSlmLMMSessionRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 281
    return-void
.end method

.method public registerForSlmTransferProgress(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 260
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mTransferProgressRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 261
    return-void
.end method

.method public rejectFtSlmMessage(Lcom/sec/internal/ims/im/event/RejectFtSessionParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    .line 230
    const/4 v0, 0x4

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->sendMessage(Landroid/os/Message;)Z

    .line 231
    return-void
.end method

.method public rejectSlmLMMSession(Lcom/sec/internal/ims/im/event/RejectSlmLMMSessionParams;)V
    .locals 1
    .param p1, "rejectParams"    # Lcom/sec/internal/ims/im/event/RejectSlmLMMSessionParams;

    .line 275
    const/16 v0, 0x8

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->sendMessage(Landroid/os/Message;)Z

    .line 276
    return-void
.end method

.method public sendFtSlmMessage(Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;

    .line 220
    const/4 v0, 0x5

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->sendMessage(Landroid/os/Message;)Z

    .line 221
    return-void
.end method

.method public sendSlmDeliveredNotification(Lcom/sec/internal/ims/im/event/SendImdnParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/SendImdnParams;

    .line 205
    const/4 v0, 0x6

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->sendMessage(Landroid/os/Message;)Z

    .line 206
    return-void
.end method

.method public sendSlmDisplayedNotification(Lcom/sec/internal/ims/im/event/SendImdnParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/SendImdnParams;

    .line 210
    const/4 v0, 0x6

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->sendMessage(Landroid/os/Message;)Z

    .line 211
    return-void
.end method

.method public sendSlmMessage(Lcom/sec/internal/ims/im/event/SendSlmMessageParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/SendSlmMessageParams;

    .line 215
    const/4 v0, 0x1

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->sendMessage(Landroid/os/Message;)Z

    .line 216
    return-void
.end method

.method public unregisterForSlmIncomingFileTransfer(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 255
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mIncomingFileTransferRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 256
    return-void
.end method

.method public unregisterForSlmIncomingMessage(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 245
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mIncomingMessageRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 246
    return-void
.end method

.method public unregisterForSlmLMMIncomingSession(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 285
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mIncomingSlmLMMSessionRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 286
    return-void
.end method

.method public unregisterForSlmTransferProgress(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 265
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;->mTransferProgressRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 266
    return-void
.end method
