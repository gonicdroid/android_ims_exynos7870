.class final Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;
.super Lcom/sec/internal/ims/util/State;
.source "FtHttpIncomingMessage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "InitialState"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

.field thumbnailDownloadTask:Lcom/sec/internal/ims/im/DownloadFileTask;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;)V
    .locals 0

    .line 158
    iput-object p1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/im/FtHttpIncomingMessage$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
    .param p2, "x1"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$1;

    .line 158
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;-><init>(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;)V

    return-void
.end method

.method private acceptFileTransfer(JJ)Lcom/sec/internal/ims/util/IState;
    .locals 7
    .param p1, "maxSizeFileTrIncoming"    # J
    .param p3, "warnSizeFileTr"    # J

    .line 295
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-wide v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mFileSize:J

    cmp-long v0, v0, p1

    if-lez v0, :cond_0

    .line 296
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->access$200()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Auto cancel file transfer, max size exceeded"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 298
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    sget-object v1, Lcom/sec/internal/ims/im/FtRejectReason;->FORBIDDEN_MAX_SIZE_EXCEEDED:Lcom/sec/internal/ims/im/FtRejectReason;

    iput-object v1, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mRejectReason:Lcom/sec/internal/ims/im/FtRejectReason;

    .line 299
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_SYSTEM:Lcom/sec/internal/ims/im/CancelReason;

    iput-object v1, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 301
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->access$600(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;

    move-result-object v0

    return-object v0

    .line 302
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v1

    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v2, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mNetwork:Landroid/net/Network;

    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-wide v3, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mFileSize:J

    move-wide v5, p3

    invoke-interface/range {v1 .. v6}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->isWarnSizeFile(Landroid/net/Network;JJ)Z

    move-result v0

    if-nez v0, :cond_2

    .line 303
    invoke-direct {p0}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->isAutodownloadBlocked()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 307
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->access$200()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Going to InProgressState"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 308
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->access$800(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InProgressState;

    move-result-object v0

    return-object v0

    .line 304
    :cond_2
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->access$200()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Going to AcceptingState(due to warning size)"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 305
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->access$1000(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$AcceptingState;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1800(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;

    .line 158
    invoke-direct {p0}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->tryThumbnailDownload()V

    return-void
.end method

.method private downloadReliable(Ljava/lang/String;Ljava/lang/String;)V
    .locals 22
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "path"    # Ljava/lang/String;

    .line 397
    move-object/from16 v0, p0

    new-instance v1, Lcom/sec/internal/ims/im/DownloadFileTask;

    iget-object v2, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImConfig;->getPhoneId()I

    move-result v2

    invoke-direct {v1, v2}, Lcom/sec/internal/ims/im/DownloadFileTask;-><init>(I)V

    .line 398
    .local v1, "downloadTask":Lcom/sec/internal/ims/im/DownloadFileTask;
    sget-object v2, Lcom/sec/internal/ims/im/FtMessage;->sFtHttpThreadPool:Ljava/util/concurrent/Executor;

    const/4 v3, 0x1

    new-array v3, v3, [Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

    new-instance v19, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

    iget-object v4, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 401
    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ImConfig;->getFtHttpCsUser()Ljava/lang/String;

    move-result-object v11

    iget-object v4, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ImConfig;->getFtHttpCsPwd()Ljava/lang/String;

    move-result-object v12

    iget-object v4, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    .line 402
    invoke-virtual {v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->getFtHttpUserAgent()Ljava/lang/String;

    move-result-object v13

    iget-object v4, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v14, v4, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mNetwork:Landroid/net/Network;

    iget-object v4, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ImConfig;->isFtHttpTrustAllCerts()Z

    move-result v15

    iget-object v4, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 403
    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ImConfig;->getFtHttpDLUrl()Ljava/lang/String;

    move-result-object v16

    iget-object v4, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    move-object/from16 v10, p1

    invoke-virtual {v4, v10}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->getParamsforDl(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v17

    new-instance v8, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState$1;

    move-object/from16 v9, p2

    invoke-direct {v8, v0, v9}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState$1;-><init>(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;Ljava/lang/String;)V

    const-wide/16 v6, 0x1

    const-wide/16 v20, 0x0

    move-object/from16 v4, v19

    move-object/from16 v5, p1

    move-object/from16 v18, v8

    move-wide/from16 v8, v20

    move-object/from16 v10, p2

    invoke-direct/range {v4 .. v18}, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;-><init>(Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/net/Network;ZLjava/lang/String;Ljava/util/Map;Lcom/sec/internal/ims/im/DownloadFileTask$DownloadTaskCallback;)V

    const/4 v4, 0x0

    aput-object v19, v3, v4

    .line 398
    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/im/DownloadFileTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 423
    return-void
.end method

.method private downloadThumbnail(Ljava/lang/String;Ljava/lang/String;J)V
    .locals 23
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "url"    # Ljava/lang/String;
    .param p3, "size"    # J

    .line 472
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v1

    const-string v2, "ft_internet_pdn"

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v1

    .line 473
    .local v1, "isInternetPdn":Z
    new-instance v2, Lcom/sec/internal/ims/im/DownloadFileTask;

    iget-object v3, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImConfig;->getPhoneId()I

    move-result v3

    invoke-direct {v2, v3}, Lcom/sec/internal/ims/im/DownloadFileTask;-><init>(I)V

    iput-object v2, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->thumbnailDownloadTask:Lcom/sec/internal/ims/im/DownloadFileTask;

    .line 474
    iget-object v2, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->thumbnailDownloadTask:Lcom/sec/internal/ims/im/DownloadFileTask;

    sget-object v3, Lcom/sec/internal/ims/im/FtMessage;->sFtHttpThreadPool:Ljava/util/concurrent/Executor;

    const/4 v4, 0x1

    new-array v4, v4, [Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

    new-instance v20, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

    iget-object v5, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v5, v5, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 477
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImConfig;->getFtHttpCsUser()Ljava/lang/String;

    move-result-object v12

    iget-object v5, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v5, v5, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImConfig;->getFtHttpCsPwd()Ljava/lang/String;

    move-result-object v13

    iget-object v5, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    .line 478
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->getFtHttpUserAgent()Ljava/lang/String;

    move-result-object v14

    if-eqz v1, :cond_0

    const/4 v5, 0x0

    goto :goto_0

    :cond_0
    iget-object v5, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v5, v5, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mNetwork:Landroid/net/Network;

    :goto_0
    move-object v15, v5

    iget-object v5, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v5, v5, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 479
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImConfig;->isFtHttpTrustAllCerts()Z

    move-result v16

    iget-object v5, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v5, v5, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImConfig;->getFtHttpDLUrl()Ljava/lang/String;

    move-result-object v17

    iget-object v5, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    .line 480
    move-object/from16 v11, p2

    invoke-virtual {v5, v11}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->getParamsforDl(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v18

    new-instance v9, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState$2;

    move-wide/from16 v7, p3

    invoke-direct {v9, v0, v7, v8}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState$2;-><init>(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;J)V

    const-wide/16 v21, 0x0

    move-object/from16 v5, v20

    move-object/from16 v6, p2

    move-object/from16 v19, v9

    move-wide/from16 v9, v21

    move-object/from16 v11, p1

    invoke-direct/range {v5 .. v19}, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;-><init>(Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/net/Network;ZLjava/lang/String;Ljava/util/Map;Lcom/sec/internal/ims/im/DownloadFileTask$DownloadTaskCallback;)V

    const/4 v5, 0x0

    aput-object v20, v4, v5

    .line 474
    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/im/DownloadFileTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 509
    return-void
.end method

.method private getThumbnailSize(Lcom/sec/internal/ims/im/FtHttpFileInfo;)J
    .locals 6
    .param p1, "fileInfo"    # Lcom/sec/internal/ims/im/FtHttpFileInfo;

    .line 463
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImConfig;->getFtWarnSize()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    .line 464
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImConfig;->getFtWarnSize()J

    move-result-wide v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-wide v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->MAX_SIZE_DOWNLOAD_THUMBNAIL:J

    .line 466
    .local v0, "maxSizeThumbnail":J
    :goto_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->isThumbnailExist()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 467
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->getThumbnailFileSize()J

    move-result-wide v4

    cmp-long v4, v4, v0

    if-gtz v4, :cond_1

    .line 468
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->getThumbnailFileSize()J

    move-result-wide v2

    goto :goto_1

    :cond_1
    nop

    .line 466
    :goto_1
    return-wide v2
.end method

.method private handleReceiverTransferEvent()V
    .locals 5

    .line 339
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->access$200()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleReceiverTransferEvent: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mBody:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 340
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->updateDeliveredTimestamp(J)V

    .line 342
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mBody:Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/internal/ims/im/FtHttpXmlParser;->parse(Ljava/lang/String;)Lcom/sec/internal/ims/im/FtHttpFileInfo;

    move-result-object v0

    .line 344
    .local v0, "fileInfo":Lcom/sec/internal/ims/im/FtHttpFileInfo;
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->getDataUrl()Ljava/net/URL;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->access$1602(Lcom/sec/internal/ims/im/FtHttpIncomingMessage;Ljava/net/URL;)Ljava/net/URL;

    .line 345
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->getFileName()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mFileName:Ljava/lang/String;

    .line 346
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->getFileSize()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mFileSize:J

    .line 347
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->getContentType()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mContentType:Ljava/lang/String;

    .line 348
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mContentType:Ljava/lang/String;

    invoke-static {v2}, Lcom/sec/internal/ims/im/FtMessage;->getType(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Type;

    move-result-object v2

    iput-object v2, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mType:Lcom/sec/internal/ims/im/MessageBase$Type;

    .line 349
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->getDataUntil()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mFileExpire:Ljava/lang/String;

    .line 350
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->getFileDisposition()Lcom/sec/internal/ims/im/FileDisposition;

    move-result-object v2

    iput-object v2, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mFileDisposition:Lcom/sec/internal/ims/im/FileDisposition;

    .line 351
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->getPlayingLength()I

    move-result v2

    iput v2, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mPlayingLength:I
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_1

    .line 355
    :try_start_1
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->getFileName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "UTF-8"

    invoke-static {v2, v3}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mFileName:Ljava/lang/String;
    :try_end_1
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_1

    .line 358
    goto :goto_0

    .line 356
    :catch_0
    move-exception v1

    .line 357
    .local v1, "e":Ljava/lang/Exception;
    :try_start_2
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 360
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->getIncomingFileDestinationDir()Ljava/lang/String;

    move-result-object v1

    .line 361
    .local v1, "dir":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mFileName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ".tmp"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 362
    const/4 v4, 0x3

    invoke-static {v4, v4}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateString(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 361
    invoke-static {v1, v3}, Lcom/sec/internal/ims/im/FtMessage;->generateUniqueFilePath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mFilePath:Ljava/lang/String;

    .line 364
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->getReliableMessage()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 365
    invoke-direct {p0}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->tryReliableDownload()V

    goto :goto_1

    .line 367
    :cond_0
    invoke-direct {p0}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->tryThumbnailDownload()V
    :try_end_2
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_1

    .line 372
    .end local v0    # "fileInfo":Lcom/sec/internal/ims/im/FtHttpFileInfo;
    .end local v1    # "dir":Ljava/lang/String;
    :goto_1
    goto :goto_2

    .line 369
    :catch_1
    move-exception v0

    .line 370
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 371
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->access$600(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->access$1700(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 373
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_2
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    sget-object v1, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 374
    return-void
.end method

.method private isAutodownloadBlocked()Z
    .locals 8

    .line 314
    const/4 v0, 0x1

    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/imsservice/ImsConstants$Uris;->MMS_PREFERENCE_PROVIDER_DATASAVER_URI:Landroid/net/Uri;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 317
    .local v1, "cursor":Landroid/database/Cursor;
    :try_start_1
    const-string v2, "false"

    .line 318
    .local v2, "enable":Ljava/lang/String;
    if-eqz v1, :cond_0

    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 319
    const-string/jumbo v3, "pref_value"

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    move-object v2, v3

    .line 321
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->access$200()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " enable datasaver : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 322
    const-string/jumbo v3, "true"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v3, :cond_2

    .line 323
    nop

    .line 325
    if-eqz v1, :cond_1

    :try_start_2
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 323
    :cond_1
    return v0

    .line 325
    .end local v2    # "enable":Ljava/lang/String;
    :cond_2
    if-eqz v1, :cond_3

    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_0

    .line 328
    .end local v1    # "cursor":Landroid/database/Cursor;
    :cond_3
    goto :goto_1

    .line 314
    .restart local v1    # "cursor":Landroid/database/Cursor;
    :catchall_0
    move-exception v2

    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;
    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 325
    .restart local v1    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;
    :catchall_1
    move-exception v3

    if-eqz v1, :cond_4

    :try_start_4
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v4

    :try_start_5
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "this":Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;
    :cond_4
    :goto_0
    throw v3
    :try_end_5
    .catch Ljava/lang/IllegalStateException; {:try_start_5 .. :try_end_5} :catch_0

    .line 326
    .end local v1    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;
    :catch_0
    move-exception v1

    .line 327
    .local v1, "e":Ljava/lang/IllegalStateException;
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->access$200()Ljava/lang/String;

    move-result-object v2

    const-string v3, "isAutodownloadBlocked: IllegalStateException"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 330
    .end local v1    # "e":Ljava/lang/IllegalStateException;
    :goto_1
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-boolean v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mIsGroupChat:Z

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v1

    const-string v2, "block_ft_auto_download_for_gc"

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    :cond_5
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    .line 331
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mRemoteUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v2}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/BlockedNumberUtil;->isBlockedNumber(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 332
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->access$200()Ljava/lang/String;

    move-result-object v1

    const-string v2, "It is blocked number."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 333
    return v0

    .line 335
    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method private tryReliableDownload()V
    .locals 8

    .line 377
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->getIncomingFileDestinationDir()Ljava/lang/String;

    move-result-object v0

    .line 378
    .local v0, "dir":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->getReliableMessage()Ljava/lang/String;

    move-result-object v1

    .line 379
    .local v1, "url":Ljava/lang/String;
    const/16 v2, 0x2f

    invoke-virtual {v1, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 381
    .local v2, "fileName":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-char v4, Ljava/io/File;->separatorChar:C

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 383
    .local v3, "path":Ljava/lang/String;
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 385
    .local v4, "checkFile":Ljava/io/File;
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 386
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->access$200()Ljava/lang/String;

    move-result-object v5

    const-string/jumbo v6, "tryReliableDownload, file already exist."

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 387
    iget-object v5, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v5, v3}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->setReliableMessage(Ljava/lang/String;)V

    .line 388
    invoke-direct {p0}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->tryThumbnailDownload()V

    .line 389
    return-void

    .line 392
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->access$200()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "tryReliableDownload, url: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " path: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 393
    invoke-direct {p0, v1, v3}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->downloadReliable(Ljava/lang/String;Ljava/lang/String;)V

    .line 394
    return-void
.end method

.method private tryThumbnailDownload()V
    .locals 10

    .line 426
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mFilePath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 430
    .local v0, "file":Ljava/io/File;
    const/16 v1, 0x68

    const/4 v2, 0x0

    :try_start_0
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mBody:Ljava/lang/String;

    invoke-static {v3}, Lcom/sec/internal/ims/im/FtHttpXmlParser;->parse(Ljava/lang/String;)Lcom/sec/internal/ims/im/FtHttpFileInfo;

    move-result-object v3

    .line 431
    .local v3, "fileInfo":Lcom/sec/internal/ims/im/FtHttpFileInfo;
    invoke-direct {p0, v3}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->getThumbnailSize(Lcom/sec/internal/ims/im/FtHttpFileInfo;)J

    move-result-wide v4

    .line 433
    .local v4, "thumbnailSize":J
    const-wide/16 v6, 0x0

    cmp-long v6, v4, v6

    if-nez v6, :cond_0

    .line 434
    iget-object v6, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iput-object v2, v6, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mThumbnailPath:Ljava/lang/String;

    .line 435
    iget-object v6, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    invoke-virtual {v6, v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->sendMessage(I)V

    .line 436
    return-void

    .line 439
    :cond_0
    iget-object v6, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v6, v6, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mThumbnailContentType:Ljava/lang/String;

    if-nez v6, :cond_1

    .line 440
    iget-object v6, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->getThumbnailContentType()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mThumbnailContentType:Ljava/lang/String;

    .line 441
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->access$200()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "tryThumbnailDownload: thumbnailContentType= "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mThumbnailContentType:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 444
    :cond_1
    iget-object v6, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v6, v6, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mThumbnailPath:Ljava/lang/String;

    if-nez v6, :cond_2

    .line 445
    iget-object v6, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v7, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v8, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mFileName:Ljava/lang/String;

    iget-object v9, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v9, v9, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mThumbnailContentType:Ljava/lang/String;

    invoke-virtual {v7, v8, v9}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->generateUniqueThumbnailPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mThumbnailPath:Ljava/lang/String;

    .line 447
    :cond_2
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->access$200()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "tryThumbnailDownload: thumbnailPath="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mThumbnailPath:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 449
    iget-object v6, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v6, v6, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mThumbnailPath:Ljava/lang/String;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->getThumbnailDataUrl()Ljava/net/URL;

    move-result-object v7

    invoke-virtual {v7}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v6, v7, v4, v5}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->downloadThumbnail(Ljava/lang/String;Ljava/lang/String;J)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .end local v3    # "fileInfo":Lcom/sec/internal/ims/im/FtHttpFileInfo;
    .end local v4    # "thumbnailSize":J
    goto :goto_0

    .line 455
    :catch_0
    move-exception v3

    .line 456
    .local v3, "e":Ljava/lang/Exception;
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    .line 457
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iput-object v2, v4, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mThumbnailPath:Ljava/lang/String;

    .line 458
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->sendMessage(I)V

    goto :goto_1

    .line 451
    .end local v3    # "e":Ljava/lang/Exception;
    :catch_1
    move-exception v3

    .line 452
    .local v3, "e":Ljava/lang/IllegalArgumentException;
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->access$200()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Invalid path: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 453
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iput-object v2, v4, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mThumbnailPath:Ljava/lang/String;

    .line 454
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->sendMessage(I)V

    .line 459
    .end local v3    # "e":Ljava/lang/IllegalArgumentException;
    :goto_0
    nop

    .line 460
    :goto_1
    return-void
.end method


# virtual methods
.method public enter()V
    .locals 3

    .line 163
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->access$200()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " enter msgId : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget v2, v2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Status;->UNREAD:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->updateStatus(Lcom/sec/internal/ims/im/MessageBase$Status;)V

    .line 165
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 12
    .param p1, "msg"    # Landroid/os/Message;

    .line 169
    const/4 v0, 0x1

    .line 170
    .local v0, "retVal":Z
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x4

    if-eq v1, v2, :cond_f

    const/16 v2, 0x8

    if-eq v1, v2, :cond_e

    const/16 v2, 0xa

    if-eq v1, v2, :cond_c

    const/16 v2, 0x68

    const/4 v3, 0x1

    const/16 v4, 0x6c

    const/4 v5, 0x0

    const/4 v6, 0x0

    if-eq v1, v4, :cond_a

    const/16 v7, 0x32

    const/16 v8, 0x33

    if-eq v1, v7, :cond_9

    if-eq v1, v8, :cond_8

    packed-switch v1, :pswitch_data_0

    .line 287
    const/4 v0, 0x0

    goto/16 :goto_2

    .line 250
    :pswitch_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->thumbnailDownloadTask:Lcom/sec/internal/ims/im/DownloadFileTask;

    if-eqz v1, :cond_0

    .line 251
    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/im/DownloadFileTask;->cancel(Z)Z

    .line 252
    iput-object v5, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->thumbnailDownloadTask:Lcom/sec/internal/ims/im/DownloadFileTask;

    .line 254
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iput-object v5, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mThumbnailPath:Ljava/lang/String;

    .line 255
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iput-boolean v6, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mIsAutoDownload:Z

    .line 256
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/im/FtMessageListener;->onTransferReceived(Lcom/sec/internal/ims/im/FtMessage;)V

    .line 257
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->access$1000(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$AcceptingState;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->access$1200(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 258
    goto/16 :goto_2

    .line 235
    :pswitch_1
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v1

    iget v3, p1, Landroid/os/Message;->arg1:I

    iget-object v7, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    .line 236
    invoke-virtual {v7}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->getRetryCount()I

    move-result v7

    .line 235
    invoke-interface {v1, v3, v7}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->getFtHttpRetryInterval(II)I

    move-result v1

    .line 237
    .local v1, "retryTime":I
    if-ltz v1, :cond_1

    .line 238
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->access$200()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "EVENT_DOWNLOAD_THUMBNAIL_FAILED: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget v5, v5, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mId:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " retry download after "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " secs"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 240
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget v3, p1, Landroid/os/Message;->arg2:I

    invoke-virtual {v2, v4, v6, v3}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->obtainMessage(III)Landroid/os/Message;

    move-result-object v3

    int-to-long v4, v1

    const-wide/16 v6, 0x3e8

    mul-long/2addr v4, v6

    invoke-virtual {v2, v3, v4, v5}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->sendMessageDelayed(Landroid/os/Message;J)V

    goto/16 :goto_2

    .line 243
    :cond_1
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iput-object v5, v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mThumbnailPath:Ljava/lang/String;

    .line 244
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->sendMessage(I)V

    .line 247
    goto/16 :goto_2

    .line 189
    .end local v1    # "retryTime":I
    :pswitch_2
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImConfig;->getFtWarnSize()J

    move-result-wide v1

    .line 190
    .local v1, "warnSizeFileTr":J
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ImConfig;->getMaxSizeFileTrIncoming()J

    move-result-wide v4

    .line 193
    .local v4, "maxSizeFileTrIncoming":J
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->access$200()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "EVENT_DOWNLOAD_THUMBNAIL_COMPLETED: maxSizeFileTrIncoming("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, "), warnSizeFileTr("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, ")"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    iget-object v7, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v7}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v7

    const-string v8, "block_msg"

    invoke-interface {v7, v8}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    iget-object v7, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    .line 200
    invoke-virtual {v7}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->getContext()Landroid/content/Context;

    move-result-object v7

    iget-object v8, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mRemoteUri:Lcom/sec/ims/util/ImsUri;

    .line 201
    invoke-virtual {v8}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v8

    .line 200
    invoke-static {v7, v8}, Lcom/sec/internal/ims/util/BlockedNumberUtil;->isBlockedNumber(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 202
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->access$200()Ljava/lang/String;

    move-result-object v7

    const-string v8, "from blocked number.. go to CanceledState."

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 203
    iget-object v7, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    sget-object v8, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_USER:Lcom/sec/internal/ims/im/CancelReason;

    iput-object v8, v7, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 204
    iget-object v7, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    invoke-static {v7}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->access$600(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;

    move-result-object v7

    move-object v8, v7

    .local v7, "state":Lcom/sec/internal/ims/util/IState;
    goto/16 :goto_0

    .line 206
    .end local v7    # "state":Lcom/sec/internal/ims/util/IState;
    :cond_2
    iget-object v7, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v7}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->getIncomingFileDestinationDir()Ljava/lang/String;

    move-result-object v7

    .line 207
    .local v7, "dir":Ljava/lang/String;
    iget-object v8, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-wide v8, v8, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mFileSize:J

    iget-object v10, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v10, v10, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-wide v10, v10, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mTransferredBytes:J

    sub-long/2addr v8, v10

    invoke-static {v7, v8, v9}, Lcom/sec/internal/ims/im/FtMessage;->checkAvailableStorage(Ljava/lang/String;J)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 208
    iget-object v8, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v8}, Lcom/sec/internal/ims/im/ImConfig;->isFtAutAccept()Z

    move-result v8

    if-nez v8, :cond_3

    iget-object v8, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    .line 209
    invoke-virtual {v8}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v8

    const-string v9, "fthttp_force_auto_accept_on_wifi"

    invoke-interface {v8, v9}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4

    iget-object v8, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    .line 210
    invoke-virtual {v8}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->isWifiConnected()Z

    move-result v8

    if-eqz v8, :cond_4

    :cond_3
    iget-object v8, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    .line 211
    invoke-virtual {v8}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->getExtraFt()Z

    move-result v8

    if-nez v8, :cond_4

    iget-object v8, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v8}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v8

    invoke-interface {v8, v6}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->isBMode(Z)Z

    move-result v8

    if-nez v8, :cond_4

    .line 212
    invoke-direct {p0, v4, v5, v1, v2}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->acceptFileTransfer(JJ)Lcom/sec/internal/ims/util/IState;

    move-result-object v8

    .local v8, "state":Lcom/sec/internal/ims/util/IState;
    goto :goto_0

    .line 214
    .end local v8    # "state":Lcom/sec/internal/ims/util/IState;
    :cond_4
    iget-object v8, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    invoke-static {v8}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->access$1000(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$AcceptingState;

    move-result-object v8

    .restart local v8    # "state":Lcom/sec/internal/ims/util/IState;
    goto :goto_0

    .line 217
    .end local v8    # "state":Lcom/sec/internal/ims/util/IState;
    :cond_5
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->access$200()Ljava/lang/String;

    move-result-object v8

    const-string v9, "Auto cancel file transfer, disk space not available"

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    iget-object v8, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v8}, Lcom/sec/internal/ims/im/ImConfig;->getFtCancelMemoryFull()Z

    move-result v8

    if-eqz v8, :cond_6

    .line 219
    iget-object v8, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    sget-object v9, Lcom/sec/internal/ims/im/FtRejectReason;->DECLINE:Lcom/sec/internal/ims/im/FtRejectReason;

    iput-object v9, v8, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mRejectReason:Lcom/sec/internal/ims/im/FtRejectReason;

    .line 220
    iget-object v8, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    sget-object v9, Lcom/sec/internal/ims/im/CancelReason;->LOW_MEMORY:Lcom/sec/internal/ims/im/CancelReason;

    iput-object v9, v8, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 222
    iget-object v8, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    invoke-static {v8}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->access$600(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;

    move-result-object v8

    .restart local v8    # "state":Lcom/sec/internal/ims/util/IState;
    goto :goto_0

    .line 224
    .end local v8    # "state":Lcom/sec/internal/ims/util/IState;
    :cond_6
    invoke-direct {p0, v4, v5, v1, v2}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->acceptFileTransfer(JJ)Lcom/sec/internal/ims/util/IState;

    move-result-object v7

    move-object v8, v7

    .line 229
    .end local v7    # "dir":Ljava/lang/String;
    .restart local v8    # "state":Lcom/sec/internal/ims/util/IState;
    :goto_0
    iget-object v7, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v9, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    invoke-static {v9}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->access$800(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InProgressState;

    move-result-object v9

    if-ne v8, v9, :cond_7

    goto :goto_1

    :cond_7
    move v3, v6

    :goto_1
    iput-boolean v3, v7, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mIsAutoDownload:Z

    .line 230
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    iget-object v6, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-interface {v3, v6}, Lcom/sec/internal/ims/im/FtMessageListener;->onTransferReceived(Lcom/sec/internal/ims/im/FtMessage;)V

    .line 231
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    invoke-static {v3, v8}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->access$1100(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 232
    goto/16 :goto_2

    .line 282
    .end local v1    # "warnSizeFileTr":J
    .end local v4    # "maxSizeFileTrIncoming":J
    .end local v8    # "state":Lcom/sec/internal/ims/util/IState;
    :cond_8
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    iput-object v2, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 283
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->access$600(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->access$1500(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 284
    goto/16 :goto_2

    .line 277
    :cond_9
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    invoke-static {v1, v8}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->access$1400(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;I)V

    .line 278
    invoke-direct {p0}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->handleReceiverTransferEvent()V

    .line 279
    goto/16 :goto_2

    .line 261
    :cond_a
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->access$200()Ljava/lang/String;

    move-result-object v1

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "EVENT_RETRY_THUMBNAIL_DOWNLOAD mId="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget v8, v8, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mId:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v1, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 262
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->access$200()Ljava/lang/String;

    move-result-object v1

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Retry count = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v8}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->getRetryCount()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v1, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 264
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    invoke-static {v1, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->access$1300(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;I)V

    .line 266
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->checkAvailableRetry()Z

    move-result v1

    if-eqz v1, :cond_b

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->getRetryCount()I

    move-result v1

    const/4 v4, 0x3

    if-ge v1, v4, :cond_b

    .line 267
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->getRetryCount()I

    move-result v2

    add-int/2addr v2, v3

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->setRetryCount(I)V

    .line 268
    invoke-direct {p0}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->tryThumbnailDownload()V

    goto :goto_2

    .line 270
    :cond_b
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v1, v6}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->setRetryCount(I)V

    .line 271
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iput-object v5, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mThumbnailPath:Ljava/lang/String;

    .line 272
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->sendMessage(I)V

    .line 274
    goto :goto_2

    .line 172
    :cond_c
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->needToAcquireNetworkForFT()Z

    move-result v1

    if-eqz v1, :cond_d

    .line 173
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v2

    const-string v3, "ft_net_capability"

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->intSetting(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->acquireNetworkForFT(I)V

    .line 174
    goto :goto_2

    .line 176
    :cond_d
    invoke-direct {p0}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->handleReceiverTransferEvent()V

    .line 177
    goto :goto_2

    .line 180
    :cond_e
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_USER:Lcom/sec/internal/ims/im/CancelReason;

    iput-object v2, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 181
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->access$600(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->access$700(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 182
    goto :goto_2

    .line 185
    :cond_f
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->access$800(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InProgressState;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->access$900(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 186
    nop

    .line 291
    :goto_2
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x68
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
