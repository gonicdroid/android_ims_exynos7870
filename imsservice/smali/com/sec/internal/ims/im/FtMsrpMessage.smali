.class public Lcom/sec/internal/ims/im/FtMsrpMessage;
.super Lcom/sec/internal/ims/im/FtMessage;
.source "FtMsrpMessage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;,
        Lcom/sec/internal/ims/im/FtMsrpMessage$Builder2;,
        Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;
    }
.end annotation


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private mConferenceUri:Lcom/sec/ims/util/ImsUri;

.field private mNewContactValueUri:Lcom/sec/ims/util/ImsUri;

.field private mRetryTimer:I

.field private mSwapUriType:Z


# direct methods
.method protected constructor <init>(Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/FtMsrpMessage$Builder<",
            "*>;)V"
        }
    .end annotation

    .line 93
    .local p1, "builder":Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;, "Lcom/sec/internal/ims/im/FtMsrpMessage$Builder<*>;"
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtMessage;-><init>(Lcom/sec/internal/ims/im/FtMessage$Builder;)V

    .line 65
    const/4 v0, -0x1

    iput v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mRetryTimer:I

    .line 96
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mImdnId:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mImdnId:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x4

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 99
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mImdnId:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Landroid/text/TextUtils;->substring(Ljava/lang/CharSequence;II)Ljava/lang/String;

    move-result-object v0

    .local v0, "name":Ljava/lang/String;
    goto :goto_1

    .line 97
    .end local v0    # "name":Ljava/lang/String;
    :cond_1
    :goto_0
    const-string v0, ""

    .line 102
    .restart local v0    # "name":Ljava/lang/String;
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-class v2, Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "#"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->LOG_TAG:Ljava/lang/String;

    .line 103
    iget-object v1, p1, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->mRawHandle:Ljava/lang/Object;

    iput-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mRawHandle:Ljava/lang/Object;

    .line 104
    return-void
.end method

.method static synthetic access$11800(Lcom/sec/internal/ims/im/FtMsrpMessage;Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage;
    .param p1, "x1"    # Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;

    .line 59
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage;->updateFtMessageInfo(Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;)V

    return-void
.end method

.method static synthetic access$1600(Lcom/sec/internal/ims/im/FtMsrpMessage;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage;

    .line 59
    invoke-direct {p0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->setCancelReasonBasedOnLineType()V

    return-void
.end method

.method static synthetic access$1900(Lcom/sec/internal/ims/im/FtMsrpMessage;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage;

    .line 59
    invoke-direct {p0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->isChatbotMessage()Z

    move-result v0

    return v0
.end method

.method static synthetic access$2000(Lcom/sec/internal/ims/im/FtMsrpMessage;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage;

    .line 59
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2600(Lcom/sec/internal/ims/im/FtMsrpMessage;)Lcom/sec/ims/util/ImsUri;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage;

    .line 59
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mNewContactValueUri:Lcom/sec/ims/util/ImsUri;

    return-object v0
.end method

.method static synthetic access$2602(Lcom/sec/internal/ims/im/FtMsrpMessage;Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage;
    .param p1, "x1"    # Lcom/sec/ims/util/ImsUri;

    .line 59
    iput-object p1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mNewContactValueUri:Lcom/sec/ims/util/ImsUri;

    return-object p1
.end method

.method static synthetic access$2700(Lcom/sec/internal/ims/im/FtMsrpMessage;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage;

    .line 59
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mSwapUriType:Z

    return v0
.end method

.method static synthetic access$2702(Lcom/sec/internal/ims/im/FtMsrpMessage;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage;
    .param p1, "x1"    # Z

    .line 59
    iput-boolean p1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mSwapUriType:Z

    return p1
.end method

.method static synthetic access$2800(Lcom/sec/internal/ims/im/FtMsrpMessage;)Lcom/sec/ims/util/ImsUri;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage;

    .line 59
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mConferenceUri:Lcom/sec/ims/util/ImsUri;

    return-object v0
.end method

.method static synthetic access$5300(Lcom/sec/internal/ims/im/FtMsrpMessage;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage;

    .line 59
    iget v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mRetryTimer:I

    return v0
.end method

.method static synthetic access$5302(Lcom/sec/internal/ims/im/FtMsrpMessage;I)I
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMsrpMessage;
    .param p1, "x1"    # I

    .line 59
    iput p1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mRetryTimer:I

    return p1
.end method

.method public static builder()Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/sec/internal/ims/im/FtMsrpMessage$Builder<",
            "*>;"
        }
    .end annotation

    .line 89
    new-instance v0, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder2;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder2;-><init>(Lcom/sec/internal/ims/im/FtMsrpMessage$1;)V

    return-object v0
.end method

.method private isChatbotMessage()Z
    .locals 2

    .line 1772
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mIsGroupChat:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mChatId:Ljava/lang/String;

    .line 1773
    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/FtMessageListener;->onRequestParticipantUris(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    .line 1772
    invoke-static {v0}, Lcom/sec/internal/ims/util/ChatbotUriUtil;->hasChatbotUri(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private setCancelReasonBasedOnLineType()V
    .locals 2

    .line 1741
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->isChatbotMessage()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->REJECTED_BY_REMOTE:Lcom/sec/internal/ims/im/CancelReason;

    if-eq v0, v1, :cond_0

    .line 1743
    sget-object v0, Lcom/sec/internal/ims/im/CancelReason;->REMOTE_TEMPORARILY_UNAVAILABLE:Lcom/sec/internal/ims/im/CancelReason;

    iput-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    goto :goto_0

    .line 1745
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/CancelReason;->FORBIDDEN_NO_RETRY_FALLBACK:Lcom/sec/internal/ims/im/CancelReason;

    iput-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 1747
    :goto_0
    return-void
.end method

.method private updateFtMessageInfo(Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;)V
    .locals 2
    .param p1, "event"    # Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;

    .line 1750
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mRawHandle:Ljava/lang/Object;

    iput-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mRawHandle:Ljava/lang/Object;

    .line 1751
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mFilePath:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFilePath:Ljava/lang/String;

    .line 1752
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mFileName:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFileName:Ljava/lang/String;

    .line 1753
    iget-wide v0, p1, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mFileSize:J

    iput-wide v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFileSize:J

    .line 1754
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mContributionId:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mContributionId:Ljava/lang/String;

    .line 1755
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mConversationId:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mConversationId:Ljava/lang/String;

    .line 1756
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mContentType:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mContentType:Ljava/lang/String;

    .line 1757
    iget-boolean v0, p1, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mIsSlmSvcMsg:Z

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->setSlmSvcMsg(Z)V

    .line 1758
    return-void
.end method


# virtual methods
.method protected createFtStateMachine(Ljava/lang/String;Landroid/os/Looper;)Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;
    .locals 3
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "looper"    # Landroid/os/Looper;

    .line 1732
    new-instance v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "FtMsrpMessage#"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p0, v1, p2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;-><init>(Lcom/sec/internal/ims/im/FtMsrpMessage;Ljava/lang/String;Landroid/os/Looper;)V

    return-object v0
.end method

.method public getRawHandle()Ljava/lang/Object;
    .locals 1

    .line 1727
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mRawHandle:Ljava/lang/Object;

    return-object v0
.end method

.method public getTransferMech()I
    .locals 1

    .line 1737
    const/4 v0, 0x0

    return v0
.end method

.method public receiveTransfer(Landroid/os/Message;Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;Z)V
    .locals 3
    .param p1, "callback"    # Landroid/os/Message;
    .param p2, "event"    # Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;
    .param p3, "resume"    # Z

    .line 1614
    iput-boolean p3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mIsResuming:Z

    .line 1615
    iput-object p1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFtCompleteCallback:Landroid/os/Message;

    .line 1616
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mStateMachine:Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mStateMachine:Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;

    const/16 v2, 0xa

    invoke-virtual {v1, v2, p2}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->sendMessage(Landroid/os/Message;)V

    .line 1617
    return-void
.end method

.method protected renameFile()Z
    .locals 7

    .line 1699
    const/4 v0, 0x1

    .line 1701
    .local v0, "renameSuccess":Z
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFilePath:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1702
    .local v1, "oldFile":Ljava/io/File;
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "temporary file path: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFilePath:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1703
    invoke-virtual {v1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v2

    .line 1704
    .local v2, "dir":Ljava/lang/String;
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1705
    .local v3, "folder":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_0

    .line 1706
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 1709
    :cond_0
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFileName:Ljava/lang/String;

    invoke-static {v2, v4}, Lcom/sec/internal/ims/im/FtMsrpMessage;->generateUniqueFilePath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFilePath:Ljava/lang/String;

    .line 1710
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "new file path: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFilePath:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1711
    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFilePath:Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1712
    .local v4, "newFile":Ljava/io/File;
    invoke-virtual {v1, v4}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 1713
    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->LOG_TAG:Ljava/lang/String;

    const-string v6, "file rename success"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 1715
    :cond_1
    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->LOG_TAG:Ljava/lang/String;

    const-string v6, "file rename fail"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1716
    const/4 v0, 0x0

    .line 1719
    :goto_0
    return v0
.end method

.method protected sendDeliveredNotification(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;Ljava/lang/String;Z)V
    .locals 18
    .param p1, "rawHandle"    # Ljava/lang/Object;
    .param p2, "conversationId"    # Ljava/lang/String;
    .param p3, "contributionId"    # Ljava/lang/String;
    .param p4, "onComplete"    # Landroid/os/Message;
    .param p5, "ownImsi"    # Ljava/lang/String;
    .param p6, "isGroupchat"    # Z

    .line 1631
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    sget-object v2, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    iget-object v3, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mRemoteUri:Lcom/sec/ims/util/ImsUri;

    .line 1632
    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v3

    .line 1631
    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    .line 1633
    .local v1, "remoteUri":Lcom/sec/ims/util/ImsUri;
    const/4 v2, 0x0

    .line 1634
    .local v2, "prefUri":Lcom/sec/ims/util/ImsUri;
    iget-object v3, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    if-eqz v3, :cond_0

    iget-object v3, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    sget-object v5, Lcom/sec/ims/util/ImsUri;->EMPTY:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v3, v5}, Lcom/sec/ims/util/ImsUri;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 1635
    iget-object v3, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    sget-object v5, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    iget-object v6, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    .line 1636
    invoke-virtual {v6}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v6

    .line 1635
    invoke-virtual {v3, v5, v6, v4}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    .line 1639
    :cond_0
    new-instance v3, Lcom/sec/internal/ims/im/event/SendImdnParams;

    iget-object v8, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mChatId:Ljava/lang/String;

    .line 1640
    iget-object v4, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mConversationId:Ljava/lang/String;

    if-nez v4, :cond_1

    move-object/from16 v9, p2

    goto :goto_0

    :cond_1
    iget-object v4, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mConversationId:Ljava/lang/String;

    move-object v9, v4

    .line 1641
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateContributionId()Ljava/lang/String;

    move-result-object v10

    iget-object v13, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mDeviceId:Ljava/lang/String;

    sget-object v4, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 1643
    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getNewImdnData(Lcom/sec/internal/ims/im/NotificationStatus;)Lcom/sec/internal/ims/im/event/SendImdnParams$ImdnData;

    move-result-object v15

    new-instance v17, Ljava/util/Date;

    invoke-direct/range {v17 .. v17}, Ljava/util/Date;-><init>()V

    move-object v5, v3

    move-object/from16 v6, p1

    move-object v7, v1

    move-object/from16 v11, p5

    move-object/from16 v12, p4

    move-object v14, v2

    move/from16 v16, p6

    invoke-direct/range {v5 .. v17}, Lcom/sec/internal/ims/im/event/SendImdnParams;-><init>(Ljava/lang/Object;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/event/SendImdnParams$ImdnData;ZLjava/util/Date;)V

    .line 1644
    .local v3, "params":Lcom/sec/internal/ims/im/event/SendImdnParams;
    iget-boolean v4, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mIsSlmSvcMsg:Z

    if-eqz v4, :cond_2

    .line 1645
    iget-object v4, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mSlmService:Lcom/sec/internal/ims/im/ISlmServiceInterface;

    invoke-interface {v4, v3}, Lcom/sec/internal/ims/im/ISlmServiceInterface;->sendSlmDeliveredNotification(Lcom/sec/internal/ims/im/event/SendImdnParams;)V

    goto :goto_1

    .line 1647
    :cond_2
    iget-object v4, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mImsService:Lcom/sec/internal/ims/im/IImServiceInterface;

    invoke-interface {v4, v3}, Lcom/sec/internal/ims/im/IImServiceInterface;->sendFtDeliveredNotification(Lcom/sec/internal/ims/im/event/SendImdnParams;)V

    .line 1649
    :goto_1
    return-void
.end method

.method protected sendDisplayedNotification(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;Ljava/lang/String;Z)V
    .locals 18
    .param p1, "rawHandle"    # Ljava/lang/Object;
    .param p2, "conversationId"    # Ljava/lang/String;
    .param p3, "contributionId"    # Ljava/lang/String;
    .param p4, "onComplete"    # Landroid/os/Message;
    .param p5, "ownImsi"    # Ljava/lang/String;
    .param p6, "isGroupchat"    # Z

    .line 1654
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    sget-object v2, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    iget-object v3, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mRemoteUri:Lcom/sec/ims/util/ImsUri;

    .line 1655
    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v3

    .line 1654
    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    .line 1656
    .local v1, "remoteUri":Lcom/sec/ims/util/ImsUri;
    const/4 v2, 0x0

    .line 1657
    .local v2, "prefUri":Lcom/sec/ims/util/ImsUri;
    iget-object v3, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    if-eqz v3, :cond_0

    iget-object v3, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    sget-object v5, Lcom/sec/ims/util/ImsUri;->EMPTY:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v3, v5}, Lcom/sec/ims/util/ImsUri;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 1658
    iget-object v3, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    sget-object v5, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    iget-object v6, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    .line 1659
    invoke-virtual {v6}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v6

    .line 1658
    invoke-virtual {v3, v5, v6, v4}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    .line 1662
    :cond_0
    new-instance v3, Lcom/sec/internal/ims/im/event/SendImdnParams;

    iget-object v8, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mChatId:Ljava/lang/String;

    .line 1663
    iget-object v4, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mConversationId:Ljava/lang/String;

    if-nez v4, :cond_1

    move-object/from16 v9, p2

    goto :goto_0

    :cond_1
    iget-object v4, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mConversationId:Ljava/lang/String;

    move-object v9, v4

    .line 1664
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateContributionId()Ljava/lang/String;

    move-result-object v10

    iget-object v13, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mDeviceId:Ljava/lang/String;

    sget-object v4, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 1666
    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getNewImdnData(Lcom/sec/internal/ims/im/NotificationStatus;)Lcom/sec/internal/ims/im/event/SendImdnParams$ImdnData;

    move-result-object v15

    new-instance v17, Ljava/util/Date;

    invoke-direct/range {v17 .. v17}, Ljava/util/Date;-><init>()V

    move-object v5, v3

    move-object/from16 v6, p1

    move-object v7, v1

    move-object/from16 v11, p5

    move-object/from16 v12, p4

    move-object v14, v2

    move/from16 v16, p6

    invoke-direct/range {v5 .. v17}, Lcom/sec/internal/ims/im/event/SendImdnParams;-><init>(Ljava/lang/Object;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/event/SendImdnParams$ImdnData;ZLjava/util/Date;)V

    .line 1667
    .local v3, "params":Lcom/sec/internal/ims/im/event/SendImdnParams;
    iget-boolean v4, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mIsSlmSvcMsg:Z

    if-eqz v4, :cond_2

    .line 1668
    iget-object v4, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mSlmService:Lcom/sec/internal/ims/im/ISlmServiceInterface;

    invoke-interface {v4, v3}, Lcom/sec/internal/ims/im/ISlmServiceInterface;->sendSlmDisplayedNotification(Lcom/sec/internal/ims/im/event/SendImdnParams;)V

    goto :goto_1

    .line 1670
    :cond_2
    iget-object v4, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mImsService:Lcom/sec/internal/ims/im/IImServiceInterface;

    invoke-interface {v4, v3}, Lcom/sec/internal/ims/im/IImServiceInterface;->sendFtDisplayedNotification(Lcom/sec/internal/ims/im/event/SendImdnParams;)V

    .line 1672
    :goto_1
    return-void
.end method

.method protected sendRejectFtSession(Lcom/sec/internal/ims/im/FtRejectReason;)V
    .locals 2
    .param p1, "reason"    # Lcom/sec/internal/ims/im/FtRejectReason;

    .line 1676
    new-instance v0, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;

    invoke-direct {v0}, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;-><init>()V

    .line 1677
    .local v0, "event":Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mRawHandle:Ljava/lang/Object;

    iput-object v1, v0, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mRawHandle:Ljava/lang/Object;

    .line 1678
    iget-boolean v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mIsSlmSvcMsg:Z

    iput-boolean v1, v0, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mIsSlmSvcMsg:Z

    .line 1679
    invoke-virtual {p0, p1, v0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->sendRejectFtSession(Lcom/sec/internal/ims/im/FtRejectReason;Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;)V

    .line 1680
    return-void
.end method

.method protected sendRejectFtSession(Lcom/sec/internal/ims/im/FtRejectReason;Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;)V
    .locals 7
    .param p1, "reason"    # Lcom/sec/internal/ims/im/FtRejectReason;
    .param p2, "event"    # Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;

    .line 1684
    iput-object p1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mRejectReason:Lcom/sec/internal/ims/im/FtRejectReason;

    .line 1686
    new-instance v6, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    iget-object v1, p2, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mRawHandle:Ljava/lang/Object;

    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mStateMachine:Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;

    .line 1687
    const/4 v2, 0x7

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFileTransferId:Ljava/lang/String;

    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mImdnId:Ljava/lang/String;

    move-object v0, v6

    move-object v3, p1

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;-><init>(Ljava/lang/Object;Landroid/os/Message;Lcom/sec/internal/ims/im/FtRejectReason;Ljava/lang/String;Ljava/lang/String;)V

    .line 1690
    .local v0, "rejectParams":Lcom/sec/internal/ims/im/event/RejectFtSessionParams;
    iget-boolean v1, p2, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mIsSlmSvcMsg:Z

    if-eqz v1, :cond_0

    .line 1691
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mSlmService:Lcom/sec/internal/ims/im/ISlmServiceInterface;

    invoke-interface {v1, v0}, Lcom/sec/internal/ims/im/ISlmServiceInterface;->rejectFtSlmMessage(Lcom/sec/internal/ims/im/event/RejectFtSessionParams;)V

    goto :goto_0

    .line 1693
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mImsService:Lcom/sec/internal/ims/im/IImServiceInterface;

    invoke-interface {v1, v0}, Lcom/sec/internal/ims/im/IImServiceInterface;->rejectFtSession(Lcom/sec/internal/ims/im/event/RejectFtSessionParams;)V

    .line 1695
    :goto_0
    return-void
.end method

.method public setConferenceUri(Lcom/sec/ims/util/ImsUri;)V
    .locals 0
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;

    .line 1723
    iput-object p1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mConferenceUri:Lcom/sec/ims/util/ImsUri;

    .line 1724
    return-void
.end method

.method public setSlmSvcMsg(Z)V
    .locals 4
    .param p1, "isSlmSvcMsg"    # Z

    .line 1762
    iput-boolean p1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mIsSlmSvcMsg:Z

    .line 1763
    if-eqz p1, :cond_1

    .line 1764
    iget-wide v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFileSize:J

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImConfig;->getPagerModeLimit()I

    move-result v2

    int-to-long v2, v2

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    .line 1765
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;->SLM_LARGE_MODE:Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;->SLM_PAGER_MODE:Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    .line 1764
    :goto_0
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->setMessagingTech(Lcom/sec/internal/ims/im/MessageBase$MessagingTech;)V

    goto :goto_1

    .line 1767
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;->NORMAL:Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->setMessagingTech(Lcom/sec/internal/ims/im/MessageBase$MessagingTech;)V

    .line 1769
    :goto_1
    return-void
.end method

.method public startFileTransferTimer()V
    .locals 4

    .line 1621
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "startFileTransferTimer() : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1622
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mStateMachine:Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v0

    const/16 v1, 0x17

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 1623
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mStateMachine:Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mStateMachine:Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;

    .line 1624
    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 1623
    const-wide/32 v2, 0x493e0

    invoke-virtual {v0, v1, v2, v3}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 1626
    return-void
.end method
