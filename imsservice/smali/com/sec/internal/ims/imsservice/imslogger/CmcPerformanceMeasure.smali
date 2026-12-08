.class public Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;
.super Ljava/lang/Object;
.source "CmcPerformanceMeasure.java"

# interfaces
.implements Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier;


# static fields
.field private static final CMC_DOMAIN:Ljava/lang/String; = "samsungims.com"

.field private static final LOG_DIR_NAME:Ljava/lang/String; = "/log/mdecservice"

.field private static final LOG_FILE_NAME:Ljava/lang/String; = "/cmcCallPerformanceResult_%s.csv"

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final SIP_HEADER_CALL_ID:Ljava/lang/String; = "Call-ID"

.field private static final SIP_HEADER_CMC_SENDTIME:Ljava/lang/String; = "Cmc-SendTime"

.field private static final SIP_HEADER_CONTENT_LENGTH:Ljava/lang/String; = "Content-Length"

.field private static final SIP_HEADER_CSEQ:Ljava/lang/String; = "CSeq"

.field private static final SIP_HEADER_SESSION_ID:Ljava/lang/String; = "Session-ID"

.field private static final executorService:Ljava/util/concurrent/ExecutorService;

.field private static final mObject:Ljava/lang/Object;

.field private static smContext:Landroid/content/Context;

.field private static smIsCmcRegistered:Z

.field private static smIsInitialized:Z

.field private static smIsNtpTimeInitialized:Z

.field private static smNtpTimeOffset:J

.field private static smNtpTrustedTime:Landroid/util/NtpTrustedTime;


# instance fields
.field private logFile:Ljava/io/File;

.field private sb:Ljava/lang/StringBuffer;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 28
    const-class v0, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->LOG_TAG:Ljava/lang/String;

    .line 40
    const/4 v0, 0x0

    sput-boolean v0, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smIsInitialized:Z

    .line 41
    sput-boolean v0, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smIsNtpTimeInitialized:Z

    .line 42
    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smNtpTimeOffset:J

    .line 44
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    sput-object v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->executorService:Ljava/util/concurrent/ExecutorService;

    .line 46
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    sput-object v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->mObject:Ljava/lang/Object;

    .line 49
    sput-boolean v0, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smIsCmcRegistered:Z

    .line 51
    const/4 v0, 0x0

    sput-object v0, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smNtpTrustedTime:Landroid/util/NtpTrustedTime;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2
    .param p1, "conext"    # Landroid/content/Context;
    .param p2, "packageName"    # Ljava/lang/String;

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->sb:Ljava/lang/StringBuffer;

    .line 58
    sget-object v0, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->LOG_TAG:Ljava/lang/String;

    const-string v1, "CmcPerformanceMeasure created"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    sput-object p1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smContext:Landroid/content/Context;

    .line 61
    invoke-static {p1}, Landroid/util/NtpTrustedTime;->getInstance(Landroid/content/Context;)Landroid/util/NtpTrustedTime;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smNtpTrustedTime:Landroid/util/NtpTrustedTime;

    .line 62
    const/4 v0, 0x1

    sput-boolean v0, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smIsInitialized:Z

    .line 63
    return-void
.end method

.method private analyze(IILjava/lang/String;Ljava/lang/String;)V
    .locals 21
    .param p1, "phoneId"    # I
    .param p2, "direction"    # I
    .param p3, "cmcRecvTime"    # Ljava/lang/String;
    .param p4, "message"    # Ljava/lang/String;

    .line 210
    move-object/from16 v12, p0

    move-object/from16 v13, p4

    const-string v0, ""

    :try_start_0
    sget-boolean v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smIsInitialized:Z

    if-eqz v1, :cond_8

    sget-boolean v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smIsNtpTimeInitialized:Z

    if-eqz v1, :cond_8

    invoke-direct {v12, v13}, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->isCmcMessage(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 211
    move-object v1, v0

    .line 212
    .local v1, "method":Ljava/lang/String;
    const-string v2, "N/A"

    .line 213
    .local v2, "sessionId":Ljava/lang/String;
    move-object v3, v0

    .line 214
    .local v3, "cmcSendTime":Ljava/lang/String;
    move-object v4, v0

    .line 215
    .local v4, "cseq":Ljava/lang/String;
    nop

    .line 216
    .local v0, "callId":Ljava/lang/String;
    const-wide/16 v5, -0x1

    .line 218
    .local v5, "gap":J
    const-string v7, "\n"

    invoke-virtual {v13, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    move-object v14, v7

    .line 220
    .local v14, "lines":[Ljava/lang/String;
    array-length v7, v14

    const/4 v8, 0x0

    move-object/from16 v16, v0

    move-object v0, v1

    move-object/from16 v17, v2

    move-object v10, v3

    move-object v15, v4

    .end local v1    # "method":Ljava/lang/String;
    .end local v2    # "sessionId":Ljava/lang/String;
    .end local v3    # "cmcSendTime":Ljava/lang/String;
    .end local v4    # "cseq":Ljava/lang/String;
    .local v0, "method":Ljava/lang/String;
    .local v10, "cmcSendTime":Ljava/lang/String;
    .local v15, "cseq":Ljava/lang/String;
    .local v16, "callId":Ljava/lang/String;
    .local v17, "sessionId":Ljava/lang/String;
    :goto_0
    if-ge v8, v7, :cond_6

    aget-object v1, v14, v8

    .line 221
    .local v1, "line":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    .line 222
    invoke-direct {v12, v1}, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->extractMethod(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    move-object v0, v2

    goto/16 :goto_1

    .line 223
    :cond_0
    const-string v2, "CSeq"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v4, ":"

    if-eqz v2, :cond_1

    .line 224
    :try_start_1
    invoke-virtual {v1, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    add-int/2addr v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    move-object v15, v2

    goto :goto_1

    .line 225
    :cond_1
    const-string v2, "Call-ID"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 226
    invoke-virtual {v1, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    add-int/2addr v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v16, v2

    goto :goto_1

    .line 227
    :cond_2
    const-string v2, "Session-ID"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 228
    invoke-virtual {v1, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    add-int/2addr v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v17, v2

    goto :goto_1

    .line 229
    :cond_3
    const-string v2, "Cmc-SendTime"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 230
    invoke-virtual {v1, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    add-int/2addr v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    move-object v10, v2

    .end local v10    # "cmcSendTime":Ljava/lang/String;
    .local v2, "cmcSendTime":Ljava/lang/String;
    goto :goto_1

    .line 231
    .end local v2    # "cmcSendTime":Ljava/lang/String;
    .restart local v10    # "cmcSendTime":Ljava/lang/String;
    :cond_4
    const-string v2, "Content-Length"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_6

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    .line 232
    goto :goto_2

    .line 220
    .end local v1    # "line":Ljava/lang/String;
    :cond_5
    :goto_1
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_0

    .line 235
    :cond_6
    :goto_2
    new-instance v9, Ljava/util/Date;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sget-wide v3, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smNtpTimeOffset:J

    add-long/2addr v1, v3

    invoke-direct {v9, v1, v2}, Ljava/util/Date;-><init>(J)V

    .line 237
    .local v9, "cmcRecvDate":Ljava/util/Date;
    const/4 v1, 0x0

    .line 238
    .local v1, "cmcSendDate":Ljava/util/Date;
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_7

    .line 239
    return-void

    .line 241
    :cond_7
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "dd/MM/yyyy HH:mm:ss.SSS"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 242
    .local v2, "sdf_utc":Ljava/text/SimpleDateFormat;
    const-string v3, "UTC"

    invoke-static {v3}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 243
    invoke-virtual {v2, v10}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v8

    .line 245
    .end local v1    # "cmcSendDate":Ljava/util/Date;
    .local v8, "cmcSendDate":Ljava/util/Date;
    invoke-virtual {v9}, Ljava/util/Date;->getTime()J

    move-result-wide v3

    invoke-virtual {v8}, Ljava/util/Date;->getTime()J

    move-result-wide v18

    sub-long v18, v3, v18

    .line 248
    .end local v2    # "sdf_utc":Ljava/text/SimpleDateFormat;
    .end local v5    # "gap":J
    .local v18, "gap":J
    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, v17

    move-object/from16 v4, v16

    move-object v5, v0

    move-object v6, v15

    move/from16 v7, p2

    move-object/from16 v20, v10

    .end local v10    # "cmcSendTime":Ljava/lang/String;
    .local v20, "cmcSendTime":Ljava/lang/String;
    move-wide/from16 v10, v18

    invoke-direct/range {v1 .. v11}, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->writeFile(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/util/Date;Ljava/util/Date;J)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 252
    .end local v0    # "method":Ljava/lang/String;
    .end local v8    # "cmcSendDate":Ljava/util/Date;
    .end local v9    # "cmcRecvDate":Ljava/util/Date;
    .end local v14    # "lines":[Ljava/lang/String;
    .end local v15    # "cseq":Ljava/lang/String;
    .end local v16    # "callId":Ljava/lang/String;
    .end local v17    # "sessionId":Ljava/lang/String;
    .end local v18    # "gap":J
    .end local v20    # "cmcSendTime":Ljava/lang/String;
    :cond_8
    goto :goto_3

    .line 250
    :catch_0
    move-exception v0

    .line 251
    .local v0, "e":Ljava/lang/Exception;
    sget-object v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 253
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_3
    return-void
.end method

.method private extractMethod(Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .param p1, "line"    # Ljava/lang/String;

    .line 256
    const-string v0, ""

    .line 257
    .local v0, "method":Ljava/lang/String;
    if-eqz p1, :cond_1

    .line 258
    const-string v1, " "

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 260
    .local v2, "splitedLine":[Ljava/lang/String;
    const/4 v3, 0x0

    aget-object v4, v2, v3

    const-string v5, "SIP/2.0"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 261
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x1

    aget-object v4, v2, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x2

    aget-object v1, v2, v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 263
    :cond_0
    aget-object v0, v2, v3

    .line 267
    .end local v2    # "splitedLine":[Ljava/lang/String;
    :cond_1
    :goto_0
    return-object v0
.end method

.method private handleRegiEvent(ZLjava/lang/String;I)V
    .locals 0
    .param p1, "regState"    # Z
    .param p2, "profileName"    # Ljava/lang/String;
    .param p3, "mdecType"    # I

    .line 199
    if-lez p3, :cond_1

    .line 200
    if-eqz p1, :cond_0

    .line 201
    invoke-static {}, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->onCmcRegistered()V

    goto :goto_0

    .line 203
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->onCmcDeregistered()V

    .line 206
    :cond_1
    :goto_0
    return-void
.end method

.method private initLogFile()Ljava/io/File;
    .locals 8

    .line 136
    const/4 v0, 0x0

    .line 137
    .local v0, "f":Ljava/io/File;
    new-instance v1, Ljava/text/SimpleDateFormat;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string/jumbo v3, "yyMMdd_HH-mm-ss"

    invoke-direct {v1, v3, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 139
    .local v1, "sdf_timestamp":Ljava/text/SimpleDateFormat;
    :try_start_0
    new-instance v2, Ljava/io/File;

    const-string v3, "/data//log/mdecservice"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 140
    .local v2, "dir":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_1

    .line 141
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    .line 142
    :cond_0
    new-instance v3, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "dir.mkdirs() failed : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v0    # "f":Ljava/io/File;
    .end local v1    # "sdf_timestamp":Ljava/text/SimpleDateFormat;
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;
    throw v3

    .line 146
    .restart local v0    # "f":Ljava/io/File;
    .restart local v1    # "sdf_timestamp":Ljava/text/SimpleDateFormat;
    .restart local p0    # "this":Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;
    :cond_1
    :goto_0
    new-instance v3, Ljava/io/File;

    const-string v4, "/cmcCallPerformanceResult_%s.csv"

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    new-instance v7, Ljava/util/Date;

    invoke-direct {v7}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v7}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v5, v6

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v0, v3

    .line 147
    sget-object v3, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Try to create CmcPerformanceMeasure log file : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_2

    .line 149
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 153
    .end local v2    # "dir":Ljava/io/File;
    :cond_2
    goto :goto_1

    .line 151
    :catch_0
    move-exception v2

    .line 152
    .local v2, "e":Ljava/lang/Exception;
    sget-object v3, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->LOG_TAG:Ljava/lang/String;

    const-string v4, "Cannot create CmcPerformanceMeasure log file"

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_1
    return-object v0
.end method

.method private static isAutomaticTimeRequested(Landroid/content/Context;)Z
    .locals 4
    .param p0, "ctx"    # Landroid/content/Context;

    .line 127
    nop

    .line 128
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 127
    const/4 v1, 0x0

    const-string v2, "auto_time"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    move v0, v1

    .line 130
    .local v0, "value":Z
    sget-object v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isAutomaticTimeRequested : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    return v0
.end method

.method private isCmcMessage(Ljava/lang/String;)Z
    .locals 1
    .param p1, "message"    # Ljava/lang/String;

    .line 271
    if-eqz p1, :cond_0

    const-string/jumbo v0, "samsungims.com"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isInitialized()Z
    .locals 1

    .line 319
    sget-boolean v0, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smIsInitialized:Z

    return v0
.end method

.method static synthetic lambda$requestNtpTime$0()V
    .locals 7

    .line 91
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "In Runnable : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v2, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smIsNtpTimeInitialized:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smNtpTrustedTime:Landroid/util/NtpTrustedTime;

    if-eqz v2, :cond_0

    sget-object v2, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smNtpTrustedTime:Landroid/util/NtpTrustedTime;

    invoke-virtual {v2}, Landroid/util/NtpTrustedTime;->hasCache()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    goto :goto_0

    :cond_0
    const-string v2, "null"

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 92
    sget-boolean v0, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smIsNtpTimeInitialized:Z

    if-nez v0, :cond_2

    .line 93
    sget-object v0, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smNtpTrustedTime:Landroid/util/NtpTrustedTime;

    if-eqz v0, :cond_2

    sget-object v0, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smNtpTrustedTime:Landroid/util/NtpTrustedTime;

    invoke-virtual {v0}, Landroid/util/NtpTrustedTime;->hasCache()Z

    move-result v0

    if-nez v0, :cond_2

    .line 94
    sget-object v0, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "try forceRefresh"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 96
    .local v0, "start":J
    sget-object v2, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smNtpTrustedTime:Landroid/util/NtpTrustedTime;

    invoke-virtual {v2}, Landroid/util/NtpTrustedTime;->forceRefresh()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 97
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    long-to-int v2, v2

    .line 99
    .local v2, "duration":I
    const/4 v3, 0x1

    sput-boolean v3, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smIsNtpTimeInitialized:Z

    .line 100
    sget-object v3, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smNtpTrustedTime:Landroid/util/NtpTrustedTime;

    invoke-virtual {v3}, Landroid/util/NtpTrustedTime;->currentTimeMillis()J

    move-result-wide v3

    sget-object v5, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smNtpTrustedTime:Landroid/util/NtpTrustedTime;

    invoke-virtual {v5}, Landroid/util/NtpTrustedTime;->getCachedNtpTimeReference()J

    move-result-wide v5

    sub-long/2addr v3, v5

    sput-wide v3, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smNtpTimeOffset:J

    .line 101
    sget-object v3, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "smNtpTimeOffset ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ") : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v5, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smNtpTimeOffset:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getInstance()Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    move-result-object v3

    sget-wide v4, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smNtpTimeOffset:J

    invoke-virtual {v3, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendNtpTimeOffset(J)V

    .line 104
    .end local v2    # "duration":I
    goto :goto_1

    .line 105
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->LOG_TAG:Ljava/lang/String;

    const-string v3, "forceRefresh failed"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 111
    .end local v0    # "start":J
    :cond_2
    :goto_1
    goto :goto_2

    .line 109
    :catch_0
    move-exception v0

    .line 110
    .local v0, "e":Ljava/lang/Exception;
    sget-object v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_2
    return-void
.end method

.method public static declared-synchronized onCmcDeregistered()V
    .locals 3

    const-class v0, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;

    monitor-enter v0

    .line 73
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->LOG_TAG:Ljava/lang/String;

    const-string v2, "onCmcDeregistered"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    const/4 v1, 0x0

    sput-boolean v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smIsCmcRegistered:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 75
    monitor-exit v0

    return-void

    .line 72
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized onCmcRegistered()V
    .locals 3

    const-class v0, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;

    monitor-enter v0

    .line 66
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->LOG_TAG:Ljava/lang/String;

    const-string v2, "onCmcRegistered"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    const/4 v1, 0x1

    sput-boolean v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smIsCmcRegistered:Z

    .line 69
    invoke-static {}, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->requestNtpTime()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 70
    monitor-exit v0

    return-void

    .line 65
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized requestNtpTime()V
    .locals 5

    const-class v0, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;

    monitor-enter v0

    .line 79
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "requestNtpTime called : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v3, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smIsInitialized:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v3, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smIsNtpTimeInitialized:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v3, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smIsCmcRegistered:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    sget-boolean v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smIsInitialized:Z

    if-eqz v1, :cond_1

    sget-boolean v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smIsNtpTimeInitialized:Z

    if-nez v1, :cond_1

    .line 81
    sget-object v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->isAutomaticTimeRequested(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 82
    const/4 v1, 0x1

    sput-boolean v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smIsNtpTimeInitialized:Z

    .line 83
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    sub-long/2addr v1, v3

    sput-wide v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smNtpTimeOffset:J

    .line 84
    sget-object v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "smNtpTimeOffset (0) : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v3, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smNtpTimeOffset:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 86
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getInstance()Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    move-result-object v1

    sget-wide v2, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smNtpTimeOffset:J

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendNtpTimeOffset(J)V

    goto :goto_0

    .line 87
    :cond_0
    sget-boolean v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smIsCmcRegistered:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_1

    .line 89
    :try_start_1
    sget-object v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->executorService:Ljava/util/concurrent/ExecutorService;

    sget-object v2, Lcom/sec/internal/ims/imsservice/imslogger/-$$Lambda$CmcPerformanceMeasure$ppAj7H_y-mEcVEC3Fk9WE2c_MLQ;->INSTANCE:Lcom/sec/internal/ims/imsservice/imslogger/-$$Lambda$CmcPerformanceMeasure$ppAj7H_y-mEcVEC3Fk9WE2c_MLQ;

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 115
    goto :goto_0

    .line 113
    :catch_0
    move-exception v1

    .line 114
    .local v1, "e":Ljava/lang/Exception;
    :try_start_2
    sget-object v2, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 120
    .end local v1    # "e":Ljava/lang/Exception;
    :cond_1
    :goto_0
    goto :goto_1

    .line 78
    :catchall_0
    move-exception v1

    goto :goto_2

    .line 118
    :catch_1
    move-exception v1

    .line 119
    .restart local v1    # "e":Ljava/lang/Exception;
    :try_start_3
    sget-object v2, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 121
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_1
    monitor-exit v0

    return-void

    .line 78
    :goto_2
    monitor-exit v0

    throw v1
.end method

.method private writeFile(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/util/Date;Ljava/util/Date;J)V
    .locals 16
    .param p1, "phoneId"    # I
    .param p2, "sessionId"    # Ljava/lang/String;
    .param p3, "callId"    # Ljava/lang/String;
    .param p4, "method"    # Ljava/lang/String;
    .param p5, "cseq"    # Ljava/lang/String;
    .param p6, "direction"    # I
    .param p7, "cmcSendDate"    # Ljava/util/Date;
    .param p8, "cmcRecvDate"    # Ljava/util/Date;
    .param p9, "gap"    # J

    move-object/from16 v1, p0

    move-object/from16 v2, p7

    .line 276
    :try_start_0
    sget-object v3, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->mObject:Ljava/lang/Object;

    monitor-enter v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    .line 277
    :try_start_1
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v4, "MM/dd/yyyy HH:mm:ss.SSS Z"

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v4, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    move-object v4, v0

    .line 278
    .local v4, "sdf_default":Ljava/text/SimpleDateFormat;
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 279
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v5, "MM/dd/yyyy HH:mm:ss.SSS Z"

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v5, v6}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    move-object v5, v0

    .line 280
    .local v5, "sdf_utc":Ljava/text/SimpleDateFormat;
    const-string v0, "UTC"

    invoke-static {v0}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 282
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->logFile:Ljava/io/File;

    if-eqz v0, :cond_0

    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->logFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->logFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v6

    const-wide/32 v8, 0x100000

    cmp-long v0, v6, v8

    if-ltz v0, :cond_1

    .line 283
    :cond_0
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->initLogFile()Ljava/io/File;

    move-result-object v0

    iput-object v0, v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->logFile:Ljava/io/File;

    .line 286
    :cond_1
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->logFile:Ljava/io/File;

    if-nez v0, :cond_2

    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->sb:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->logFile:Ljava/io/File;

    if-eqz v0, :cond_4

    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->logFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long v0, v6, v8

    if-nez v0, :cond_4

    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->sb:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    if-nez v0, :cond_4

    .line 287
    :cond_3
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->sb:Ljava/lang/StringBuffer;

    const-string v6, "PhoneId,Session-ID,Call-ID,Method,CSeq,Direction,Cmc-SendTime,Time received,Gap,Cmc-SendTime(UTC)\n"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 290
    :cond_4
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->sb:Ljava/lang/StringBuffer;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_8

    move/from16 v6, p1

    :try_start_2
    invoke-virtual {v0, v6}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string v7, ","

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 291
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->sb:Ljava/lang/StringBuffer;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_7

    move-object/from16 v7, p2

    :try_start_3
    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v8, ","

    invoke-virtual {v0, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 292
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->sb:Ljava/lang/StringBuffer;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_6

    move-object/from16 v8, p3

    :try_start_4
    invoke-virtual {v0, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v9, ","

    invoke-virtual {v0, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 293
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->sb:Ljava/lang/StringBuffer;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    move-object/from16 v9, p4

    :try_start_5
    invoke-virtual {v0, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v10, ","

    invoke-virtual {v0, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 294
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->sb:Ljava/lang/StringBuffer;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    move-object/from16 v10, p5

    :try_start_6
    invoke-virtual {v0, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v11, ","

    invoke-virtual {v0, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 295
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->sb:Ljava/lang/StringBuffer;

    if-nez p6, :cond_5

    const-string v11, "[-->]"

    goto :goto_0

    :cond_5
    const-string v11, "[<--]"

    :goto_0
    invoke-virtual {v0, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v11, ","

    invoke-virtual {v0, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 296
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->sb:Ljava/lang/StringBuffer;

    invoke-virtual {v4, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v11, ","

    invoke-virtual {v0, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 297
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->sb:Ljava/lang/StringBuffer;

    if-nez p6, :cond_6

    const-string v11, ""
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    move-object v12, v11

    move-object/from16 v11, p8

    goto :goto_1

    :cond_6
    move-object/from16 v11, p8

    :try_start_7
    invoke-virtual {v4, v11}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v12

    :goto_1
    invoke-virtual {v0, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v12, ","

    invoke-virtual {v0, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 298
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->sb:Ljava/lang/StringBuffer;

    if-nez p6, :cond_7

    const-string v12, ""

    goto :goto_2

    :cond_7
    invoke-static/range {p9 .. p10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    :goto_2
    invoke-virtual {v0, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string v12, ","

    invoke-virtual {v0, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 299
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->sb:Ljava/lang/StringBuffer;

    invoke-virtual {v5, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v12, "\n"

    invoke-virtual {v0, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 301
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->logFile:Ljava/io/File;

    if-eqz v0, :cond_8

    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->logFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_9

    if-eqz v0, :cond_8

    .line 302
    :try_start_8
    new-instance v0, Ljava/io/FileWriter;

    iget-object v12, v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->logFile:Ljava/io/File;

    const/4 v13, 0x1

    invoke-direct {v0, v12, v13}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0
    .catchall {:try_start_8 .. :try_end_8} :catchall_9

    move-object v12, v0

    .line 303
    .local v12, "fw":Ljava/io/FileWriter;
    :try_start_9
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->sb:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    .line 304
    .local v0, "log":Ljava/lang/String;
    new-instance v13, Ljava/lang/StringBuffer;

    invoke-direct {v13}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v13, v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->sb:Ljava/lang/StringBuffer;

    .line 306
    invoke-virtual {v12, v0}, Ljava/io/FileWriter;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;

    .line 307
    invoke-virtual {v12}, Ljava/io/FileWriter;->flush()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 308
    .end local v0    # "log":Ljava/lang/String;
    :try_start_a
    invoke-virtual {v12}, Ljava/io/FileWriter;->close()V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_0
    .catchall {:try_start_a .. :try_end_a} :catchall_9

    .line 310
    .end local v12    # "fw":Ljava/io/FileWriter;
    goto :goto_4

    .line 302
    .restart local v12    # "fw":Ljava/io/FileWriter;
    :catchall_0
    move-exception v0

    move-object v13, v0

    .end local v4    # "sdf_default":Ljava/text/SimpleDateFormat;
    .end local v5    # "sdf_utc":Ljava/text/SimpleDateFormat;
    .end local v12    # "fw":Ljava/io/FileWriter;
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;
    .end local p1    # "phoneId":I
    .end local p2    # "sessionId":Ljava/lang/String;
    .end local p3    # "callId":Ljava/lang/String;
    .end local p4    # "method":Ljava/lang/String;
    .end local p5    # "cseq":Ljava/lang/String;
    .end local p6    # "direction":I
    .end local p7    # "cmcSendDate":Ljava/util/Date;
    .end local p8    # "cmcRecvDate":Ljava/util/Date;
    .end local p9    # "gap":J
    :try_start_b
    throw v13
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    .line 308
    .restart local v4    # "sdf_default":Ljava/text/SimpleDateFormat;
    .restart local v5    # "sdf_utc":Ljava/text/SimpleDateFormat;
    .restart local v12    # "fw":Ljava/io/FileWriter;
    .restart local p0    # "this":Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;
    .restart local p1    # "phoneId":I
    .restart local p2    # "sessionId":Ljava/lang/String;
    .restart local p3    # "callId":Ljava/lang/String;
    .restart local p4    # "method":Ljava/lang/String;
    .restart local p5    # "cseq":Ljava/lang/String;
    .restart local p6    # "direction":I
    .restart local p7    # "cmcSendDate":Ljava/util/Date;
    .restart local p8    # "cmcRecvDate":Ljava/util/Date;
    .restart local p9    # "gap":J
    :catchall_1
    move-exception v0

    move-object v14, v0

    :try_start_c
    invoke-virtual {v12}, Ljava/io/FileWriter;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v0

    move-object v15, v0

    :try_start_d
    invoke-virtual {v13, v15}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;
    .end local p1    # "phoneId":I
    .end local p2    # "sessionId":Ljava/lang/String;
    .end local p3    # "callId":Ljava/lang/String;
    .end local p4    # "method":Ljava/lang/String;
    .end local p5    # "cseq":Ljava/lang/String;
    .end local p6    # "direction":I
    .end local p7    # "cmcSendDate":Ljava/util/Date;
    .end local p8    # "cmcRecvDate":Ljava/util/Date;
    .end local p9    # "gap":J
    :goto_3
    throw v14
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_0
    .catchall {:try_start_d .. :try_end_d} :catchall_9

    .end local v12    # "fw":Ljava/io/FileWriter;
    .restart local p0    # "this":Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;
    .restart local p1    # "phoneId":I
    .restart local p2    # "sessionId":Ljava/lang/String;
    .restart local p3    # "callId":Ljava/lang/String;
    .restart local p4    # "method":Ljava/lang/String;
    .restart local p5    # "cseq":Ljava/lang/String;
    .restart local p6    # "direction":I
    .restart local p7    # "cmcSendDate":Ljava/util/Date;
    .restart local p8    # "cmcRecvDate":Ljava/util/Date;
    .restart local p9    # "gap":J
    :catch_0
    move-exception v0

    .line 309
    .local v0, "e":Ljava/lang/Exception;
    :try_start_e
    sget-object v12, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 312
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v4    # "sdf_default":Ljava/text/SimpleDateFormat;
    .end local v5    # "sdf_utc":Ljava/text/SimpleDateFormat;
    :cond_8
    :goto_4
    monitor-exit v3

    .line 315
    goto :goto_c

    .line 312
    :catchall_3
    move-exception v0

    goto :goto_9

    :catchall_4
    move-exception v0

    goto :goto_8

    :catchall_5
    move-exception v0

    goto :goto_7

    :catchall_6
    move-exception v0

    goto :goto_6

    :catchall_7
    move-exception v0

    goto :goto_5

    :catchall_8
    move-exception v0

    move/from16 v6, p1

    :goto_5
    move-object/from16 v7, p2

    :goto_6
    move-object/from16 v8, p3

    :goto_7
    move-object/from16 v9, p4

    :goto_8
    move-object/from16 v10, p5

    :goto_9
    move-object/from16 v11, p8

    :goto_a
    monitor-exit v3
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_9

    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;
    .end local p1    # "phoneId":I
    .end local p2    # "sessionId":Ljava/lang/String;
    .end local p3    # "callId":Ljava/lang/String;
    .end local p4    # "method":Ljava/lang/String;
    .end local p5    # "cseq":Ljava/lang/String;
    .end local p6    # "direction":I
    .end local p7    # "cmcSendDate":Ljava/util/Date;
    .end local p8    # "cmcRecvDate":Ljava/util/Date;
    .end local p9    # "gap":J
    :try_start_f
    throw v0
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_1

    .line 313
    .restart local p0    # "this":Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;
    .restart local p1    # "phoneId":I
    .restart local p2    # "sessionId":Ljava/lang/String;
    .restart local p3    # "callId":Ljava/lang/String;
    .restart local p4    # "method":Ljava/lang/String;
    .restart local p5    # "cseq":Ljava/lang/String;
    .restart local p6    # "direction":I
    .restart local p7    # "cmcSendDate":Ljava/util/Date;
    .restart local p8    # "cmcRecvDate":Ljava/util/Date;
    .restart local p9    # "gap":J
    :catch_1
    move-exception v0

    goto :goto_b

    .line 312
    :catchall_9
    move-exception v0

    goto :goto_a

    .line 313
    :catch_2
    move-exception v0

    move/from16 v6, p1

    move-object/from16 v7, p2

    move-object/from16 v8, p3

    move-object/from16 v9, p4

    move-object/from16 v10, p5

    move-object/from16 v11, p8

    .line 314
    .restart local v0    # "e":Ljava/lang/Exception;
    :goto_b
    sget-object v3, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 316
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_c
    return-void
.end method


# virtual methods
.method public send(Ljava/lang/Object;)Z
    .locals 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 160
    const/4 v0, 0x0

    .line 163
    .local v0, "isSent":Z
    :try_start_0
    instance-of v1, p1, Landroid/os/Bundle;

    if-eqz v1, :cond_1

    .line 164
    sget-boolean v1, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->smIsCmcRegistered:Z

    if-eqz v1, :cond_2

    .line 165
    move-object v1, p1

    check-cast v1, Landroid/os/Bundle;

    .line 166
    .local v1, "b":Landroid/os/Bundle;
    const-string v2, "notifyType"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 167
    .local v2, "notifyType":I
    if-nez v2, :cond_0

    .line 168
    const-string v3, "direction"

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    .line 169
    .local v3, "direction":I
    const-string/jumbo v4, "phoneId"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    .line 170
    .local v4, "phoneId":I
    const-string/jumbo v5, "timestamp"

    invoke-virtual {v1, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 171
    .local v5, "cmcRecvTime":Ljava/lang/String;
    const-string v6, "message"

    invoke-virtual {v1, v6}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 173
    .local v6, "message":Ljava/lang/String;
    invoke-direct {p0, v4, v3, v5, v6}, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->analyze(IILjava/lang/String;Ljava/lang/String;)V

    .line 175
    const/4 v0, 0x1

    .line 177
    .end local v1    # "b":Landroid/os/Bundle;
    .end local v2    # "notifyType":I
    .end local v3    # "direction":I
    .end local v4    # "phoneId":I
    .end local v5    # "cmcRecvTime":Ljava/lang/String;
    .end local v6    # "message":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 178
    :cond_1
    instance-of v1, p1, Landroid/content/Intent;

    if-eqz v1, :cond_2

    .line 179
    move-object v1, p1

    check-cast v1, Landroid/content/Intent;

    .line 180
    .local v1, "intent":Landroid/content/Intent;
    const-string v2, "DebugInfoType"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 181
    .local v2, "debugInfoType":I
    const/16 v4, 0x11

    if-ne v2, v4, :cond_2

    .line 182
    const-string/jumbo v4, "regState"

    invoke-virtual {v1, v4, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v4

    .line 183
    .local v4, "regState":Z
    const-string/jumbo v5, "profileName"

    invoke-virtual {v1, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 184
    .local v5, "profileName":Ljava/lang/String;
    const-string v6, "mdecType"

    invoke-virtual {v1, v6, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    .line 187
    .local v3, "mdecType":I
    invoke-direct {p0, v4, v5, v3}, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->handleRegiEvent(ZLjava/lang/String;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 192
    .end local v1    # "intent":Landroid/content/Intent;
    .end local v2    # "debugInfoType":I
    .end local v3    # "mdecType":I
    .end local v4    # "regState":Z
    .end local v5    # "profileName":Ljava/lang/String;
    :cond_2
    :goto_0
    goto :goto_1

    .line 190
    :catch_0
    move-exception v1

    .line 191
    .local v1, "e":Ljava/lang/Exception;
    sget-object v2, Lcom/sec/internal/ims/imsservice/imslogger/CmcPerformanceMeasure;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 194
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_1
    return v0
.end method
