.class public Lcom/sec/internal/ims/im/UploadFileTask;
.super Landroid/os/AsyncTask;
.source "UploadFileTask.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;,
        Lcom/sec/internal/ims/im/UploadFileTask$UploadTaskCallback;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;",
        "Ljava/lang/Long;",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


# static fields
.field protected static final CONNECTION_TIMEOUT:I = 0x2710

.field private static final LOG_TAG:Ljava/lang/String;

.field protected static final MAX_CHUNK_SIZE:I = 0x7d000

.field protected static final MAX_PROGRESS_COUNT:I = 0x32

.field protected static final MIN_CHUNK_SIZE:I = 0xf000

.field protected static final MIN_ELAPSED_TIME:J = 0xc8L

.field protected static final READ_DATA_TIMEOUT:I = 0x1d4c0

.field protected static final UTF_8:Ljava/lang/String; = "UTF-8"


# instance fields
.field protected mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

.field protected final mMnoStrategy:Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

.field protected mPhoneId:I

.field protected mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

.field protected mTotal:J

.field protected mTransferred:J

.field protected mUploadProgressElapsed:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 57
    const-class v0, Lcom/sec/internal/ims/im/UploadFileTask;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/im/UploadFileTask;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 79
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 80
    sget-object v0, Lcom/sec/internal/ims/im/UploadFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "phoneId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 81
    iput p1, p0, Lcom/sec/internal/ims/im/UploadFileTask;->mPhoneId:I

    .line 82
    invoke-static {p1}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/UploadFileTask;->mMnoStrategy:Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    .line 83
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 56
    sget-object v0, Lcom/sec/internal/ims/im/UploadFileTask;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method private getRequestContentLength(Lcom/sec/internal/ims/util/HttpRequest;[BLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)J
    .locals 17
    .param p1, "httpReq"    # Lcom/sec/internal/ims/util/HttpRequest;
    .param p2, "thumbnailData"    # [B
    .param p3, "thumbnailType"    # Ljava/lang/String;
    .param p4, "thumbFileName"    # Ljava/lang/String;
    .param p5, "contentType"    # Ljava/lang/String;
    .param p6, "encodedFileName"    # Ljava/lang/String;

    .line 509
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p6

    const-wide/16 v4, 0x0

    .line 510
    .local v4, "contentLength":J
    const-string v6, "\r\n"

    .line 511
    .local v6, "CRLF":Ljava/lang/String;
    new-instance v7, Ljava/io/File;

    iget-object v8, v0, Lcom/sec/internal/ims/im/UploadFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v8, v8, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mFilePath:Ljava/lang/String;

    invoke-direct {v7, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 512
    .local v7, "file":Ljava/io/File;
    const-string/jumbo v8, "tid"

    const/4 v9, 0x0

    const-string/jumbo v10, "text/plain"

    const/4 v11, 0x1

    invoke-virtual {v1, v8, v9, v10, v11}, Lcom/sec/internal/ims/util/HttpRequest;->getPartHeaderLength(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)J

    move-result-wide v8

    iget-object v10, v0, Lcom/sec/internal/ims/im/UploadFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v10, v10, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mTid:Ljava/lang/String;

    .line 513
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    int-to-long v10, v10

    add-long/2addr v8, v10

    add-long/2addr v4, v8

    .line 515
    const-string v8, "contentlength_in_byte"

    const/4 v9, 0x0

    if-eqz v2, :cond_0

    .line 516
    const-string v10, "Thumbnail"

    move-object/from16 v11, p3

    move-object/from16 v12, p4

    invoke-virtual {v1, v10, v12, v11, v9}, Lcom/sec/internal/ims/util/HttpRequest;->getPartHeaderLength(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)J

    move-result-wide v13

    array-length v10, v2

    int-to-long v9, v10

    add-long/2addr v13, v9

    add-long/2addr v4, v13

    .line 518
    iget-object v9, v0, Lcom/sec/internal/ims/im/UploadFileTask;->mMnoStrategy:Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    if-eqz v9, :cond_1

    invoke-interface {v9, v8}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1

    .line 519
    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object v9

    invoke-virtual {v3, v9}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v9

    array-length v9, v9

    .line 520
    invoke-virtual/range {p6 .. p6}, Ljava/lang/String;->length()I

    move-result v10

    sub-int/2addr v9, v10

    int-to-long v9, v9

    add-long/2addr v4, v9

    goto :goto_0

    .line 515
    :cond_0
    move-object/from16 v11, p3

    move-object/from16 v12, p4

    .line 523
    :cond_1
    :goto_0
    const-string v9, "File"

    move-object/from16 v10, p5

    const/4 v13, 0x0

    invoke-virtual {v1, v9, v3, v10, v13}, Lcom/sec/internal/ims/util/HttpRequest;->getPartHeaderLength(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)J

    move-result-wide v13

    .line 524
    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v15

    add-long/2addr v13, v15

    add-long/2addr v4, v13

    .line 525
    iget-object v9, v0, Lcom/sec/internal/ims/im/UploadFileTask;->mMnoStrategy:Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    if-eqz v9, :cond_2

    invoke-interface {v9, v8}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 526
    invoke-virtual/range {p6 .. p6}, Ljava/lang/String;->getBytes()[B

    move-result-object v8

    array-length v8, v8

    invoke-virtual/range {p6 .. p6}, Ljava/lang/String;->length()I

    move-result v9

    sub-int/2addr v8, v9

    int-to-long v8, v8

    add-long/2addr v4, v8

    .line 529
    :cond_2
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "--"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, "00content0boundary00"

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    int-to-long v8, v8

    add-long/2addr v4, v8

    .line 530
    return-wide v4
.end method

.method private getTrimmedFileName(Ljava/lang/String;I)Ljava/lang/String;
    .locals 10
    .param p1, "fileName"    # Ljava/lang/String;
    .param p2, "limitSize"    # I

    .line 534
    const-string v0, "UTF-8"

    sget-object v1, Lcom/sec/internal/ims/im/UploadFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getTrimmedFileName() fileName="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", limitSize= "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 536
    :try_start_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 537
    const/4 v0, 0x0

    return-object v0

    .line 539
    :cond_0
    invoke-static {p1, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    array-length v1, v1

    .line 540
    .local v1, "encodedNameLength":I
    const-string v2, "."

    invoke-virtual {p1, v2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    .line 541
    .local v2, "extOffset":I
    const/4 v3, -0x1

    if-ne v2, v3, :cond_1

    .line 542
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    move v2, v3

    .line 544
    :cond_1
    const/4 v3, 0x0

    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 545
    .local v4, "name":Ljava/lang/String;
    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    .line 547
    .local v5, "ext":Ljava/lang/String;
    const/4 v6, 0x0

    .line 548
    .local v6, "totalTrimmedSize":I
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    .line 549
    .local v7, "idx":I
    :goto_0
    if-lez v7, :cond_2

    sub-int v8, v1, v6

    if-le v8, p2, :cond_2

    .line 550
    add-int/lit8 v8, v7, -0x1

    invoke-virtual {v4, v8, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    .line 551
    .local v8, "trimedStr":Ljava/lang/String;
    invoke-static {v8, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->getBytes()[B

    move-result-object v9

    array-length v9, v9

    add-int/2addr v6, v9

    .line 552
    nop

    .end local v8    # "trimedStr":Ljava/lang/String;
    add-int/lit8 v7, v7, -0x1

    .line 553
    goto :goto_0

    .line 554
    :cond_2
    invoke-virtual {v4, v3, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 555
    .end local v4    # "name":Ljava/lang/String;
    .local v0, "name":Ljava/lang/String;
    sget-object v3, Lcom/sec/internal/ims/im/UploadFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Trimmed fileName="

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 556
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v3

    .line 559
    .end local v0    # "name":Ljava/lang/String;
    .end local v1    # "encodedNameLength":I
    .end local v2    # "extOffset":I
    .end local v5    # "ext":Ljava/lang/String;
    .end local v6    # "totalTrimmedSize":I
    .end local v7    # "idx":I
    :catch_0
    move-exception v0

    .line 560
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    sget-object v1, Lcom/sec/internal/ims/im/UploadFileTask;->LOG_TAG:Ljava/lang/String;

    const-string v2, "IllegalArgumentException"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 557
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    :catch_1
    move-exception v0

    .line 558
    .local v0, "e":Ljava/io/UnsupportedEncodingException;
    sget-object v1, Lcom/sec/internal/ims/im/UploadFileTask;->LOG_TAG:Ljava/lang/String;

    const-string v2, "UnsupportedEncodingException"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 561
    .end local v0    # "e":Ljava/io/UnsupportedEncodingException;
    nop

    .line 562
    :goto_1
    return-object p1
.end method


# virtual methods
.method protected cancelRequest(Lcom/sec/internal/ims/im/CancelReason;IIZ)V
    .locals 1
    .param p1, "reason"    # Lcom/sec/internal/ims/im/CancelReason;
    .param p2, "retryTime"    # I
    .param p3, "errorCode"    # I
    .param p4, "fullUploadNeeded"    # Z

    .line 441
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/UploadFileTask;->isCancelled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 442
    iget-object v0, p0, Lcom/sec/internal/ims/im/UploadFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v0, v0, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mCallback:Lcom/sec/internal/ims/im/UploadFileTask$UploadTaskCallback;

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/sec/internal/ims/im/UploadFileTask$UploadTaskCallback;->onCanceled(Lcom/sec/internal/ims/im/CancelReason;IIZ)V

    .line 444
    :cond_0
    return-void
.end method

.method protected cancelRequest(Lcom/sec/internal/ims/util/HttpRequest;Z)V
    .locals 6
    .param p1, "httpReq"    # Lcom/sec/internal/ims/util/HttpRequest;
    .param p2, "fullUploadNeeded"    # Z

    .line 408
    sget-object v0, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    .line 410
    .local v0, "reason":Lcom/sec/internal/ims/im/CancelReason;
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/HttpRequest;->code()I

    move-result v1

    const/16 v2, 0x193

    if-eq v1, v2, :cond_3

    const/16 v2, 0x19a

    if-eq v1, v2, :cond_2

    const/16 v2, 0x1f4

    if-eq v1, v2, :cond_1

    const/16 v2, 0x1f7

    if-eq v1, v2, :cond_0

    .line 432
    const/4 v1, 0x3

    .local v1, "delay":I
    goto :goto_0

    .line 412
    .end local v1    # "delay":I
    :cond_0
    const-string v1, "Retry-After"

    invoke-virtual {p1, v1}, Lcom/sec/internal/ims/util/HttpRequest;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/util/RetryTimerUtil;->getRetryAfter(Ljava/lang/String;)I

    move-result v1

    .line 413
    .restart local v1    # "delay":I
    goto :goto_0

    .line 420
    .end local v1    # "delay":I
    :cond_1
    const/4 v1, 0x5

    .line 421
    .restart local v1    # "delay":I
    goto :goto_0

    .line 416
    .end local v1    # "delay":I
    :cond_2
    const/4 v1, 0x1

    .line 417
    .restart local v1    # "delay":I
    goto :goto_0

    .line 423
    .end local v1    # "delay":I
    :cond_3
    const/4 v1, 0x3

    .line 424
    .restart local v1    # "delay":I
    iget-object v2, p0, Lcom/sec/internal/ims/im/UploadFileTask;->mMnoStrategy:Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    if-eqz v2, :cond_4

    .line 425
    sget-object v3, Lcom/sec/internal/ims/im/CancelReason;->FORBIDDEN_FT_HTTP:Lcom/sec/internal/ims/im/CancelReason;

    sget-object v4, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    const/4 v5, 0x0

    invoke-interface {v2, v3, v4, v5}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->handleFtHttpRequestFailure(Lcom/sec/internal/ims/im/CancelReason;Lcom/sec/internal/ims/im/ImDirection;Z)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    .line 436
    :cond_4
    :goto_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/HttpRequest;->code()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2, p2}, Lcom/sec/internal/ims/im/UploadFileTask;->cancelRequest(Lcom/sec/internal/ims/im/CancelReason;IIZ)V

    .line 437
    return-void
.end method

.method protected varargs doInBackground([Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;)Ljava/lang/Long;
    .locals 23
    .param p1, "params"    # [Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    .line 103
    move-object/from16 v8, p0

    const-string v9, " happened. Retry Upload Task."

    const/4 v10, 0x0

    aget-object v1, p1, v10

    iget-object v1, v1, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mCallback:Lcom/sec/internal/ims/im/UploadFileTask$UploadTaskCallback;

    invoke-static {v1}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    aget-object v1, p1, v10

    iget-object v1, v1, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mUrl:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    aget-object v1, p1, v10

    iget-object v1, v1, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mTid:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    aget-object v1, p1, v10

    iget-object v1, v1, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mFilePath:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result v11

    .line 109
    .local v11, "threadId":I
    invoke-static {v11}, Landroid/net/TrafficStats;->setThreadStatsTag(I)V

    .line 111
    sget-object v1, Lcom/sec/internal/ims/im/UploadFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "doInBackground: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v3, p1, v10

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 112
    aget-object v1, p1, v10

    iput-object v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    .line 113
    iget-object v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-wide v1, v1, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mTotalBytes:J

    iput-wide v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mTotal:J

    .line 114
    const/4 v12, 0x0

    iput-object v12, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    .line 115
    iget-object v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mMnoStrategy:Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    if-eqz v1, :cond_0

    const-string v3, "ft_with_gba"

    invoke-interface {v1, v3}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v10

    :goto_0
    move v13, v1

    .line 120
    .local v13, "isFTwithGba":Z
    const/4 v7, -0x1

    :try_start_0
    iget-object v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mMnoStrategy:Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    :try_end_0
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_0 .. :try_end_0} :catch_17
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_16
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_15

    const-string v3, "X-3GPP-Intended-Identity"

    const-string v4, "mHttpRequest is null"

    const-string/jumbo v5, "use_useridentity_for_fthttp"

    const v6, 0x1d4c0

    const/16 v12, 0x2710

    const-string v14, "\""

    if-eqz v1, :cond_1

    :try_start_1
    iget-object v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mMnoStrategy:Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    iget-object v15, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v15, v15, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mServiceInstanceToken:Ljava/lang/String;

    .line 121
    invoke-interface {v1, v15}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->canSkipEmptyFtHttpPOST(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 122
    const/16 v1, 0xc8

    .line 123
    .local v1, "code":I
    sget-object v15, Lcom/sec/internal/ims/im/UploadFileTask;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Skip empty POST"

    invoke-static {v15, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_0

    move v15, v1

    goto/16 :goto_1

    .line 198
    .end local v1    # "code":I
    :catch_0
    move-exception v0

    move-object v1, v0

    move v15, v7

    move/from16 v20, v11

    move/from16 v21, v13

    goto/16 :goto_1a

    .line 194
    :catch_1
    move-exception v0

    move-object v1, v0

    move v15, v7

    move/from16 v20, v11

    move/from16 v21, v13

    goto/16 :goto_1c

    .line 183
    :catch_2
    move-exception v0

    move-object v1, v0

    move v15, v7

    move/from16 v20, v11

    move/from16 v21, v13

    goto/16 :goto_1e

    .line 126
    :cond_1
    :try_start_2
    iget-object v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v1, v1, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mUrl:Ljava/lang/String;

    .line 127
    .local v1, "emptyPostUrl":Ljava/lang/String;
    iget-object v2, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mMnoStrategy:Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    :try_end_2
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_2 .. :try_end_2} :catch_17
    .catch Ljava/lang/OutOfMemoryError; {:try_start_2 .. :try_end_2} :catch_16
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_15

    if-eqz v2, :cond_2

    :try_start_3
    iget-object v2, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mMnoStrategy:Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    invoke-interface {v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->isHTTPUsedForEmptyFtHttpPOST()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 128
    const-string v2, "https://"

    const-string v15, "http://"

    invoke-virtual {v1, v2, v15}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_3
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/lang/OutOfMemoryError; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_3 .. :try_end_3} :catch_0

    move-object v1, v2

    .line 130
    :cond_2
    :try_start_4
    invoke-static {v1}, Lcom/sec/internal/ims/util/HttpRequest;->post(Ljava/lang/CharSequence;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v2

    iget-object v15, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v15, v15, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mNetwork:Landroid/net/Network;

    .line 131
    invoke-virtual {v2, v15}, Lcom/sec/internal/ims/util/HttpRequest;->useNetwork(Landroid/net/Network;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v2

    .line 132
    invoke-virtual {v2, v10}, Lcom/sec/internal/ims/util/HttpRequest;->useCaches(Z)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v2

    .line 133
    invoke-virtual {v2, v12}, Lcom/sec/internal/ims/util/HttpRequest;->connectTimeout(I)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v2

    .line 134
    invoke-virtual {v2, v6}, Lcom/sec/internal/ims/util/HttpRequest;->readTimeout(I)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v2

    iget-object v15, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v15, v15, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mUserAgent:Ljava/lang/String;

    .line 135
    invoke-virtual {v2, v15}, Lcom/sec/internal/ims/util/HttpRequest;->userAgent(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v2

    iput-object v2, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;
    :try_end_4
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_4 .. :try_end_4} :catch_17
    .catch Ljava/lang/OutOfMemoryError; {:try_start_4 .. :try_end_4} :catch_16
    .catch Ljava/lang/NullPointerException; {:try_start_4 .. :try_end_4} :catch_15

    .line 136
    if-eqz v13, :cond_3

    :try_start_5
    iget-object v2, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mMnoStrategy:Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    if-eqz v2, :cond_3

    iget-object v2, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mMnoStrategy:Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    .line 137
    invoke-interface {v2, v5}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 138
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v2

    invoke-virtual {v2, v10}, Lcom/sec/internal/ims/imsservice/SimManager;->getImpuFromIsim(I)Ljava/lang/String;

    move-result-object v2

    .line 139
    .local v2, "impu":Ljava/lang/String;
    iget-object v15, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v15, v3, v6}, Lcom/sec/internal/ims/util/HttpRequest;->header(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;
    :try_end_5
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_5 .. :try_end_5} :catch_2
    .catch Ljava/lang/OutOfMemoryError; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_5 .. :try_end_5} :catch_0

    .line 142
    .end local v2    # "impu":Ljava/lang/String;
    :cond_3
    :try_start_6
    iget-object v2, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-boolean v2, v2, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mTrustAllCerts:Z
    :try_end_6
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_6 .. :try_end_6} :catch_17
    .catch Ljava/lang/OutOfMemoryError; {:try_start_6 .. :try_end_6} :catch_16
    .catch Ljava/lang/NullPointerException; {:try_start_6 .. :try_end_6} :catch_15

    if-eqz v2, :cond_4

    .line 143
    :try_start_7
    iget-object v2, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/HttpRequest;->trustAllCerts()Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/HttpRequest;->trustAllHosts()Lcom/sec/internal/ims/util/HttpRequest;
    :try_end_7
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_7 .. :try_end_7} :catch_2
    .catch Ljava/lang/OutOfMemoryError; {:try_start_7 .. :try_end_7} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_7 .. :try_end_7} :catch_0

    .line 146
    :cond_4
    :try_start_8
    iget-object v2, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;
    :try_end_8
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_8 .. :try_end_8} :catch_17
    .catch Ljava/lang/OutOfMemoryError; {:try_start_8 .. :try_end_8} :catch_16
    .catch Ljava/lang/NullPointerException; {:try_start_8 .. :try_end_8} :catch_15

    if-nez v2, :cond_5

    .line 147
    :try_start_9
    sget-object v2, Lcom/sec/internal/ims/im/UploadFileTask;->LOG_TAG:Ljava/lang/String;

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    invoke-virtual {v8, v2, v7, v7, v10}, Lcom/sec/internal/ims/im/UploadFileTask;->cancelRequest(Lcom/sec/internal/ims/im/CancelReason;IIZ)V

    .line 149
    iget-wide v2, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mTransferred:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2
    :try_end_9
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_9 .. :try_end_9} :catch_2
    .catch Ljava/lang/OutOfMemoryError; {:try_start_9 .. :try_end_9} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_9 .. :try_end_9} :catch_0

    return-object v2

    .line 153
    :cond_5
    :try_start_a
    iget-object v2, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/HttpRequest;->code()I

    move-result v2

    .line 155
    .local v2, "code":I
    iget-object v6, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v6}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;
    :try_end_a
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_a .. :try_end_a} :catch_17
    .catch Ljava/lang/OutOfMemoryError; {:try_start_a .. :try_end_a} :catch_16
    .catch Ljava/lang/NullPointerException; {:try_start_a .. :try_end_a} :catch_15

    move v15, v2

    .line 158
    .end local v1    # "emptyPostUrl":Ljava/lang/String;
    .end local v2    # "code":I
    .local v15, "code":I
    :goto_1
    const/16 v1, 0xc8

    const-string v6, " "

    if-eq v15, v1, :cond_7

    const/16 v1, 0xcc

    if-eq v15, v1, :cond_7

    const/16 v1, 0x191

    if-eq v15, v1, :cond_6

    .line 179
    :try_start_b
    sget-object v1, Lcom/sec/internal/ims/im/UploadFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Receive "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/HttpRequest;->code()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/HttpRequest;->message()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    iget-object v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v8, v1, v10}, Lcom/sec/internal/ims/im/UploadFileTask;->cancelRequest(Lcom/sec/internal/ims/util/HttpRequest;Z)V

    .line 181
    iget-wide v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mTransferred:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    return-object v1

    .line 166
    :cond_6
    sget-object v1, Lcom/sec/internal/ims/im/UploadFileTask;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Receive 401 Unauthorized, attempt to generate response"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 167
    iget-object v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/HttpRequest;->wwwAuthenticate()Ljava/lang/String;

    move-result-object v1

    .line 168
    .local v1, "challenge":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/im/UploadFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_b
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_b .. :try_end_b} :catch_2
    .catch Ljava/lang/OutOfMemoryError; {:try_start_b .. :try_end_b} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_b .. :try_end_b} :catch_0

    :try_start_c
    const-string v7, "challenge: "

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v7}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    iget v2, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mPhoneId:I

    iget-object v7, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v7, v7, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mUrl:Ljava/lang/String;

    const-string v12, "POST"

    invoke-static {v2, v7, v1, v12}, Lcom/sec/internal/ims/util/HttpAuthGenerator;->getAuthorizationHeader(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 173
    .local v2, "response":Ljava/lang/String;
    iget-object v7, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v7, v7, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mUrl:Ljava/lang/String;

    invoke-static {v7}, Lcom/sec/internal/ims/util/HttpRequest;->post(Ljava/lang/CharSequence;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v7

    iget-object v12, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v12, v12, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mNetwork:Landroid/net/Network;

    .line 174
    invoke-virtual {v7, v12}, Lcom/sec/internal/ims/util/HttpRequest;->useNetwork(Landroid/net/Network;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v7

    .line 175
    invoke-virtual {v7, v2}, Lcom/sec/internal/ims/util/HttpRequest;->authorization(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v7

    iput-object v7, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;
    :try_end_c
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_c .. :try_end_c} :catch_5
    .catch Ljava/lang/OutOfMemoryError; {:try_start_c .. :try_end_c} :catch_4
    .catch Ljava/lang/NullPointerException; {:try_start_c .. :try_end_c} :catch_3

    .line 176
    goto :goto_2

    .line 198
    .end local v1    # "challenge":Ljava/lang/String;
    .end local v2    # "response":Ljava/lang/String;
    .end local v15    # "code":I
    :catch_3
    move-exception v0

    move-object v1, v0

    move/from16 v20, v11

    move/from16 v21, v13

    const/4 v15, -0x1

    goto/16 :goto_1a

    .line 194
    :catch_4
    move-exception v0

    move-object v1, v0

    move/from16 v20, v11

    move/from16 v21, v13

    const/4 v15, -0x1

    goto/16 :goto_1c

    .line 183
    :catch_5
    move-exception v0

    move-object v1, v0

    move/from16 v20, v11

    move/from16 v21, v13

    const/4 v15, -0x1

    goto/16 :goto_1e

    .line 161
    .restart local v15    # "code":I
    :cond_7
    :try_start_d
    sget-object v1, Lcom/sec/internal/ims/im/UploadFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Receive: "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 162
    iget-object v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v1, v1, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mUrl:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/util/HttpRequest;->post(Ljava/lang/CharSequence;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v1

    iget-object v2, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v2, v2, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mNetwork:Landroid/net/Network;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/HttpRequest;->useNetwork(Landroid/net/Network;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v1

    iput-object v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;
    :try_end_d
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_d .. :try_end_d} :catch_14
    .catch Ljava/lang/OutOfMemoryError; {:try_start_d .. :try_end_d} :catch_13
    .catch Ljava/lang/NullPointerException; {:try_start_d .. :try_end_d} :catch_12

    .line 163
    nop

    .line 202
    :goto_2
    nop

    .line 204
    iget-object v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    if-nez v1, :cond_8

    .line 205
    sget-object v1, Lcom/sec/internal/ims/im/UploadFileTask;->LOG_TAG:Ljava/lang/String;

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 206
    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    const/4 v2, -0x1

    invoke-virtual {v8, v1, v2, v2, v10}, Lcom/sec/internal/ims/im/UploadFileTask;->cancelRequest(Lcom/sec/internal/ims/im/CancelReason;IIZ)V

    .line 207
    iget-wide v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mTransferred:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    return-object v1

    .line 210
    :cond_8
    iget-object v4, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    move v12, v11

    .end local v11    # "threadId":I
    .local v12, "threadId":I
    iget-wide v10, v4, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mTotalBytes:J

    const-wide/16 v20, 0x32

    div-long v10, v10, v20

    const-wide/32 v1, 0xf000

    .line 211
    invoke-static {v10, v11, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    .line 210
    const-wide/32 v10, 0x7d000

    invoke-static {v10, v11, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v10, v1

    .line 214
    .local v10, "bufferSize":I
    :try_start_e
    iget-object v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    iget-object v2, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v2, v2, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mNetwork:Landroid/net/Network;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/HttpRequest;->useNetwork(Landroid/net/Network;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v1

    .line 215
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/HttpRequest;->useCaches(Z)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v1

    .line 216
    const/16 v2, 0x2710

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/HttpRequest;->connectTimeout(I)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v1

    .line 217
    const v2, 0x1d4c0

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/HttpRequest;->readTimeout(I)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v1

    .line 218
    invoke-virtual {v1, v10}, Lcom/sec/internal/ims/util/HttpRequest;->bufferSize(I)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v1

    iget-object v2, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v2, v2, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mUserAgent:Ljava/lang/String;

    .line 219
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/HttpRequest;->userAgent(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;
    :try_end_e
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_e .. :try_end_e} :catch_11
    .catch Ljava/lang/IllegalStateException; {:try_start_e .. :try_end_e} :catch_10
    .catchall {:try_start_e .. :try_end_e} :catchall_1

    .line 220
    if-eqz v13, :cond_a

    .line 221
    :try_start_f
    iget-object v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mMnoStrategy:Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    if-eqz v1, :cond_9

    iget-object v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mMnoStrategy:Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    invoke-interface {v1, v5}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 222
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/SimManager;->getImpuFromIsim(I)Ljava/lang/String;

    move-result-object v1

    .line 223
    .local v1, "impu":Ljava/lang/String;
    iget-object v2, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/util/HttpRequest;->header(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    .line 224
    nop

    .end local v1    # "impu":Ljava/lang/String;
    goto :goto_3

    :cond_9
    iget-object v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v1, v1, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mServiceInstanceToken:Ljava/lang/String;

    if-eqz v1, :cond_a

    .line 225
    sget-object v1, Lcom/sec/internal/ims/im/UploadFileTask;->LOG_TAG:Ljava/lang/String;

    const-string v2, "For TMOUS, use SIT"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 226
    iget-object v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SIT "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v3, v3, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mServiceInstanceToken:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/HttpRequest;->authorization(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;
    :try_end_f
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_f .. :try_end_f} :catch_7
    .catch Ljava/lang/IllegalStateException; {:try_start_f .. :try_end_f} :catch_6
    .catchall {:try_start_f .. :try_end_f} :catchall_0

    goto :goto_3

    .line 396
    :catchall_0
    move-exception v0

    move-object v1, v0

    move/from16 v19, v10

    move/from16 v20, v12

    move/from16 v21, v13

    move/from16 v16, v15

    goto/16 :goto_18

    .line 390
    :catch_6
    move-exception v0

    move-object v1, v0

    move/from16 v19, v10

    move/from16 v20, v12

    move/from16 v21, v13

    move/from16 v16, v15

    const/4 v15, -0x1

    goto/16 :goto_13

    .line 380
    :catch_7
    move-exception v0

    move-object v1, v0

    move/from16 v19, v10

    move/from16 v20, v12

    move/from16 v21, v13

    move/from16 v16, v15

    const/4 v15, -0x1

    goto/16 :goto_16

    .line 230
    :cond_a
    :goto_3
    :try_start_10
    iget-object v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-boolean v1, v1, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mTrustAllCerts:Z
    :try_end_10
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_10 .. :try_end_10} :catch_11
    .catch Ljava/lang/IllegalStateException; {:try_start_10 .. :try_end_10} :catch_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_1

    if-eqz v1, :cond_b

    .line 231
    :try_start_11
    iget-object v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/HttpRequest;->trustAllCerts()Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/HttpRequest;->trustAllHosts()Lcom/sec/internal/ims/util/HttpRequest;
    :try_end_11
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_11 .. :try_end_11} :catch_7
    .catch Ljava/lang/IllegalStateException; {:try_start_11 .. :try_end_11} :catch_6
    .catchall {:try_start_11 .. :try_end_11} :catchall_0

    .line 234
    :cond_b
    :try_start_12
    new-instance v1, Ljava/io/File;

    iget-object v2, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v2, v2, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mFilePath:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v11, v1

    .line 236
    .local v11, "file":Ljava/io/File;
    iget-object v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v1, v1, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mContentType:Ljava/lang/String;
    :try_end_12
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_12 .. :try_end_12} :catch_11
    .catch Ljava/lang/IllegalStateException; {:try_start_12 .. :try_end_12} :catch_10
    .catchall {:try_start_12 .. :try_end_12} :catchall_1

    if-eqz v1, :cond_c

    .line 237
    :try_start_13
    iget-object v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v1, v1, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mContentType:Ljava/lang/String;
    :try_end_13
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_13 .. :try_end_13} :catch_7
    .catch Ljava/lang/IllegalStateException; {:try_start_13 .. :try_end_13} :catch_6
    .catchall {:try_start_13 .. :try_end_13} :catchall_0

    move-object v14, v1

    .local v1, "contentType":Ljava/lang/String;
    goto :goto_4

    .line 239
    .end local v1    # "contentType":Ljava/lang/String;
    :cond_c
    :try_start_14
    invoke-static {v11}, Lcom/sec/internal/ims/im/ImCache;->getContentType(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    move-object v14, v1

    .line 241
    .local v14, "contentType":Ljava/lang/String;
    :goto_4
    const-string v1, ""

    .line 242
    .local v1, "thumbFileName":Ljava/lang/String;
    const-string v2, "image/jpeg"

    .line 243
    .local v2, "thumbnailType":Ljava/lang/String;
    const/4 v3, 0x0

    .line 245
    .local v3, "thumbnailData":[B
    iget-object v4, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-boolean v4, v4, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->bFileIcon:Z
    :try_end_14
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_14 .. :try_end_14} :catch_11
    .catch Ljava/lang/IllegalStateException; {:try_start_14 .. :try_end_14} :catch_10
    .catchall {:try_start_14 .. :try_end_14} :catchall_1

    if-eqz v4, :cond_12

    .line 246
    :try_start_15
    iget-object v4, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mMnoStrategy:Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    if-eqz v4, :cond_d

    iget-object v4, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mMnoStrategy:Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    const-string/jumbo v5, "support_highresolutionvideo_thumbnail"

    invoke-interface {v4, v5}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_d

    if-eqz v14, :cond_d

    const-string/jumbo v4, "video"

    .line 247
    invoke-virtual {v14, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_d

    .line 248
    iget-object v4, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v4, v4, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mFilePath:Ljava/lang/String;

    invoke-static {v4, v14}, Lcom/sec/internal/ims/util/ThumbnailUtil;->getHighResolutionVideoThumbnailByteArray(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object v4

    move-object v3, v4

    .line 250
    :cond_d
    if-nez v3, :cond_e

    .line 251
    iget-object v4, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v4, v4, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mFilePath:Ljava/lang/String;

    invoke-static {v4, v14}, Lcom/sec/internal/ims/util/ThumbnailUtil;->getThumbnailByteArray(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object v4

    move-object v3, v4

    .line 254
    :cond_e
    if-nez v3, :cond_11

    .line 255
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->get()Ljava/lang/String;

    move-result-object v4

    .line 256
    .local v4, "csc":Ljava/lang/String;
    const-string v5, "DTM"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_10

    const-string v5, "DTR"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_f

    goto :goto_5

    :cond_f
    const/16 v16, -0x1

    goto/16 :goto_6

    .line 259
    :cond_10
    :goto_5
    const/16 v5, 0x42

    new-array v7, v5, [B

    const/16 v17, 0x0

    aput-byte v5, v7, v17

    const/16 v18, 0x4d

    const/16 v16, 0x1

    aput-byte v18, v7, v16

    const/16 v18, 0x2

    aput-byte v5, v7, v18

    const/4 v5, 0x3

    aput-byte v17, v7, v5

    const/4 v5, 0x4

    aput-byte v17, v7, v5

    const/4 v5, 0x5

    aput-byte v17, v7, v5

    const/4 v5, 0x6

    aput-byte v17, v7, v5

    const/4 v5, 0x7

    aput-byte v17, v7, v5

    const/16 v5, 0x8

    aput-byte v17, v7, v5

    const/16 v5, 0x9

    aput-byte v17, v7, v5

    const/16 v5, 0xa

    const/16 v18, 0x3e

    aput-byte v18, v7, v5

    const/16 v5, 0xb

    aput-byte v17, v7, v5

    const/16 v5, 0xc

    aput-byte v17, v7, v5

    const/16 v5, 0xd

    aput-byte v17, v7, v5

    const/16 v5, 0xe

    const/16 v18, 0x28

    aput-byte v18, v7, v5

    const/16 v5, 0xf

    aput-byte v17, v7, v5

    const/16 v5, 0x10

    aput-byte v17, v7, v5

    const/16 v5, 0x11

    aput-byte v17, v7, v5

    const/16 v5, 0x12

    const/16 v18, 0x2

    aput-byte v18, v7, v5

    const/16 v5, 0x13

    aput-byte v17, v7, v5

    const/16 v5, 0x14

    aput-byte v17, v7, v5

    const/16 v5, 0x15

    aput-byte v17, v7, v5

    const/16 v5, 0x16

    const/16 v16, 0x1

    aput-byte v16, v7, v5

    const/16 v5, 0x17

    aput-byte v17, v7, v5

    const/16 v5, 0x18

    aput-byte v17, v7, v5

    const/16 v5, 0x19

    aput-byte v17, v7, v5

    const/16 v5, 0x1a

    const/16 v16, 0x1

    aput-byte v16, v7, v5

    const/16 v5, 0x1b

    aput-byte v17, v7, v5

    const/16 v5, 0x1c

    aput-byte v16, v7, v5

    const/16 v5, 0x1d

    aput-byte v17, v7, v5

    const/16 v5, 0x1e

    aput-byte v17, v7, v5

    const/16 v5, 0x1f

    aput-byte v17, v7, v5

    const/16 v5, 0x20

    aput-byte v17, v7, v5

    const/16 v5, 0x21

    aput-byte v17, v7, v5

    const/16 v5, 0x22

    const/16 v16, 0x4

    aput-byte v16, v7, v5

    const/16 v5, 0x23

    aput-byte v17, v7, v5

    const/16 v5, 0x24

    aput-byte v17, v7, v5

    const/16 v5, 0x25

    aput-byte v17, v7, v5

    const/16 v5, 0x26

    aput-byte v17, v7, v5

    const/16 v5, 0x27

    aput-byte v17, v7, v5

    const/16 v5, 0x28

    aput-byte v17, v7, v5

    const/16 v5, 0x29

    aput-byte v17, v7, v5

    const/16 v5, 0x2a

    aput-byte v17, v7, v5

    const/16 v5, 0x2b

    aput-byte v17, v7, v5

    const/16 v5, 0x2c

    aput-byte v17, v7, v5

    const/16 v5, 0x2d

    aput-byte v17, v7, v5

    const/16 v5, 0x2e

    aput-byte v17, v7, v5

    const/16 v5, 0x2f

    aput-byte v17, v7, v5

    const/16 v5, 0x30

    aput-byte v17, v7, v5

    const/16 v5, 0x31

    aput-byte v17, v7, v5

    const/16 v5, 0x32

    aput-byte v17, v7, v5

    const/16 v5, 0x33

    aput-byte v17, v7, v5

    const/16 v5, 0x34

    aput-byte v17, v7, v5

    const/16 v5, 0x35

    aput-byte v17, v7, v5

    const/16 v5, 0x36

    aput-byte v17, v7, v5

    const/16 v5, 0x37

    aput-byte v17, v7, v5

    const/16 v5, 0x38

    aput-byte v17, v7, v5

    const/16 v5, 0x39

    aput-byte v17, v7, v5
    :try_end_15
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_15 .. :try_end_15} :catch_7
    .catch Ljava/lang/IllegalStateException; {:try_start_15 .. :try_end_15} :catch_6
    .catchall {:try_start_15 .. :try_end_15} :catchall_0

    const/16 v5, 0x3a

    const/16 v16, -0x1

    :try_start_16
    aput-byte v16, v7, v5

    const/16 v5, 0x3b

    aput-byte v16, v7, v5

    const/16 v5, 0x3c

    aput-byte v16, v7, v5

    const/16 v5, 0x3d

    const/16 v17, 0x0

    aput-byte v17, v7, v5

    const/16 v5, 0x3e

    const/16 v18, -0x40

    aput-byte v18, v7, v5

    const/16 v5, 0x3f

    aput-byte v17, v7, v5

    const/16 v5, 0x40

    aput-byte v17, v7, v5

    const/16 v5, 0x41

    aput-byte v17, v7, v5

    move-object v3, v7

    .line 275
    const-string v5, "image/bmp"

    move-object v2, v5

    .line 276
    const-string v5, "dummy.bmp"
    :try_end_16
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_16 .. :try_end_16} :catch_a
    .catch Ljava/lang/IllegalStateException; {:try_start_16 .. :try_end_16} :catch_9
    .catchall {:try_start_16 .. :try_end_16} :catchall_0

    move-object v1, v5

    move-object v7, v2

    move-object v5, v3

    goto :goto_7

    .line 254
    .end local v4    # "csc":Ljava/lang/String;
    :cond_11
    const/16 v16, -0x1

    .line 281
    :goto_6
    move-object v7, v2

    move-object v5, v3

    goto :goto_7

    .line 245
    :cond_12
    const/16 v16, -0x1

    move-object v7, v2

    move-object v5, v3

    .line 281
    .end local v2    # "thumbnailType":Ljava/lang/String;
    .end local v3    # "thumbnailData":[B
    .local v5, "thumbnailData":[B
    .local v7, "thumbnailType":Ljava/lang/String;
    :goto_7
    :try_start_17
    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2
    :try_end_17
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_17 .. :try_end_17} :catch_f
    .catch Ljava/lang/IllegalStateException; {:try_start_17 .. :try_end_17} :catch_e
    .catchall {:try_start_17 .. :try_end_17} :catchall_1

    .line 283
    .local v2, "encodedFileName":Ljava/lang/String;
    :try_start_18
    iget-object v3, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mMnoStrategy:Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    if-eqz v3, :cond_16

    iget-object v3, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mMnoStrategy:Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    const-string/jumbo v4, "support_encoding_filename_by_server"

    .line 284
    invoke-interface {v3, v4}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_15

    .line 285
    sget-object v3, Lcom/sec/internal/ims/im/UploadFileTask;->LOG_TAG:Ljava/lang/String;

    const-string v4, "SUPPORT_ENCODING_FILENAME_BY_SERVER is false."

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 286
    iget-object v3, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mMnoStrategy:Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    invoke-interface {v3}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->getFileNameLengthLimitInServer()I

    move-result v3

    .line 287
    .local v3, "fnLengthlimit":I
    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4
    :try_end_18
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_18 .. :try_end_18} :catch_b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_18 .. :try_end_18} :catch_b
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_18 .. :try_end_18} :catch_a
    .catch Ljava/lang/IllegalStateException; {:try_start_18 .. :try_end_18} :catch_9
    .catchall {:try_start_18 .. :try_end_18} :catchall_0

    .line 289
    .local v4, "fileName":Ljava/lang/String;
    if-lez v3, :cond_13

    move-object/from16 v17, v2

    .end local v2    # "encodedFileName":Ljava/lang/String;
    .local v17, "encodedFileName":Ljava/lang/String;
    :try_start_19
    const-string v2, "UTF-8"

    invoke-static {v4, v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    array-length v2, v2

    if-le v2, v3, :cond_14

    .line 291
    invoke-direct {v8, v4, v3}, Lcom/sec/internal/ims/im/UploadFileTask;->getTrimmedFileName(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    move-object v4, v2

    goto :goto_8

    .line 289
    .end local v17    # "encodedFileName":Ljava/lang/String;
    .restart local v2    # "encodedFileName":Ljava/lang/String;
    :cond_13
    move-object/from16 v17, v2

    .line 293
    .end local v2    # "encodedFileName":Ljava/lang/String;
    .restart local v17    # "encodedFileName":Ljava/lang/String;
    :cond_14
    :goto_8
    const-string v2, "UTF-8"

    invoke-static {v4, v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_19
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_19 .. :try_end_19} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_19 .. :try_end_19} :catch_8
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_19 .. :try_end_19} :catch_a
    .catch Ljava/lang/IllegalStateException; {:try_start_19 .. :try_end_19} :catch_9
    .catchall {:try_start_19 .. :try_end_19} :catchall_0

    .end local v17    # "encodedFileName":Ljava/lang/String;
    .restart local v2    # "encodedFileName":Ljava/lang/String;
    goto :goto_a

    .line 295
    .end local v2    # "encodedFileName":Ljava/lang/String;
    .end local v3    # "fnLengthlimit":I
    .end local v4    # "fileName":Ljava/lang/String;
    .restart local v17    # "encodedFileName":Ljava/lang/String;
    :catch_8
    move-exception v0

    move-object v2, v0

    goto :goto_b

    .line 284
    .end local v17    # "encodedFileName":Ljava/lang/String;
    .restart local v2    # "encodedFileName":Ljava/lang/String;
    :cond_15
    move-object/from16 v17, v2

    .end local v2    # "encodedFileName":Ljava/lang/String;
    .restart local v17    # "encodedFileName":Ljava/lang/String;
    goto :goto_9

    .line 283
    .end local v17    # "encodedFileName":Ljava/lang/String;
    .restart local v2    # "encodedFileName":Ljava/lang/String;
    :cond_16
    move-object/from16 v17, v2

    .line 297
    .end local v2    # "encodedFileName":Ljava/lang/String;
    .restart local v17    # "encodedFileName":Ljava/lang/String;
    :goto_9
    move-object/from16 v2, v17

    .end local v17    # "encodedFileName":Ljava/lang/String;
    .restart local v2    # "encodedFileName":Ljava/lang/String;
    :goto_a
    move-object v4, v2

    goto :goto_c

    .line 390
    .end local v1    # "thumbFileName":Ljava/lang/String;
    .end local v2    # "encodedFileName":Ljava/lang/String;
    .end local v5    # "thumbnailData":[B
    .end local v7    # "thumbnailType":Ljava/lang/String;
    .end local v11    # "file":Ljava/io/File;
    .end local v14    # "contentType":Ljava/lang/String;
    :catch_9
    move-exception v0

    move-object v1, v0

    move/from16 v19, v10

    move/from16 v20, v12

    move/from16 v21, v13

    move/from16 v22, v16

    move/from16 v16, v15

    move/from16 v15, v22

    goto/16 :goto_13

    .line 380
    :catch_a
    move-exception v0

    move-object v1, v0

    move/from16 v19, v10

    move/from16 v20, v12

    move/from16 v21, v13

    move/from16 v22, v16

    move/from16 v16, v15

    move/from16 v15, v22

    goto/16 :goto_16

    .line 295
    .restart local v1    # "thumbFileName":Ljava/lang/String;
    .restart local v2    # "encodedFileName":Ljava/lang/String;
    .restart local v5    # "thumbnailData":[B
    .restart local v7    # "thumbnailType":Ljava/lang/String;
    .restart local v11    # "file":Ljava/io/File;
    .restart local v14    # "contentType":Ljava/lang/String;
    :catch_b
    move-exception v0

    move-object/from16 v17, v2

    move-object v2, v0

    .line 296
    .local v2, "e":Ljava/lang/Exception;
    .restart local v17    # "encodedFileName":Ljava/lang/String;
    :goto_b
    :try_start_1a
    sget-object v3, Lcom/sec/internal/ims/im/UploadFileTask;->LOG_TAG:Ljava/lang/String;

    const-string v4, "UnsupportedEncodingException or IllegalArgumentException"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-object/from16 v4, v17

    .line 299
    .end local v2    # "e":Ljava/lang/Exception;
    .end local v17    # "encodedFileName":Ljava/lang/String;
    .local v4, "encodedFileName":Ljava/lang/String;
    :goto_c
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2
    :try_end_1a
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_1a .. :try_end_1a} :catch_f
    .catch Ljava/lang/IllegalStateException; {:try_start_1a .. :try_end_1a} :catch_e
    .catchall {:try_start_1a .. :try_end_1a} :catchall_1

    if-eqz v2, :cond_1a

    .line 300
    :try_start_1b
    sget-object v2, Lcom/sec/internal/ims/im/UploadFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v17, v1

    .end local v1    # "thumbFileName":Ljava/lang/String;
    .local v17, "thumbFileName":Ljava/lang/String;
    const-string v1, "encodedFileName : "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 301
    const-string v1, "\\."

    invoke-virtual {v4, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 302
    .local v1, "fileName":[Ljava/lang/String;
    array-length v2, v1

    if-lez v2, :cond_17

    .line 303
    const/4 v2, 0x0

    aget-object v3, v1, v2

    move-object v2, v3

    .end local v17    # "thumbFileName":Ljava/lang/String;
    .local v2, "thumbFileName":Ljava/lang/String;
    goto :goto_d

    .line 305
    .end local v2    # "thumbFileName":Ljava/lang/String;
    .restart local v17    # "thumbFileName":Ljava/lang/String;
    :cond_17
    const-string/jumbo v2, "thumb"

    .line 308
    .end local v17    # "thumbFileName":Ljava/lang/String;
    .restart local v2    # "thumbFileName":Ljava/lang/String;
    :goto_d
    const-string v3, "image/jpeg"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_18

    .line 309
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v18, v1

    .end local v1    # "fileName":[Ljava/lang/String;
    .local v18, "fileName":[Ljava/lang/String;
    const-string v1, ".jpg"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v3, v1

    .end local v2    # "thumbFileName":Ljava/lang/String;
    .local v1, "thumbFileName":Ljava/lang/String;
    goto :goto_e

    .line 310
    .end local v18    # "fileName":[Ljava/lang/String;
    .local v1, "fileName":[Ljava/lang/String;
    .restart local v2    # "thumbFileName":Ljava/lang/String;
    :cond_18
    move-object/from16 v18, v1

    .end local v1    # "fileName":[Ljava/lang/String;
    .restart local v18    # "fileName":[Ljava/lang/String;
    const-string v1, "image/bmp"

    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_19

    .line 311
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".bmp"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_1b
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_1b .. :try_end_1b} :catch_a
    .catch Ljava/lang/IllegalStateException; {:try_start_1b .. :try_end_1b} :catch_9
    .catchall {:try_start_1b .. :try_end_1b} :catchall_0

    move-object v3, v1

    .end local v2    # "thumbFileName":Ljava/lang/String;
    .local v1, "thumbFileName":Ljava/lang/String;
    goto :goto_e

    .line 310
    .end local v1    # "thumbFileName":Ljava/lang/String;
    .restart local v2    # "thumbFileName":Ljava/lang/String;
    :cond_19
    move-object v3, v2

    goto :goto_e

    .line 299
    .end local v2    # "thumbFileName":Ljava/lang/String;
    .end local v18    # "fileName":[Ljava/lang/String;
    .restart local v1    # "thumbFileName":Ljava/lang/String;
    :cond_1a
    move-object/from16 v17, v1

    .end local v1    # "thumbFileName":Ljava/lang/String;
    .restart local v17    # "thumbFileName":Ljava/lang/String;
    move-object/from16 v3, v17

    .line 315
    .end local v17    # "thumbFileName":Ljava/lang/String;
    .local v3, "thumbFileName":Ljava/lang/String;
    :goto_e
    :try_start_1c
    iget-object v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mMnoStrategy:Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    if-eqz v1, :cond_1c

    iget-object v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mMnoStrategy:Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    const-string/jumbo v2, "support_fthttp_contentlength"

    .line 316
    invoke-interface {v1, v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 318
    iget-object v2, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;
    :try_end_1c
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_1c .. :try_end_1c} :catch_f
    .catch Ljava/lang/IllegalStateException; {:try_start_1c .. :try_end_1c} :catch_e
    .catchall {:try_start_1c .. :try_end_1c} :catchall_1

    move-object/from16 v1, p0

    move-object/from16 v17, v3

    .end local v3    # "thumbFileName":Ljava/lang/String;
    .restart local v17    # "thumbFileName":Ljava/lang/String;
    move-object v3, v5

    move-object/from16 v18, v4

    .end local v4    # "encodedFileName":Ljava/lang/String;
    .local v18, "encodedFileName":Ljava/lang/String;
    move-object v4, v7

    move/from16 v19, v10

    move-object v10, v5

    .end local v5    # "thumbnailData":[B
    .local v10, "thumbnailData":[B
    .local v19, "bufferSize":I
    move-object/from16 v5, v17

    move/from16 v20, v12

    move-object v12, v6

    .end local v12    # "threadId":I
    .local v20, "threadId":I
    move-object v6, v14

    move/from16 v21, v13

    move-object v13, v7

    move/from16 v22, v16

    move/from16 v16, v15

    move/from16 v15, v22

    .end local v7    # "thumbnailType":Ljava/lang/String;
    .end local v15    # "code":I
    .local v13, "thumbnailType":Ljava/lang/String;
    .local v16, "code":I
    .local v21, "isFTwithGba":Z
    move-object/from16 v7, v18

    :try_start_1d
    invoke-direct/range {v1 .. v7}, Lcom/sec/internal/ims/im/UploadFileTask;->getRequestContentLength(Lcom/sec/internal/ims/util/HttpRequest;[BLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide v1

    .line 320
    .local v1, "contentLength":J
    sget-object v3, Lcom/sec/internal/ims/im/UploadFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Http request length:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 321
    iget-object v3, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-static {v1, v2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/util/HttpRequest;->contentLength(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    .line 322
    nop

    .end local v1    # "contentLength":J
    goto :goto_10

    .line 316
    .end local v16    # "code":I
    .end local v17    # "thumbFileName":Ljava/lang/String;
    .end local v18    # "encodedFileName":Ljava/lang/String;
    .end local v19    # "bufferSize":I
    .end local v20    # "threadId":I
    .end local v21    # "isFTwithGba":Z
    .restart local v3    # "thumbFileName":Ljava/lang/String;
    .restart local v4    # "encodedFileName":Ljava/lang/String;
    .restart local v5    # "thumbnailData":[B
    .restart local v7    # "thumbnailType":Ljava/lang/String;
    .local v10, "bufferSize":I
    .restart local v12    # "threadId":I
    .local v13, "isFTwithGba":Z
    .restart local v15    # "code":I
    :cond_1b
    move-object/from16 v17, v3

    move-object/from16 v18, v4

    move/from16 v19, v10

    move/from16 v20, v12

    move/from16 v21, v13

    move-object v10, v5

    move-object v12, v6

    move-object v13, v7

    move/from16 v22, v16

    move/from16 v16, v15

    move/from16 v15, v22

    .end local v3    # "thumbFileName":Ljava/lang/String;
    .end local v4    # "encodedFileName":Ljava/lang/String;
    .end local v5    # "thumbnailData":[B
    .end local v7    # "thumbnailType":Ljava/lang/String;
    .end local v12    # "threadId":I
    .end local v15    # "code":I
    .local v10, "thumbnailData":[B
    .local v13, "thumbnailType":Ljava/lang/String;
    .restart local v16    # "code":I
    .restart local v17    # "thumbFileName":Ljava/lang/String;
    .restart local v18    # "encodedFileName":Ljava/lang/String;
    .restart local v19    # "bufferSize":I
    .restart local v20    # "threadId":I
    .restart local v21    # "isFTwithGba":Z
    goto :goto_f

    .line 315
    .end local v16    # "code":I
    .end local v17    # "thumbFileName":Ljava/lang/String;
    .end local v18    # "encodedFileName":Ljava/lang/String;
    .end local v19    # "bufferSize":I
    .end local v20    # "threadId":I
    .end local v21    # "isFTwithGba":Z
    .restart local v3    # "thumbFileName":Ljava/lang/String;
    .restart local v4    # "encodedFileName":Ljava/lang/String;
    .restart local v5    # "thumbnailData":[B
    .restart local v7    # "thumbnailType":Ljava/lang/String;
    .local v10, "bufferSize":I
    .restart local v12    # "threadId":I
    .local v13, "isFTwithGba":Z
    .restart local v15    # "code":I
    :cond_1c
    move-object/from16 v17, v3

    move-object/from16 v18, v4

    move/from16 v19, v10

    move/from16 v20, v12

    move/from16 v21, v13

    move-object v10, v5

    move-object v12, v6

    move-object v13, v7

    move/from16 v22, v16

    move/from16 v16, v15

    move/from16 v15, v22

    .line 323
    .end local v3    # "thumbFileName":Ljava/lang/String;
    .end local v4    # "encodedFileName":Ljava/lang/String;
    .end local v5    # "thumbnailData":[B
    .end local v7    # "thumbnailType":Ljava/lang/String;
    .end local v12    # "threadId":I
    .end local v15    # "code":I
    .local v10, "thumbnailData":[B
    .local v13, "thumbnailType":Ljava/lang/String;
    .restart local v16    # "code":I
    .restart local v17    # "thumbFileName":Ljava/lang/String;
    .restart local v18    # "encodedFileName":Ljava/lang/String;
    .restart local v19    # "bufferSize":I
    .restart local v20    # "threadId":I
    .restart local v21    # "isFTwithGba":Z
    :goto_f
    iget-object v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/HttpRequest;->chunk(I)Lcom/sec/internal/ims/util/HttpRequest;

    .line 326
    :goto_10
    iget-object v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    const-string/jumbo v2, "tid"

    const-string/jumbo v3, "text/plain"

    iget-object v4, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v4, v4, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mTid:Ljava/lang/String;

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v5, v3, v4}, Lcom/sec/internal/ims/util/HttpRequest;->part(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    .line 327
    if-eqz v10, :cond_1d

    .line 328
    iget-object v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    const-string v2, "Thumbnail"

    new-instance v3, Ljava/io/ByteArrayInputStream;

    invoke-direct {v3, v10}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    move-object/from16 v4, v17

    .end local v17    # "thumbFileName":Ljava/lang/String;
    .local v4, "thumbFileName":Ljava/lang/String;
    invoke-virtual {v1, v2, v4, v13, v3}, Lcom/sec/internal/ims/util/HttpRequest;->part(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)Lcom/sec/internal/ims/util/HttpRequest;

    goto :goto_11

    .line 327
    .end local v4    # "thumbFileName":Ljava/lang/String;
    .restart local v17    # "thumbFileName":Ljava/lang/String;
    :cond_1d
    move-object/from16 v4, v17

    .line 331
    .end local v17    # "thumbFileName":Ljava/lang/String;
    .restart local v4    # "thumbFileName":Ljava/lang/String;
    :goto_11
    iget-object v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v1, v1, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mCallback:Lcom/sec/internal/ims/im/UploadFileTask$UploadTaskCallback;

    invoke-interface {v1}, Lcom/sec/internal/ims/im/UploadFileTask$UploadTaskCallback;->onStarted()V

    .line 333
    iget-object v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    new-instance v2, Lcom/sec/internal/ims/im/UploadFileTask$1;

    invoke-direct {v2, v8}, Lcom/sec/internal/ims/im/UploadFileTask$1;-><init>(Lcom/sec/internal/ims/im/UploadFileTask;)V

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/HttpRequest;->progress(Lcom/sec/internal/ims/util/HttpRequest$UploadProgress;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v1

    const-string v2, "File"

    .line 358
    move-object/from16 v3, v18

    .end local v18    # "encodedFileName":Ljava/lang/String;
    .local v3, "encodedFileName":Ljava/lang/String;
    invoke-virtual {v1, v2, v3, v14, v11}, Lcom/sec/internal/ims/util/HttpRequest;->part(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/HttpRequest;->progress(Lcom/sec/internal/ims/util/HttpRequest$UploadProgress;)Lcom/sec/internal/ims/util/HttpRequest;

    .line 360
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/UploadFileTask;->isCancelled()Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 361
    iget-wide v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mTransferred:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1
    :try_end_1d
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_1d .. :try_end_1d} :catch_d
    .catch Ljava/lang/IllegalStateException; {:try_start_1d .. :try_end_1d} :catch_c
    .catchall {:try_start_1d .. :try_end_1d} :catchall_2

    .line 396
    iget-object v2, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;

    .line 361
    return-object v1

    .line 364
    :cond_1e
    :try_start_1e
    sget-object v1, Lcom/sec/internal/ims/im/UploadFileTask;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Upload file done. Read http response."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 366
    iget-object v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/HttpRequest;->ok()Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 367
    sget-object v1, Lcom/sec/internal/ims/im/UploadFileTask;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Upload success, handle response message."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 368
    iget-object v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v1, v1, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mCallback:Lcom/sec/internal/ims/im/UploadFileTask$UploadTaskCallback;

    iget-object v2, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/HttpRequest;->body()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/im/UploadFileTask$UploadTaskCallback;->onCompleted(Ljava/lang/String;)V

    goto/16 :goto_14

    .line 370
    :cond_1f
    sget-object v1, Lcom/sec/internal/ims/im/UploadFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Upload failed, "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v5}, Lcom/sec/internal/ims/util/HttpRequest;->code()I

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v5}, Lcom/sec/internal/ims/util/HttpRequest;->message()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 372
    iget-object v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/HttpRequest;->code()I

    move-result v1

    const/16 v2, 0x1f4

    if-ne v1, v2, :cond_20

    .line 373
    sget-object v1, Lcom/sec/internal/ims/im/UploadFileTask;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Retry uploading with deaccented file name."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 374
    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    const/16 v2, 0x1f4

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-virtual {v8, v1, v5, v2, v6}, Lcom/sec/internal/ims/im/UploadFileTask;->cancelRequest(Lcom/sec/internal/ims/im/CancelReason;IIZ)V

    goto :goto_14

    .line 377
    :cond_20
    iget-object v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    const/4 v2, 0x0

    invoke-virtual {v8, v1, v2}, Lcom/sec/internal/ims/im/UploadFileTask;->cancelRequest(Lcom/sec/internal/ims/util/HttpRequest;Z)V
    :try_end_1e
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_1e .. :try_end_1e} :catch_d
    .catch Ljava/lang/IllegalStateException; {:try_start_1e .. :try_end_1e} :catch_c
    .catchall {:try_start_1e .. :try_end_1e} :catchall_2

    goto :goto_14

    .line 390
    .end local v3    # "encodedFileName":Ljava/lang/String;
    .end local v4    # "thumbFileName":Ljava/lang/String;
    .end local v10    # "thumbnailData":[B
    .end local v11    # "file":Ljava/io/File;
    .end local v13    # "thumbnailType":Ljava/lang/String;
    .end local v14    # "contentType":Ljava/lang/String;
    :catch_c
    move-exception v0

    move-object v1, v0

    goto :goto_13

    .line 380
    :catch_d
    move-exception v0

    move-object v1, v0

    goto/16 :goto_16

    .line 390
    .end local v16    # "code":I
    .end local v19    # "bufferSize":I
    .end local v20    # "threadId":I
    .end local v21    # "isFTwithGba":Z
    .local v10, "bufferSize":I
    .restart local v12    # "threadId":I
    .local v13, "isFTwithGba":Z
    .restart local v15    # "code":I
    :catch_e
    move-exception v0

    move/from16 v19, v10

    move/from16 v20, v12

    move/from16 v21, v13

    move/from16 v22, v16

    move/from16 v16, v15

    move/from16 v15, v22

    goto :goto_12

    .line 380
    :catch_f
    move-exception v0

    move/from16 v19, v10

    move/from16 v20, v12

    move/from16 v21, v13

    move/from16 v22, v16

    move/from16 v16, v15

    move/from16 v15, v22

    goto :goto_15

    .line 396
    :catchall_1
    move-exception v0

    move/from16 v19, v10

    move/from16 v20, v12

    move/from16 v21, v13

    move/from16 v16, v15

    move-object v1, v0

    .end local v10    # "bufferSize":I
    .end local v12    # "threadId":I
    .end local v13    # "isFTwithGba":Z
    .end local v15    # "code":I
    .restart local v16    # "code":I
    .restart local v19    # "bufferSize":I
    .restart local v20    # "threadId":I
    .restart local v21    # "isFTwithGba":Z
    goto/16 :goto_18

    .line 390
    .end local v16    # "code":I
    .end local v19    # "bufferSize":I
    .end local v20    # "threadId":I
    .end local v21    # "isFTwithGba":Z
    .restart local v10    # "bufferSize":I
    .restart local v12    # "threadId":I
    .restart local v13    # "isFTwithGba":Z
    .restart local v15    # "code":I
    :catch_10
    move-exception v0

    move/from16 v19, v10

    move/from16 v20, v12

    move/from16 v21, v13

    move/from16 v16, v15

    const/4 v15, -0x1

    :goto_12
    move-object v1, v0

    .line 391
    .end local v10    # "bufferSize":I
    .end local v12    # "threadId":I
    .end local v13    # "isFTwithGba":Z
    .end local v15    # "code":I
    .local v1, "e":Ljava/lang/IllegalStateException;
    .restart local v16    # "code":I
    .restart local v19    # "bufferSize":I
    .restart local v20    # "threadId":I
    .restart local v21    # "isFTwithGba":Z
    :goto_13
    :try_start_1f
    invoke-virtual {v1}, Ljava/lang/IllegalStateException;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    if-eqz v2, :cond_21

    .line 392
    invoke-virtual {v1}, Ljava/lang/IllegalStateException;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Throwable;->printStackTrace()V

    .line 394
    :cond_21
    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    const/4 v3, 0x3

    const/4 v4, 0x0

    invoke-virtual {v8, v2, v3, v15, v4}, Lcom/sec/internal/ims/im/UploadFileTask;->cancelRequest(Lcom/sec/internal/ims/im/CancelReason;IIZ)V
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_2

    .line 396
    .end local v1    # "e":Ljava/lang/IllegalStateException;
    :goto_14
    iget-object v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;

    .line 397
    goto :goto_17

    .line 380
    .end local v16    # "code":I
    .end local v19    # "bufferSize":I
    .end local v20    # "threadId":I
    .end local v21    # "isFTwithGba":Z
    .restart local v10    # "bufferSize":I
    .restart local v12    # "threadId":I
    .restart local v13    # "isFTwithGba":Z
    .restart local v15    # "code":I
    :catch_11
    move-exception v0

    move/from16 v19, v10

    move/from16 v20, v12

    move/from16 v21, v13

    move/from16 v16, v15

    const/4 v15, -0x1

    :goto_15
    move-object v1, v0

    .line 381
    .end local v10    # "bufferSize":I
    .end local v12    # "threadId":I
    .end local v13    # "isFTwithGba":Z
    .end local v15    # "code":I
    .local v1, "e":Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
    .restart local v16    # "code":I
    .restart local v19    # "bufferSize":I
    .restart local v20    # "threadId":I
    .restart local v21    # "isFTwithGba":Z
    :goto_16
    :try_start_20
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;->getCause()Ljava/io/IOException;

    move-result-object v2

    if-eqz v2, :cond_22

    .line 382
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;->getCause()Ljava/io/IOException;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 384
    :cond_22
    invoke-virtual {v8, v1}, Lcom/sec/internal/ims/im/UploadFileTask;->isPermanentFailCause(Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;)Z

    move-result v2

    if-eqz v2, :cond_23

    .line 385
    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    const/16 v3, 0x1e

    const/4 v4, 0x0

    invoke-virtual {v8, v2, v3, v15, v4}, Lcom/sec/internal/ims/im/UploadFileTask;->cancelRequest(Lcom/sec/internal/ims/im/CancelReason;IIZ)V

    goto :goto_14

    .line 387
    :cond_23
    sget-object v2, Lcom/sec/internal/ims/im/UploadFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;->getCause()Ljava/io/IOException;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 388
    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    const/4 v3, 0x3

    const/4 v4, 0x0

    invoke-virtual {v8, v2, v3, v15, v4}, Lcom/sec/internal/ims/im/UploadFileTask;->cancelRequest(Lcom/sec/internal/ims/im/CancelReason;IIZ)V
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_2

    goto :goto_14

    .line 399
    .end local v1    # "e":Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
    :goto_17
    iget-wide v1, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mTransferred:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    return-object v1

    .line 396
    :catchall_2
    move-exception v0

    move-object v1, v0

    :goto_18
    iget-object v2, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;

    throw v1

    .line 198
    .end local v16    # "code":I
    .end local v19    # "bufferSize":I
    .end local v20    # "threadId":I
    .end local v21    # "isFTwithGba":Z
    .local v11, "threadId":I
    .restart local v13    # "isFTwithGba":Z
    :catch_12
    move-exception v0

    move/from16 v20, v11

    move/from16 v21, v13

    const/4 v15, -0x1

    goto :goto_19

    .line 194
    :catch_13
    move-exception v0

    move/from16 v20, v11

    move/from16 v21, v13

    const/4 v15, -0x1

    goto :goto_1b

    .line 183
    :catch_14
    move-exception v0

    move/from16 v20, v11

    move/from16 v21, v13

    const/4 v15, -0x1

    goto :goto_1d

    .line 198
    :catch_15
    move-exception v0

    move v15, v7

    move/from16 v20, v11

    move/from16 v21, v13

    :goto_19
    move-object v1, v0

    .line 199
    .end local v11    # "threadId":I
    .end local v13    # "isFTwithGba":Z
    .local v1, "e":Ljava/lang/NullPointerException;
    .restart local v20    # "threadId":I
    .restart local v21    # "isFTwithGba":Z
    :goto_1a
    invoke-virtual {v1}, Ljava/lang/NullPointerException;->printStackTrace()V

    .line 200
    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    const/4 v3, 0x0

    invoke-virtual {v8, v2, v15, v15, v3}, Lcom/sec/internal/ims/im/UploadFileTask;->cancelRequest(Lcom/sec/internal/ims/im/CancelReason;IIZ)V

    .line 201
    iget-wide v2, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mTransferred:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    return-object v2

    .line 194
    .end local v1    # "e":Ljava/lang/NullPointerException;
    .end local v20    # "threadId":I
    .end local v21    # "isFTwithGba":Z
    .restart local v11    # "threadId":I
    .restart local v13    # "isFTwithGba":Z
    :catch_16
    move-exception v0

    move v15, v7

    move/from16 v20, v11

    move/from16 v21, v13

    :goto_1b
    move-object v1, v0

    .line 195
    .end local v11    # "threadId":I
    .end local v13    # "isFTwithGba":Z
    .local v1, "e":Ljava/lang/OutOfMemoryError;
    .restart local v20    # "threadId":I
    .restart local v21    # "isFTwithGba":Z
    :goto_1c
    invoke-virtual {v1}, Ljava/lang/OutOfMemoryError;->printStackTrace()V

    .line 196
    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    const/4 v3, 0x0

    invoke-virtual {v8, v2, v15, v15, v3}, Lcom/sec/internal/ims/im/UploadFileTask;->cancelRequest(Lcom/sec/internal/ims/im/CancelReason;IIZ)V

    .line 197
    iget-wide v2, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mTransferred:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    return-object v2

    .line 183
    .end local v1    # "e":Ljava/lang/OutOfMemoryError;
    .end local v20    # "threadId":I
    .end local v21    # "isFTwithGba":Z
    .restart local v11    # "threadId":I
    .restart local v13    # "isFTwithGba":Z
    :catch_17
    move-exception v0

    move v15, v7

    move/from16 v20, v11

    move/from16 v21, v13

    :goto_1d
    move-object v1, v0

    .line 184
    .end local v11    # "threadId":I
    .end local v13    # "isFTwithGba":Z
    .local v1, "e":Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
    .restart local v20    # "threadId":I
    .restart local v21    # "isFTwithGba":Z
    :goto_1e
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;->getCause()Ljava/io/IOException;

    move-result-object v2

    if-eqz v2, :cond_24

    .line 185
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;->getCause()Ljava/io/IOException;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 187
    :cond_24
    invoke-virtual {v8, v1}, Lcom/sec/internal/ims/im/UploadFileTask;->isPermanentFailCause(Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;)Z

    move-result v2

    if-eqz v2, :cond_25

    .line 188
    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    const/16 v3, 0x1e

    const/4 v4, 0x0

    invoke-virtual {v8, v2, v3, v15, v4}, Lcom/sec/internal/ims/im/UploadFileTask;->cancelRequest(Lcom/sec/internal/ims/im/CancelReason;IIZ)V

    goto :goto_1f

    .line 190
    :cond_25
    sget-object v2, Lcom/sec/internal/ims/im/UploadFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;->getCause()Ljava/io/IOException;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    const/4 v3, 0x3

    const/4 v4, 0x0

    invoke-virtual {v8, v2, v3, v15, v4}, Lcom/sec/internal/ims/im/UploadFileTask;->cancelRequest(Lcom/sec/internal/ims/im/CancelReason;IIZ)V

    .line 193
    :goto_1f
    iget-wide v2, v8, Lcom/sec/internal/ims/im/UploadFileTask;->mTransferred:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    return-object v2
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 56
    check-cast p1, [Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/UploadFileTask;->doInBackground([Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method protected isPermanentFailCause(Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;)Z
    .locals 1
    .param p1, "e"    # Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;

    .line 403
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;->getCause()Ljava/io/IOException;

    move-result-object v0

    instance-of v0, v0, Ljava/net/UnknownHostException;

    return v0
.end method

.method protected onCancelled(Ljava/lang/Long;)V
    .locals 3
    .param p1, "result"    # Ljava/lang/Long;

    .line 87
    iget-object v0, p0, Lcom/sec/internal/ims/im/UploadFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mCallback:Lcom/sec/internal/ims/im/UploadFileTask$UploadTaskCallback;

    if-eqz v0, :cond_0

    .line 88
    iget-object v0, p0, Lcom/sec/internal/ims/im/UploadFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v0, v0, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mCallback:Lcom/sec/internal/ims/im/UploadFileTask$UploadTaskCallback;

    invoke-interface {v0}, Lcom/sec/internal/ims/im/UploadFileTask$UploadTaskCallback;->onFinished()V

    .line 90
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/UploadFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Task cancelled. "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    return-void
.end method

.method protected bridge synthetic onCancelled(Ljava/lang/Object;)V
    .locals 0

    .line 56
    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/UploadFileTask;->onCancelled(Ljava/lang/Long;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Long;)V
    .locals 3
    .param p1, "result"    # Ljava/lang/Long;

    .line 95
    iget-object v0, p0, Lcom/sec/internal/ims/im/UploadFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mCallback:Lcom/sec/internal/ims/im/UploadFileTask$UploadTaskCallback;

    if-eqz v0, :cond_0

    .line 96
    iget-object v0, p0, Lcom/sec/internal/ims/im/UploadFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v0, v0, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mCallback:Lcom/sec/internal/ims/im/UploadFileTask$UploadTaskCallback;

    invoke-interface {v0}, Lcom/sec/internal/ims/im/UploadFileTask$UploadTaskCallback;->onFinished()V

    .line 98
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/UploadFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Task finished. "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 56
    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/UploadFileTask;->onPostExecute(Ljava/lang/Long;)V

    return-void
.end method
