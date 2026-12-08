.class public Lcom/sec/internal/ims/im/UploadResumeFileTask;
.super Lcom/sec/internal/ims/im/UploadFileTask;
.source "UploadResumeFileTask.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 48
    const-class v0, Lcom/sec/internal/ims/im/UploadResumeFileTask;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 51
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/UploadFileTask;-><init>(I)V

    .line 52
    sget-object v0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "phoneId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 53
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 47
    sget-object v0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method private doResumeFile(Ljava/net/URL;Landroid/net/Network;JJJ)Z
    .locals 24
    .param p1, "url"    # Ljava/net/URL;
    .param p2, "network"    # Landroid/net/Network;
    .param p3, "first"    # J
    .param p5, "last"    # J
    .param p7, "total"    # J

    .line 203
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-wide/from16 v10, p3

    move-wide/from16 v12, p5

    sget-object v0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "doResumeFile: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " / "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-wide/from16 v14, p7

    invoke-virtual {v3, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    const/4 v0, 0x0

    iput-object v0, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    .line 206
    iget-object v0, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mMnoStrategy:Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-eqz v0, :cond_0

    iget-object v0, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mMnoStrategy:Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    const-string v3, "ft_with_gba"

    invoke-interface {v0, v3}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v8

    goto :goto_0

    :cond_0
    move v0, v9

    :goto_0
    move/from16 v16, v0

    .line 208
    .local v16, "isFTwithGba":Z
    const/16 v17, -0x1

    .line 210
    .local v17, "code":I
    iget-object v0, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v0, v0, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mServiceInstanceToken:Ljava/lang/String;

    const v6, 0x1d4c0

    const/16 v7, 0x2710

    const/4 v4, -0x1

    if-eqz v0, :cond_1

    .line 212
    const/16 v0, 0xc8

    .line 213
    .end local v17    # "code":I
    .local v0, "code":I
    sget-object v3, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    const-string v5, "doResumeFile: Skip GBA since SIT is used"

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move v15, v8

    move v14, v9

    move v8, v0

    move v0, v6

    goto :goto_1

    .line 216
    .end local v0    # "code":I
    .restart local v17    # "code":I
    :cond_1
    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/util/HttpRequest;->put(Ljava/net/URL;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v0

    .line 217
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/util/HttpRequest;->useNetwork(Landroid/net/Network;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v0

    .line 218
    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/util/HttpRequest;->useCaches(Z)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v0

    .line 219
    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/util/HttpRequest;->connectTimeout(I)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v0

    .line 220
    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/util/HttpRequest;->readTimeout(I)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v0

    iget-object v3, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v3, v3, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mUserAgent:Ljava/lang/String;

    .line 221
    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/util/HttpRequest;->userAgent(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v3

    .line 222
    move v14, v4

    move-wide/from16 v4, p3

    move v0, v6

    move v15, v7

    move-wide/from16 v6, p5

    move v15, v8

    move v14, v9

    move-wide/from16 v8, p7

    invoke-virtual/range {v3 .. v9}, Lcom/sec/internal/ims/util/HttpRequest;->contentRange(JJJ)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v3

    iput-object v3, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    .line 224
    iget-object v3, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-boolean v3, v3, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mTrustAllCerts:Z

    if-eqz v3, :cond_2

    .line 225
    iget-object v3, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/HttpRequest;->trustAllCerts()Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/HttpRequest;->trustAllHosts()Lcom/sec/internal/ims/util/HttpRequest;

    .line 228
    :cond_2
    :try_start_0
    iget-object v3, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/HttpRequest;->code()I

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_18

    .line 235
    .end local v17    # "code":I
    .local v3, "code":I
    move v8, v3

    .line 237
    .end local v3    # "code":I
    .local v8, "code":I
    :goto_1
    sget-object v3, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Receive "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v5}, Lcom/sec/internal/ims/util/HttpRequest;->code()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " "

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v5}, Lcom/sec/internal/ims/util/HttpRequest;->message()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 241
    const/16 v3, 0xc8

    const-string v7, " happened. Retry Upload Task."

    if-eq v8, v3, :cond_5

    const/16 v3, 0x191

    if-eq v8, v3, :cond_4

    const/16 v0, 0x194

    if-eq v8, v0, :cond_3

    const/16 v0, 0x19a

    if-eq v8, v0, :cond_3

    .line 276
    :try_start_1
    iget-object v0, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;

    .line 277
    iget-object v0, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v1, v0, v14}, Lcom/sec/internal/ims/im/UploadResumeFileTask;->cancelRequest(Lcom/sec/internal/ims/util/HttpRequest;Z)V

    .line 278
    return v14

    .line 280
    :catch_0
    move-exception v0

    move-object v5, v7

    move/from16 v18, v8

    const/4 v2, 0x3

    const/16 v3, 0x1e

    goto/16 :goto_14

    .line 271
    :cond_3
    iget-object v0, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;

    .line 272
    iget-object v0, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v1, v0, v15}, Lcom/sec/internal/ims/im/UploadResumeFileTask;->cancelRequest(Lcom/sec/internal/ims/util/HttpRequest;Z)V

    .line 273
    return v14

    .line 252
    :cond_4
    sget-object v3, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    const-string v5, "Receive 401 Unauthorized, attempt to generate response"

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 254
    iget-object v3, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/HttpRequest;->wwwAuthenticate()Ljava/lang/String;

    move-result-object v3

    .line 255
    .local v3, "challenge":Ljava/lang/String;
    sget-object v5, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "challenge: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 257
    iget v4, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mPhoneId:I

    .line 258
    invoke-virtual/range {p1 .. p1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "PUT"

    .line 257
    invoke-static {v4, v5, v3, v6}, Lcom/sec/internal/ims/util/HttpAuthGenerator;->getAuthorizationHeader(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 260
    .local v4, "response":Ljava/lang/String;
    sget-object v5, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v15, "response: "

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 262
    iget-object v5, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v5}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;

    .line 264
    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/util/HttpRequest;->put(Ljava/net/URL;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v5

    iget-object v6, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v6, v6, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mNetwork:Landroid/net/Network;

    .line 265
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/util/HttpRequest;->useNetwork(Landroid/net/Network;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v5

    .line 266
    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/util/HttpRequest;->authorization(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v5

    iput-object v5, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;
    :try_end_1
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_1 .. :try_end_1} :catch_0

    .line 267
    goto :goto_2

    .line 243
    .end local v3    # "challenge":Ljava/lang/String;
    .end local v4    # "response":Ljava/lang/String;
    :cond_5
    :try_start_2
    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/util/HttpRequest;->put(Ljava/net/URL;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v3

    iget-object v4, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v4, v4, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mNetwork:Landroid/net/Network;

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/util/HttpRequest;->useNetwork(Landroid/net/Network;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v3

    iput-object v3, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    .line 245
    iget-object v3, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v3, v3, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mServiceInstanceToken:Ljava/lang/String;
    :try_end_2
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_2 .. :try_end_2} :catch_17

    if-eqz v3, :cond_6

    .line 246
    :try_start_3
    sget-object v3, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    const-string v4, "doResumeFile: For TMOUS, use SIT"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 247
    iget-object v3, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SIT "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v5, v5, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mServiceInstanceToken:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/util/HttpRequest;->authorization(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;
    :try_end_3
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_3 .. :try_end_3} :catch_0

    .line 289
    :cond_6
    :goto_2
    nop

    .line 291
    const-wide/32 v3, 0x7d000

    iget-object v5, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-wide v5, v5, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mTotalBytes:J

    const-wide/16 v19, 0x14

    div-long v5, v5, v19

    const-wide/32 v14, 0xf000

    .line 292
    invoke-static {v5, v6, v14, v15}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    .line 291
    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    long-to-int v14, v3

    .line 294
    .local v14, "bufferSize":I
    const/4 v3, 0x0

    .line 297
    .local v3, "input":Ljava/io/BufferedInputStream;
    :try_start_4
    new-instance v4, Ljava/io/BufferedInputStream;
    :try_end_4
    .catch Ljava/io/FileNotFoundException; {:try_start_4 .. :try_end_4} :catch_16
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_14

    :try_start_5
    new-instance v5, Ljava/io/FileInputStream;

    iget-object v6, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v6, v6, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mFilePath:Ljava/lang/String;

    invoke-direct {v5, v6}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    invoke-direct {v4, v5, v14}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_5
    .catch Ljava/io/FileNotFoundException; {:try_start_5 .. :try_end_5} :catch_13
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_14

    move-object v15, v4

    .line 300
    .end local v3    # "input":Ljava/io/BufferedInputStream;
    .local v15, "input":Ljava/io/BufferedInputStream;
    :try_start_6
    invoke-virtual {v15, v10, v11}, Ljava/io/BufferedInputStream;->skip(J)J

    move-result-wide v3
    :try_end_6
    .catch Ljava/io/FileNotFoundException; {:try_start_6 .. :try_end_6} :catch_12
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_11

    .line 302
    .local v3, "skipLength":J
    cmp-long v5, v3, v10

    if-gez v5, :cond_7

    .line 304
    :try_start_7
    invoke-virtual {v15}, Ljava/io/BufferedInputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_2
    .catch Ljava/io/FileNotFoundException; {:try_start_7 .. :try_end_7} :catch_1

    .line 308
    goto :goto_3

    .line 314
    .end local v3    # "skipLength":J
    :catch_1
    move-exception v0

    move/from16 v18, v8

    const/4 v4, -0x1

    const/4 v5, 0x0

    goto/16 :goto_13

    .line 305
    .restart local v3    # "skipLength":J
    :catch_2
    move-exception v0

    move-object v5, v0

    move-object v0, v5

    .line 307
    .local v0, "e":Ljava/io/IOException;
    :try_start_8
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 309
    .end local v0    # "e":Ljava/io/IOException;
    :goto_3
    sget-object v0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Try to skip "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, " bytes. "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, " bytes actually skipped"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 311
    sget-object v0, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;
    :try_end_8
    .catch Ljava/io/FileNotFoundException; {:try_start_8 .. :try_end_8} :catch_1
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_4

    const/4 v5, -0x1

    const/4 v6, 0x0

    :try_start_9
    invoke-virtual {v1, v0, v5, v5, v6}, Lcom/sec/internal/ims/im/UploadResumeFileTask;->cancelRequest(Lcom/sec/internal/ims/im/CancelReason;IIZ)V
    :try_end_9
    .catch Ljava/io/FileNotFoundException; {:try_start_9 .. :try_end_9} :catch_3
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_4

    .line 312
    return v6

    .line 314
    .end local v3    # "skipLength":J
    :catch_3
    move-exception v0

    move v4, v5

    move v5, v6

    move/from16 v18, v8

    goto/16 :goto_13

    .line 318
    :catch_4
    move-exception v0

    move/from16 v18, v8

    goto/16 :goto_11

    .line 330
    :cond_7
    nop

    .line 333
    :try_start_a
    new-instance v3, Ljava/io/File;

    iget-object v4, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v4, v4, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mFilePath:Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object/from16 v20, v3

    .line 335
    .local v20, "file":Ljava/io/File;
    iget-object v3, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v3, v3, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mContentType:Ljava/lang/String;
    :try_end_a
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_a .. :try_end_a} :catch_e
    .catch Ljava/lang/IllegalStateException; {:try_start_a .. :try_end_a} :catch_c
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    if-eqz v3, :cond_8

    .line 336
    :try_start_b
    iget-object v3, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v3, v3, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mContentType:Ljava/lang/String;
    :try_end_b
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_b .. :try_end_b} :catch_6
    .catch Ljava/lang/IllegalStateException; {:try_start_b .. :try_end_b} :catch_5
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    move-object v6, v3

    .local v3, "contentType":Ljava/lang/String;
    goto :goto_4

    .line 412
    .end local v3    # "contentType":Ljava/lang/String;
    .end local v20    # "file":Ljava/io/File;
    :catchall_0
    move-exception v0

    move-object v2, v0

    move/from16 v18, v8

    goto/16 :goto_f

    .line 408
    :catch_5
    move-exception v0

    move/from16 v18, v8

    const/4 v2, 0x3

    goto/16 :goto_8

    .line 400
    :catch_6
    move-exception v0

    move-object/from16 v23, v7

    move/from16 v18, v8

    const/4 v2, 0x3

    goto/16 :goto_b

    .line 338
    .restart local v20    # "file":Ljava/io/File;
    :cond_8
    :try_start_c
    invoke-static/range {v20 .. v20}, Lcom/sec/internal/ims/im/ImCache;->getContentType(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    move-object v6, v3

    .line 341
    .local v6, "contentType":Ljava/lang/String;
    :goto_4
    iget-object v3, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/util/HttpRequest;->useNetwork(Landroid/net/Network;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v3

    .line 342
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/util/HttpRequest;->useCaches(Z)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v3

    .line 343
    invoke-virtual {v3, v14}, Lcom/sec/internal/ims/util/HttpRequest;->bufferSize(I)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v3

    .line 344
    const/16 v4, 0x2710

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/util/HttpRequest;->connectTimeout(I)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v3

    .line 345
    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/util/HttpRequest;->readTimeout(I)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v0

    iget-object v3, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v3, v3, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mUserAgent:Ljava/lang/String;

    .line 346
    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/util/HttpRequest;->userAgent(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v0

    .line 347
    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/util/HttpRequest;->contentType(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v0

    sub-long v3, v12, v10

    const-wide/16 v21, 0x1

    add-long v3, v3, v21

    .line 348
    invoke-static {v3, v4}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/util/HttpRequest;->contentLength(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v3
    :try_end_c
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_c .. :try_end_c} :catch_e
    .catch Ljava/lang/IllegalStateException; {:try_start_c .. :try_end_c} :catch_c
    .catchall {:try_start_c .. :try_end_c} :catchall_1

    .line 349
    const/4 v2, 0x3

    move-wide/from16 v4, p3

    move-object/from16 v17, v6

    move-object/from16 v23, v7

    .end local v6    # "contentType":Ljava/lang/String;
    .local v17, "contentType":Ljava/lang/String;
    move-wide/from16 v6, p5

    move/from16 v18, v8

    move-object v0, v9

    .end local v8    # "code":I
    .local v18, "code":I
    move-wide/from16 v8, p7

    :try_start_d
    invoke-virtual/range {v3 .. v9}, Lcom/sec/internal/ims/util/HttpRequest;->contentRange(JJJ)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v3

    new-instance v4, Lcom/sec/internal/ims/im/UploadResumeFileTask$1;

    invoke-direct {v4, v1, v10, v11}, Lcom/sec/internal/ims/im/UploadResumeFileTask$1;-><init>(Lcom/sec/internal/ims/im/UploadResumeFileTask;J)V

    .line 350
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/util/HttpRequest;->progress(Lcom/sec/internal/ims/util/HttpRequest$UploadProgress;)Lcom/sec/internal/ims/util/HttpRequest;

    .line 380
    iget-object v3, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-boolean v3, v3, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mTrustAllCerts:Z

    if-eqz v3, :cond_9

    .line 381
    iget-object v3, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/HttpRequest;->trustAllCerts()Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/HttpRequest;->trustAllHosts()Lcom/sec/internal/ims/util/HttpRequest;

    .line 384
    :cond_9
    iget-object v3, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v3, v15}, Lcom/sec/internal/ims/util/HttpRequest;->send(Ljava/io/InputStream;)Lcom/sec/internal/ims/util/HttpRequest;

    .line 386
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/UploadResumeFileTask;->isCancelled()Z

    move-result v3
    :try_end_d
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_d .. :try_end_d} :catch_b
    .catch Ljava/lang/IllegalStateException; {:try_start_d .. :try_end_d} :catch_a
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    if-eqz v3, :cond_b

    .line 387
    nop

    .line 413
    :try_start_e
    invoke-virtual {v15}, Ljava/io/BufferedInputStream;->close()V
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_7

    .line 416
    goto :goto_5

    .line 414
    :catch_7
    move-exception v0

    .line 417
    :goto_5
    iget-object v0, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    if-eqz v0, :cond_a

    .line 418
    iget-object v0, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;

    .line 387
    :cond_a
    const/4 v2, 0x0

    return v2

    .line 390
    :cond_b
    :try_start_f
    sget-object v3, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    const-string v4, "Upload file done. Read http response."

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 392
    iget-object v3, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/HttpRequest;->ok()Z

    move-result v3

    if-nez v3, :cond_d

    .line 393
    sget-object v3, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "doResumeFile: Failed, "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v5}, Lcom/sec/internal/ims/util/HttpRequest;->code()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/HttpRequest;->message()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 394
    iget-object v0, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v3}, Lcom/sec/internal/ims/im/UploadResumeFileTask;->cancelRequest(Lcom/sec/internal/ims/util/HttpRequest;Z)V
    :try_end_f
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_f .. :try_end_f} :catch_b
    .catch Ljava/lang/IllegalStateException; {:try_start_f .. :try_end_f} :catch_a
    .catchall {:try_start_f .. :try_end_f} :catchall_2

    .line 395
    nop

    .line 413
    :try_start_10
    invoke-virtual {v15}, Ljava/io/BufferedInputStream;->close()V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_10} :catch_8

    .line 416
    goto :goto_6

    .line 414
    :catch_8
    move-exception v0

    .line 417
    :goto_6
    iget-object v0, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    if-eqz v0, :cond_c

    .line 418
    iget-object v0, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;

    .line 395
    :cond_c
    const/4 v2, 0x0

    return v2

    .line 397
    :cond_d
    :try_start_11
    sget-object v0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    const-string v3, "doResumeFile: Success"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_11
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_11 .. :try_end_11} :catch_b
    .catch Ljava/lang/IllegalStateException; {:try_start_11 .. :try_end_11} :catch_a
    .catchall {:try_start_11 .. :try_end_11} :catchall_2

    .line 399
    nop

    .line 413
    :try_start_12
    invoke-virtual {v15}, Ljava/io/BufferedInputStream;->close()V
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_12} :catch_9

    .line 416
    goto :goto_7

    .line 414
    :catch_9
    move-exception v0

    .line 417
    :goto_7
    iget-object v0, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    if-eqz v0, :cond_e

    .line 418
    iget-object v0, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;

    .line 399
    :cond_e
    const/4 v2, 0x1

    return v2

    .line 408
    .end local v17    # "contentType":Ljava/lang/String;
    .end local v20    # "file":Ljava/io/File;
    :catch_a
    move-exception v0

    goto :goto_8

    .line 400
    :catch_b
    move-exception v0

    goto :goto_b

    .line 412
    .end local v18    # "code":I
    .restart local v8    # "code":I
    :catchall_1
    move-exception v0

    move/from16 v18, v8

    move-object v2, v0

    .end local v8    # "code":I
    .restart local v18    # "code":I
    goto :goto_f

    .line 408
    .end local v18    # "code":I
    .restart local v8    # "code":I
    :catch_c
    move-exception v0

    move/from16 v18, v8

    const/4 v2, 0x3

    .line 409
    .end local v8    # "code":I
    .local v0, "e":Ljava/lang/IllegalStateException;
    .restart local v18    # "code":I
    :goto_8
    :try_start_13
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    .line 410
    sget-object v3, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    const/4 v4, -0x1

    const/4 v5, 0x0

    invoke-virtual {v1, v3, v2, v4, v5}, Lcom/sec/internal/ims/im/UploadResumeFileTask;->cancelRequest(Lcom/sec/internal/ims/im/CancelReason;IIZ)V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_2

    .line 413
    .end local v0    # "e":Ljava/lang/IllegalStateException;
    :try_start_14
    invoke-virtual {v15}, Ljava/io/BufferedInputStream;->close()V
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_14} :catch_d

    .line 416
    goto :goto_9

    .line 414
    :catch_d
    move-exception v0

    .line 417
    :goto_9
    iget-object v0, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    if-eqz v0, :cond_10

    .line 418
    :goto_a
    iget-object v0, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;

    goto :goto_e

    .line 400
    .end local v18    # "code":I
    .restart local v8    # "code":I
    :catch_e
    move-exception v0

    move-object/from16 v23, v7

    move/from16 v18, v8

    const/4 v2, 0x3

    .line 401
    .end local v8    # "code":I
    .local v0, "e":Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
    .restart local v18    # "code":I
    :goto_b
    :try_start_15
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;->printStackTrace()V

    .line 402
    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/im/UploadResumeFileTask;->isPermanentFailCause(Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;)Z

    move-result v3

    if-eqz v3, :cond_f

    .line 403
    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    const/16 v3, 0x1e

    const/4 v4, -0x1

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/sec/internal/ims/im/UploadResumeFileTask;->cancelRequest(Lcom/sec/internal/ims/im/CancelReason;IIZ)V

    goto :goto_c

    .line 405
    :cond_f
    sget-object v3, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;->getCause()Ljava/io/IOException;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-object/from16 v5, v23

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 406
    sget-object v3, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    const/4 v4, -0x1

    const/4 v5, 0x0

    invoke-virtual {v1, v3, v2, v4, v5}, Lcom/sec/internal/ims/im/UploadResumeFileTask;->cancelRequest(Lcom/sec/internal/ims/im/CancelReason;IIZ)V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_2

    .line 413
    .end local v0    # "e":Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
    :goto_c
    :try_start_16
    invoke-virtual {v15}, Ljava/io/BufferedInputStream;->close()V
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_16} :catch_f

    .line 416
    goto :goto_d

    .line 414
    :catch_f
    move-exception v0

    .line 417
    :goto_d
    iget-object v0, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    if-eqz v0, :cond_10

    .line 418
    goto :goto_a

    .line 422
    :cond_10
    :goto_e
    const/4 v2, 0x0

    return v2

    .line 412
    :catchall_2
    move-exception v0

    move-object v2, v0

    .line 413
    :goto_f
    :try_start_17
    invoke-virtual {v15}, Ljava/io/BufferedInputStream;->close()V
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_17} :catch_10

    .line 416
    goto :goto_10

    .line 414
    :catch_10
    move-exception v0

    .line 417
    :goto_10
    iget-object v0, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    if-eqz v0, :cond_11

    .line 418
    iget-object v0, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;

    :cond_11
    throw v2

    .line 318
    .end local v18    # "code":I
    .restart local v8    # "code":I
    :catch_11
    move-exception v0

    move/from16 v18, v8

    .end local v8    # "code":I
    .restart local v18    # "code":I
    goto :goto_11

    .line 314
    .end local v18    # "code":I
    .restart local v8    # "code":I
    :catch_12
    move-exception v0

    move/from16 v18, v8

    const/4 v4, -0x1

    const/4 v5, 0x0

    .end local v8    # "code":I
    .restart local v18    # "code":I
    goto :goto_13

    .end local v15    # "input":Ljava/io/BufferedInputStream;
    .end local v18    # "code":I
    .local v3, "input":Ljava/io/BufferedInputStream;
    .restart local v8    # "code":I
    :catch_13
    move-exception v0

    move/from16 v18, v8

    move-object v15, v3

    const/4 v4, -0x1

    const/4 v5, 0x0

    .end local v8    # "code":I
    .restart local v18    # "code":I
    goto :goto_13

    .line 318
    .end local v18    # "code":I
    .restart local v8    # "code":I
    :catch_14
    move-exception v0

    move/from16 v18, v8

    move-object v15, v3

    .end local v3    # "input":Ljava/io/BufferedInputStream;
    .end local v8    # "code":I
    .restart local v15    # "input":Ljava/io/BufferedInputStream;
    .restart local v18    # "code":I
    :goto_11
    move-object v2, v0

    .line 319
    .local v2, "e":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 322
    :try_start_18
    invoke-virtual {v15}, Ljava/io/BufferedInputStream;->close()V
    :try_end_18
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_18} :catch_15

    .line 326
    goto :goto_12

    .line 323
    :catch_15
    move-exception v0

    move-object v3, v0

    move-object v0, v3

    .line 325
    .local v0, "e1":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 328
    .end local v0    # "e1":Ljava/io/IOException;
    :goto_12
    sget-object v0, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    const/4 v4, -0x1

    const/4 v5, 0x0

    invoke-virtual {v1, v0, v4, v4, v5}, Lcom/sec/internal/ims/im/UploadResumeFileTask;->cancelRequest(Lcom/sec/internal/ims/im/CancelReason;IIZ)V

    .line 329
    return v5

    .line 314
    .end local v2    # "e":Ljava/io/IOException;
    .end local v15    # "input":Ljava/io/BufferedInputStream;
    .end local v18    # "code":I
    .restart local v3    # "input":Ljava/io/BufferedInputStream;
    .restart local v8    # "code":I
    :catch_16
    move-exception v0

    move/from16 v18, v8

    const/4 v4, -0x1

    const/4 v5, 0x0

    move-object v15, v3

    .line 315
    .end local v3    # "input":Ljava/io/BufferedInputStream;
    .end local v8    # "code":I
    .local v0, "e":Ljava/io/FileNotFoundException;
    .restart local v15    # "input":Ljava/io/BufferedInputStream;
    .restart local v18    # "code":I
    :goto_13
    invoke-virtual {v0}, Ljava/io/FileNotFoundException;->printStackTrace()V

    .line 316
    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    invoke-virtual {v1, v2, v4, v4, v5}, Lcom/sec/internal/ims/im/UploadResumeFileTask;->cancelRequest(Lcom/sec/internal/ims/im/CancelReason;IIZ)V

    .line 317
    return v5

    .line 280
    .end local v0    # "e":Ljava/io/FileNotFoundException;
    .end local v14    # "bufferSize":I
    .end local v15    # "input":Ljava/io/BufferedInputStream;
    .end local v18    # "code":I
    .restart local v8    # "code":I
    :catch_17
    move-exception v0

    move-object v5, v7

    move/from16 v18, v8

    const/4 v2, 0x3

    const/16 v3, 0x1e

    .line 281
    .end local v8    # "code":I
    .local v0, "e":Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
    .restart local v18    # "code":I
    :goto_14
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;->printStackTrace()V

    .line 282
    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/im/UploadResumeFileTask;->isPermanentFailCause(Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;)Z

    move-result v4

    if-eqz v4, :cond_12

    .line 283
    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    const/4 v4, -0x1

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/sec/internal/ims/im/UploadResumeFileTask;->cancelRequest(Lcom/sec/internal/ims/im/CancelReason;IIZ)V

    goto :goto_15

    .line 285
    :cond_12
    sget-object v3, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;->getCause()Ljava/io/IOException;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 286
    sget-object v3, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    const/4 v4, -0x1

    const/4 v5, 0x0

    invoke-virtual {v1, v3, v2, v4, v5}, Lcom/sec/internal/ims/im/UploadResumeFileTask;->cancelRequest(Lcom/sec/internal/ims/im/CancelReason;IIZ)V

    .line 288
    :goto_15
    return v5

    .line 229
    .end local v0    # "e":Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
    .end local v18    # "code":I
    .local v17, "code":I
    :catch_18
    move-exception v0

    .line 230
    .local v0, "e":Ljava/lang/Exception;
    sget-object v2, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Exception;->getCause()Ljava/lang/Throwable;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " happened."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 231
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 233
    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    const/4 v3, -0x1

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v3, v4}, Lcom/sec/internal/ims/im/UploadResumeFileTask;->cancelRequest(Lcom/sec/internal/ims/im/CancelReason;IIZ)V

    .line 234
    return v4
.end method

.method private getRequestUrl()Ljava/lang/String;
    .locals 4

    .line 57
    iget-object v0, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v0, v0, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mUrl:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 59
    .local v0, "requestUri":Landroid/net/Uri;
    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "/"

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 60
    iget-object v1, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v1, v1, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mUrl:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 61
    iget-object v1, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v1, v1, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mUrl:Ljava/lang/String;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v3, v3, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mUrl:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .local v1, "serverUrl":Ljava/lang/String;
    goto :goto_0

    .line 63
    .end local v1    # "serverUrl":Ljava/lang/String;
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v1, v1, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mUrl:Ljava/lang/String;

    .restart local v1    # "serverUrl":Ljava/lang/String;
    goto :goto_0

    .line 66
    .end local v1    # "serverUrl":Ljava/lang/String;
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v1, v1, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mUrl:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 67
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v3, v3, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mUrl:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .restart local v1    # "serverUrl":Ljava/lang/String;
    goto :goto_0

    .line 69
    .end local v1    # "serverUrl":Ljava/lang/String;
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v1, v1, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mUrl:Ljava/lang/String;

    .line 72
    .restart local v1    # "serverUrl":Ljava/lang/String;
    :goto_0
    return-object v1
.end method

.method private getUploadInfo()Lcom/sec/internal/ims/im/FtHttpResumeInfo;
    .locals 16

    .line 76
    move-object/from16 v1, p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "?tid="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v3, v3, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mTid:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "&get_upload_info"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 77
    .local v2, "params":Ljava/lang/String;
    iget-object v3, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/im/UploadResumeFileTask;->getRequestUrl()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mUrl:Ljava/lang/String;

    .line 79
    sget-object v3, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getUploadInfo: params="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    const/4 v3, 0x0

    iput-object v3, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    .line 84
    const/4 v4, 0x3

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, -0x1

    :try_start_0
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v9, v9, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mUrl:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/sec/internal/ims/util/HttpRequest;->get(Ljava/lang/CharSequence;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v8

    iget-object v9, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v9, v9, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mNetwork:Landroid/net/Network;

    .line 85
    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/util/HttpRequest;->useNetwork(Landroid/net/Network;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v8

    .line 86
    invoke-virtual {v8, v6}, Lcom/sec/internal/ims/util/HttpRequest;->useCaches(Z)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v8

    .line 87
    const/16 v9, 0x2710

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/util/HttpRequest;->connectTimeout(I)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v8

    .line 88
    const v10, 0x1d4c0

    invoke-virtual {v8, v10}, Lcom/sec/internal/ims/util/HttpRequest;->readTimeout(I)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v8

    iget-object v11, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v11, v11, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mUserAgent:Ljava/lang/String;

    .line 89
    invoke-virtual {v8, v11}, Lcom/sec/internal/ims/util/HttpRequest;->userAgent(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v8

    iput-object v8, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    .line 91
    iget-object v8, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;
    :try_end_0
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v11, "mHttpRequest is null"

    if-nez v8, :cond_1

    .line 92
    :try_start_1
    sget-object v8, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    invoke-static {v8, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    sget-object v8, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    invoke-virtual {v1, v8, v4, v7, v5}, Lcom/sec/internal/ims/im/UploadResumeFileTask;->cancelRequest(Lcom/sec/internal/ims/im/CancelReason;IIZ)V
    :try_end_1
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 94
    nop

    .line 192
    iget-object v4, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    if-eqz v4, :cond_0

    .line 193
    iget-object v4, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;

    .line 94
    :cond_0
    return-object v3

    .line 97
    :cond_1
    :try_start_2
    iget-object v8, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-boolean v8, v8, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mTrustAllCerts:Z

    if-eqz v8, :cond_2

    .line 98
    iget-object v8, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v8}, Lcom/sec/internal/ims/util/HttpRequest;->trustAllCerts()Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v8

    invoke-virtual {v8}, Lcom/sec/internal/ims/util/HttpRequest;->trustAllHosts()Lcom/sec/internal/ims/util/HttpRequest;

    .line 101
    :cond_2
    iget-object v8, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v8, v8, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mServiceInstanceToken:Ljava/lang/String;

    if-eqz v8, :cond_3

    .line 102
    sget-object v8, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    const-string v12, "getUploadInfo: use SIT"

    invoke-static {v8, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    iget-object v8, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "SIT "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v13, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v13, v13, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mServiceInstanceToken:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v8, v12}, Lcom/sec/internal/ims/util/HttpRequest;->authorization(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    .line 107
    :cond_3
    iget-object v8, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v8}, Lcom/sec/internal/ims/util/HttpRequest;->code()I

    move-result v8
    :try_end_2
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/OutOfMemoryError; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 109
    .local v8, "code":I
    const-string v12, " "

    const/16 v13, 0xc8

    if-eq v8, v13, :cond_c

    const/16 v14, 0x191

    if-eq v8, v14, :cond_7

    const/16 v9, 0x1f7

    if-eq v8, v9, :cond_5

    .line 159
    :try_start_3
    sget-object v9, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "getUploadInfo: Receive "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    .line 160
    invoke-virtual {v11}, Lcom/sec/internal/ims/util/HttpRequest;->code()I

    move-result v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v11}, Lcom/sec/internal/ims/util/HttpRequest;->message()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 159
    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    iget-object v9, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v1, v9, v5}, Lcom/sec/internal/ims/im/UploadResumeFileTask;->cancelRequest(Lcom/sec/internal/ims/util/HttpRequest;Z)V
    :try_end_3
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/lang/OutOfMemoryError; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 162
    nop

    .line 192
    iget-object v4, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    if-eqz v4, :cond_4

    .line 193
    iget-object v4, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;

    .line 162
    :cond_4
    return-object v3

    .line 154
    :cond_5
    :try_start_4
    sget-object v9, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    const-string v10, "Receive 503 Unavailable"

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    iget-object v9, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v1, v9, v6}, Lcom/sec/internal/ims/im/UploadResumeFileTask;->cancelRequest(Lcom/sec/internal/ims/util/HttpRequest;Z)V
    :try_end_4
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ljava/lang/OutOfMemoryError; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 156
    nop

    .line 192
    iget-object v4, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    if-eqz v4, :cond_6

    .line 193
    iget-object v4, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;

    .line 156
    :cond_6
    return-object v3

    .line 115
    :cond_7
    :try_start_5
    sget-object v14, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    const-string v15, "Receive 401 Unauthorized, attempt to generate response"

    invoke-static {v14, v15}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    iget-object v14, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v14}, Lcom/sec/internal/ims/util/HttpRequest;->wwwAuthenticate()Ljava/lang/String;

    move-result-object v14

    .line 118
    .local v14, "challenge":Ljava/lang/String;
    sget-object v15, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "challenge: "

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v15, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 120
    if-eqz v14, :cond_8

    invoke-virtual {v14}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    const-string v13, "SIT"

    invoke-virtual {v3, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 121
    sget-object v3, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    const-string v9, "Got 401 for SIT. Skip GBA"

    invoke-static {v3, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 122
    goto/16 :goto_0

    .line 125
    :cond_8
    iget v3, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mPhoneId:I

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v15, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v15, v15, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mUrl:Ljava/lang/String;

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    const-string v15, "GET"

    invoke-static {v3, v13, v14, v15}, Lcom/sec/internal/ims/util/HttpAuthGenerator;->getAuthorizationHeader(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 127
    .local v3, "response":Ljava/lang/String;
    sget-object v13, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "response: "

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v13, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    iget-object v4, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;

    .line 131
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v13, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v13, v13, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mUrl:Ljava/lang/String;

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/sec/internal/ims/util/HttpRequest;->get(Ljava/lang/CharSequence;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v4

    iget-object v13, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v13, v13, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mNetwork:Landroid/net/Network;

    .line 132
    invoke-virtual {v4, v13}, Lcom/sec/internal/ims/util/HttpRequest;->useNetwork(Landroid/net/Network;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v4

    .line 133
    invoke-virtual {v4, v3}, Lcom/sec/internal/ims/util/HttpRequest;->authorization(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v4

    iget-object v13, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v13, v13, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mNetwork:Landroid/net/Network;

    .line 134
    invoke-virtual {v4, v13}, Lcom/sec/internal/ims/util/HttpRequest;->useNetwork(Landroid/net/Network;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v4

    .line 135
    invoke-virtual {v4, v6}, Lcom/sec/internal/ims/util/HttpRequest;->chunk(I)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v4

    .line 136
    invoke-virtual {v4, v6}, Lcom/sec/internal/ims/util/HttpRequest;->useCaches(Z)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v4

    .line 137
    invoke-virtual {v4, v9}, Lcom/sec/internal/ims/util/HttpRequest;->connectTimeout(I)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v4

    .line 138
    invoke-virtual {v4, v10}, Lcom/sec/internal/ims/util/HttpRequest;->readTimeout(I)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v4

    iget-object v9, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v9, v9, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mUserAgent:Ljava/lang/String;

    .line 139
    invoke-virtual {v4, v9}, Lcom/sec/internal/ims/util/HttpRequest;->userAgent(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v4

    iput-object v4, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    .line 141
    iget-object v4, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    if-nez v4, :cond_a

    .line 142
    sget-object v4, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    invoke-static {v4, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    sget-object v4, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    const/4 v9, 0x3

    invoke-virtual {v1, v4, v9, v7, v5}, Lcom/sec/internal/ims/im/UploadResumeFileTask;->cancelRequest(Lcom/sec/internal/ims/im/CancelReason;IIZ)V
    :try_end_5
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_5 .. :try_end_5} :catch_2
    .catch Ljava/lang/OutOfMemoryError; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_5 .. :try_end_5} :catch_0
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 144
    nop

    .line 192
    iget-object v4, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    if-eqz v4, :cond_9

    .line 193
    iget-object v4, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;

    .line 144
    :cond_9
    const/4 v4, 0x0

    return-object v4

    .line 147
    :cond_a
    :try_start_6
    iget-object v4, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-boolean v4, v4, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mTrustAllCerts:Z

    if-eqz v4, :cond_b

    .line 148
    iget-object v4, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/HttpRequest;->trustAllCerts()Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/HttpRequest;->trustAllHosts()Lcom/sec/internal/ims/util/HttpRequest;

    .line 150
    :cond_b
    iget-object v4, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/HttpRequest;->code()I

    move-result v4

    move v8, v4

    .line 151
    goto :goto_0

    .line 111
    .end local v3    # "response":Ljava/lang/String;
    .end local v14    # "challenge":Ljava/lang/String;
    :cond_c
    sget-object v3, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    const-string v4, "Receive 200 OK"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    nop

    .line 165
    :goto_0
    const/16 v3, 0xc8

    if-ne v3, v8, :cond_e

    .line 166
    sget-object v3, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    const-string v4, "getUploadInfo: Success"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 167
    iget-object v3, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/HttpRequest;->body()Ljava/lang/String;

    move-result-object v3

    .line 168
    .local v3, "body":Ljava/lang/String;
    iget-object v4, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;

    .line 169
    sget-object v4, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "getUploadInfo: Received. body="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v4, v9}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    invoke-static {v3}, Lcom/sec/internal/ims/im/FtHttpXmlParser;->parseResume(Ljava/lang/String;)Lcom/sec/internal/ims/im/FtHttpResumeInfo;

    move-result-object v4
    :try_end_6
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_6 .. :try_end_6} :catch_2
    .catch Ljava/lang/OutOfMemoryError; {:try_start_6 .. :try_end_6} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_6 .. :try_end_6} :catch_1
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_6 .. :try_end_6} :catch_0
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 192
    iget-object v5, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    if-eqz v5, :cond_d

    .line 193
    iget-object v5, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v5}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;

    .line 170
    :cond_d
    return-object v4

    .line 173
    .end local v3    # "body":Ljava/lang/String;
    :cond_e
    :try_start_7
    sget-object v3, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "getUploadInfo: Failed, Receive "

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    .line 174
    invoke-virtual {v9}, Lcom/sec/internal/ims/util/HttpRequest;->code()I

    move-result v9

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v9}, Lcom/sec/internal/ims/util/HttpRequest;->message()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 173
    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 175
    iget-object v3, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v1, v3, v5}, Lcom/sec/internal/ims/im/UploadResumeFileTask;->cancelRequest(Lcom/sec/internal/ims/util/HttpRequest;Z)V
    :try_end_7
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_7 .. :try_end_7} :catch_2
    .catch Ljava/lang/OutOfMemoryError; {:try_start_7 .. :try_end_7} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_7 .. :try_end_7} :catch_1
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_7 .. :try_end_7} :catch_0
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 192
    .end local v8    # "code":I
    iget-object v3, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    if-eqz v3, :cond_10

    .line 193
    goto :goto_1

    .line 192
    :catchall_0
    move-exception v0

    move-object v3, v0

    goto :goto_4

    .line 188
    :catch_0
    move-exception v0

    move-object v3, v0

    .line 189
    .local v3, "e":Ljava/lang/Exception;
    :try_start_8
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    .line 190
    sget-object v4, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    const/4 v6, 0x3

    invoke-virtual {v1, v4, v6, v7, v5}, Lcom/sec/internal/ims/im/UploadResumeFileTask;->cancelRequest(Lcom/sec/internal/ims/im/CancelReason;IIZ)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 192
    .end local v3    # "e":Ljava/lang/Exception;
    iget-object v3, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    if-eqz v3, :cond_10

    .line 193
    goto :goto_1

    .line 185
    :catch_1
    move-exception v0

    move-object v3, v0

    .line 186
    .local v3, "e":Ljava/lang/Throwable;
    :try_start_9
    invoke-virtual {v3}, Ljava/lang/Throwable;->printStackTrace()V

    .line 187
    sget-object v4, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    invoke-virtual {v1, v4, v7, v7, v6}, Lcom/sec/internal/ims/im/UploadResumeFileTask;->cancelRequest(Lcom/sec/internal/ims/im/CancelReason;IIZ)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 192
    .end local v3    # "e":Ljava/lang/Throwable;
    iget-object v3, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    if-eqz v3, :cond_10

    .line 193
    :goto_1
    iget-object v3, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;

    goto :goto_3

    .line 177
    :catch_2
    move-exception v0

    move-object v3, v0

    .line 178
    .local v3, "e":Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
    :try_start_a
    invoke-virtual {v3}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;->printStackTrace()V

    .line 179
    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/im/UploadResumeFileTask;->isPermanentFailCause(Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;)Z

    move-result v4

    if-eqz v4, :cond_f

    .line 180
    sget-object v4, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    const/16 v5, 0x1e

    invoke-virtual {v1, v4, v5, v7, v6}, Lcom/sec/internal/ims/im/UploadResumeFileTask;->cancelRequest(Lcom/sec/internal/ims/im/CancelReason;IIZ)V

    goto :goto_2

    .line 182
    :cond_f
    sget-object v4, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;->getCause()Ljava/io/IOException;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, " happened. Retry Upload Task."

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    sget-object v4, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    const/4 v5, 0x3

    invoke-virtual {v1, v4, v5, v7, v6}, Lcom/sec/internal/ims/im/UploadResumeFileTask;->cancelRequest(Lcom/sec/internal/ims/im/CancelReason;IIZ)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    .line 192
    .end local v3    # "e":Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
    :goto_2
    iget-object v3, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    if-eqz v3, :cond_10

    .line 193
    goto :goto_1

    .line 198
    :cond_10
    :goto_3
    const/4 v3, 0x0

    return-object v3

    .line 192
    :goto_4
    iget-object v4, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    if-eqz v4, :cond_11

    .line 193
    iget-object v4, v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;

    :cond_11
    throw v3
.end method


# virtual methods
.method protected varargs doInBackground([Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;)Ljava/lang/Long;
    .locals 15
    .param p1, "params"    # [Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    .line 518
    move-object v9, p0

    const/4 v0, 0x0

    aget-object v1, p1, v0

    iget-object v1, v1, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mCallback:Lcom/sec/internal/ims/im/UploadFileTask$UploadTaskCallback;

    invoke-static {v1}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 519
    aget-object v1, p1, v0

    iget-object v1, v1, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mUrl:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 520
    aget-object v1, p1, v0

    iget-object v1, v1, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mTid:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 521
    aget-object v1, p1, v0

    iget-object v1, v1, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mFilePath:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 523
    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result v10

    .line 524
    .local v10, "threadId":I
    invoke-static {v10}, Landroid/net/TrafficStats;->setThreadStatsTag(I)V

    .line 526
    sget-object v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "doInBackground: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v3, p1, v0

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 528
    aget-object v0, p1, v0

    iput-object v0, v9, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    .line 529
    iget-object v0, v9, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-wide v0, v0, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mTotalBytes:J

    iput-wide v0, v9, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mTotal:J

    .line 531
    invoke-direct {p0}, Lcom/sec/internal/ims/im/UploadResumeFileTask;->getUploadInfo()Lcom/sec/internal/ims/im/FtHttpResumeInfo;

    move-result-object v11

    .line 532
    .local v11, "info":Lcom/sec/internal/ims/im/FtHttpResumeInfo;
    if-nez v11, :cond_0

    .line 533
    sget-object v0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Failed to get upload info."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 534
    iget-wide v0, v9, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mTransferred:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0

    .line 536
    :cond_0
    const/4 v12, 0x0

    .line 538
    .local v12, "success":Z
    invoke-virtual {v11}, Lcom/sec/internal/ims/im/FtHttpResumeInfo;->getEnd()J

    move-result-wide v0

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iget-object v4, v9, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-wide v4, v4, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mTotalBytes:J

    cmp-long v0, v0, v4

    if-lez v0, :cond_1

    .line 539
    sget-object v0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Uploaded over than requested size.  : "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Lcom/sec/internal/ims/im/FtHttpResumeInfo;->getEnd()J

    move-result-wide v4

    add-long/2addr v4, v2

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 540
    const/4 v12, 0x1

    goto :goto_0

    .line 541
    :cond_1
    invoke-virtual {v11}, Lcom/sec/internal/ims/im/FtHttpResumeInfo;->getEnd()J

    move-result-wide v0

    add-long/2addr v0, v2

    iget-object v4, v9, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-wide v4, v4, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mTotalBytes:J

    cmp-long v0, v0, v4

    if-nez v0, :cond_2

    .line 542
    sget-object v0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Already uploaded."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 543
    const/4 v12, 0x1

    goto :goto_0

    .line 545
    :cond_2
    invoke-virtual {v11}, Lcom/sec/internal/ims/im/FtHttpResumeInfo;->getUrl()Ljava/net/URL;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 546
    invoke-virtual {v11}, Lcom/sec/internal/ims/im/FtHttpResumeInfo;->getUrl()Ljava/net/URL;

    move-result-object v1

    iget-object v0, v9, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v4, v0, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mNetwork:Landroid/net/Network;

    .line 547
    invoke-virtual {v11}, Lcom/sec/internal/ims/im/FtHttpResumeInfo;->getEnd()J

    move-result-wide v5

    add-long/2addr v5, v2

    iget-object v0, v9, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-wide v7, v0, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mTotalBytes:J

    sub-long/2addr v7, v2

    iget-object v0, v9, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-wide v13, v0, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mTotalBytes:J

    .line 546
    move-object v0, p0

    move-object v2, v4

    move-wide v3, v5

    move-wide v5, v7

    move-wide v7, v13

    invoke-direct/range {v0 .. v8}, Lcom/sec/internal/ims/im/UploadResumeFileTask;->doResumeFile(Ljava/net/URL;Landroid/net/Network;JJJ)Z

    move-result v12

    .line 553
    :cond_3
    :goto_0
    if-eqz v12, :cond_4

    .line 554
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/UploadResumeFileTask;->getDownloadInfo()Ljava/lang/String;

    move-result-object v0

    .line 556
    .local v0, "result":Ljava/lang/String;
    if-eqz v0, :cond_4

    .line 557
    iget-object v1, v9, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v1, v1, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mCallback:Lcom/sec/internal/ims/im/UploadFileTask$UploadTaskCallback;

    invoke-interface {v1, v0}, Lcom/sec/internal/ims/im/UploadFileTask$UploadTaskCallback;->onCompleted(Ljava/lang/String;)V

    .line 561
    .end local v0    # "result":Ljava/lang/String;
    :cond_4
    iget-wide v0, v9, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mTransferred:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 47
    check-cast p1, [Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/UploadResumeFileTask;->doInBackground([Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method protected getDownloadInfo()Ljava/lang/String;
    .locals 12

    .line 426
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "?tid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v1, v1, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mTid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&get_download_info"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 427
    .local v0, "params":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    invoke-direct {p0}, Lcom/sec/internal/ims/im/UploadResumeFileTask;->getRequestUrl()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mUrl:Ljava/lang/String;

    .line 429
    sget-object v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getDownloadInfo: params="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 431
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v2, v2, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mUrl:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/util/HttpRequest;->get(Ljava/lang/CharSequence;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v2, v2, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mNetwork:Landroid/net/Network;

    .line 432
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/HttpRequest;->useNetwork(Landroid/net/Network;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v1

    .line 433
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/HttpRequest;->useCaches(Z)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v1

    .line 434
    const/16 v3, 0x2710

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/util/HttpRequest;->connectTimeout(I)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v1

    .line 435
    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/util/HttpRequest;->readTimeout(I)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v1

    iget-object v4, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v4, v4, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mUserAgent:Ljava/lang/String;

    .line 436
    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/util/HttpRequest;->userAgent(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    .line 438
    iget-object v1, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-boolean v1, v1, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mTrustAllCerts:Z

    if-eqz v1, :cond_0

    .line 439
    iget-object v1, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/HttpRequest;->trustAllCerts()Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/HttpRequest;->trustAllHosts()Lcom/sec/internal/ims/util/HttpRequest;

    .line 442
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v1, v1, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mServiceInstanceToken:Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 443
    sget-object v1, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    const-string v4, "getUploadInfo: For TMOUS, use SIT"

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 444
    iget-object v1, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SIT "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v5, v5, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mServiceInstanceToken:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/util/HttpRequest;->authorization(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    .line 449
    :cond_1
    const/4 v1, 0x0

    :try_start_0
    iget-object v4, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/HttpRequest;->code()I

    move-result v4
    :try_end_0
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 450
    .local v4, "code":I
    const-string v5, " "

    const/16 v6, 0xc8

    if-eq v4, v6, :cond_6

    const/16 v7, 0x191

    if-eq v4, v7, :cond_3

    .line 488
    :try_start_1
    sget-object v3, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Receive "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v7}, Lcom/sec/internal/ims/util/HttpRequest;->code()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v5}, Lcom/sec/internal/ims/util/HttpRequest;->message()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 489
    nop

    .line 508
    iget-object v2, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    if-eqz v2, :cond_2

    .line 509
    iget-object v2, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;

    .line 489
    :cond_2
    return-object v1

    .line 456
    :cond_3
    :try_start_2
    sget-object v7, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    const-string v8, "Receive 401 Unauthorized, attempt to generate response"

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 457
    iget-object v7, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v7}, Lcom/sec/internal/ims/util/HttpRequest;->wwwAuthenticate()Ljava/lang/String;

    move-result-object v7

    .line 458
    .local v7, "challenge":Ljava/lang/String;
    sget-object v8, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "challenge: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 460
    if-eqz v7, :cond_4

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    const-string v9, "SIT"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 461
    sget-object v3, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    const-string v8, "Got 401 for SIT. Skip GBA"

    invoke-static {v3, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 462
    goto/16 :goto_0

    .line 465
    :cond_4
    iget v8, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mPhoneId:I

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v10, v10, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mUrl:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v10, "GET"

    invoke-static {v8, v9, v7, v10}, Lcom/sec/internal/ims/util/HttpAuthGenerator;->getAuthorizationHeader(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 467
    .local v8, "response":Ljava/lang/String;
    sget-object v9, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v11, "response: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 469
    iget-object v9, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v9}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;

    .line 471
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v10, v10, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mUrl:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/sec/internal/ims/util/HttpRequest;->get(Ljava/lang/CharSequence;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v9

    iget-object v10, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v10, v10, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mNetwork:Landroid/net/Network;

    .line 472
    invoke-virtual {v9, v10}, Lcom/sec/internal/ims/util/HttpRequest;->useNetwork(Landroid/net/Network;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v9

    .line 473
    invoke-virtual {v9, v8}, Lcom/sec/internal/ims/util/HttpRequest;->authorization(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v9

    .line 474
    invoke-virtual {v9, v2}, Lcom/sec/internal/ims/util/HttpRequest;->chunk(I)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v9

    .line 475
    invoke-virtual {v9, v2}, Lcom/sec/internal/ims/util/HttpRequest;->useCaches(Z)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v9

    .line 476
    invoke-virtual {v9, v3}, Lcom/sec/internal/ims/util/HttpRequest;->connectTimeout(I)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v3

    const v9, 0x1d4c0

    .line 477
    invoke-virtual {v3, v9}, Lcom/sec/internal/ims/util/HttpRequest;->readTimeout(I)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v3

    iget-object v9, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-object v9, v9, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mUserAgent:Ljava/lang/String;

    .line 478
    invoke-virtual {v3, v9}, Lcom/sec/internal/ims/util/HttpRequest;->userAgent(Ljava/lang/String;)Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v3

    iput-object v3, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    .line 480
    iget-object v3, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mRequest:Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;

    iget-boolean v3, v3, Lcom/sec/internal/ims/im/UploadFileTask$UploadRequest;->mTrustAllCerts:Z

    if-eqz v3, :cond_5

    .line 481
    iget-object v3, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/HttpRequest;->trustAllCerts()Lcom/sec/internal/ims/util/HttpRequest;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/HttpRequest;->trustAllHosts()Lcom/sec/internal/ims/util/HttpRequest;

    .line 484
    :cond_5
    iget-object v3, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/HttpRequest;->code()I

    move-result v3

    move v4, v3

    .line 485
    goto :goto_0

    .line 452
    .end local v7    # "challenge":Ljava/lang/String;
    .end local v8    # "response":Ljava/lang/String;
    :cond_6
    sget-object v3, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    const-string v7, "Receive 200 OK"

    invoke-static {v3, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 453
    nop

    .line 492
    :goto_0
    if-ne v6, v4, :cond_8

    .line 493
    sget-object v3, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    const-string v5, "getDownloadInfo: Success"

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 494
    iget-object v3, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/HttpRequest;->body()Ljava/lang/String;

    move-result-object v1
    :try_end_2
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 508
    iget-object v2, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    if-eqz v2, :cond_7

    .line 509
    iget-object v2, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;

    .line 494
    :cond_7
    return-object v1

    .line 496
    :cond_8
    :try_start_3
    sget-object v3, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getDownloadInfo: Failed, "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v7}, Lcom/sec/internal/ims/util/HttpRequest;->code()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v5}, Lcom/sec/internal/ims/util/HttpRequest;->message()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 497
    iget-object v3, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {p0, v3, v2}, Lcom/sec/internal/ims/im/UploadResumeFileTask;->cancelRequest(Lcom/sec/internal/ims/util/HttpRequest;Z)V
    :try_end_3
    .catch Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 508
    .end local v4    # "code":I
    iget-object v2, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    if-eqz v2, :cond_a

    .line 509
    goto :goto_2

    .line 508
    :catchall_0
    move-exception v1

    goto :goto_3

    .line 499
    :catch_0
    move-exception v3

    .line 500
    .local v3, "e":Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
    :try_start_4
    invoke-virtual {v3}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;->printStackTrace()V

    .line 501
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/im/UploadResumeFileTask;->isPermanentFailCause(Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;)Z

    move-result v4

    const/4 v5, -0x1

    if-eqz v4, :cond_9

    .line 502
    sget-object v4, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    const/16 v6, 0x1e

    invoke-virtual {p0, v4, v6, v5, v2}, Lcom/sec/internal/ims/im/UploadResumeFileTask;->cancelRequest(Lcom/sec/internal/ims/im/CancelReason;IIZ)V

    goto :goto_1

    .line 504
    :cond_9
    sget-object v4, Lcom/sec/internal/ims/im/UploadResumeFileTask;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;->getCause()Ljava/io/IOException;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, " happened. Retry Upload Task."

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 505
    sget-object v4, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    const/4 v6, 0x3

    invoke-virtual {p0, v4, v6, v5, v2}, Lcom/sec/internal/ims/im/UploadResumeFileTask;->cancelRequest(Lcom/sec/internal/ims/im/CancelReason;IIZ)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 508
    .end local v3    # "e":Lcom/sec/internal/ims/util/HttpRequest$HttpRequestException;
    :goto_1
    iget-object v2, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    if-eqz v2, :cond_a

    .line 509
    :goto_2
    iget-object v2, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;

    .line 513
    :cond_a
    return-object v1

    .line 508
    :goto_3
    iget-object v2, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    if-eqz v2, :cond_b

    .line 509
    iget-object v2, p0, Lcom/sec/internal/ims/im/UploadResumeFileTask;->mHttpRequest:Lcom/sec/internal/ims/util/HttpRequest;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/HttpRequest;->disconnect()Lcom/sec/internal/ims/util/HttpRequest;

    :cond_b
    throw v1
.end method
