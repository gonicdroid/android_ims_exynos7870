.class public Lcom/sec/internal/ims/im/DownloadFileTask;
.super Landroid/os/AsyncTask;
.source "DownloadFileTask.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/im/DownloadFileTask$DownloadFileTaskException;,
        Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;,
        Lcom/sec/internal/ims/im/DownloadFileTask$DownloadTaskCallback;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;",
        "Ljava/lang/Long;",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


# static fields
.field private static final CONNECTION_TIMEOUT:I = 0x2710

.field private static final FT_SIZE_MARGIN:J = 0x2800L

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final MAX_CHUNK_SIZE:I = 0x7d000

.field private static final MAX_PROGRESS_COUNT:I = 0x32

.field private static final MIN_CHUNK_SIZE:I = 0xf000

.field private static final MIN_ELAPSED_TIME:J = 0xc8L

.field private static final READ_DATA_TIMEOUT:I = 0x1d4c0


# instance fields
.field private mDownloadProgressElapsed:J

.field protected final mMnoStrategy:Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

.field private mPhoneId:I

.field private mRequest:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

.field private mTotal:J

.field private mTransferred:J

.field private mWritten:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 56
    const-class v0, Lcom/sec/internal/ims/im/DownloadFileTask;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/im/DownloadFileTask;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 77
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 78
    sget-object v0, Lcom/sec/internal/ims/im/DownloadFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "phoneId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    iput p1, p0, Lcom/sec/internal/ims/im/DownloadFileTask;->mPhoneId:I

    .line 80
    invoke-static {p1}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/DownloadFileTask;->mMnoStrategy:Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    .line 81
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 55
    sget-object v0, Lcom/sec/internal/ims/im/DownloadFileTask;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/im/DownloadFileTask;)J
    .locals 2
    .param p0, "x0"    # Lcom/sec/internal/ims/im/DownloadFileTask;

    .line 55
    iget-wide v0, p0, Lcom/sec/internal/ims/im/DownloadFileTask;->mWritten:J

    return-wide v0
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/im/DownloadFileTask;)J
    .locals 2
    .param p0, "x0"    # Lcom/sec/internal/ims/im/DownloadFileTask;

    .line 55
    iget-wide v0, p0, Lcom/sec/internal/ims/im/DownloadFileTask;->mTotal:J

    return-wide v0
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/im/DownloadFileTask;)J
    .locals 2
    .param p0, "x0"    # Lcom/sec/internal/ims/im/DownloadFileTask;

    .line 55
    iget-wide v0, p0, Lcom/sec/internal/ims/im/DownloadFileTask;->mTransferred:J

    return-wide v0
.end method

.method static synthetic access$302(Lcom/sec/internal/ims/im/DownloadFileTask;J)J
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/DownloadFileTask;
    .param p1, "x1"    # J

    .line 55
    iput-wide p1, p0, Lcom/sec/internal/ims/im/DownloadFileTask;->mTransferred:J

    return-wide p1
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/im/DownloadFileTask;)J
    .locals 2
    .param p0, "x0"    # Lcom/sec/internal/ims/im/DownloadFileTask;

    .line 55
    iget-wide v0, p0, Lcom/sec/internal/ims/im/DownloadFileTask;->mDownloadProgressElapsed:J

    return-wide v0
.end method

.method static synthetic access$402(Lcom/sec/internal/ims/im/DownloadFileTask;J)J
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/DownloadFileTask;
    .param p1, "x1"    # J

    .line 55
    iput-wide p1, p0, Lcom/sec/internal/ims/im/DownloadFileTask;->mDownloadProgressElapsed:J

    return-wide p1
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/im/DownloadFileTask;)Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/DownloadFileTask;

    .line 55
    iget-object v0, p0, Lcom/sec/internal/ims/im/DownloadFileTask;->mRequest:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

    return-object v0
.end method

.method private cancelRequest(Lcom/sec/internal/ims/util/HttpRequest;)V
    .locals 6
    .param p1, "httpReq"    # Lcom/sec/internal/ims/util/HttpRequest;

    .line 301
    sget-object v0, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    .line 303
    .local v0, "reason":Lcom/sec/internal/ims/im/CancelReason;
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/HttpRequest;->code()I

    move-result v1

    const/16 v2, 0x193

    if-eq v1, v2, :cond_1

    const/16 v2, 0x1f7

    if-eq v1, v2, :cond_0

    .line 314
    const/4 v1, 0x3

    .local v1, "delay":I
    goto :goto_0

    .line 305
    .end local v1    # "delay":I
    :cond_0
    const-string v1, "Retry-After"

    invoke-virtual {p1, v1}, Lcom/sec/internal/ims/util/HttpRequest;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/util/RetryTimerUtil;->getRetryAfter(Ljava/lang/String;)I

    move-result v1

    .line 306
    .restart local v1    # "delay":I
    goto :goto_0

    .line 308
    .end local v1    # "delay":I
    :cond_1
    const/4 v1, 0x3

    .line 309
    .restart local v1    # "delay":I
    iget-object v2, p0, Lcom/sec/internal/ims/im/DownloadFileTask;->mMnoStrategy:Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    if-eqz v2, :cond_2

    .line 310
    sget-object v3, Lcom/sec/internal/ims/im/CancelReason;->FORBIDDEN_FT_HTTP:Lcom/sec/internal/ims/im/CancelReason;

    sget-object v4, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    const/4 v5, 0x0

    invoke-interface {v2, v3, v4, v5}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->handleFtHttpRequestFailure(Lcom/sec/internal/ims/im/CancelReason;Lcom/sec/internal/ims/im/ImDirection;Z)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    .line 318
    :cond_2
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/im/DownloadFileTask;->mRequest:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

    iget-object v2, v2, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;->mCallback:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadTaskCallback;

    invoke-virtual {p1}, Lcom/sec/internal/ims/util/HttpRequest;->code()I

    move-result v3

    invoke-interface {v2, v0, v1, v3}, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadTaskCallback;->onCanceled(Lcom/sec/internal/ims/im/CancelReason;II)V

    .line 319
    return-void
.end method

.method private isPermanentFailCause(Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;)Z
    .locals 1
    .param p1, "e"    # Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;

    .line 296
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;->getCause()Ljava/io/IOException;

    move-result-object v0

    instance-of v0, v0, Ljava/net/UnknownHostException;

    return v0
.end method


# virtual methods
.method protected varargs doInBackground([Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;)Ljava/lang/Long;
    .locals 19
    .param p1, "params"    # [Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

    .line 85
    move-object/from16 v1, p0

    const-string v2, " happened. Retry download Task."

    const/4 v3, 0x0

    aget-object v4, p1, v3

    iget-object v4, v4, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;->mCallback:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadTaskCallback;

    invoke-static {v4}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    aget-object v4, p1, v3

    iget-object v4, v4, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;->mUrl:Ljava/lang/String;

    invoke-static {v4}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 87
    aget-object v4, p1, v3

    iget-object v4, v4, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;->mFilePath:Ljava/lang/String;

    invoke-static {v4}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    aget-object v4, p1, v3

    iget-object v4, v4, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;->mUserAgent:Ljava/lang/String;

    invoke-static {v4}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result v4

    .line 91
    .local v4, "threadId":I
    invoke-static {v4}, Landroid/net/TrafficStats;->setThreadStatsTag(I)V

    .line 93
    sget-object v5, Lcom/sec/internal/ims/im/DownloadFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "doInBackground: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v7, p1, v3

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 95
    aget-object v5, p1, v3

    iput-object v5, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mRequest:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

    .line 97
    iget-object v5, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mRequest:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

    iget-wide v5, v5, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;->mTransferredBytes:J

    iput-wide v5, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mTransferred:J

    .line 98
    iget-object v5, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mRequest:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

    iget-wide v5, v5, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;->mTotalBytes:J

    iput-wide v5, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mTotal:J

    .line 100
    new-instance v5, Ljava/io/File;

    iget-object v6, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mRequest:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

    iget-object v6, v6, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;->mFilePath:Ljava/lang/String;

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 101
    .local v5, "file":Ljava/io/File;
    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v6

    iget-wide v8, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mTransferred:J

    cmp-long v6, v6, v8

    if-eqz v6, :cond_0

    .line 102
    sget-object v6, Lcom/sec/internal/ims/im/DownloadFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Adjust mTransferred to "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v6

    iput-wide v6, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mTransferred:J

    .line 104
    iget-wide v6, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mTransferred:J

    iget-wide v8, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mTotal:J

    cmp-long v6, v6, v8

    if-ltz v6, :cond_0

    .line 105
    sget-object v2, Lcom/sec/internal/ims/im/DownloadFileTask;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Already the download was completed."

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    iget-object v2, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mRequest:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

    iget-object v2, v2, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;->mCallback:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadTaskCallback;

    iget-wide v6, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mTransferred:J

    invoke-interface {v2, v6, v7}, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadTaskCallback;->onCompleted(J)V

    .line 107
    iget-wide v2, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mTransferred:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    return-object v2

    .line 110
    :cond_0
    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v6

    iput-wide v6, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mWritten:J

    .line 114
    const-wide/32 v6, 0x7d000

    iget-object v8, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mRequest:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

    iget-wide v8, v8, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;->mTotalBytes:J

    const-wide/16 v10, 0x32

    div-long/2addr v8, v10

    const-wide/32 v10, 0xf000

    .line 115
    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    .line 114
    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    long-to-int v6, v6

    .line 119
    .local v6, "bufferSize":I
    :try_start_0
    iget-object v10, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mRequest:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

    iget-object v10, v10, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;->mUrl:Ljava/lang/String;

    invoke-static {v10}, Lcom/sec/internal/ims/util/HttpRequest;->get(Ljava/lang/CharSequence;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v10

    iget-object v11, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mRequest:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

    iget-object v11, v11, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;->mNetwork:Landroid/net/Network;

    .line 120
    invoke-virtual {v10, v11}, Lcom/sec/internal/ims/util/HttpRequest;->useNetwork(Landroid/net/Network;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v10

    .line 121
    invoke-virtual {v10, v3}, Lcom/sec/internal/ims/util/HttpRequest;->useCaches(Z)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v10

    .line 122
    invoke-virtual {v10, v6}, Lcom/sec/internal/ims/util/HttpRequest;->bufferSize(I)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v10

    .line 123
    const/16 v11, 0x2710

    invoke-virtual {v10, v11}, Lcom/sec/internal/ims/util/HttpRequest;->connectTimeout(I)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v10

    .line 124
    const v12, 0x1d4c0

    invoke-virtual {v10, v12}, Lcom/sec/internal/ims/util/HttpRequest;->readTimeout(I)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v10

    iget-object v13, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mRequest:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

    iget-object v13, v13, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;->mUserAgent:Ljava/lang/String;

    .line 125
    invoke-virtual {v10, v13}, Lcom/sec/internal/ims/util/HttpRequest;->userAgent(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v10

    .line 127
    .local v10, "httpReq":Lcom/sec/internal/ims/util/HttpRequest;
    iget-wide v13, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mTransferred:J
    :try_end_0
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_0 .. :try_end_0} :catch_25
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_24
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_23
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_22

    const-wide/16 v15, 0x0

    cmp-long v13, v13, v15

    const-wide/16 v7, -0x1

    if-lez v13, :cond_1

    .line 128
    :try_start_1
    iget-wide v14, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mTransferred:J

    invoke-virtual {v10, v14, v15, v7, v8}, Lcom/sec/internal/ims/util/HttpRequest;->range(JJ)Lcom/sec/internal/ims/util/HttpRequest;
    :try_end_1
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 197
    .end local v10    # "httpReq":Lcom/sec/internal/ims/util/HttpRequest;
    :catch_0
    move-exception v0

    move-object v2, v0

    move v8, v4

    move-object v7, v5

    move v9, v6

    goto/16 :goto_18

    .line 193
    :catch_1
    move-exception v0

    move-object v2, v0

    move v8, v4

    move-object v7, v5

    move v9, v6

    goto/16 :goto_19

    .line 189
    :catch_2
    move-exception v0

    move-object v2, v0

    move v8, v4

    move-object v7, v5

    move v9, v6

    goto/16 :goto_1a

    .line 178
    :catch_3
    move-exception v0

    move-object v3, v0

    move v8, v4

    move-object v7, v5

    move v9, v6

    goto/16 :goto_1b

    .line 130
    .restart local v10    # "httpReq":Lcom/sec/internal/ims/util/HttpRequest;
    :cond_1
    :goto_0
    :try_start_2
    iget-object v14, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mRequest:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

    iget-boolean v14, v14, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;->mTrustAllCerts:Z
    :try_end_2
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_2 .. :try_end_2} :catch_25
    .catch Ljava/lang/OutOfMemoryError; {:try_start_2 .. :try_end_2} :catch_24
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_23
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_22

    if-eqz v14, :cond_2

    .line 131
    :try_start_3
    invoke-virtual {v10}, Lcom/sec/internal/ims/util/HttpRequest;->trustAllCerts()Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v14

    invoke-virtual {v14}, Lcom/sec/internal/ims/util/HttpRequest;->trustAllHosts()Lcom/sec/internal/ims/util/HttpRequest;
    :try_end_3
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/lang/OutOfMemoryError; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_0

    .line 135
    :cond_2
    :try_start_4
    invoke-virtual {v10}, Lcom/sec/internal/ims/util/HttpRequest;->code()I

    move-result v14
    :try_end_4
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_4 .. :try_end_4} :catch_25
    .catch Ljava/lang/OutOfMemoryError; {:try_start_4 .. :try_end_4} :catch_24
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_4} :catch_23
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_22

    .line 137
    .local v14, "response":I
    const/16 v15, 0xc8

    const/16 v13, 0xce

    if-eq v14, v15, :cond_6

    if-eq v14, v13, :cond_6

    const/16 v9, 0x191

    if-eq v14, v9, :cond_3

    .line 173
    :try_start_5
    sget-object v3, Lcom/sec/internal/ims/im/DownloadFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Receive HTTP response "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Lcom/sec/internal/ims/util/HttpRequest;->message()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " neither OK nor UNAUTHORIZED"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v3, v7}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 175
    invoke-direct {v1, v10}, Lcom/sec/internal/ims/im/DownloadFileTask;->cancelRequest(Lcom/sec/internal/ims/util/HttpRequest;)V

    .line 176
    iget-wide v7, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mTransferred:J

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2
    :try_end_5
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_5 .. :try_end_5} :catch_3
    .catch Ljava/lang/OutOfMemoryError; {:try_start_5 .. :try_end_5} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_0

    return-object v2

    .line 144
    :cond_3
    :try_start_6
    sget-object v9, Lcom/sec/internal/ims/im/DownloadFileTask;->LOG_TAG:Ljava/lang/String;

    const-string v13, "Receive 401 Unauthorized, attempt to generate response"

    invoke-static {v9, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 146
    invoke-virtual {v10}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;

    .line 147
    invoke-virtual {v10}, Lcom/sec/internal/ims/util/HttpRequest;->wwwAuthenticate()Ljava/lang/String;

    move-result-object v9

    .line 148
    .local v9, "challenge":Ljava/lang/String;
    sget-object v13, Lcom/sec/internal/ims/im/DownloadFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "challenge: "

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v13, v7}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 150
    iget v7, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mPhoneId:I

    iget-object v8, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mRequest:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

    iget-object v8, v8, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;->mUrl:Ljava/lang/String;

    const-string v13, "GET"

    invoke-static {v7, v8, v9, v13}, Lcom/sec/internal/ims/util/HttpAuthGenerator;->getAuthorizationHeader(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 153
    .local v7, "authResponse":Ljava/lang/String;
    iget-object v8, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mRequest:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

    iget-object v8, v8, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;->mUrl:Ljava/lang/String;

    invoke-static {v8}, Lcom/sec/internal/ims/util/HttpRequest;->get(Ljava/lang/CharSequence;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v8

    iget-object v13, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mRequest:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

    iget-object v13, v13, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;->mNetwork:Landroid/net/Network;

    .line 154
    invoke-virtual {v8, v13}, Lcom/sec/internal/ims/util/HttpRequest;->useNetwork(Landroid/net/Network;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v8

    .line 155
    invoke-virtual {v8, v7}, Lcom/sec/internal/ims/util/HttpRequest;->authorization(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v8

    .line 156
    invoke-virtual {v8, v3}, Lcom/sec/internal/ims/util/HttpRequest;->useCaches(Z)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v8

    .line 157
    invoke-virtual {v8, v6}, Lcom/sec/internal/ims/util/HttpRequest;->bufferSize(I)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v8

    .line 158
    invoke-virtual {v8, v11}, Lcom/sec/internal/ims/util/HttpRequest;->connectTimeout(I)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v8

    .line 159
    invoke-virtual {v8, v12}, Lcom/sec/internal/ims/util/HttpRequest;->readTimeout(I)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v8

    iget-object v11, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mRequest:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

    iget-object v11, v11, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;->mUserAgent:Ljava/lang/String;

    .line 160
    invoke-virtual {v8, v11}, Lcom/sec/internal/ims/util/HttpRequest;->userAgent(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v8

    move-object v10, v8

    .line 162
    iget-wide v11, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mTransferred:J

    const-wide/16 v17, 0x0

    cmp-long v8, v11, v17

    if-lez v8, :cond_4

    .line 163
    iget-wide v11, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mTransferred:J
    :try_end_6
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_6 .. :try_end_6} :catch_b
    .catch Ljava/lang/OutOfMemoryError; {:try_start_6 .. :try_end_6} :catch_a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6 .. :try_end_6} :catch_9
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_6} :catch_8

    move v8, v4

    const-wide/16 v3, -0x1

    .end local v4    # "threadId":I
    .local v8, "threadId":I
    :try_start_7
    invoke-virtual {v10, v11, v12, v3, v4}, Lcom/sec/internal/ims/util/HttpRequest;->range(JJ)Lcom/sec/internal/ims/util/HttpRequest;

    goto :goto_1

    .line 162
    .end local v8    # "threadId":I
    .restart local v4    # "threadId":I
    :cond_4
    move v8, v4

    .line 165
    .end local v4    # "threadId":I
    .restart local v8    # "threadId":I
    :goto_1
    iget-object v3, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mRequest:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

    iget-boolean v3, v3, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;->mTrustAllCerts:Z

    if-eqz v3, :cond_5

    .line 166
    invoke-virtual {v10}, Lcom/sec/internal/ims/util/HttpRequest;->trustAllCerts()Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/HttpRequest;->trustAllHosts()Lcom/sec/internal/ims/util/HttpRequest;

    .line 169
    :cond_5
    invoke-virtual {v10}, Lcom/sec/internal/ims/util/HttpRequest;->code()I

    move-result v3
    :try_end_7
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_7 .. :try_end_7} :catch_7
    .catch Ljava/lang/OutOfMemoryError; {:try_start_7 .. :try_end_7} :catch_6
    .catch Ljava/lang/IllegalArgumentException; {:try_start_7 .. :try_end_7} :catch_5
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_4

    move v14, v3

    .line 170
    goto/16 :goto_2

    .line 197
    .end local v7    # "authResponse":Ljava/lang/String;
    .end local v9    # "challenge":Ljava/lang/String;
    .end local v10    # "httpReq":Lcom/sec/internal/ims/util/HttpRequest;
    .end local v14    # "response":I
    :catch_4
    move-exception v0

    move-object v2, v0

    move-object v7, v5

    move v9, v6

    goto/16 :goto_18

    .line 193
    :catch_5
    move-exception v0

    move-object v2, v0

    move-object v7, v5

    move v9, v6

    goto/16 :goto_19

    .line 189
    :catch_6
    move-exception v0

    move-object v2, v0

    move-object v7, v5

    move v9, v6

    goto/16 :goto_1a

    .line 178
    :catch_7
    move-exception v0

    move-object v3, v0

    move-object v7, v5

    move v9, v6

    goto/16 :goto_1b

    .line 197
    .end local v8    # "threadId":I
    .restart local v4    # "threadId":I
    :catch_8
    move-exception v0

    move v8, v4

    move-object v2, v0

    move-object v7, v5

    move v9, v6

    .end local v4    # "threadId":I
    .restart local v8    # "threadId":I
    goto/16 :goto_18

    .line 193
    .end local v8    # "threadId":I
    .restart local v4    # "threadId":I
    :catch_9
    move-exception v0

    move v8, v4

    move-object v2, v0

    move-object v7, v5

    move v9, v6

    .end local v4    # "threadId":I
    .restart local v8    # "threadId":I
    goto/16 :goto_19

    .line 189
    .end local v8    # "threadId":I
    .restart local v4    # "threadId":I
    :catch_a
    move-exception v0

    move v8, v4

    move-object v2, v0

    move-object v7, v5

    move v9, v6

    .end local v4    # "threadId":I
    .restart local v8    # "threadId":I
    goto/16 :goto_1a

    .line 178
    .end local v8    # "threadId":I
    .restart local v4    # "threadId":I
    :catch_b
    move-exception v0

    move v8, v4

    move-object v3, v0

    move-object v7, v5

    move v9, v6

    .end local v4    # "threadId":I
    .restart local v8    # "threadId":I
    goto/16 :goto_1b

    .line 137
    .end local v8    # "threadId":I
    .restart local v4    # "threadId":I
    .restart local v10    # "httpReq":Lcom/sec/internal/ims/util/HttpRequest;
    .restart local v14    # "response":I
    :cond_6
    move v8, v4

    .line 140
    .end local v4    # "threadId":I
    .restart local v8    # "threadId":I
    :try_start_8
    sget-object v3, Lcom/sec/internal/ims/im/DownloadFileTask;->LOG_TAG:Ljava/lang/String;

    const-string v4, "Receive 200 OK or 206 Partial"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_8 .. :try_end_8} :catch_21
    .catch Ljava/lang/OutOfMemoryError; {:try_start_8 .. :try_end_8} :catch_20
    .catch Ljava/lang/IllegalArgumentException; {:try_start_8 .. :try_end_8} :catch_1f
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_8} :catch_1e

    .line 141
    nop

    .line 201
    :goto_2
    nop

    .line 203
    const/4 v3, 0x0

    .line 206
    .local v3, "output":Ljava/io/BufferedOutputStream;
    const/16 v4, 0xc8

    if-eq v14, v4, :cond_8

    :try_start_9
    iget-wide v11, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mTransferred:J

    const-wide/16 v17, 0x0

    cmp-long v4, v11, v17

    if-lez v4, :cond_7

    const/16 v4, 0xce

    if-ne v14, v4, :cond_7

    goto :goto_3

    .line 265
    :cond_7
    sget-object v4, Lcom/sec/internal/ims/im/DownloadFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Download failed, response: "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 266
    invoke-direct {v1, v10}, Lcom/sec/internal/ims/im/DownloadFileTask;->cancelRequest(Lcom/sec/internal/ims/util/HttpRequest;)V
    :try_end_9
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_9 .. :try_end_9} :catch_d
    .catch Lcom/sec/internal/ims/im/DownloadFileTask$DownloadFileTaskException; {:try_start_9 .. :try_end_9} :catch_c
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    move-object v7, v5

    move v9, v6

    goto/16 :goto_9

    .line 281
    :catchall_0
    move-exception v0

    move-object v2, v0

    move-object v7, v5

    move v9, v6

    move-object v6, v3

    goto/16 :goto_15

    .line 277
    :catch_c
    move-exception v0

    move-object v2, v0

    move-object v7, v5

    move v9, v6

    goto/16 :goto_e

    .line 268
    :catch_d
    move-exception v0

    move-object v7, v5

    move v9, v6

    move-object v6, v3

    move-object v3, v0

    goto/16 :goto_11

    .line 208
    :cond_8
    :goto_3
    :try_start_a
    new-instance v4, Ljava/io/BufferedOutputStream;

    new-instance v7, Ljava/io/FileOutputStream;

    iget-object v9, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mRequest:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

    iget-object v9, v9, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;->mFilePath:Ljava/lang/String;

    iget-wide v11, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mTransferred:J

    const-wide/16 v17, 0x0

    cmp-long v11, v11, v17

    if-lez v11, :cond_9

    const/4 v11, 0x1

    goto :goto_4

    :cond_9
    const/4 v11, 0x0

    :goto_4
    invoke-direct {v7, v9, v11}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;Z)V

    invoke-direct {v4, v7, v6}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V
    :try_end_a
    .catch Ljava/io/FileNotFoundException; {:try_start_a .. :try_end_a} :catch_17
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_a .. :try_end_a} :catch_16
    .catch Lcom/sec/internal/ims/im/DownloadFileTask$DownloadFileTaskException; {:try_start_a .. :try_end_a} :catch_15
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    move-object v3, v4

    .line 214
    nop

    .line 216
    :try_start_b
    new-instance v4, Lcom/sec/internal/ims/im/DownloadFileTask$1;

    invoke-direct {v4, v1}, Lcom/sec/internal/ims/im/DownloadFileTask$1;-><init>(Lcom/sec/internal/ims/im/DownloadFileTask;)V

    invoke-virtual {v10, v4}, Lcom/sec/internal/ims/util/HttpRequest;->progress(Lcom/sec/internal/ims/util/HttpRequest$UploadProgress;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v4

    .line 242
    invoke-virtual {v4, v3}, Lcom/sec/internal/ims/util/HttpRequest;->receive(Ljava/io/OutputStream;)Lcom/sec/internal/ims/util/HttpRequest;

    .line 244
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/DownloadFileTask;->isCancelled()Z

    move-result v4

    if-nez v4, :cond_f

    .line 249
    invoke-virtual {v10}, Lcom/sec/internal/ims/util/HttpRequest;->ok()Z

    move-result v4
    :try_end_b
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_b .. :try_end_b} :catch_14
    .catch Lcom/sec/internal/ims/im/DownloadFileTask$DownloadFileTaskException; {:try_start_b .. :try_end_b} :catch_13
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    if-eqz v4, :cond_a

    .line 250
    :try_start_c
    sget-object v4, Lcom/sec/internal/ims/im/DownloadFileTask;->LOG_TAG:Ljava/lang/String;

    const-string v7, "Download success, handle response message."

    invoke-static {v4, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 251
    iget-object v4, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mRequest:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

    iget-object v4, v4, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;->mCallback:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadTaskCallback;

    iget-wide v11, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mTransferred:J
    :try_end_c
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_c .. :try_end_c} :catch_16
    .catch Lcom/sec/internal/ims/im/DownloadFileTask$DownloadFileTaskException; {:try_start_c .. :try_end_c} :catch_15
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    move-object v7, v5

    move v9, v6

    .end local v5    # "file":Ljava/io/File;
    .end local v6    # "bufferSize":I
    .local v7, "file":Ljava/io/File;
    .local v9, "bufferSize":I
    :try_start_d
    iget-wide v5, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mWritten:J

    add-long/2addr v11, v5

    invoke-interface {v4, v11, v12}, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadTaskCallback;->onCompleted(J)V
    :try_end_d
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_d .. :try_end_d} :catch_1b
    .catch Lcom/sec/internal/ims/im/DownloadFileTask$DownloadFileTaskException; {:try_start_d .. :try_end_d} :catch_19
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    move-object v6, v3

    goto :goto_8

    .line 253
    .end local v7    # "file":Ljava/io/File;
    .end local v9    # "bufferSize":I
    .restart local v5    # "file":Ljava/io/File;
    .restart local v6    # "bufferSize":I
    :cond_a
    move-object v7, v5

    move v9, v6

    .end local v5    # "file":Ljava/io/File;
    .end local v6    # "bufferSize":I
    .restart local v7    # "file":Ljava/io/File;
    .restart local v9    # "bufferSize":I
    :try_start_e
    sget-object v4, Lcom/sec/internal/ims/im/DownloadFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Download failed, "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Lcom/sec/internal/ims/util/HttpRequest;->message()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 254
    iget-wide v4, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mWritten:J

    iget-wide v12, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mTotal:J
    :try_end_e
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_e .. :try_end_e} :catch_10
    .catch Lcom/sec/internal/ims/im/DownloadFileTask$DownloadFileTaskException; {:try_start_e .. :try_end_e} :catch_f
    .catchall {:try_start_e .. :try_end_e} :catchall_1

    cmp-long v4, v4, v12

    if-eqz v4, :cond_c

    :try_start_f
    iget-wide v4, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mTransferred:J

    iget-wide v12, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mWritten:J

    add-long/2addr v4, v12

    iget-wide v12, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mTotal:J
    :try_end_f
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_f .. :try_end_f} :catch_1b
    .catch Lcom/sec/internal/ims/im/DownloadFileTask$DownloadFileTaskException; {:try_start_f .. :try_end_f} :catch_19
    .catchall {:try_start_f .. :try_end_f} :catchall_4

    cmp-long v4, v4, v12

    if-nez v4, :cond_b

    goto :goto_5

    :cond_b
    const/4 v6, 0x0

    goto :goto_6

    :cond_c
    :goto_5
    const/4 v6, 0x1

    :goto_6
    move v4, v6

    .line 257
    .local v4, "isUploaded":Z
    :try_start_10
    invoke-virtual {v10}, Lcom/sec/internal/ims/util/HttpRequest;->code()I

    move-result v5

    const/16 v6, 0xce

    if-ne v5, v6, :cond_d

    if-eqz v4, :cond_d

    .line 258
    iget-object v5, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mRequest:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

    iget-object v5, v5, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;->mCallback:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadTaskCallback;

    iget-wide v11, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mTransferred:J
    :try_end_10
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_10 .. :try_end_10} :catch_10
    .catch Lcom/sec/internal/ims/im/DownloadFileTask$DownloadFileTaskException; {:try_start_10 .. :try_end_10} :catch_f
    .catchall {:try_start_10 .. :try_end_10} :catchall_1

    move-object v6, v3

    move v13, v4

    .end local v3    # "output":Ljava/io/BufferedOutputStream;
    .end local v4    # "isUploaded":Z
    .local v6, "output":Ljava/io/BufferedOutputStream;
    .local v13, "isUploaded":Z
    :try_start_11
    iget-wide v3, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mWritten:J

    add-long/2addr v11, v3

    invoke-interface {v5, v11, v12}, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadTaskCallback;->onCompleted(J)V

    goto :goto_7

    .line 257
    .end local v6    # "output":Ljava/io/BufferedOutputStream;
    .end local v13    # "isUploaded":Z
    .restart local v3    # "output":Ljava/io/BufferedOutputStream;
    .restart local v4    # "isUploaded":Z
    :cond_d
    move-object v6, v3

    move v13, v4

    .line 260
    .end local v3    # "output":Ljava/io/BufferedOutputStream;
    .end local v4    # "isUploaded":Z
    .restart local v6    # "output":Ljava/io/BufferedOutputStream;
    .restart local v13    # "isUploaded":Z
    invoke-direct {v1, v10}, Lcom/sec/internal/ims/im/DownloadFileTask;->cancelRequest(Lcom/sec/internal/ims/util/HttpRequest;)V
    :try_end_11
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_11 .. :try_end_11} :catch_12
    .catch Lcom/sec/internal/ims/im/DownloadFileTask$DownloadFileTaskException; {:try_start_11 .. :try_end_11} :catch_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_5

    .line 262
    .end local v13    # "isUploaded":Z
    :goto_7
    nop

    .line 282
    .end local v6    # "output":Ljava/io/BufferedOutputStream;
    .restart local v3    # "output":Ljava/io/BufferedOutputStream;
    :goto_8
    move-object v3, v6

    :goto_9
    if-eqz v3, :cond_e

    .line 283
    :try_start_12
    invoke-virtual {v3}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_12} :catch_e

    goto :goto_a

    .line 285
    :catch_e
    move-exception v0

    move-object v2, v0

    .line 287
    .local v2, "e":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_b

    .line 288
    .end local v2    # "e":Ljava/io/IOException;
    :cond_e
    :goto_a
    nop

    .line 289
    :goto_b
    invoke-virtual {v10}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;

    .line 290
    nop

    .line 292
    iget-wide v4, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mTransferred:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    return-object v2

    .line 281
    :catchall_1
    move-exception v0

    move-object v6, v3

    move-object v2, v0

    .end local v3    # "output":Ljava/io/BufferedOutputStream;
    .restart local v6    # "output":Ljava/io/BufferedOutputStream;
    goto/16 :goto_15

    .line 277
    .end local v6    # "output":Ljava/io/BufferedOutputStream;
    .restart local v3    # "output":Ljava/io/BufferedOutputStream;
    :catch_f
    move-exception v0

    move-object v6, v3

    move-object v2, v0

    .end local v3    # "output":Ljava/io/BufferedOutputStream;
    .restart local v6    # "output":Ljava/io/BufferedOutputStream;
    goto/16 :goto_e

    .line 268
    .end local v6    # "output":Ljava/io/BufferedOutputStream;
    .restart local v3    # "output":Ljava/io/BufferedOutputStream;
    :catch_10
    move-exception v0

    move-object v6, v3

    move-object v3, v0

    .end local v3    # "output":Ljava/io/BufferedOutputStream;
    .restart local v6    # "output":Ljava/io/BufferedOutputStream;
    goto/16 :goto_11

    .line 245
    .end local v7    # "file":Ljava/io/File;
    .end local v9    # "bufferSize":I
    .restart local v3    # "output":Ljava/io/BufferedOutputStream;
    .restart local v5    # "file":Ljava/io/File;
    .local v6, "bufferSize":I
    :cond_f
    move-object v7, v5

    move v9, v6

    move-object v6, v3

    .end local v3    # "output":Ljava/io/BufferedOutputStream;
    .end local v5    # "file":Ljava/io/File;
    .local v6, "output":Ljava/io/BufferedOutputStream;
    .restart local v7    # "file":Ljava/io/File;
    .restart local v9    # "bufferSize":I
    :try_start_13
    new-instance v3, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadFileTaskException;

    const-string v4, "Download Task Failed. isCancelled() is called."

    invoke-direct {v3, v4}, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadFileTaskException;-><init>(Ljava/lang/String;)V

    .end local v6    # "output":Ljava/io/BufferedOutputStream;
    .end local v7    # "file":Ljava/io/File;
    .end local v8    # "threadId":I
    .end local v9    # "bufferSize":I
    .end local v10    # "httpReq":Lcom/sec/internal/ims/util/HttpRequest;
    .end local v14    # "response":I
    .end local p0    # "this":Lcom/sec/internal/ims/im/DownloadFileTask;
    .end local p1    # "params":[Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;
    throw v3
    :try_end_13
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_13 .. :try_end_13} :catch_12
    .catch Lcom/sec/internal/ims/im/DownloadFileTask$DownloadFileTaskException; {:try_start_13 .. :try_end_13} :catch_11
    .catchall {:try_start_13 .. :try_end_13} :catchall_5

    .line 277
    .restart local v6    # "output":Ljava/io/BufferedOutputStream;
    .restart local v7    # "file":Ljava/io/File;
    .restart local v8    # "threadId":I
    .restart local v9    # "bufferSize":I
    .restart local v10    # "httpReq":Lcom/sec/internal/ims/util/HttpRequest;
    .restart local v14    # "response":I
    .restart local p0    # "this":Lcom/sec/internal/ims/im/DownloadFileTask;
    .restart local p1    # "params":[Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;
    :catch_11
    move-exception v0

    move-object v2, v0

    move-object v3, v6

    goto/16 :goto_e

    .line 268
    :catch_12
    move-exception v0

    move-object v3, v0

    goto/16 :goto_11

    .line 281
    .end local v7    # "file":Ljava/io/File;
    .end local v9    # "bufferSize":I
    .restart local v3    # "output":Ljava/io/BufferedOutputStream;
    .restart local v5    # "file":Ljava/io/File;
    .local v6, "bufferSize":I
    :catchall_2
    move-exception v0

    move-object v7, v5

    move v9, v6

    move-object v6, v3

    move-object v2, v0

    .end local v3    # "output":Ljava/io/BufferedOutputStream;
    .end local v5    # "file":Ljava/io/File;
    .local v6, "output":Ljava/io/BufferedOutputStream;
    .restart local v7    # "file":Ljava/io/File;
    .restart local v9    # "bufferSize":I
    goto/16 :goto_15

    .line 277
    .end local v7    # "file":Ljava/io/File;
    .end local v9    # "bufferSize":I
    .restart local v3    # "output":Ljava/io/BufferedOutputStream;
    .restart local v5    # "file":Ljava/io/File;
    .local v6, "bufferSize":I
    :catch_13
    move-exception v0

    move-object v7, v5

    move v9, v6

    move-object v6, v3

    move-object v2, v0

    .end local v3    # "output":Ljava/io/BufferedOutputStream;
    .end local v5    # "file":Ljava/io/File;
    .local v6, "output":Ljava/io/BufferedOutputStream;
    .restart local v7    # "file":Ljava/io/File;
    .restart local v9    # "bufferSize":I
    goto/16 :goto_e

    .line 268
    .end local v7    # "file":Ljava/io/File;
    .end local v9    # "bufferSize":I
    .restart local v3    # "output":Ljava/io/BufferedOutputStream;
    .restart local v5    # "file":Ljava/io/File;
    .local v6, "bufferSize":I
    :catch_14
    move-exception v0

    move-object v7, v5

    move v9, v6

    move-object v6, v3

    move-object v3, v0

    .end local v3    # "output":Ljava/io/BufferedOutputStream;
    .end local v5    # "file":Ljava/io/File;
    .local v6, "output":Ljava/io/BufferedOutputStream;
    .restart local v7    # "file":Ljava/io/File;
    .restart local v9    # "bufferSize":I
    goto/16 :goto_11

    .line 281
    .end local v7    # "file":Ljava/io/File;
    .end local v9    # "bufferSize":I
    .restart local v3    # "output":Ljava/io/BufferedOutputStream;
    .restart local v5    # "file":Ljava/io/File;
    .local v6, "bufferSize":I
    :catchall_3
    move-exception v0

    move-object v7, v5

    move v9, v6

    move-object v2, v0

    move-object v6, v3

    .end local v5    # "file":Ljava/io/File;
    .end local v6    # "bufferSize":I
    .restart local v7    # "file":Ljava/io/File;
    .restart local v9    # "bufferSize":I
    goto/16 :goto_15

    .line 277
    .end local v7    # "file":Ljava/io/File;
    .end local v9    # "bufferSize":I
    .restart local v5    # "file":Ljava/io/File;
    .restart local v6    # "bufferSize":I
    :catch_15
    move-exception v0

    move-object v7, v5

    move v9, v6

    move-object v2, v0

    .end local v5    # "file":Ljava/io/File;
    .end local v6    # "bufferSize":I
    .restart local v7    # "file":Ljava/io/File;
    .restart local v9    # "bufferSize":I
    goto :goto_e

    .line 268
    .end local v7    # "file":Ljava/io/File;
    .end local v9    # "bufferSize":I
    .restart local v5    # "file":Ljava/io/File;
    .restart local v6    # "bufferSize":I
    :catch_16
    move-exception v0

    move-object v7, v5

    move v9, v6

    move-object v6, v3

    move-object v3, v0

    .end local v5    # "file":Ljava/io/File;
    .end local v6    # "bufferSize":I
    .restart local v7    # "file":Ljava/io/File;
    .restart local v9    # "bufferSize":I
    goto :goto_11

    .line 210
    .end local v7    # "file":Ljava/io/File;
    .end local v9    # "bufferSize":I
    .restart local v5    # "file":Ljava/io/File;
    .restart local v6    # "bufferSize":I
    :catch_17
    move-exception v0

    move-object v7, v5

    move v9, v6

    move-object v4, v0

    .line 211
    .end local v5    # "file":Ljava/io/File;
    .end local v6    # "bufferSize":I
    .local v4, "e":Ljava/io/FileNotFoundException;
    .restart local v7    # "file":Ljava/io/File;
    .restart local v9    # "bufferSize":I
    :try_start_14
    invoke-virtual {v4}, Ljava/io/FileNotFoundException;->printStackTrace()V

    .line 212
    iget-object v5, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mRequest:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

    iget-object v5, v5, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;->mCallback:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadTaskCallback;

    sget-object v6, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    const/4 v11, -0x1

    invoke-interface {v5, v6, v11, v11}, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadTaskCallback;->onCanceled(Lcom/sec/internal/ims/im/CancelReason;II)V

    .line 213
    const-wide/16 v5, 0x0

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2
    :try_end_14
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_14 .. :try_end_14} :catch_1b
    .catch Lcom/sec/internal/ims/im/DownloadFileTask$DownloadFileTaskException; {:try_start_14 .. :try_end_14} :catch_19
    .catchall {:try_start_14 .. :try_end_14} :catchall_4

    .line 282
    if-eqz v3, :cond_10

    .line 283
    :try_start_15
    invoke-virtual {v3}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_15} :catch_18

    goto :goto_c

    .line 285
    :catch_18
    move-exception v0

    move-object v5, v0

    .line 287
    .local v5, "e":Ljava/io/IOException;
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_d

    .line 288
    .end local v5    # "e":Ljava/io/IOException;
    :cond_10
    :goto_c
    nop

    .line 289
    :goto_d
    invoke-virtual {v10}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;

    .line 213
    return-object v2

    .line 281
    .end local v4    # "e":Ljava/io/FileNotFoundException;
    :catchall_4
    move-exception v0

    move-object v2, v0

    move-object v6, v3

    goto/16 :goto_15

    .line 277
    :catch_19
    move-exception v0

    move-object v2, v0

    .line 278
    .local v2, "e":Lcom/sec/internal/ims/im/DownloadFileTask$DownloadFileTaskException;
    :goto_e
    :try_start_16
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadFileTaskException;->printStackTrace()V

    .line 279
    iget-wide v4, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mTransferred:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_4

    .line 282
    if-eqz v3, :cond_11

    .line 283
    :try_start_17
    invoke-virtual {v3}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_17} :catch_1a

    goto :goto_f

    .line 285
    :catch_1a
    move-exception v0

    move-object v5, v0

    .line 287
    .restart local v5    # "e":Ljava/io/IOException;
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_10

    .line 288
    .end local v5    # "e":Ljava/io/IOException;
    :cond_11
    :goto_f
    nop

    .line 289
    :goto_10
    invoke-virtual {v10}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;

    .line 279
    return-object v4

    .line 268
    .end local v2    # "e":Lcom/sec/internal/ims/im/DownloadFileTask$DownloadFileTaskException;
    :catch_1b
    move-exception v0

    move-object v6, v3

    move-object v3, v0

    .line 269
    .local v3, "e":Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
    .local v6, "output":Ljava/io/BufferedOutputStream;
    :goto_11
    :try_start_18
    invoke-direct {v1, v3}, Lcom/sec/internal/ims/im/DownloadFileTask;->isPermanentFailCause(Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;)Z

    move-result v4

    if-eqz v4, :cond_12

    .line 270
    invoke-virtual {v3}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;->printStackTrace()V

    .line 271
    iget-object v4, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mRequest:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

    iget-object v4, v4, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;->mCallback:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadTaskCallback;

    sget-object v5, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    const/16 v11, 0x1e

    const/4 v12, -0x1

    invoke-interface {v4, v5, v11, v12}, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadTaskCallback;->onCanceled(Lcom/sec/internal/ims/im/CancelReason;II)V

    goto :goto_12

    .line 273
    :cond_12
    iget-object v4, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mRequest:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

    iget-object v4, v4, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;->mCallback:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadTaskCallback;

    sget-object v5, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    const/4 v11, 0x3

    const/4 v12, -0x1

    invoke-interface {v4, v5, v11, v12}, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadTaskCallback;->onCanceled(Lcom/sec/internal/ims/im/CancelReason;II)V

    .line 275
    :goto_12
    sget-object v4, Lcom/sec/internal/ims/im/DownloadFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;->getCause()Ljava/io/IOException;

    move-result-object v11

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 276
    iget-wide v4, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mTransferred:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_5

    .line 282
    if-eqz v6, :cond_13

    .line 283
    :try_start_19
    invoke-virtual {v6}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_19 .. :try_end_19} :catch_1c

    goto :goto_13

    .line 285
    :catch_1c
    move-exception v0

    move-object v4, v0

    .line 287
    .local v4, "e":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_14

    .line 288
    .end local v4    # "e":Ljava/io/IOException;
    :cond_13
    :goto_13
    nop

    .line 289
    :goto_14
    invoke-virtual {v10}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;

    .line 276
    return-object v2

    .line 281
    .end local v3    # "e":Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
    :catchall_5
    move-exception v0

    move-object v2, v0

    .line 282
    :goto_15
    if-eqz v6, :cond_14

    .line 283
    :try_start_1a
    invoke-virtual {v6}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_1a .. :try_end_1a} :catch_1d

    goto :goto_16

    .line 285
    :catch_1d
    move-exception v0

    move-object v3, v0

    .line 287
    .local v3, "e":Ljava/io/IOException;
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_17

    .line 288
    .end local v3    # "e":Ljava/io/IOException;
    :cond_14
    :goto_16
    nop

    .line 289
    :goto_17
    invoke-virtual {v10}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;

    throw v2

    .line 197
    .end local v7    # "file":Ljava/io/File;
    .end local v9    # "bufferSize":I
    .end local v10    # "httpReq":Lcom/sec/internal/ims/util/HttpRequest;
    .end local v14    # "response":I
    .local v5, "file":Ljava/io/File;
    .local v6, "bufferSize":I
    :catch_1e
    move-exception v0

    move-object v7, v5

    move v9, v6

    move-object v2, v0

    .end local v5    # "file":Ljava/io/File;
    .end local v6    # "bufferSize":I
    .restart local v7    # "file":Ljava/io/File;
    .restart local v9    # "bufferSize":I
    goto :goto_18

    .line 193
    .end local v7    # "file":Ljava/io/File;
    .end local v9    # "bufferSize":I
    .restart local v5    # "file":Ljava/io/File;
    .restart local v6    # "bufferSize":I
    :catch_1f
    move-exception v0

    move-object v7, v5

    move v9, v6

    move-object v2, v0

    .end local v5    # "file":Ljava/io/File;
    .end local v6    # "bufferSize":I
    .restart local v7    # "file":Ljava/io/File;
    .restart local v9    # "bufferSize":I
    goto :goto_19

    .line 189
    .end local v7    # "file":Ljava/io/File;
    .end local v9    # "bufferSize":I
    .restart local v5    # "file":Ljava/io/File;
    .restart local v6    # "bufferSize":I
    :catch_20
    move-exception v0

    move-object v7, v5

    move v9, v6

    move-object v2, v0

    .end local v5    # "file":Ljava/io/File;
    .end local v6    # "bufferSize":I
    .restart local v7    # "file":Ljava/io/File;
    .restart local v9    # "bufferSize":I
    goto :goto_1a

    .line 178
    .end local v7    # "file":Ljava/io/File;
    .end local v9    # "bufferSize":I
    .restart local v5    # "file":Ljava/io/File;
    .restart local v6    # "bufferSize":I
    :catch_21
    move-exception v0

    move-object v7, v5

    move v9, v6

    move-object v3, v0

    .end local v5    # "file":Ljava/io/File;
    .end local v6    # "bufferSize":I
    .restart local v7    # "file":Ljava/io/File;
    .restart local v9    # "bufferSize":I
    goto :goto_1b

    .line 197
    .end local v7    # "file":Ljava/io/File;
    .end local v8    # "threadId":I
    .end local v9    # "bufferSize":I
    .local v4, "threadId":I
    .restart local v5    # "file":Ljava/io/File;
    .restart local v6    # "bufferSize":I
    :catch_22
    move-exception v0

    move v8, v4

    move-object v7, v5

    move v9, v6

    move-object v2, v0

    .line 198
    .end local v4    # "threadId":I
    .end local v5    # "file":Ljava/io/File;
    .end local v6    # "bufferSize":I
    .local v2, "e":Ljava/lang/RuntimeException;
    .restart local v7    # "file":Ljava/io/File;
    .restart local v8    # "threadId":I
    .restart local v9    # "bufferSize":I
    :goto_18
    invoke-virtual {v2}, Ljava/lang/RuntimeException;->printStackTrace()V

    .line 199
    iget-object v3, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mRequest:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

    iget-object v3, v3, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;->mCallback:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadTaskCallback;

    sget-object v4, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    const/4 v5, 0x3

    const/4 v6, -0x1

    invoke-interface {v3, v4, v5, v6}, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadTaskCallback;->onCanceled(Lcom/sec/internal/ims/im/CancelReason;II)V

    .line 200
    iget-wide v3, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mTransferred:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    return-object v3

    .line 193
    .end local v2    # "e":Ljava/lang/RuntimeException;
    .end local v7    # "file":Ljava/io/File;
    .end local v8    # "threadId":I
    .end local v9    # "bufferSize":I
    .restart local v4    # "threadId":I
    .restart local v5    # "file":Ljava/io/File;
    .restart local v6    # "bufferSize":I
    :catch_23
    move-exception v0

    move v8, v4

    move-object v7, v5

    move v9, v6

    move-object v2, v0

    .line 194
    .end local v4    # "threadId":I
    .end local v5    # "file":Ljava/io/File;
    .end local v6    # "bufferSize":I
    .local v2, "e":Ljava/lang/IllegalArgumentException;
    .restart local v7    # "file":Ljava/io/File;
    .restart local v8    # "threadId":I
    .restart local v9    # "bufferSize":I
    :goto_19
    invoke-virtual {v2}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    .line 195
    iget-object v3, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mRequest:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

    iget-object v3, v3, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;->mCallback:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadTaskCallback;

    sget-object v4, Lcom/sec/internal/ims/im/CancelReason;->DEVICE_UNREGISTERED:Lcom/sec/internal/ims/im/CancelReason;

    const/4 v5, -0x1

    invoke-interface {v3, v4, v5, v5}, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadTaskCallback;->onCanceled(Lcom/sec/internal/ims/im/CancelReason;II)V

    .line 196
    iget-wide v3, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mTransferred:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    return-object v3

    .line 189
    .end local v2    # "e":Ljava/lang/IllegalArgumentException;
    .end local v7    # "file":Ljava/io/File;
    .end local v8    # "threadId":I
    .end local v9    # "bufferSize":I
    .restart local v4    # "threadId":I
    .restart local v5    # "file":Ljava/io/File;
    .restart local v6    # "bufferSize":I
    :catch_24
    move-exception v0

    move v8, v4

    move-object v7, v5

    move v9, v6

    move-object v2, v0

    .line 190
    .end local v4    # "threadId":I
    .end local v5    # "file":Ljava/io/File;
    .end local v6    # "bufferSize":I
    .local v2, "e":Ljava/lang/OutOfMemoryError;
    .restart local v7    # "file":Ljava/io/File;
    .restart local v8    # "threadId":I
    .restart local v9    # "bufferSize":I
    :goto_1a
    invoke-virtual {v2}, Ljava/lang/OutOfMemoryError;->printStackTrace()V

    .line 191
    iget-object v3, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mRequest:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

    iget-object v3, v3, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;->mCallback:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadTaskCallback;

    sget-object v4, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    const/4 v5, -0x1

    invoke-interface {v3, v4, v5, v5}, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadTaskCallback;->onCanceled(Lcom/sec/internal/ims/im/CancelReason;II)V

    .line 192
    iget-wide v3, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mTransferred:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    return-object v3

    .line 178
    .end local v2    # "e":Ljava/lang/OutOfMemoryError;
    .end local v7    # "file":Ljava/io/File;
    .end local v8    # "threadId":I
    .end local v9    # "bufferSize":I
    .restart local v4    # "threadId":I
    .restart local v5    # "file":Ljava/io/File;
    .restart local v6    # "bufferSize":I
    :catch_25
    move-exception v0

    move v8, v4

    move-object v7, v5

    move v9, v6

    move-object v3, v0

    .line 179
    .end local v4    # "threadId":I
    .end local v5    # "file":Ljava/io/File;
    .end local v6    # "bufferSize":I
    .local v3, "e":Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
    .restart local v7    # "file":Ljava/io/File;
    .restart local v8    # "threadId":I
    .restart local v9    # "bufferSize":I
    :goto_1b
    invoke-virtual {v3}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;->getCause()Ljava/io/IOException;

    move-result-object v4

    if-eqz v4, :cond_15

    .line 180
    invoke-virtual {v3}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;->getCause()Ljava/io/IOException;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    .line 182
    :cond_15
    invoke-direct {v1, v3}, Lcom/sec/internal/ims/im/DownloadFileTask;->isPermanentFailCause(Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;)Z

    move-result v4

    if-eqz v4, :cond_16

    .line 183
    iget-object v4, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mRequest:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

    iget-object v4, v4, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;->mCallback:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadTaskCallback;

    sget-object v5, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    const/16 v6, 0x1e

    const/4 v10, -0x1

    invoke-interface {v4, v5, v6, v10}, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadTaskCallback;->onCanceled(Lcom/sec/internal/ims/im/CancelReason;II)V

    goto :goto_1c

    .line 185
    :cond_16
    const/4 v10, -0x1

    iget-object v4, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mRequest:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

    iget-object v4, v4, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;->mCallback:Lcom/sec/internal/ims/im/DownloadFileTask$DownloadTaskCallback;

    sget-object v5, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    const/4 v6, 0x3

    invoke-interface {v4, v5, v6, v10}, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadTaskCallback;->onCanceled(Lcom/sec/internal/ims/im/CancelReason;II)V

    .line 187
    :goto_1c
    sget-object v4, Lcom/sec/internal/ims/im/DownloadFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;->getCause()Ljava/io/IOException;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    iget-wide v4, v1, Lcom/sec/internal/ims/im/DownloadFileTask;->mTransferred:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    return-object v2
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 55
    check-cast p1, [Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/DownloadFileTask;->doInBackground([Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method
