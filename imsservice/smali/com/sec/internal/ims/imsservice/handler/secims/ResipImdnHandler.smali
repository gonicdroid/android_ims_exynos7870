.class public Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;
.super Landroid/os/Handler;
.source "ResipImdnHandler.java"


# static fields
.field private static final EVENT_IMDN_NOTI:I = 0x2

.field private static final EVENT_IMDN_RESPONSE:I = 0x1

.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final mImdnNotificationRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mImdnResponseRegistransts:Lcom/sec/internal/ims/util/RegistrantList;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 48
    const-class v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;)V
    .locals 3
    .param p1, "looper"    # Landroid/os/Looper;

    .line 57
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 53
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->mImdnNotificationRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 54
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->mImdnResponseRegistransts:Lcom/sec/internal/ims/util/RegistrantList;

    .line 58
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getInstance()Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    move-result-object v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {v0, p0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->registerImdnHandler(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 59
    return-void
.end method

.method private getImdnRecRouteOffsetArray(Lcom/google/flatbuffers/FlatBufferBuilder;Ljava/util/List;I)[I
    .locals 8
    .param p1, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p3, "size"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/flatbuffers/FlatBufferBuilder;",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/im/ImImdnRecRoute;",
            ">;I)[I"
        }
    .end annotation

    .line 110
    .local p2, "imImdnRecRouteList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ImImdnRecRoute;>;"
    new-array v0, p3, [I

    .line 111
    .local v0, "offsetArray":[I
    const/4 v1, 0x0

    .line 112
    .local v1, "i":I
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/ImImdnRecRoute;

    .line 113
    .local v3, "route":Lcom/sec/internal/ims/im/ImImdnRecRoute;
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImImdnRecRoute;->getRecordRouteDispName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v4

    .line 114
    .local v4, "nameOffset":I
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImImdnRecRoute;->getRecordRouteUri()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v5

    .line 116
    .local v5, "uriOffset":I
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnRecRoute;->startImdnRecRoute(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 117
    invoke-static {p1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnRecRoute;->addName(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 118
    invoke-static {p1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnRecRoute;->addUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 119
    add-int/lit8 v6, v1, 0x1

    .end local v1    # "i":I
    .local v6, "i":I
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImdnRecRoute;->endImdnRecRoute(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v7

    aput v7, v0, v1

    .line 120
    .end local v3    # "route":Lcom/sec/internal/ims/im/ImImdnRecRoute;
    .end local v4    # "nameOffset":I
    .end local v5    # "uriOffset":I
    move v1, v6

    goto :goto_0

    .line 121
    .end local v6    # "i":I
    .restart local v1    # "i":I
    :cond_0
    return-object v0
.end method

.method private handleImdnReceivedNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 17
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 283
    move-object/from16 v1, p0

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v0

    const/16 v2, 0x20

    if-eq v0, v2, :cond_0

    .line 284
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleImNotiReceivedNotify(): invalid notify"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 285
    return-void

    .line 288
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImNotificationStatusReceived;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImNotificationStatusReceived;-><init>()V

    move-object/from16 v2, p1

    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImNotificationStatusReceived;

    .line 289
    .local v3, "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImNotificationStatusReceived;
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImNotificationStatusReceived;->status()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImNotificationParam;

    move-result-object v4

    .line 290
    .local v4, "param":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImNotificationParam;
    if-nez v4, :cond_1

    .line 291
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->LOG_TAG:Ljava/lang/String;

    const-string v5, "handleImNotiReceivedNotify(): param is null"

    invoke-static {v0, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 292
    return-void

    .line 297
    :cond_1
    :try_start_0
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImNotificationStatusReceived;->cpimDateTime()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/Iso8601;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    .line 301
    .local v0, "cpimDate":Ljava/util/Date;
    move-object v12, v0

    goto :goto_0

    .line 298
    .end local v0    # "cpimDate":Ljava/util/Date;
    :catch_0
    move-exception v0

    .line 299
    .local v0, "e":Ljava/lang/Exception;
    sget-object v5, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 300
    new-instance v5, Ljava/util/Date;

    invoke-direct {v5}, Ljava/util/Date;-><init>()V

    move-object v0, v5

    move-object v12, v0

    .line 305
    .end local v0    # "e":Ljava/lang/Exception;
    .local v12, "cpimDate":Ljava/util/Date;
    :goto_0
    :try_start_1
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImNotificationParam;->imdnDateTime()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/Iso8601;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/text/ParseException; {:try_start_1 .. :try_end_1} :catch_1

    .line 309
    .local v0, "imdnDate":Ljava/util/Date;
    goto :goto_1

    .line 306
    .end local v0    # "imdnDate":Ljava/util/Date;
    :catch_1
    move-exception v0

    .line 307
    .local v0, "e":Ljava/lang/Exception;
    sget-object v5, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 308
    move-object v0, v12

    .line 311
    .local v0, "imdnDate":Ljava/util/Date;
    :goto_1
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImNotificationStatusReceived;->preferredLineUri()Ljava/lang/String;

    move-result-object v13

    .line 312
    .local v13, "preferredLineUri":Ljava/lang/String;
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImNotificationStatusReceived;->uri()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v14

    .line 313
    .local v14, "remoteUri":Lcom/sec/ims/util/ImsUri;
    if-nez v14, :cond_2

    .line 314
    sget-object v5, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Invalid remote uri, return. uri="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImNotificationStatusReceived;->uri()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 315
    return-void

    .line 318
    :cond_2
    new-instance v15, Lcom/sec/internal/ims/im/event/ImdnNotificationEvent;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImNotificationParam;->imdnMessageId()Ljava/lang/String;

    move-result-object v6

    const/4 v5, 0x0

    .line 319
    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImNotificationParam;->status(I)I

    move-result v5

    invoke-direct {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->translateNotificationType(I)Lcom/sec/internal/ims/im/NotificationStatus;

    move-result-object v9

    .line 320
    const/4 v11, 0x0

    if-eqz v13, :cond_3

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_3

    move-object v10, v11

    goto :goto_2

    .line 321
    :cond_3
    invoke-static {v13}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v5

    move-object v10, v5

    :goto_2
    move-object v5, v15

    move-object v7, v0

    move-object v8, v14

    move-object/from16 v16, v0

    move-object v0, v11

    .end local v0    # "imdnDate":Ljava/util/Date;
    .local v16, "imdnDate":Ljava/util/Date;
    move-object v11, v12

    invoke-direct/range {v5 .. v11}, Lcom/sec/internal/ims/im/event/ImdnNotificationEvent;-><init>(Ljava/lang/String;Ljava/util/Date;Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/NotificationStatus;Lcom/sec/ims/util/ImsUri;Ljava/util/Date;)V

    .line 323
    .local v5, "event":Lcom/sec/internal/ims/im/event/ImdnNotificationEvent;
    sget-object v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "handleImNotiReceivedNotify: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 324
    iget-object v6, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->mImdnNotificationRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v7, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {v7, v0, v5, v0}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 325
    return-void
.end method

.method private handleNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 2
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 79
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notifyid()I

    move-result v0

    const/16 v1, 0x2afe

    if-eq v0, v1, :cond_1

    const/16 v1, 0x2b07

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 85
    :cond_0
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->handleSendImdnResponseNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 86
    goto :goto_0

    .line 81
    :cond_1
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->handleImdnReceivedNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 82
    nop

    .line 91
    :goto_0
    return-void
.end method

.method private handleSendImdnNotificationResponse(Landroid/os/Message;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendImNotiResponse;)V
    .locals 2
    .param p1, "msg"    # Landroid/os/Message;
    .param p2, "response"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendImNotiResponse;

    .line 274
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleSendImdnNotificationResponse()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 275
    invoke-virtual {p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendImNotiResponse;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateImResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v0

    .line 276
    .local v0, "result":Lcom/sec/internal/ims/im/event/Result;
    if-eqz p1, :cond_0

    .line 277
    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 278
    const/4 p1, 0x0

    .line 280
    :cond_0
    return-void
.end method

.method private handleSendImdnResponseNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 8
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 328
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v0

    const/16 v1, 0x23

    if-eq v0, v1, :cond_0

    .line 329
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleSendImdnResponseNotify(): invalid notify"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 330
    return-void

    .line 333
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImdnResponseReceived;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImdnResponseReceived;-><init>()V

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImdnResponseReceived;

    .line 334
    .local v0, "response":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImdnResponseReceived;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImdnResponseReceived;->imError()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateImResult(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImError;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v1

    .line 336
    .local v1, "result":Lcom/sec/internal/ims/im/event/Result;
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 337
    .local v3, "messageIds":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImdnResponseReceived;->imdnMessageIdLength()I

    move-result v5

    if-ge v4, v5, :cond_1

    .line 338
    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ImdnResponseReceived;->imdnMessageId(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 337
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 341
    .end local v4    # "i":I
    :cond_1
    new-instance v4, Lcom/sec/internal/ims/im/event/ImdnResponseReceivedEvent;

    invoke-direct {v4, v1, v3}, Lcom/sec/internal/ims/im/event/ImdnResponseReceivedEvent;-><init>(Lcom/sec/internal/ims/im/event/Result;Ljava/util/Collection;)V

    .line 342
    .local v4, "event":Lcom/sec/internal/ims/im/event/ImdnResponseReceivedEvent;
    sget-object v5, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "handleSendImdnResponseNotify() Event : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 343
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->mImdnResponseRegistransts:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v6, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {v6, v2, v4, v2}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 344
    return-void
.end method

.method private parseStr(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "str"    # Ljava/lang/String;

    .line 378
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

    .line 373
    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lcom/sec/internal/ims/util/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Lcom/sec/internal/ims/util/AsyncResult;

    .line 374
    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    .line 375
    return-void
.end method

.method private sendRequestToStack(Lcom/sec/internal/ims/imsservice/UserAgent;ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V
    .locals 2
    .param p1, "ua"    # Lcom/sec/internal/ims/imsservice/UserAgent;
    .param p2, "id"    # I
    .param p3, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p4, "offset"    # I
    .param p5, "callback"    # Landroid/os/Message;

    .line 365
    if-nez p1, :cond_0

    .line 366
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "sendRequestToStack(): UserAgent not found."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 367
    return-void

    .line 369
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipStackRequest;

    invoke-direct {v0, p2, p3, p4, p5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipStackRequest;-><init>(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->sendRequestToStack(Lcom/sec/internal/ims/imsservice/handler/secims/ResipStackRequest;)V

    .line 370
    return-void
.end method

.method private translateNotificationType(I)Lcom/sec/internal/ims/im/NotificationStatus;
    .locals 1
    .param p1, "status"    # I

    .line 348
    if-eqz p1, :cond_3

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    .line 360
    sget-object v0, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    return-object v0

    .line 356
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/NotificationStatus;->INTERWORKING_MMS:Lcom/sec/internal/ims/im/NotificationStatus;

    return-object v0

    .line 354
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/im/NotificationStatus;->INTERWORKING_SMS:Lcom/sec/internal/ims/im/NotificationStatus;

    return-object v0

    .line 352
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    return-object v0

    .line 350
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    return-object v0
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 64
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 71
    :cond_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    iget-object v0, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->handleNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 72
    goto :goto_0

    .line 66
    :cond_1
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 67
    .local v0, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v1, Landroid/os/Message;

    iget-object v2, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendImNotiResponse;

    invoke-direct {p0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->handleSendImdnNotificationResponse(Landroid/os/Message;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendImNotiResponse;)V

    .line 69
    nop

    .line 76
    .end local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :goto_0
    return-void
.end method

.method registerForImdnNotification(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 94
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->mImdnNotificationRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 95
    return-void
.end method

.method registerForImdnResponse(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 102
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->mImdnResponseRegistransts:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 103
    return-void
.end method

.method sendDispositionNotification(Lcom/sec/internal/ims/im/event/SendImdnParams;II)V
    .locals 30
    .param p1, "params"    # Lcom/sec/internal/ims/im/event/SendImdnParams;
    .param p2, "service"    # I
    .param p3, "sessionHandle"    # I

    .line 125
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move/from16 v9, p2

    move/from16 v10, p3

    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "sendDispositionNotification(): service = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", sessionHandle = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "sendDispositionNotification(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 131
    .local v11, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    const/4 v0, 0x0

    .line 132
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    const/4 v1, 0x1

    if-eqz v9, :cond_2

    const-string v2, "im"

    if-eq v9, v1, :cond_1

    const/4 v3, 0x2

    if-eq v9, v3, :cond_0

    .line 143
    iget-object v3, v8, Lcom/sec/internal/ims/im/event/SendImdnParams;->mOwnImsi:Ljava/lang/String;

    invoke-virtual {v11, v2, v3}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgentByImsi(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    move-object v12, v0

    goto :goto_0

    .line 137
    :cond_0
    iget-object v2, v8, Lcom/sec/internal/ims/im/event/SendImdnParams;->mOwnImsi:Ljava/lang/String;

    const-string v3, "ft"

    invoke-virtual {v11, v3, v2}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgentByImsi(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    .line 138
    move-object v12, v0

    goto :goto_0

    .line 134
    :cond_1
    iget-object v3, v8, Lcom/sec/internal/ims/im/event/SendImdnParams;->mOwnImsi:Ljava/lang/String;

    invoke-virtual {v11, v2, v3}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgentByImsi(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    .line 135
    move-object v12, v0

    goto :goto_0

    .line 140
    :cond_2
    iget-object v2, v8, Lcom/sec/internal/ims/im/event/SendImdnParams;->mOwnImsi:Ljava/lang/String;

    const-string/jumbo v3, "slm"

    invoke-virtual {v11, v3, v2}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgentByImsi(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    .line 141
    move-object v12, v0

    .line 145
    .end local v0    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .local v12, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    :goto_0
    if-nez v12, :cond_4

    .line 146
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "sendDispositionNotification(): UserAgent not found."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 147
    iget-object v0, v8, Lcom/sec/internal/ims/im/event/SendImdnParams;->mCallback:Landroid/os/Message;

    if-eqz v0, :cond_3

    .line 148
    iget-object v0, v8, Lcom/sec/internal/ims/im/event/SendImdnParams;->mCallback:Landroid/os/Message;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    sget-object v2, Lcom/sec/internal/ims/im/event/Result$Type;->ENGINE_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 149
    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v1

    .line 148
    invoke-direct {v7, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 151
    :cond_3
    return-void

    .line 153
    :cond_4
    invoke-virtual {v12}, Lcom/sec/internal/ims/imsservice/UserAgent;->getHandle()I

    move-result v13

    .line 155
    .local v13, "registrationHandle":I
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v2, 0x0

    invoke-direct {v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    move-object v14, v0

    .line 157
    .local v14, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    const/4 v3, -0x1

    .local v3, "conversationIdOffset":I
    const/4 v4, -0x1

    .local v4, "contributionIdOffset":I
    const/4 v5, -0x1

    .line 158
    .local v5, "prefferedLineUriOffset":I
    const/4 v6, -0x1

    .local v6, "deviceIdOffset":I
    const/4 v15, -0x1

    .line 159
    .local v15, "extHeaderOffset":I
    const/16 v16, -0x1

    .local v16, "imNotificationParamOffset":I
    const/16 v17, -0x1

    .local v17, "uriOffset":I
    const/16 v18, -0x1

    .line 162
    .local v18, "cpimDateOffset":I
    :try_start_0
    iget-object v0, v8, Lcom/sec/internal/ims/im/event/SendImdnParams;->mUri:Lcom/sec/ims/util/ImsUri;
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_15

    const-string v19, ""

    if-nez v0, :cond_5

    move-object/from16 v0, v19

    goto :goto_1

    :cond_5
    :try_start_1
    iget-object v0, v8, Lcom/sec/internal/ims/im/event/SendImdnParams;->mUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v0}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v0

    .line 163
    .local v0, "mUri":Ljava/lang/String;
    :goto_1
    invoke-virtual {v14, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v20
    :try_end_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_15

    move/from16 v17, v20

    .line 164
    :try_start_2
    iget-object v2, v8, Lcom/sec/internal/ims/im/event/SendImdnParams;->mConversationId:Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_14

    if-eqz v2, :cond_6

    :try_start_3
    iget-object v2, v8, Lcom/sec/internal/ims/im/event/SendImdnParams;->mConversationId:Ljava/lang/String;
    :try_end_3
    .catch Ljava/lang/NullPointerException; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_2

    .line 219
    .end local v0    # "mUri":Ljava/lang/String;
    :catch_0
    move-exception v0

    move-object/from16 v22, v11

    move-object/from16 v23, v12

    move/from16 v2, v18

    goto/16 :goto_10

    .line 164
    .restart local v0    # "mUri":Ljava/lang/String;
    :cond_6
    move-object/from16 v2, v19

    :goto_2
    :try_start_4
    invoke-virtual {v14, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v2
    :try_end_4
    .catch Ljava/lang/NullPointerException; {:try_start_4 .. :try_end_4} :catch_14

    move v3, v2

    .line 165
    :try_start_5
    iget-object v2, v8, Lcom/sec/internal/ims/im/event/SendImdnParams;->mContributionId:Ljava/lang/String;
    :try_end_5
    .catch Ljava/lang/NullPointerException; {:try_start_5 .. :try_end_5} :catch_13

    if-eqz v2, :cond_7

    :try_start_6
    iget-object v2, v8, Lcom/sec/internal/ims/im/event/SendImdnParams;->mContributionId:Ljava/lang/String;
    :try_end_6
    .catch Ljava/lang/NullPointerException; {:try_start_6 .. :try_end_6} :catch_0

    goto :goto_3

    :cond_7
    move-object/from16 v2, v19

    :goto_3
    :try_start_7
    invoke-virtual {v14, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v2
    :try_end_7
    .catch Ljava/lang/NullPointerException; {:try_start_7 .. :try_end_7} :catch_13

    move v4, v2

    .line 166
    :try_start_8
    iget-object v2, v8, Lcom/sec/internal/ims/im/event/SendImdnParams;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;
    :try_end_8
    .catch Ljava/lang/NullPointerException; {:try_start_8 .. :try_end_8} :catch_12

    if-eqz v2, :cond_8

    :try_start_9
    iget-object v2, v8, Lcom/sec/internal/ims/im/event/SendImdnParams;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v2}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_9
    .catch Ljava/lang/NullPointerException; {:try_start_9 .. :try_end_9} :catch_0

    goto :goto_4

    :cond_8
    move-object/from16 v2, v19

    :goto_4
    :try_start_a
    invoke-virtual {v14, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v2
    :try_end_a
    .catch Ljava/lang/NullPointerException; {:try_start_a .. :try_end_a} :catch_12

    move v5, v2

    .line 167
    :try_start_b
    iget-object v2, v8, Lcom/sec/internal/ims/im/event/SendImdnParams;->mDeviceId:Ljava/lang/String;
    :try_end_b
    .catch Ljava/lang/NullPointerException; {:try_start_b .. :try_end_b} :catch_11

    if-eqz v2, :cond_9

    :try_start_c
    iget-object v2, v8, Lcom/sec/internal/ims/im/event/SendImdnParams;->mDeviceId:Ljava/lang/String;
    :try_end_c
    .catch Ljava/lang/NullPointerException; {:try_start_c .. :try_end_c} :catch_0

    goto :goto_5

    :cond_9
    move-object/from16 v2, v19

    :goto_5
    :try_start_d
    invoke-virtual {v14, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v2
    :try_end_d
    .catch Ljava/lang/NullPointerException; {:try_start_d .. :try_end_d} :catch_11

    move v6, v2

    .line 168
    :try_start_e
    iget-object v2, v8, Lcom/sec/internal/ims/im/event/SendImdnParams;->mCpimDate:Ljava/util/Date;

    invoke-static {v2}, Lcom/sec/internal/ims/util/Iso8601;->formatMillis(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v7, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v2
    :try_end_e
    .catch Ljava/lang/NullPointerException; {:try_start_e .. :try_end_e} :catch_10

    .line 170
    .end local v18    # "cpimDateOffset":I
    .local v2, "cpimDateOffset":I
    :try_start_f
    iget-object v1, v8, Lcom/sec/internal/ims/im/event/SendImdnParams;->mImExtensionMNOHeaders:Ljava/util/Map;
    :try_end_f
    .catch Ljava/lang/NullPointerException; {:try_start_f .. :try_end_f} :catch_f

    if-eqz v1, :cond_b

    :try_start_10
    iget-object v1, v8, Lcom/sec/internal/ims/im/event/SendImdnParams;->mImExtensionMNOHeaders:Ljava/util/Map;

    .line 171
    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_a

    .line 172
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->LOG_TAG:Ljava/lang/String;

    move-object/from16 v21, v0

    .end local v0    # "mUri":Ljava/lang/String;
    .local v21, "mUri":Ljava/lang/String;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_10
    .catch Ljava/lang/NullPointerException; {:try_start_10 .. :try_end_10} :catch_2

    move-object/from16 v22, v11

    .end local v11    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .local v22, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    :try_start_11
    const-string/jumbo v11, "sendDispositionNotification()112312: headers "

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v8, Lcom/sec/internal/ims/im/event/SendImdnParams;->mImExtensionMNOHeaders:Ljava/util/Map;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 174
    iget-object v0, v8, Lcom/sec/internal/ims/im/event/SendImdnParams;->mImExtensionMNOHeaders:Ljava/util/Map;

    invoke-static {v14, v0}, Lcom/sec/internal/ims/translate/ResipTranslatorCollection;->translateStackImExtensionHeaders(Lcom/google/flatbuffers/FlatBufferBuilder;Ljava/util/Map;)I

    move-result v0
    :try_end_11
    .catch Ljava/lang/NullPointerException; {:try_start_11 .. :try_end_11} :catch_1

    move v15, v0

    goto :goto_6

    .line 219
    .end local v21    # "mUri":Ljava/lang/String;
    :catch_1
    move-exception v0

    move-object/from16 v23, v12

    goto/16 :goto_10

    .line 171
    .end local v22    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .restart local v0    # "mUri":Ljava/lang/String;
    .restart local v11    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    :cond_a
    move-object/from16 v21, v0

    move-object/from16 v22, v11

    .end local v0    # "mUri":Ljava/lang/String;
    .end local v11    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .restart local v21    # "mUri":Ljava/lang/String;
    .restart local v22    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    goto :goto_6

    .line 219
    .end local v21    # "mUri":Ljava/lang/String;
    .end local v22    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .restart local v11    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    :catch_2
    move-exception v0

    move-object/from16 v22, v11

    move-object/from16 v23, v12

    .end local v11    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .restart local v22    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    goto/16 :goto_10

    .line 170
    .end local v22    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .restart local v0    # "mUri":Ljava/lang/String;
    .restart local v11    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    :cond_b
    move-object/from16 v21, v0

    move-object/from16 v22, v11

    .line 178
    .end local v0    # "mUri":Ljava/lang/String;
    .end local v11    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .restart local v21    # "mUri":Ljava/lang/String;
    .restart local v22    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    :goto_6
    :try_start_12
    iget-object v0, v8, Lcom/sec/internal/ims/im/event/SendImdnParams;->mImdnDataList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [I

    .line 179
    .local v0, "imdnParams":[I
    const/4 v1, 0x0

    .line 180
    .local v1, "index":I
    iget-object v11, v8, Lcom/sec/internal/ims/im/event/SendImdnParams;->mImdnDataList:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_7
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v18
    :try_end_12
    .catch Ljava/lang/NullPointerException; {:try_start_12 .. :try_end_12} :catch_e

    if-eqz v18, :cond_11

    :try_start_13
    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Lcom/sec/internal/ims/im/event/SendImdnParams$ImdnData;
    :try_end_13
    .catch Ljava/lang/NullPointerException; {:try_start_13 .. :try_end_13} :catch_c

    move-object/from16 v23, v18

    .line 181
    .local v23, "imdnData":Lcom/sec/internal/ims/im/event/SendImdnParams$ImdnData;
    const/16 v18, -0x1

    .line 182
    .local v18, "imdnRecRouteVectorOffset":I
    move-object/from16 v24, v11

    move-object/from16 v11, v23

    move-object/from16 v23, v12

    .end local v12    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .local v11, "imdnData":Lcom/sec/internal/ims/im/event/SendImdnParams$ImdnData;
    .local v23, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    :try_start_14
    iget-object v12, v11, Lcom/sec/internal/ims/im/event/SendImdnParams$ImdnData;->mImdnRecRouteList:Ljava/util/List;
    :try_end_14
    .catch Ljava/lang/NullPointerException; {:try_start_14 .. :try_end_14} :catch_b

    if-eqz v12, :cond_c

    .line 183
    :try_start_15
    iget-object v12, v11, Lcom/sec/internal/ims/im/event/SendImdnParams$ImdnData;->mImdnRecRouteList:Ljava/util/List;
    :try_end_15
    .catch Ljava/lang/NullPointerException; {:try_start_15 .. :try_end_15} :catch_4

    move/from16 v25, v15

    .end local v15    # "extHeaderOffset":I
    .local v25, "extHeaderOffset":I
    :try_start_16
    iget-object v15, v11, Lcom/sec/internal/ims/im/event/SendImdnParams$ImdnData;->mImdnRecRouteList:Ljava/util/List;

    .line 184
    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v15

    .line 183
    invoke-direct {v7, v14, v12, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->getImdnRecRouteOffsetArray(Lcom/google/flatbuffers/FlatBufferBuilder;Ljava/util/List;I)[I

    move-result-object v12

    .line 185
    .local v12, "imdnRecRouteOffset":[I
    invoke-static {v14, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImNotificationParam;->createImdnRecRouteVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v15
    :try_end_16
    .catch Ljava/lang/NullPointerException; {:try_start_16 .. :try_end_16} :catch_3

    move/from16 v18, v15

    move/from16 v12, v18

    goto :goto_8

    .line 219
    .end local v0    # "imdnParams":[I
    .end local v1    # "index":I
    .end local v11    # "imdnData":Lcom/sec/internal/ims/im/event/SendImdnParams$ImdnData;
    .end local v12    # "imdnRecRouteOffset":[I
    .end local v18    # "imdnRecRouteVectorOffset":I
    .end local v21    # "mUri":Ljava/lang/String;
    :catch_3
    move-exception v0

    move/from16 v15, v25

    goto/16 :goto_10

    .end local v25    # "extHeaderOffset":I
    .restart local v15    # "extHeaderOffset":I
    :catch_4
    move-exception v0

    move/from16 v25, v15

    .end local v15    # "extHeaderOffset":I
    .restart local v25    # "extHeaderOffset":I
    goto/16 :goto_10

    .line 182
    .end local v25    # "extHeaderOffset":I
    .restart local v0    # "imdnParams":[I
    .restart local v1    # "index":I
    .restart local v11    # "imdnData":Lcom/sec/internal/ims/im/event/SendImdnParams$ImdnData;
    .restart local v15    # "extHeaderOffset":I
    .restart local v18    # "imdnRecRouteVectorOffset":I
    .restart local v21    # "mUri":Ljava/lang/String;
    :cond_c
    move/from16 v25, v15

    .end local v15    # "extHeaderOffset":I
    .restart local v25    # "extHeaderOffset":I
    move/from16 v12, v18

    .line 187
    .end local v18    # "imdnRecRouteVectorOffset":I
    .local v12, "imdnRecRouteVectorOffset":I
    :goto_8
    :try_start_17
    iget-object v15, v11, Lcom/sec/internal/ims/im/event/SendImdnParams$ImdnData;->mImdnId:Ljava/lang/String;

    invoke-direct {v7, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v15
    :try_end_17
    .catch Ljava/lang/NullPointerException; {:try_start_17 .. :try_end_17} :catch_a

    .line 188
    .local v15, "msgIdOffset":I
    move/from16 v26, v6

    .end local v6    # "deviceIdOffset":I
    .local v26, "deviceIdOffset":I
    :try_start_18
    iget-object v6, v11, Lcom/sec/internal/ims/im/event/SendImdnParams$ImdnData;->mImdnDate:Ljava/util/Date;

    invoke-static {v6}, Lcom/sec/internal/ims/util/Iso8601;->formatMillis(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v7, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v14, v6}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v6
    :try_end_18
    .catch Ljava/lang/NullPointerException; {:try_start_18 .. :try_end_18} :catch_9

    .line 189
    .local v6, "imdnDateOffset":I
    const/16 v18, -0x1

    .line 190
    .local v18, "imdnOriginalToOffset":I
    move/from16 v27, v5

    .end local v5    # "prefferedLineUriOffset":I
    .local v27, "prefferedLineUriOffset":I
    :try_start_19
    iget-object v5, v11, Lcom/sec/internal/ims/im/event/SendImdnParams$ImdnData;->mImdnOriginalTo:Ljava/lang/String;
    :try_end_19
    .catch Ljava/lang/NullPointerException; {:try_start_19 .. :try_end_19} :catch_8

    if-eqz v5, :cond_d

    .line 191
    :try_start_1a
    iget-object v5, v11, Lcom/sec/internal/ims/im/event/SendImdnParams$ImdnData;->mImdnOriginalTo:Ljava/lang/String;

    invoke-direct {v7, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v14, v5}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v5
    :try_end_1a
    .catch Ljava/lang/NullPointerException; {:try_start_1a .. :try_end_1a} :catch_5

    move/from16 v18, v5

    goto :goto_9

    .line 219
    .end local v0    # "imdnParams":[I
    .end local v1    # "index":I
    .end local v6    # "imdnDateOffset":I
    .end local v11    # "imdnData":Lcom/sec/internal/ims/im/event/SendImdnParams$ImdnData;
    .end local v12    # "imdnRecRouteVectorOffset":I
    .end local v15    # "msgIdOffset":I
    .end local v18    # "imdnOriginalToOffset":I
    .end local v21    # "mUri":Ljava/lang/String;
    :catch_5
    move-exception v0

    move/from16 v15, v25

    move/from16 v6, v26

    move/from16 v5, v27

    goto/16 :goto_10

    .line 190
    .restart local v0    # "imdnParams":[I
    .restart local v1    # "index":I
    .restart local v6    # "imdnDateOffset":I
    .restart local v11    # "imdnData":Lcom/sec/internal/ims/im/event/SendImdnParams$ImdnData;
    .restart local v12    # "imdnRecRouteVectorOffset":I
    .restart local v15    # "msgIdOffset":I
    .restart local v18    # "imdnOriginalToOffset":I
    .restart local v21    # "mUri":Ljava/lang/String;
    :cond_d
    move/from16 v5, v18

    .line 194
    .end local v18    # "imdnOriginalToOffset":I
    .local v5, "imdnOriginalToOffset":I
    :goto_9
    move/from16 v28, v4

    const/4 v7, 0x1

    .end local v4    # "contributionIdOffset":I
    .local v28, "contributionIdOffset":I
    :try_start_1b
    new-array v4, v7, [I

    .line 195
    iget-object v7, v11, Lcom/sec/internal/ims/im/event/SendImdnParams$ImdnData;->mStatus:Lcom/sec/internal/ims/im/NotificationStatus;
    :try_end_1b
    .catch Ljava/lang/NullPointerException; {:try_start_1b .. :try_end_1b} :catch_7

    move/from16 v29, v3

    .end local v3    # "conversationIdOffset":I
    .local v29, "conversationIdOffset":I
    :try_start_1c
    sget-object v3, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    if-ne v7, v3, :cond_e

    .line 196
    const/4 v3, 0x1

    goto :goto_a

    .line 197
    :cond_e
    const/4 v3, 0x0

    :goto_a
    const/4 v7, 0x0

    aput v3, v4, v7

    move-object v3, v4

    .line 199
    .local v3, "statusData":[I
    invoke-static {v14, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImNotificationParam;->createStatusVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v4

    .line 201
    .local v4, "statusOffset":I
    invoke-static {v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImNotificationParam;->startImNotificationParam(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 202
    invoke-static {v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImNotificationParam;->addImdnMessageId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 203
    invoke-static {v14, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImNotificationParam;->addStatus(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 204
    invoke-static {v14, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImNotificationParam;->addImdnDateTime(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 206
    iget-object v7, v11, Lcom/sec/internal/ims/im/event/SendImdnParams$ImdnData;->mImdnRecRouteList:Ljava/util/List;

    if-eqz v7, :cond_f

    .line 207
    invoke-static {v14, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImNotificationParam;->addImdnRecRoute(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 210
    :cond_f
    iget-object v7, v11, Lcom/sec/internal/ims/im/event/SendImdnParams$ImdnData;->mImdnOriginalTo:Ljava/lang/String;

    if-eqz v7, :cond_10

    .line 211
    invoke-static {v14, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImNotificationParam;->addImdnOriginalTo(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 214
    :cond_10
    add-int/lit8 v7, v1, 0x1

    .end local v1    # "index":I
    .local v7, "index":I
    invoke-static {v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ImNotificationParam;->endImNotificationParam(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v18

    aput v18, v0, v1
    :try_end_1c
    .catch Ljava/lang/NullPointerException; {:try_start_1c .. :try_end_1c} :catch_6

    .line 215
    .end local v3    # "statusData":[I
    .end local v4    # "statusOffset":I
    .end local v5    # "imdnOriginalToOffset":I
    .end local v6    # "imdnDateOffset":I
    .end local v11    # "imdnData":Lcom/sec/internal/ims/im/event/SendImdnParams$ImdnData;
    .end local v12    # "imdnRecRouteVectorOffset":I
    .end local v15    # "msgIdOffset":I
    move v1, v7

    move-object/from16 v12, v23

    move-object/from16 v11, v24

    move/from16 v15, v25

    move/from16 v6, v26

    move/from16 v5, v27

    move/from16 v4, v28

    move/from16 v3, v29

    move-object/from16 v7, p0

    goto/16 :goto_7

    .line 219
    .end local v0    # "imdnParams":[I
    .end local v7    # "index":I
    .end local v21    # "mUri":Ljava/lang/String;
    :catch_6
    move-exception v0

    move-object/from16 v7, p0

    move/from16 v15, v25

    move/from16 v6, v26

    move/from16 v5, v27

    move/from16 v4, v28

    move/from16 v3, v29

    goto/16 :goto_10

    .end local v29    # "conversationIdOffset":I
    .local v3, "conversationIdOffset":I
    :catch_7
    move-exception v0

    move/from16 v29, v3

    move-object/from16 v7, p0

    move/from16 v15, v25

    move/from16 v6, v26

    move/from16 v5, v27

    move/from16 v4, v28

    .end local v3    # "conversationIdOffset":I
    .restart local v29    # "conversationIdOffset":I
    goto/16 :goto_10

    .end local v28    # "contributionIdOffset":I
    .end local v29    # "conversationIdOffset":I
    .restart local v3    # "conversationIdOffset":I
    .local v4, "contributionIdOffset":I
    :catch_8
    move-exception v0

    move/from16 v29, v3

    move/from16 v28, v4

    move-object/from16 v7, p0

    move/from16 v15, v25

    move/from16 v6, v26

    move/from16 v5, v27

    .end local v3    # "conversationIdOffset":I
    .end local v4    # "contributionIdOffset":I
    .restart local v28    # "contributionIdOffset":I
    .restart local v29    # "conversationIdOffset":I
    goto/16 :goto_10

    .end local v27    # "prefferedLineUriOffset":I
    .end local v28    # "contributionIdOffset":I
    .end local v29    # "conversationIdOffset":I
    .restart local v3    # "conversationIdOffset":I
    .restart local v4    # "contributionIdOffset":I
    .local v5, "prefferedLineUriOffset":I
    :catch_9
    move-exception v0

    move/from16 v29, v3

    move/from16 v28, v4

    move/from16 v27, v5

    move-object/from16 v7, p0

    move/from16 v15, v25

    move/from16 v6, v26

    .end local v3    # "conversationIdOffset":I
    .end local v4    # "contributionIdOffset":I
    .end local v5    # "prefferedLineUriOffset":I
    .restart local v27    # "prefferedLineUriOffset":I
    .restart local v28    # "contributionIdOffset":I
    .restart local v29    # "conversationIdOffset":I
    goto/16 :goto_10

    .end local v26    # "deviceIdOffset":I
    .end local v27    # "prefferedLineUriOffset":I
    .end local v28    # "contributionIdOffset":I
    .end local v29    # "conversationIdOffset":I
    .restart local v3    # "conversationIdOffset":I
    .restart local v4    # "contributionIdOffset":I
    .restart local v5    # "prefferedLineUriOffset":I
    .local v6, "deviceIdOffset":I
    :catch_a
    move-exception v0

    move/from16 v29, v3

    move/from16 v28, v4

    move/from16 v27, v5

    move/from16 v26, v6

    move-object/from16 v7, p0

    move/from16 v15, v25

    .end local v3    # "conversationIdOffset":I
    .end local v4    # "contributionIdOffset":I
    .end local v5    # "prefferedLineUriOffset":I
    .end local v6    # "deviceIdOffset":I
    .restart local v26    # "deviceIdOffset":I
    .restart local v27    # "prefferedLineUriOffset":I
    .restart local v28    # "contributionIdOffset":I
    .restart local v29    # "conversationIdOffset":I
    goto/16 :goto_10

    .end local v25    # "extHeaderOffset":I
    .end local v26    # "deviceIdOffset":I
    .end local v27    # "prefferedLineUriOffset":I
    .end local v28    # "contributionIdOffset":I
    .end local v29    # "conversationIdOffset":I
    .restart local v3    # "conversationIdOffset":I
    .restart local v4    # "contributionIdOffset":I
    .restart local v5    # "prefferedLineUriOffset":I
    .restart local v6    # "deviceIdOffset":I
    .local v15, "extHeaderOffset":I
    :catch_b
    move-exception v0

    move/from16 v29, v3

    move/from16 v28, v4

    move/from16 v27, v5

    move/from16 v26, v6

    move/from16 v25, v15

    move-object/from16 v7, p0

    .end local v3    # "conversationIdOffset":I
    .end local v4    # "contributionIdOffset":I
    .end local v5    # "prefferedLineUriOffset":I
    .end local v6    # "deviceIdOffset":I
    .end local v15    # "extHeaderOffset":I
    .restart local v25    # "extHeaderOffset":I
    .restart local v26    # "deviceIdOffset":I
    .restart local v27    # "prefferedLineUriOffset":I
    .restart local v28    # "contributionIdOffset":I
    .restart local v29    # "conversationIdOffset":I
    goto/16 :goto_10

    .end local v23    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .end local v25    # "extHeaderOffset":I
    .end local v26    # "deviceIdOffset":I
    .end local v27    # "prefferedLineUriOffset":I
    .end local v28    # "contributionIdOffset":I
    .end local v29    # "conversationIdOffset":I
    .restart local v3    # "conversationIdOffset":I
    .restart local v4    # "contributionIdOffset":I
    .restart local v5    # "prefferedLineUriOffset":I
    .restart local v6    # "deviceIdOffset":I
    .local v12, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .restart local v15    # "extHeaderOffset":I
    :catch_c
    move-exception v0

    move/from16 v29, v3

    move/from16 v28, v4

    move/from16 v27, v5

    move/from16 v26, v6

    move-object/from16 v23, v12

    move/from16 v25, v15

    move-object/from16 v7, p0

    .end local v3    # "conversationIdOffset":I
    .end local v4    # "contributionIdOffset":I
    .end local v5    # "prefferedLineUriOffset":I
    .end local v6    # "deviceIdOffset":I
    .end local v12    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .end local v15    # "extHeaderOffset":I
    .restart local v23    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .restart local v25    # "extHeaderOffset":I
    .restart local v26    # "deviceIdOffset":I
    .restart local v27    # "prefferedLineUriOffset":I
    .restart local v28    # "contributionIdOffset":I
    .restart local v29    # "conversationIdOffset":I
    goto/16 :goto_10

    .line 217
    .end local v23    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .end local v25    # "extHeaderOffset":I
    .end local v26    # "deviceIdOffset":I
    .end local v27    # "prefferedLineUriOffset":I
    .end local v28    # "contributionIdOffset":I
    .end local v29    # "conversationIdOffset":I
    .restart local v0    # "imdnParams":[I
    .restart local v1    # "index":I
    .restart local v3    # "conversationIdOffset":I
    .restart local v4    # "contributionIdOffset":I
    .restart local v5    # "prefferedLineUriOffset":I
    .restart local v6    # "deviceIdOffset":I
    .restart local v12    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .restart local v15    # "extHeaderOffset":I
    .restart local v21    # "mUri":Ljava/lang/String;
    :cond_11
    move/from16 v29, v3

    move/from16 v28, v4

    move/from16 v27, v5

    move/from16 v26, v6

    move-object/from16 v23, v12

    move/from16 v25, v15

    .end local v3    # "conversationIdOffset":I
    .end local v4    # "contributionIdOffset":I
    .end local v5    # "prefferedLineUriOffset":I
    .end local v6    # "deviceIdOffset":I
    .end local v12    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .end local v15    # "extHeaderOffset":I
    .restart local v23    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .restart local v25    # "extHeaderOffset":I
    .restart local v26    # "deviceIdOffset":I
    .restart local v27    # "prefferedLineUriOffset":I
    .restart local v28    # "contributionIdOffset":I
    .restart local v29    # "conversationIdOffset":I
    :try_start_1d
    invoke-static {v14, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendImNotificationStatus;->createNotificationsVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I

    move-result v3
    :try_end_1d
    .catch Ljava/lang/NullPointerException; {:try_start_1d .. :try_end_1d} :catch_d

    move v0, v3

    .line 226
    .end local v1    # "index":I
    .end local v16    # "imNotificationParamOffset":I
    .end local v21    # "mUri":Ljava/lang/String;
    .local v0, "imNotificationParamOffset":I
    nop

    .line 227
    invoke-static {v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendImNotificationStatus;->startRequestSendImNotificationStatus(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 228
    int-to-long v3, v10

    invoke-static {v14, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendImNotificationStatus;->addSessionId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 229
    invoke-static {v14, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendImNotificationStatus;->addNotifications(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 230
    int-to-long v3, v13

    invoke-static {v14, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendImNotificationStatus;->addRegistrationHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 231
    move/from16 v7, v17

    .end local v17    # "uriOffset":I
    .local v7, "uriOffset":I
    invoke-static {v14, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendImNotificationStatus;->addUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 232
    invoke-static {v14, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendImNotificationStatus;->addService(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 233
    invoke-static {v14, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendImNotificationStatus;->addCpimDateTime(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 235
    iget-object v1, v8, Lcom/sec/internal/ims/im/event/SendImdnParams;->mConversationId:Ljava/lang/String;

    if-eqz v1, :cond_12

    .line 236
    move/from16 v3, v29

    .end local v29    # "conversationIdOffset":I
    .restart local v3    # "conversationIdOffset":I
    invoke-static {v14, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendImNotificationStatus;->addConversationId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    goto :goto_b

    .line 235
    .end local v3    # "conversationIdOffset":I
    .restart local v29    # "conversationIdOffset":I
    :cond_12
    move/from16 v3, v29

    .line 239
    .end local v29    # "conversationIdOffset":I
    .restart local v3    # "conversationIdOffset":I
    :goto_b
    iget-object v1, v8, Lcom/sec/internal/ims/im/event/SendImdnParams;->mContributionId:Ljava/lang/String;

    if-eqz v1, :cond_13

    .line 240
    move/from16 v4, v28

    .end local v28    # "contributionIdOffset":I
    .restart local v4    # "contributionIdOffset":I
    invoke-static {v14, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendImNotificationStatus;->addContributionId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    goto :goto_c

    .line 239
    .end local v4    # "contributionIdOffset":I
    .restart local v28    # "contributionIdOffset":I
    :cond_13
    move/from16 v4, v28

    .line 243
    .end local v28    # "contributionIdOffset":I
    .restart local v4    # "contributionIdOffset":I
    :goto_c
    iget-object v1, v8, Lcom/sec/internal/ims/im/event/SendImdnParams;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    if-eqz v1, :cond_14

    .line 244
    move/from16 v5, v27

    .end local v27    # "prefferedLineUriOffset":I
    .restart local v5    # "prefferedLineUriOffset":I
    invoke-static {v14, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendImNotificationStatus;->addPreferredLineUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    goto :goto_d

    .line 243
    .end local v5    # "prefferedLineUriOffset":I
    .restart local v27    # "prefferedLineUriOffset":I
    :cond_14
    move/from16 v5, v27

    .line 247
    .end local v27    # "prefferedLineUriOffset":I
    .restart local v5    # "prefferedLineUriOffset":I
    :goto_d
    iget-object v1, v8, Lcom/sec/internal/ims/im/event/SendImdnParams;->mDeviceId:Ljava/lang/String;

    if-eqz v1, :cond_15

    .line 248
    move/from16 v6, v26

    .end local v26    # "deviceIdOffset":I
    .restart local v6    # "deviceIdOffset":I
    invoke-static {v14, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendImNotificationStatus;->addDeviceId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    goto :goto_e

    .line 247
    .end local v6    # "deviceIdOffset":I
    .restart local v26    # "deviceIdOffset":I
    :cond_15
    move/from16 v6, v26

    .line 251
    .end local v26    # "deviceIdOffset":I
    .restart local v6    # "deviceIdOffset":I
    :goto_e
    iget-object v1, v8, Lcom/sec/internal/ims/im/event/SendImdnParams;->mImExtensionMNOHeaders:Ljava/util/Map;

    if-eqz v1, :cond_17

    iget-object v1, v8, Lcom/sec/internal/ims/im/event/SendImdnParams;->mImExtensionMNOHeaders:Ljava/util/Map;

    .line 252
    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_16

    .line 253
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v12, "sendDispositionNotification(): headers "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v8, Lcom/sec/internal/ims/im/event/SendImdnParams;->mImExtensionMNOHeaders:Ljava/util/Map;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v1, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 256
    move/from16 v15, v25

    .end local v25    # "extHeaderOffset":I
    .restart local v15    # "extHeaderOffset":I
    invoke-static {v14, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendImNotificationStatus;->addExtension(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    goto :goto_f

    .line 252
    .end local v15    # "extHeaderOffset":I
    .restart local v25    # "extHeaderOffset":I
    :cond_16
    move/from16 v15, v25

    .end local v25    # "extHeaderOffset":I
    .restart local v15    # "extHeaderOffset":I
    goto :goto_f

    .line 251
    .end local v15    # "extHeaderOffset":I
    .restart local v25    # "extHeaderOffset":I
    :cond_17
    move/from16 v15, v25

    .line 258
    .end local v25    # "extHeaderOffset":I
    .restart local v15    # "extHeaderOffset":I
    :goto_f
    iget-boolean v1, v8, Lcom/sec/internal/ims/im/event/SendImdnParams;->mIsGroupChat:Z

    invoke-static {v14, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendImNotificationStatus;->addIsGroupChat(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 260
    invoke-static {v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestSendImNotificationStatus;->endRequestSendImNotificationStatus(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v11

    .line 263
    .local v11, "requestSendImNotificationStatusOffset":I
    invoke-static {v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 264
    const/16 v1, 0x1fa

    invoke-static {v14, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 265
    const/16 v1, 0x2d

    invoke-static {v14, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 266
    invoke-static {v14, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 267
    invoke-static {v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v12

    .line 269
    .local v12, "offset":I
    const/16 v16, 0x1fa

    iget-object v1, v8, Lcom/sec/internal/ims/im/event/SendImdnParams;->mCallback:Landroid/os/Message;

    .line 270
    move/from16 v17, v0

    move/from16 v29, v3

    const/4 v0, 0x1

    move-object/from16 v3, p0

    .end local v0    # "imNotificationParamOffset":I
    .end local v3    # "conversationIdOffset":I
    .local v17, "imNotificationParamOffset":I
    .restart local v29    # "conversationIdOffset":I
    invoke-virtual {v3, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 269
    move-object/from16 v1, p0

    move/from16 v18, v2

    .end local v2    # "cpimDateOffset":I
    .local v18, "cpimDateOffset":I
    move-object/from16 v2, v23

    move/from16 v19, v7

    move/from16 v20, v29

    move-object v7, v3

    .end local v7    # "uriOffset":I
    .end local v29    # "conversationIdOffset":I
    .local v19, "uriOffset":I
    .local v20, "conversationIdOffset":I
    move/from16 v3, v16

    move/from16 v21, v4

    .end local v4    # "contributionIdOffset":I
    .local v21, "contributionIdOffset":I
    move-object v4, v14

    move/from16 v24, v5

    .end local v5    # "prefferedLineUriOffset":I
    .local v24, "prefferedLineUriOffset":I
    move v5, v12

    move/from16 v25, v6

    .end local v6    # "deviceIdOffset":I
    .local v25, "deviceIdOffset":I
    move-object v6, v0

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->sendRequestToStack(Lcom/sec/internal/ims/imsservice/UserAgent;ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 271
    return-void

    .line 219
    .end local v11    # "requestSendImNotificationStatusOffset":I
    .end local v12    # "offset":I
    .end local v15    # "extHeaderOffset":I
    .end local v18    # "cpimDateOffset":I
    .end local v19    # "uriOffset":I
    .end local v20    # "conversationIdOffset":I
    .end local v21    # "contributionIdOffset":I
    .end local v24    # "prefferedLineUriOffset":I
    .restart local v2    # "cpimDateOffset":I
    .restart local v16    # "imNotificationParamOffset":I
    .local v17, "uriOffset":I
    .local v25, "extHeaderOffset":I
    .restart local v26    # "deviceIdOffset":I
    .restart local v27    # "prefferedLineUriOffset":I
    .restart local v28    # "contributionIdOffset":I
    .restart local v29    # "conversationIdOffset":I
    :catch_d
    move-exception v0

    move-object/from16 v7, p0

    move/from16 v18, v2

    move/from16 v19, v17

    move/from16 v15, v25

    move/from16 v25, v26

    move/from16 v24, v27

    move/from16 v21, v28

    move/from16 v20, v29

    move/from16 v3, v20

    move/from16 v4, v21

    move/from16 v5, v24

    move/from16 v6, v25

    .end local v2    # "cpimDateOffset":I
    .end local v17    # "uriOffset":I
    .end local v26    # "deviceIdOffset":I
    .end local v27    # "prefferedLineUriOffset":I
    .end local v28    # "contributionIdOffset":I
    .end local v29    # "conversationIdOffset":I
    .restart local v15    # "extHeaderOffset":I
    .restart local v18    # "cpimDateOffset":I
    .restart local v19    # "uriOffset":I
    .restart local v20    # "conversationIdOffset":I
    .restart local v21    # "contributionIdOffset":I
    .restart local v24    # "prefferedLineUriOffset":I
    .local v25, "deviceIdOffset":I
    goto/16 :goto_10

    .end local v18    # "cpimDateOffset":I
    .end local v19    # "uriOffset":I
    .end local v20    # "conversationIdOffset":I
    .end local v21    # "contributionIdOffset":I
    .end local v23    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .end local v24    # "prefferedLineUriOffset":I
    .end local v25    # "deviceIdOffset":I
    .restart local v2    # "cpimDateOffset":I
    .restart local v3    # "conversationIdOffset":I
    .restart local v4    # "contributionIdOffset":I
    .restart local v5    # "prefferedLineUriOffset":I
    .restart local v6    # "deviceIdOffset":I
    .local v12, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .restart local v17    # "uriOffset":I
    :catch_e
    move-exception v0

    move/from16 v18, v2

    move/from16 v20, v3

    move/from16 v21, v4

    move/from16 v24, v5

    move/from16 v25, v6

    move-object/from16 v23, v12

    move/from16 v19, v17

    .end local v2    # "cpimDateOffset":I
    .end local v3    # "conversationIdOffset":I
    .end local v4    # "contributionIdOffset":I
    .end local v5    # "prefferedLineUriOffset":I
    .end local v6    # "deviceIdOffset":I
    .end local v12    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .end local v17    # "uriOffset":I
    .restart local v18    # "cpimDateOffset":I
    .restart local v19    # "uriOffset":I
    .restart local v20    # "conversationIdOffset":I
    .restart local v21    # "contributionIdOffset":I
    .restart local v23    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .restart local v24    # "prefferedLineUriOffset":I
    .restart local v25    # "deviceIdOffset":I
    goto/16 :goto_10

    .end local v18    # "cpimDateOffset":I
    .end local v19    # "uriOffset":I
    .end local v20    # "conversationIdOffset":I
    .end local v21    # "contributionIdOffset":I
    .end local v22    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .end local v23    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .end local v24    # "prefferedLineUriOffset":I
    .end local v25    # "deviceIdOffset":I
    .restart local v2    # "cpimDateOffset":I
    .restart local v3    # "conversationIdOffset":I
    .restart local v4    # "contributionIdOffset":I
    .restart local v5    # "prefferedLineUriOffset":I
    .restart local v6    # "deviceIdOffset":I
    .local v11, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .restart local v12    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .restart local v17    # "uriOffset":I
    :catch_f
    move-exception v0

    move/from16 v18, v2

    move/from16 v20, v3

    move/from16 v21, v4

    move/from16 v24, v5

    move/from16 v25, v6

    move-object/from16 v22, v11

    move-object/from16 v23, v12

    move/from16 v19, v17

    .end local v2    # "cpimDateOffset":I
    .end local v3    # "conversationIdOffset":I
    .end local v4    # "contributionIdOffset":I
    .end local v5    # "prefferedLineUriOffset":I
    .end local v6    # "deviceIdOffset":I
    .end local v11    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .end local v12    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .end local v17    # "uriOffset":I
    .restart local v18    # "cpimDateOffset":I
    .restart local v19    # "uriOffset":I
    .restart local v20    # "conversationIdOffset":I
    .restart local v21    # "contributionIdOffset":I
    .restart local v22    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .restart local v23    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .restart local v24    # "prefferedLineUriOffset":I
    .restart local v25    # "deviceIdOffset":I
    goto :goto_10

    .end local v19    # "uriOffset":I
    .end local v20    # "conversationIdOffset":I
    .end local v21    # "contributionIdOffset":I
    .end local v22    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .end local v23    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .end local v24    # "prefferedLineUriOffset":I
    .end local v25    # "deviceIdOffset":I
    .restart local v3    # "conversationIdOffset":I
    .restart local v4    # "contributionIdOffset":I
    .restart local v5    # "prefferedLineUriOffset":I
    .restart local v6    # "deviceIdOffset":I
    .restart local v11    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .restart local v12    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .restart local v17    # "uriOffset":I
    :catch_10
    move-exception v0

    move/from16 v20, v3

    move/from16 v21, v4

    move/from16 v24, v5

    move/from16 v25, v6

    move-object/from16 v22, v11

    move-object/from16 v23, v12

    move/from16 v19, v17

    move/from16 v2, v18

    .end local v3    # "conversationIdOffset":I
    .end local v4    # "contributionIdOffset":I
    .end local v5    # "prefferedLineUriOffset":I
    .end local v6    # "deviceIdOffset":I
    .end local v11    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .end local v12    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .end local v17    # "uriOffset":I
    .restart local v19    # "uriOffset":I
    .restart local v20    # "conversationIdOffset":I
    .restart local v21    # "contributionIdOffset":I
    .restart local v22    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .restart local v23    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .restart local v24    # "prefferedLineUriOffset":I
    .restart local v25    # "deviceIdOffset":I
    goto :goto_10

    .end local v19    # "uriOffset":I
    .end local v20    # "conversationIdOffset":I
    .end local v21    # "contributionIdOffset":I
    .end local v22    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .end local v23    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .end local v24    # "prefferedLineUriOffset":I
    .end local v25    # "deviceIdOffset":I
    .restart local v3    # "conversationIdOffset":I
    .restart local v4    # "contributionIdOffset":I
    .restart local v5    # "prefferedLineUriOffset":I
    .restart local v6    # "deviceIdOffset":I
    .restart local v11    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .restart local v12    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .restart local v17    # "uriOffset":I
    :catch_11
    move-exception v0

    move/from16 v20, v3

    move/from16 v21, v4

    move/from16 v24, v5

    move-object/from16 v22, v11

    move-object/from16 v23, v12

    move/from16 v19, v17

    move/from16 v2, v18

    .end local v3    # "conversationIdOffset":I
    .end local v4    # "contributionIdOffset":I
    .end local v5    # "prefferedLineUriOffset":I
    .end local v11    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .end local v12    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .end local v17    # "uriOffset":I
    .restart local v19    # "uriOffset":I
    .restart local v20    # "conversationIdOffset":I
    .restart local v21    # "contributionIdOffset":I
    .restart local v22    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .restart local v23    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .restart local v24    # "prefferedLineUriOffset":I
    goto :goto_10

    .end local v19    # "uriOffset":I
    .end local v20    # "conversationIdOffset":I
    .end local v21    # "contributionIdOffset":I
    .end local v22    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .end local v23    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .end local v24    # "prefferedLineUriOffset":I
    .restart local v3    # "conversationIdOffset":I
    .restart local v4    # "contributionIdOffset":I
    .restart local v5    # "prefferedLineUriOffset":I
    .restart local v11    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .restart local v12    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .restart local v17    # "uriOffset":I
    :catch_12
    move-exception v0

    move/from16 v20, v3

    move/from16 v21, v4

    move-object/from16 v22, v11

    move-object/from16 v23, v12

    move/from16 v19, v17

    move/from16 v2, v18

    .end local v3    # "conversationIdOffset":I
    .end local v4    # "contributionIdOffset":I
    .end local v11    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .end local v12    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .end local v17    # "uriOffset":I
    .restart local v19    # "uriOffset":I
    .restart local v20    # "conversationIdOffset":I
    .restart local v21    # "contributionIdOffset":I
    .restart local v22    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .restart local v23    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    goto :goto_10

    .end local v19    # "uriOffset":I
    .end local v20    # "conversationIdOffset":I
    .end local v21    # "contributionIdOffset":I
    .end local v22    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .end local v23    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .restart local v3    # "conversationIdOffset":I
    .restart local v4    # "contributionIdOffset":I
    .restart local v11    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .restart local v12    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .restart local v17    # "uriOffset":I
    :catch_13
    move-exception v0

    move/from16 v20, v3

    move-object/from16 v22, v11

    move-object/from16 v23, v12

    move/from16 v19, v17

    move/from16 v2, v18

    .end local v3    # "conversationIdOffset":I
    .end local v11    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .end local v12    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .end local v17    # "uriOffset":I
    .restart local v19    # "uriOffset":I
    .restart local v20    # "conversationIdOffset":I
    .restart local v22    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .restart local v23    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    goto :goto_10

    .end local v19    # "uriOffset":I
    .end local v20    # "conversationIdOffset":I
    .end local v22    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .end local v23    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .restart local v3    # "conversationIdOffset":I
    .restart local v11    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .restart local v12    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .restart local v17    # "uriOffset":I
    :catch_14
    move-exception v0

    move-object/from16 v22, v11

    move-object/from16 v23, v12

    move/from16 v19, v17

    move/from16 v2, v18

    .end local v11    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .end local v12    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .end local v17    # "uriOffset":I
    .restart local v19    # "uriOffset":I
    .restart local v22    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .restart local v23    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    goto :goto_10

    .end local v19    # "uriOffset":I
    .end local v22    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .end local v23    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .restart local v11    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .restart local v12    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .restart local v17    # "uriOffset":I
    :catch_15
    move-exception v0

    move-object/from16 v22, v11

    move-object/from16 v23, v12

    move/from16 v2, v18

    .line 220
    .end local v11    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .end local v12    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .end local v18    # "cpimDateOffset":I
    .local v0, "e":Ljava/lang/NullPointerException;
    .restart local v2    # "cpimDateOffset":I
    .restart local v22    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    .restart local v23    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    :goto_10
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Discard sendDispositionNotification(): "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/NullPointerException;->getMessage()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v1, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 221
    iget-object v1, v8, Lcom/sec/internal/ims/im/event/SendImdnParams;->mCallback:Landroid/os/Message;

    if-eqz v1, :cond_18

    .line 222
    iget-object v1, v8, Lcom/sec/internal/ims/im/event/SendImdnParams;->mCallback:Landroid/os/Message;

    sget-object v11, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    sget-object v12, Lcom/sec/internal/ims/im/event/Result$Type;->ENGINE_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 223
    invoke-static {v11, v12}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v11

    .line 222
    invoke-direct {v7, v1, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 225
    :cond_18
    return-void
.end method

.method unregisterForImdnNotification(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 98
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->mImdnNotificationRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 99
    return-void
.end method

.method unregisterForImdnResponse(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 106
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImdnHandler;->mImdnResponseRegistransts:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 107
    return-void
.end method
