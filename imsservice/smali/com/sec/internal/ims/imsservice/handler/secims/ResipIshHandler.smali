.class public Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;
.super Lcom/sec/internal/ims/imsservice/handler/IshHandler;
.source "ResipIshHandler.java"


# static fields
.field private static final EVENT_ACCEPT_ISH_SESSION:I = 0x1

.field private static final EVENT_ACCEPT_SESSION_DONE:I = 0x66

.field private static final EVENT_CANCEL_ISH_SESSION:I = 0x3

.field private static final EVENT_CANCEL_SESSION_DONE:I = 0x68

.field private static final EVENT_REJECT_ISH_SESSION:I = 0x2

.field private static final EVENT_REJECT_SESSION_DONE:I = 0x67

.field private static final EVENT_STACK_NOTIFY:I = 0x3e8

.field private static final EVENT_START_ISH_SESSION:I = 0x0

.field private static final EVENT_START_SESSION_DONE:I = 0x65

.field private static final EVENT_STOP_ISH_SESSION:I = 0x4

.field private static final EVENT_STOP_SESSION_DONE:I = 0x69

.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final mIncomingSessionRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mSessionEstablishedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mTransferCompleteRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mTransferFailedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mTransferProgressRegistrants:Lcom/sec/internal/ims/util/RegistrantList;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 65
    const-class v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;)V
    .locals 3
    .param p1, "looper"    # Landroid/os/Looper;

    .line 89
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/IshHandler;-><init>(Landroid/os/Looper;)V

    .line 82
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->mSessionEstablishedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 83
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->mTransferFailedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 84
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->mTransferCompleteRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 85
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->mTransferProgressRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 86
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->mIncomingSessionRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 91
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getInstance()Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    move-result-object v0

    const/16 v1, 0x3e8

    const/4 v2, 0x0

    invoke-virtual {v0, p0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->registerIshEvent(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 92
    return-void
.end method

.method private getUserAgent()Lcom/sec/internal/ims/imsservice/UserAgent;
    .locals 2

    .line 500
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 501
    .local v0, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    const-string v1, "is"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v1

    return-object v1
.end method

.method private handleIncomingSessionNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 7
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 354
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v0

    const/16 v1, 0x3d

    if-eq v0, v1, :cond_0

    .line 355
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleIncomingSessionNotify(): invalid notify"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 356
    return-void

    .line 358
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IshIncomingSession;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IshIncomingSession;-><init>()V

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IshIncomingSession;

    .line 360
    .local v0, "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IshIncomingSession;
    new-instance v1, Lcom/sec/internal/ims/csh/IshFileTransfer;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IshIncomingSession;->fileName()Ljava/lang/String;

    move-result-object v2

    .line 361
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IshIncomingSession;->size()J

    move-result-wide v3

    long-to-int v3, v3

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IshIncomingSession;->contentType()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Lcom/sec/internal/ims/csh/IshFileTransfer;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 363
    .local v1, "ishFileTransfer":Lcom/sec/internal/ims/csh/IshFileTransfer;
    new-instance v2, Lcom/sec/internal/ims/csh/event/IshIncomingSessionEvent;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IshIncomingSession;->sessionId()J

    move-result-wide v3

    long-to-int v3, v3

    .line 364
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IshIncomingSession;->remoteUri()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v4

    const/4 v5, 0x0

    invoke-direct {v2, v3, v4, v5, v1}, Lcom/sec/internal/ims/csh/event/IshIncomingSessionEvent;-><init>(ILcom/sec/ims/util/ImsUri;Ljava/lang/String;Lcom/sec/internal/ims/csh/IshFileTransfer;)V

    .line 366
    .local v2, "event":Lcom/sec/internal/ims/csh/event/IshIncomingSessionEvent;
    sget-object v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "handleIncomingSessionNotify: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 368
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->mIncomingSessionRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v4, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {v4, v5, v2, v5}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 369
    return-void
.end method

.method private handleNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 2
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 178
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notifyid()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 192
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleNotify(): unexpected id"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 189
    :pswitch_0
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->handleTransferProgressNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 190
    goto :goto_0

    .line 186
    :pswitch_1
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->handleSessionTerminatedNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 187
    goto :goto_0

    .line 183
    :pswitch_2
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->handleSessionEstablishedNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 184
    goto :goto_0

    .line 180
    :pswitch_3
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->handleIncomingSessionNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 181
    nop

    .line 194
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x3e81
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private handleSessionEstablishedNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 6
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 372
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v0

    const/16 v1, 0x3e

    if-eq v0, v1, :cond_0

    .line 373
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleSessionEstablishedNotify(): invalid notify"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 374
    return-void

    .line 378
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IshSessionEstablished;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IshSessionEstablished;-><init>()V

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IshSessionEstablished;

    .line 379
    .local v0, "sessionEstablished":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IshSessionEstablished;
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleSessionEstablishedNotify: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IshSessionEstablished;->error()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 381
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IshSessionEstablished;->error()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->translateToCshResult(I)Lcom/sec/internal/ims/csh/CshErrorReason;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/csh/CshErrorReason;->SUCCESS:Lcom/sec/internal/ims/csh/CshErrorReason;

    if-ne v1, v2, :cond_1

    .line 382
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->mSessionEstablishedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v2, Lcom/sec/internal/ims/util/AsyncResult;

    new-instance v3, Lcom/sec/internal/ims/csh/event/IshSessionEstablishedEvent;

    .line 383
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IshSessionEstablished;->sessionId()J

    move-result-wide v4

    long-to-int v4, v4

    invoke-direct {v3, v4}, Lcom/sec/internal/ims/csh/event/IshSessionEstablishedEvent;-><init>(I)V

    const/4 v4, 0x0

    invoke-direct {v2, v4, v3, v4}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 382
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 385
    :cond_1
    return-void
.end method

.method private handleSessionTerminatedNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 8
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 389
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v0

    const/16 v1, 0x3f

    if-eq v0, v1, :cond_0

    .line 390
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleSessionTerminatedNotify(): invalid notify"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 391
    return-void

    .line 395
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IshSessionTerminated;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IshSessionTerminated;-><init>()V

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IshSessionTerminated;

    .line 396
    .local v0, "sessionTerminated":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IshSessionTerminated;
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleSessionTerminatedNotify: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IshSessionTerminated;->reason()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 397
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IshSessionTerminated;->reason()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->translateToCshResult(I)Lcom/sec/internal/ims/csh/CshErrorReason;

    move-result-object v1

    .line 398
    .local v1, "reason":Lcom/sec/internal/ims/csh/CshErrorReason;
    sget-object v2, Lcom/sec/internal/ims/csh/CshErrorReason;->SUCCESS:Lcom/sec/internal/ims/csh/CshErrorReason;

    const/4 v3, 0x0

    if-ne v1, v2, :cond_1

    .line 399
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->mTransferCompleteRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v4, Lcom/sec/internal/ims/util/AsyncResult;

    new-instance v5, Lcom/sec/internal/ims/csh/event/IshTransferCompleteEvent;

    .line 400
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IshSessionTerminated;->sessionId()J

    move-result-wide v6

    long-to-int v6, v6

    invoke-direct {v5, v6}, Lcom/sec/internal/ims/csh/event/IshTransferCompleteEvent;-><init>(I)V

    invoke-direct {v4, v3, v5, v3}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 399
    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    goto :goto_0

    .line 402
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->mTransferFailedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v4, Lcom/sec/internal/ims/util/AsyncResult;

    new-instance v5, Lcom/sec/internal/ims/csh/event/IshTransferFailedEvent;

    .line 403
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IshSessionTerminated;->sessionId()J

    move-result-wide v6

    long-to-int v6, v6

    invoke-direct {v5, v6, v1}, Lcom/sec/internal/ims/csh/event/IshTransferFailedEvent;-><init>(ILcom/sec/internal/ims/csh/CshErrorReason;)V

    invoke-direct {v4, v3, v5, v3}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 402
    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 407
    :goto_0
    return-void
.end method

.method private handleTransferProgressNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 7
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 410
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v0

    const/16 v1, 0x40

    if-eq v0, v1, :cond_0

    .line 411
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleTransferProgressNotify(): invalid notify"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 412
    return-void

    .line 414
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IshTransferProgress;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IshTransferProgress;-><init>()V

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IshTransferProgress;

    .line 416
    .local v0, "transferProgress":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IshTransferProgress;
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleTransferProgressNotify: id="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IshTransferProgress;->sessionId()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, "("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 417
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IshTransferProgress;->transferred()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IshTransferProgress;->total()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 416
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 419
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->mTransferProgressRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v2, Lcom/sec/internal/ims/util/AsyncResult;

    new-instance v3, Lcom/sec/internal/ims/csh/event/IshTransferProgressEvent;

    .line 420
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IshTransferProgress;->sessionId()J

    move-result-wide v4

    long-to-int v4, v4

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IshTransferProgress;->transferred()J

    move-result-wide v5

    invoke-direct {v3, v4, v5, v6}, Lcom/sec/internal/ims/csh/event/IshTransferProgressEvent;-><init>(IJ)V

    const/4 v4, 0x0

    invoke-direct {v2, v4, v3, v4}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 419
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 421
    return-void
.end method

.method private onAcceptIshSession(Lcom/sec/internal/ims/csh/event/IshAcceptSessionParams;)V
    .locals 12
    .param p1, "params"    # Lcom/sec/internal/ims/csh/event/IshAcceptSessionParams;

    .line 255
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onAcceptIshSession(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 257
    iget v0, p1, Lcom/sec/internal/ims/csh/event/IshAcceptSessionParams;->mSessionId:I

    .line 258
    .local v0, "sessionHandle":I
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->getUserAgent()Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v7

    .line 259
    .local v7, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    const/4 v1, -0x1

    if-nez v7, :cond_0

    .line 260
    sget-object v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "onStartIshSession: ISH UA not registered"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 261
    iget-object v2, p1, Lcom/sec/internal/ims/csh/event/IshAcceptSessionParams;->mCallback:Landroid/os/Message;

    new-instance v3, Lcom/sec/internal/ims/csh/event/CshSessionResult;

    sget-object v4, Lcom/sec/internal/ims/csh/CshErrorReason;->ENGINE_ERROR:Lcom/sec/internal/ims/csh/CshErrorReason;

    invoke-direct {v3, v1, v4}, Lcom/sec/internal/ims/csh/event/CshSessionResult;-><init>(ILcom/sec/internal/ims/csh/CshErrorReason;)V

    const/4 v1, 0x0

    invoke-static {v2, v3, v1}, Lcom/sec/internal/ims/util/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Lcom/sec/internal/ims/util/AsyncResult;

    .line 263
    return-void

    .line 265
    :cond_0
    new-instance v2, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    move-object v8, v2

    .line 267
    .local v8, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    const/4 v2, -0x1

    .line 268
    .local v2, "PathOffset":I
    iget-object v3, p1, Lcom/sec/internal/ims/csh/event/IshAcceptSessionParams;->mPath:Ljava/lang/String;

    if-eqz v3, :cond_1

    .line 269
    iget-object v3, p1, Lcom/sec/internal/ims/csh/event/IshAcceptSessionParams;->mPath:Ljava/lang/String;

    invoke-virtual {v8, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v2

    move v9, v2

    goto :goto_0

    .line 268
    :cond_1
    move v9, v2

    .line 272
    .end local v2    # "PathOffset":I
    .local v9, "PathOffset":I
    :goto_0
    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestIshAcceptSession;->startRequestIshAcceptSession(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 273
    int-to-long v2, v0

    invoke-static {v8, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestIshAcceptSession;->addSessionId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 274
    if-eq v9, v1, :cond_2

    .line 275
    invoke-static {v8, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestIshAcceptSession;->addFilePath(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 277
    :cond_2
    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestIshAcceptSession;->endRequestIshAcceptSession(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v10

    .line 279
    .local v10, "requestIshAcceptSession":I
    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 280
    const/16 v1, 0x3ea

    invoke-static {v8, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 281
    const/16 v1, 0x5a

    invoke-static {v8, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 282
    invoke-static {v8, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 283
    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v11

    .line 284
    .local v11, "requestOffSet":I
    const/16 v2, 0x3ea

    const/16 v1, 0x65

    iget-object v3, p1, Lcom/sec/internal/ims/csh/event/IshAcceptSessionParams;->mCallback:Landroid/os/Message;

    .line 285
    invoke-virtual {p0, v1, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v5

    .line 284
    move-object v1, p0

    move-object v3, v8

    move v4, v11

    move-object v6, v7

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 286
    return-void
.end method

.method private onCancelIshSession(Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;)V
    .locals 10
    .param p1, "params"    # Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;

    .line 311
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCancelIshSession(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 313
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->getUserAgent()Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    .line 314
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v0, :cond_0

    .line 315
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "onStartIshSession: ISH UA not registered"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 316
    return-void

    .line 318
    :cond_0
    new-instance v1, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 319
    .local v1, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestIshStopSession;->startRequestIshStopSession(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 320
    iget v2, p1, Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;->mSessionId:I

    int-to-long v2, v2

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestIshStopSession;->addSessionId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 321
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestIshStopSession;->endRequestIshStopSession(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v8

    .line 323
    .local v8, "requestIshStopSession":I
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 324
    const/16 v2, 0x3eb

    invoke-static {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 325
    const/16 v2, 0x5b

    invoke-static {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 326
    invoke-static {v1, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 327
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v9

    .line 328
    .local v9, "requestOffSet":I
    const/16 v3, 0x3eb

    const/16 v2, 0x69

    iget-object v4, p1, Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;->mCallback:Lcom/sec/internal/ims/csh/ICshSuccessCallback;

    .line 329
    invoke-virtual {p0, v2, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v6

    .line 328
    move-object v2, p0

    move-object v4, v1

    move v5, v9

    move-object v7, v0

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 330
    return-void
.end method

.method private onRejectIshSession(Lcom/sec/internal/ims/csh/event/CshRejectSessionParams;)V
    .locals 10
    .param p1, "params"    # Lcom/sec/internal/ims/csh/event/CshRejectSessionParams;

    .line 289
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRejectIshSession(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 290
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->getUserAgent()Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    .line 291
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v0, :cond_0

    .line 292
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "onStartIshSession: ISH UA not registered"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 293
    return-void

    .line 295
    :cond_0
    new-instance v1, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 296
    .local v1, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestIshStopSession;->startRequestIshStopSession(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 297
    iget v2, p1, Lcom/sec/internal/ims/csh/event/CshRejectSessionParams;->mSessionId:I

    int-to-long v2, v2

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestIshStopSession;->addSessionId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 299
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestIshStopSession;->endRequestIshStopSession(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v8

    .line 301
    .local v8, "requestIshStopSession":I
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 302
    const/16 v2, 0x3eb

    invoke-static {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 303
    const/16 v2, 0x5b

    invoke-static {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 304
    invoke-static {v1, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 305
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v9

    .line 306
    .local v9, "requestOffSet":I
    const/16 v3, 0x3eb

    const/16 v2, 0x69

    iget-object v4, p1, Lcom/sec/internal/ims/csh/event/CshRejectSessionParams;->mCallback:Lcom/sec/internal/ims/csh/ICshSuccessCallback;

    .line 307
    invoke-virtual {p0, v2, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v6

    .line 306
    move-object v2, p0

    move-object v4, v1

    move v5, v9

    move-object v7, v0

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 308
    return-void
.end method

.method private onStartIshSession(Lcom/sec/internal/ims/csh/event/IshStartSessionParams;)V
    .locals 18
    .param p1, "params"    # Lcom/sec/internal/ims/csh/event/IshStartSessionParams;

    .line 197
    move-object/from16 v0, p1

    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "onStartIshSession: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->getUserAgent()Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v1

    .line 200
    .local v1, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    const/4 v2, -0x1

    if-nez v1, :cond_0

    .line 201
    sget-object v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "onStartIshSession: ISH UA not registered"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    iget-object v3, v0, Lcom/sec/internal/ims/csh/event/IshStartSessionParams;->mCallback:Landroid/os/Message;

    new-instance v4, Lcom/sec/internal/ims/csh/event/CshSessionResult;

    sget-object v5, Lcom/sec/internal/ims/csh/CshErrorReason;->ENGINE_ERROR:Lcom/sec/internal/ims/csh/CshErrorReason;

    invoke-direct {v4, v2, v5}, Lcom/sec/internal/ims/csh/event/CshSessionResult;-><init>(ILcom/sec/internal/ims/csh/CshErrorReason;)V

    const/4 v2, 0x0

    invoke-static {v3, v4, v2}, Lcom/sec/internal/ims/util/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Lcom/sec/internal/ims/util/AsyncResult;

    .line 204
    return-void

    .line 206
    :cond_0
    iget-object v3, v0, Lcom/sec/internal/ims/csh/event/IshStartSessionParams;->mfile:Lcom/sec/internal/ims/csh/IshFile;

    invoke-virtual {v3}, Lcom/sec/internal/ims/csh/IshFile;->getPath()Ljava/lang/String;

    move-result-object v9

    .line 207
    .local v9, "path":Ljava/lang/String;
    if-nez v9, :cond_1

    .line 208
    sget-object v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "onStartIshSession: path is null"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 209
    return-void

    .line 211
    :cond_1
    const-string v3, "."

    invoke-virtual {v9, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v10

    .line 212
    .local v10, "extOffset":I
    add-int/lit8 v3, v10, 0x1

    invoke-virtual {v9, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    .line 213
    .local v11, "ext":Ljava/lang/String;
    invoke-static {v11}, Lcom/sec/internal/ims/translate/ContentTypeTranslator;->translate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 215
    .local v12, "contentType":Ljava/lang/String;
    new-instance v3, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    move-object v13, v3

    .line 217
    .local v13, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    const/4 v3, -0x1

    .line 218
    .local v3, "ReceiverOffset":I
    iget-object v4, v0, Lcom/sec/internal/ims/csh/event/IshStartSessionParams;->mReceiver:Ljava/lang/String;

    if-eqz v4, :cond_2

    .line 219
    iget-object v4, v0, Lcom/sec/internal/ims/csh/event/IshStartSessionParams;->mReceiver:Ljava/lang/String;

    invoke-virtual {v13, v4}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v3

    move v14, v3

    goto :goto_0

    .line 218
    :cond_2
    move v14, v3

    .line 222
    .end local v3    # "ReceiverOffset":I
    .local v14, "ReceiverOffset":I
    :goto_0
    const/4 v3, -0x1

    .line 223
    .local v3, "contentTypeOffset":I
    if-eqz v12, :cond_3

    .line 224
    invoke-virtual {v13, v12}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v3

    move v15, v3

    goto :goto_1

    .line 223
    :cond_3
    move v15, v3

    .line 227
    .end local v3    # "contentTypeOffset":I
    .local v15, "contentTypeOffset":I
    :goto_1
    const/4 v3, -0x1

    .line 228
    .local v3, "pathOffset":I
    invoke-virtual {v13, v9}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v8

    .line 230
    .end local v3    # "pathOffset":I
    .local v8, "pathOffset":I
    invoke-static {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestIshStartSession;->startRequestIshStartSession(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 231
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getHandle()I

    move-result v3

    int-to-long v3, v3

    invoke-static {v13, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestIshStartSession;->addRegistrationHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 232
    if-eq v14, v2, :cond_4

    .line 233
    invoke-static {v13, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestIshStartSession;->addRemoteUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 235
    :cond_4
    if-eq v15, v2, :cond_5

    .line 236
    invoke-static {v13, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestIshStartSession;->addContentType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 238
    :cond_5
    if-eq v8, v2, :cond_6

    .line 239
    invoke-static {v13, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestIshStartSession;->addFilePath(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 241
    :cond_6
    iget-object v2, v0, Lcom/sec/internal/ims/csh/event/IshStartSessionParams;->mfile:Lcom/sec/internal/ims/csh/IshFile;

    invoke-virtual {v2}, Lcom/sec/internal/ims/csh/IshFile;->getSize()J

    move-result-wide v2

    invoke-static {v13, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestIshStartSession;->addSize(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 242
    invoke-static {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestIshStartSession;->endRequestIshStartSession(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 244
    .local v2, "requestIshStartSession":I
    invoke-static {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 245
    const/16 v3, 0x3e9

    invoke-static {v13, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 246
    const/16 v3, 0x59

    invoke-static {v13, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 247
    invoke-static {v13, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 248
    invoke-static {v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v16

    .line 249
    .local v16, "requestOffSet":I
    const/16 v4, 0x3e9

    const/16 v3, 0x65

    iget-object v5, v0, Lcom/sec/internal/ims/csh/event/IshStartSessionParams;->mCallback:Landroid/os/Message;

    .line 250
    move-object/from16 v7, p0

    invoke-virtual {v7, v3, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v17

    .line 249
    move-object/from16 v3, p0

    move-object v5, v13

    move/from16 v6, v16

    move-object/from16 v7, v17

    move/from16 v17, v8

    .end local v8    # "pathOffset":I
    .local v17, "pathOffset":I
    move-object v8, v1

    invoke-direct/range {v3 .. v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 252
    return-void
.end method

.method private onStopIshSession(Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;)V
    .locals 10
    .param p1, "params"    # Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;

    .line 333
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onStopIshSession(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 334
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->getUserAgent()Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    .line 335
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v0, :cond_0

    .line 336
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "onStartIshSession: ISH UA not registered"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 337
    return-void

    .line 339
    :cond_0
    new-instance v1, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 340
    .local v1, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestIshStopSession;->startRequestIshStopSession(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 341
    iget v2, p1, Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;->mSessionId:I

    int-to-long v2, v2

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestIshStopSession;->addSessionId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 342
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestIshStopSession;->endRequestIshStopSession(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v8

    .line 344
    .local v8, "requestIshStopSession":I
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 345
    const/16 v2, 0x3eb

    invoke-static {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 346
    const/16 v2, 0x5b

    invoke-static {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 347
    invoke-static {v1, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 348
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v9

    .line 349
    .local v9, "requestOffSet":I
    const/16 v3, 0x3eb

    const/16 v2, 0x69

    iget-object v4, p1, Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;->mCallback:Lcom/sec/internal/ims/csh/ICshSuccessCallback;

    .line 350
    invoke-virtual {p0, v2, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v6

    .line 349
    move-object v2, p0

    move-object v4, v1

    move v5, v9

    move-object v7, v0

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 351
    return-void
.end method

.method private sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V
    .locals 2
    .param p1, "id"    # I
    .param p2, "request"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p3, "offset"    # I
    .param p4, "callback"    # Landroid/os/Message;
    .param p5, "ua"    # Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 506
    if-nez p5, :cond_0

    .line 507
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "sendRequestToStack(): UserAgent not found."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 508
    return-void

    .line 510
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipStackRequest;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipStackRequest;-><init>(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    invoke-virtual {p5, v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->sendRequestToStack(Lcom/sec/internal/ims/imsservice/handler/secims/ResipStackRequest;)V

    .line 511
    return-void
.end method

.method private translateToCshResult(I)Lcom/sec/internal/ims/csh/CshErrorReason;
    .locals 1
    .param p1, "error"    # I

    .line 157
    packed-switch p1, :pswitch_data_0

    .line 173
    sget-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->UNKNOWN:Lcom/sec/internal/ims/csh/CshErrorReason;

    return-object v0

    .line 171
    :pswitch_0
    sget-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->MSRP_TIMEOUT:Lcom/sec/internal/ims/csh/CshErrorReason;

    return-object v0

    .line 169
    :pswitch_1
    sget-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->FORBIDDEN:Lcom/sec/internal/ims/csh/CshErrorReason;

    return-object v0

    .line 167
    :pswitch_2
    sget-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->REJECTED:Lcom/sec/internal/ims/csh/CshErrorReason;

    return-object v0

    .line 165
    :pswitch_3
    sget-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->CANCELED:Lcom/sec/internal/ims/csh/CshErrorReason;

    return-object v0

    .line 163
    :pswitch_4
    sget-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->TEMPORAIRLY_NOT_AVAILABLE:Lcom/sec/internal/ims/csh/CshErrorReason;

    return-object v0

    .line 161
    :pswitch_5
    sget-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->USER_BUSY:Lcom/sec/internal/ims/csh/CshErrorReason;

    return-object v0

    .line 159
    :pswitch_6
    sget-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->SUCCESS:Lcom/sec/internal/ims/csh/CshErrorReason;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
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
.method public acceptIshSession(Lcom/sec/internal/ims/csh/event/IshAcceptSessionParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/csh/event/IshAcceptSessionParams;

    .line 430
    const/4 v0, 0x1

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->sendMessage(Landroid/os/Message;)Z

    .line 431
    return-void
.end method

.method public cancelIshSession(Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;

    .line 440
    const/4 v0, 0x3

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->sendMessage(Landroid/os/Message;)Z

    .line 441
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 100
    iget v0, p1, Landroid/os/Message;->what:I

    if-eqz v0, :cond_6

    const/4 v1, 0x1

    if-eq v0, v1, :cond_5

    const/4 v1, 0x2

    if-eq v0, v1, :cond_4

    const/4 v1, 0x3

    if-eq v0, v1, :cond_3

    const/4 v1, 0x4

    if-eq v0, v1, :cond_2

    const/16 v1, 0x3e8

    if-eq v0, v1, :cond_1

    packed-switch v0, :pswitch_data_0

    .line 151
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleMessage: Undefined message."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 136
    :pswitch_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 137
    .local v0, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CshGeneralResponse;

    .line 138
    .local v1, "response":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CshGeneralResponse;
    iget-object v2, v0, Lcom/sec/internal/ims/util/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/csh/ICshSuccessCallback;

    .line 139
    .local v2, "mCallback":Lcom/sec/internal/ims/csh/ICshSuccessCallback;
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CshGeneralResponse;->error()I

    move-result v3

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->translateToCshResult(I)Lcom/sec/internal/ims/csh/CshErrorReason;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/csh/CshErrorReason;->SUCCESS:Lcom/sec/internal/ims/csh/CshErrorReason;

    if-ne v3, v4, :cond_0

    .line 140
    invoke-interface {v2}, Lcom/sec/internal/ims/csh/ICshSuccessCallback;->onSuccess()V

    goto :goto_0

    .line 142
    :cond_0
    invoke-interface {v2}, Lcom/sec/internal/ims/csh/ICshSuccessCallback;->onFailure()V

    .line 144
    goto :goto_0

    .line 123
    .end local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    .end local v1    # "response":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CshGeneralResponse;
    .end local v2    # "mCallback":Lcom/sec/internal/ims/csh/ICshSuccessCallback;
    :pswitch_1
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 124
    .restart local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CshGeneralResponse;

    .line 125
    .restart local v1    # "response":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CshGeneralResponse;
    iget-object v2, v0, Lcom/sec/internal/ims/util/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v2, Landroid/os/Message;

    .line 126
    .local v2, "callback":Landroid/os/Message;
    if-eqz v2, :cond_7

    .line 127
    new-instance v3, Lcom/sec/internal/ims/csh/event/CshSessionResult;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CshGeneralResponse;->sessionId()J

    move-result-wide v4

    long-to-int v4, v4

    .line 128
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CshGeneralResponse;->error()I

    move-result v5

    invoke-direct {p0, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->translateToCshResult(I)Lcom/sec/internal/ims/csh/CshErrorReason;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Lcom/sec/internal/ims/csh/event/CshSessionResult;-><init>(ILcom/sec/internal/ims/csh/CshErrorReason;)V

    const/4 v4, 0x0

    .line 127
    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/util/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Lcom/sec/internal/ims/util/AsyncResult;

    .line 129
    invoke-virtual {v2}, Landroid/os/Message;->sendToTarget()V

    goto :goto_0

    .line 147
    .end local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    .end local v1    # "response":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CshGeneralResponse;
    .end local v2    # "callback":Landroid/os/Message;
    :cond_1
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    iget-object v0, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->handleNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 148
    goto :goto_0

    .line 118
    :cond_2
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->onStopIshSession(Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;)V

    .line 119
    goto :goto_0

    .line 114
    :cond_3
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->onCancelIshSession(Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;)V

    .line 115
    goto :goto_0

    .line 110
    :cond_4
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/csh/event/CshRejectSessionParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->onRejectIshSession(Lcom/sec/internal/ims/csh/event/CshRejectSessionParams;)V

    .line 111
    goto :goto_0

    .line 106
    :cond_5
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/csh/event/IshAcceptSessionParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->onAcceptIshSession(Lcom/sec/internal/ims/csh/event/IshAcceptSessionParams;)V

    .line 107
    goto :goto_0

    .line 102
    :cond_6
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/csh/event/IshStartSessionParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->onStartIshSession(Lcom/sec/internal/ims/csh/event/IshStartSessionParams;)V

    .line 103
    nop

    .line 153
    :cond_7
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x65
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public registerForIshIncomingSession(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 490
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->mIncomingSessionRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 491
    return-void
.end method

.method public registerForIshSessionEstablished(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 450
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->mSessionEstablishedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 451
    return-void
.end method

.method public registerForIshTransferComplete(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 470
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->mTransferCompleteRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 471
    return-void
.end method

.method public registerForIshTransferFailed(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 460
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->mTransferFailedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 461
    return-void
.end method

.method public registerForIshTransferProgress(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 480
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->mTransferProgressRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 481
    return-void
.end method

.method public rejectIshSession(Lcom/sec/internal/ims/csh/event/CshRejectSessionParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/csh/event/CshRejectSessionParams;

    .line 435
    const/4 v0, 0x2

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->sendMessage(Landroid/os/Message;)Z

    .line 436
    return-void
.end method

.method public startIshSession(Lcom/sec/internal/ims/csh/event/IshStartSessionParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/csh/event/IshStartSessionParams;

    .line 425
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->sendMessage(Landroid/os/Message;)Z

    .line 426
    return-void
.end method

.method public stopIshSession(Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;

    .line 445
    const/4 v0, 0x4

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->sendMessage(Landroid/os/Message;)Z

    .line 446
    return-void
.end method

.method public unregisterForIshIncomingSession(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 495
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->mIncomingSessionRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 496
    return-void
.end method

.method public unregisterForIshSessionEstablished(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 455
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->mSessionEstablishedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 456
    return-void
.end method

.method public unregisterForIshTransferComplete(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 475
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->mTransferCompleteRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 476
    return-void
.end method

.method public unregisterForIshTransferFailed(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 465
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->mTransferFailedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 466
    return-void
.end method

.method public unregisterForIshTransferProgress(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 485
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;->mTransferProgressRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 486
    return-void
.end method
