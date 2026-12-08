.class public Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;
.super Lcom/sec/internal/ims/imsservice/handler/EucHandler;
.source "ResipEucHandler.java"


# static fields
.field private static final EVENT_SEND_RESPONSE:I = 0x1

.field private static final EVENT_SEND_RESPONSE_DONE:I = 0xa

.field private static final EVENT_STACK_NOTIFY:I = 0x64

.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final mAckMessageRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mAcknowledgementMessageTranslator:Lcom/sec/internal/ims/translate/AcknowledgementMessageTranslator;

.field private final mEucResponseStatusTranslator:Lcom/sec/internal/ims/translate/EucResponseStatusTranslator;

.field private final mNotificationMessageRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mNotificationMessageTranslator:Lcom/sec/internal/ims/translate/NotificationMessageTranslator;

.field private final mPersistentMessageRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mPersistentMessageTranslator:Lcom/sec/internal/ims/translate/PersistentMessageTranslator;

.field private final mSystemMessageRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mSystemRequestMessageTranslator:Lcom/sec/internal/ims/translate/SystemRequestMessageTranslator;

.field private final mVolatileMessageRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mVolatileMessageTranslator:Lcom/sec/internal/ims/translate/VolatileMessageTranslator;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 66
    const-class v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/os/Looper;)V
    .locals 3
    .param p1, "looper"    # Landroid/os/Looper;

    .line 86
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/EucHandler;-><init>(Landroid/os/Looper;)V

    .line 72
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->mPersistentMessageRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 73
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->mVolatileMessageRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 74
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->mNotificationMessageRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 75
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->mAckMessageRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 76
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->mSystemMessageRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 87
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getInstance()Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    move-result-object v0

    .line 89
    .local v0, "stackIf":Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;
    new-instance v1, Lcom/sec/internal/ims/translate/PersistentMessageTranslator;

    invoke-direct {v1}, Lcom/sec/internal/ims/translate/PersistentMessageTranslator;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->mPersistentMessageTranslator:Lcom/sec/internal/ims/translate/PersistentMessageTranslator;

    .line 90
    new-instance v1, Lcom/sec/internal/ims/translate/VolatileMessageTranslator;

    invoke-direct {v1}, Lcom/sec/internal/ims/translate/VolatileMessageTranslator;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->mVolatileMessageTranslator:Lcom/sec/internal/ims/translate/VolatileMessageTranslator;

    .line 91
    new-instance v1, Lcom/sec/internal/ims/translate/AcknowledgementMessageTranslator;

    invoke-direct {v1}, Lcom/sec/internal/ims/translate/AcknowledgementMessageTranslator;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->mAcknowledgementMessageTranslator:Lcom/sec/internal/ims/translate/AcknowledgementMessageTranslator;

    .line 92
    new-instance v1, Lcom/sec/internal/ims/translate/NotificationMessageTranslator;

    invoke-direct {v1}, Lcom/sec/internal/ims/translate/NotificationMessageTranslator;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->mNotificationMessageTranslator:Lcom/sec/internal/ims/translate/NotificationMessageTranslator;

    .line 93
    new-instance v1, Lcom/sec/internal/ims/translate/SystemRequestMessageTranslator;

    invoke-direct {v1}, Lcom/sec/internal/ims/translate/SystemRequestMessageTranslator;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->mSystemRequestMessageTranslator:Lcom/sec/internal/ims/translate/SystemRequestMessageTranslator;

    .line 94
    new-instance v1, Lcom/sec/internal/ims/translate/EucResponseStatusTranslator;

    invoke-direct {v1}, Lcom/sec/internal/ims/translate/EucResponseStatusTranslator;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->mEucResponseStatusTranslator:Lcom/sec/internal/ims/translate/EucResponseStatusTranslator;

    .line 97
    const/16 v1, 0x64

    const/4 v2, 0x0

    invoke-virtual {v0, p0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->registerEucrEvent(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 98
    return-void
.end method

.method private getUserAgent(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/UserAgent;
    .locals 4
    .param p1, "imsi"    # Ljava/lang/String;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 370
    const/4 v0, 0x0

    .line 371
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    .line 373
    .local v1, "stub":Lcom/sec/internal/ims/imsservice/ImsServiceStub;
    if-eqz v1, :cond_1

    .line 374
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 375
    .local v2, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    if-eqz v2, :cond_0

    const-string v3, "euc"

    invoke-virtual {v2, v3, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgentByImsi(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v3

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    move-object v0, v3

    .line 378
    .end local v2    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    :cond_1
    return-object v0
.end method

.method private handleAckMessage(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage;)V
    .locals 5
    .param p1, "msg"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage;

    .line 191
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleAckMessage"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 194
    :try_start_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/AckMessage;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/AckMessage;-><init>()V

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage;->message(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/AckMessage;

    .line 195
    .local v0, "ackMessage":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/AckMessage;
    if-nez v0, :cond_0

    .line 196
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Invalid message, ignoring!"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 197
    return-void

    .line 200
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->mAcknowledgementMessageTranslator:Lcom/sec/internal/ims/translate/AcknowledgementMessageTranslator;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/translate/AcknowledgementMessageTranslator;->translate(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/AckMessage;)Lcom/sec/internal/ims/euc/data/resip/IEucAcknowledgment;

    move-result-object v1

    .line 203
    .local v1, "moduleAckMessage":Lcom/sec/internal/ims/euc/data/resip/IEucAcknowledgment;
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->mAckMessageRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v3, Lcom/sec/internal/ims/util/AsyncResult;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v1, v4}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V
    :try_end_0
    .catch Lcom/sec/internal/ims/translate/TranslationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 206
    .end local v0    # "ackMessage":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/AckMessage;
    .end local v1    # "moduleAckMessage":Lcom/sec/internal/ims/euc/data/resip/IEucAcknowledgment;
    goto :goto_0

    .line 204
    :catch_0
    move-exception v0

    .line 205
    .local v0, "e":Lcom/sec/internal/ims/translate/TranslationException;
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid message, ignoring! "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/translate/TranslationException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 207
    .end local v0    # "e":Lcom/sec/internal/ims/translate/TranslationException;
    :goto_0
    return-void
.end method

.method private handleNotificationMessage(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage;)V
    .locals 5
    .param p1, "msg"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage;

    .line 210
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleNotificationMessage"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 213
    :try_start_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/NotificationMessage;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/NotificationMessage;-><init>()V

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage;->message(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/NotificationMessage;

    .line 215
    .local v0, "notificationMessage":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/NotificationMessage;
    if-nez v0, :cond_0

    .line 216
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Invalid message, ignoring!"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 217
    return-void

    .line 220
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->mNotificationMessageTranslator:Lcom/sec/internal/ims/translate/NotificationMessageTranslator;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/translate/NotificationMessageTranslator;->translate(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/NotificationMessage;)Lcom/sec/internal/ims/euc/data/resip/IEucNotification;

    move-result-object v1

    .line 223
    .local v1, "moduleNotificationMessage":Lcom/sec/internal/ims/euc/data/resip/IEucNotification;
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->mNotificationMessageRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v3, Lcom/sec/internal/ims/util/AsyncResult;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v1, v4}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V
    :try_end_0
    .catch Lcom/sec/internal/ims/translate/TranslationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 227
    .end local v0    # "notificationMessage":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/NotificationMessage;
    .end local v1    # "moduleNotificationMessage":Lcom/sec/internal/ims/euc/data/resip/IEucNotification;
    goto :goto_0

    .line 225
    :catch_0
    move-exception v0

    .line 226
    .local v0, "e":Lcom/sec/internal/ims/translate/TranslationException;
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid message, ignoring! "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/translate/TranslationException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    .end local v0    # "e":Lcom/sec/internal/ims/translate/TranslationException;
    :goto_0
    return-void
.end method

.method private handleNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 3
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 121
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v0

    const/16 v1, 0x19

    if-eq v0, v1, :cond_0

    .line 122
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Invalid notify, ignoring!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    return-void

    .line 126
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage;-><init>()V

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage;

    .line 128
    .local v0, "msg":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage;
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notifyid()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    .line 145
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleNotify(): unexpected notify id, ignoring!"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 142
    :pswitch_0
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->handleSystemMessage(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage;)V

    .line 143
    goto :goto_0

    .line 139
    :pswitch_1
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->handleNotificationMessage(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage;)V

    .line 140
    goto :goto_0

    .line 136
    :pswitch_2
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->handleAckMessage(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage;)V

    .line 137
    goto :goto_0

    .line 133
    :pswitch_3
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->handleVolatileMessage(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage;)V

    .line 134
    goto :goto_0

    .line 130
    :pswitch_4
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->handlePersistentMessage(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage;)V

    .line 131
    nop

    .line 147
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x272e
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private handlePersistentMessage(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage;)V
    .locals 5
    .param p1, "msg"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage;

    .line 150
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handlePersistentMessage"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    :try_start_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/PersistentMessage;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/PersistentMessage;-><init>()V

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage;->message(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/PersistentMessage;

    .line 155
    .local v0, "persistentMessage":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/PersistentMessage;
    if-nez v0, :cond_0

    .line 156
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Invalid message, ignoring!"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    return-void

    .line 160
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->mPersistentMessageTranslator:Lcom/sec/internal/ims/translate/PersistentMessageTranslator;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/translate/PersistentMessageTranslator;->translate(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/PersistentMessage;)Lcom/sec/internal/ims/euc/data/resip/IEucRequest;

    move-result-object v1

    .line 163
    .local v1, "modulePersistentMessage":Lcom/sec/internal/ims/euc/data/resip/IEucRequest;
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->mPersistentMessageRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v3, Lcom/sec/internal/ims/util/AsyncResult;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v1, v4}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V
    :try_end_0
    .catch Lcom/sec/internal/ims/translate/TranslationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 167
    .end local v0    # "persistentMessage":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/PersistentMessage;
    .end local v1    # "modulePersistentMessage":Lcom/sec/internal/ims/euc/data/resip/IEucRequest;
    goto :goto_0

    .line 165
    :catch_0
    move-exception v0

    .line 166
    .local v0, "e":Lcom/sec/internal/ims/translate/TranslationException;
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid message, ignoring! "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/translate/TranslationException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    .end local v0    # "e":Lcom/sec/internal/ims/translate/TranslationException;
    :goto_0
    return-void
.end method

.method private handleSendResponseRequest(Lcom/sec/internal/ims/euc/data/EucResponseData;)V
    .locals 17
    .param p1, "eucResponseData"    # Lcom/sec/internal/ims/euc/data/EucResponseData;

    .line 307
    move-object/from16 v6, p0

    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onSendResponse: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v7, p1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 309
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/euc/data/EucResponseData;->getOwnIdentity()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v6, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->getUserAgent(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v8

    .line 311
    .local v8, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v8, :cond_0

    .line 312
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleSendResponseRequest: EUC UserAgent not found!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 313
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/euc/data/EucResponseData;->getCallback()Landroid/os/Message;

    move-result-object v0

    new-instance v1, Lcom/sec/internal/ims/euc/data/EucSendResponseStatus;

    .line 314
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/euc/data/EucResponseData;->getId()Ljava/lang/String;

    move-result-object v10

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/euc/data/EucResponseData;->getType()Lcom/sec/internal/ims/euc/data/EucType;

    move-result-object v11

    .line 315
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/euc/data/EucResponseData;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v12

    .line 316
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/euc/data/EucResponseData;->getOwnIdentity()Ljava/lang/String;

    move-result-object v13

    sget-object v14, Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;->FAILURE_INTERNAL:Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;

    move-object v9, v1

    invoke-direct/range {v9 .. v14}, Lcom/sec/internal/ims/euc/data/EucSendResponseStatus;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/euc/data/EucType;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;)V

    .line 313
    invoke-direct {v6, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 318
    return-void

    .line 326
    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/euc/data/EucResponseData;->getType()Lcom/sec/internal/ims/euc/data/EucType;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/euc/data/EucType;->PERSISTENT:Lcom/sec/internal/ims/euc/data/EucType;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_1

    move v0, v3

    goto :goto_0

    .line 327
    :cond_1
    move v0, v2

    :goto_0
    move v9, v0

    .line 329
    .local v9, "type":I
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/euc/data/EucResponseData;->getValue()Lcom/sec/internal/ims/euc/data/EucResponseData$Response;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/euc/data/EucResponseData$Response;->ACCEPT:Lcom/sec/internal/ims/euc/data/EucResponseData$Response;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/euc/data/EucResponseData$Response;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 330
    move v2, v3

    goto :goto_1

    :cond_2
    nop

    :goto_1
    move v10, v2

    .line 332
    .local v10, "value":I
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    invoke-direct {v0, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    move-object v11, v0

    .line 333
    .local v11, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/euc/data/EucResponseData;->getPin()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v6, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v12

    .line 334
    .local v12, "pinOffset":I
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/euc/data/EucResponseData;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v6, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->parseStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v13

    .line 335
    .local v13, "idOffset":I
    nop

    .line 336
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/euc/data/EucResponseData;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/euc/data/EucResponseData;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    .line 337
    :cond_3
    const-string v0, ""

    .line 335
    :goto_2
    invoke-virtual {v11, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v14

    .line 339
    .local v14, "remUriOffset":I
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestEucSendResponse;->startRequestEucSendResponse(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 340
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/UserAgent;->getHandle()I

    move-result v0

    int-to-long v0, v0

    invoke-static {v11, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestEucSendResponse;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 341
    invoke-static {v11, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestEucSendResponse;->addId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 342
    invoke-static {v11, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestEucSendResponse;->addPin(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 343
    invoke-static {v11, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestEucSendResponse;->addRemoteUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 344
    invoke-static {v11, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestEucSendResponse;->addValue(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 345
    invoke-static {v11, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestEucSendResponse;->addType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 346
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestEucSendResponse;->endRequestEucSendResponse(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v15

    .line 348
    .local v15, "requestEucSendResponse":I
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 349
    invoke-static {v11, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 350
    const/16 v0, 0x21c

    invoke-static {v11, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 351
    const/16 v0, 0x24

    invoke-static {v11, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 352
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v16

    .line 354
    .local v16, "request":I
    const/16 v1, 0x21c

    const/16 v0, 0xa

    .line 355
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/euc/data/EucResponseData;->getCallback()Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v6, v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    .line 354
    move-object/from16 v0, p0

    move-object v2, v11

    move/from16 v3, v16

    move-object v5, v8

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 356
    return-void
.end method

.method private handleSendResponseResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendEucResponseResponse;Landroid/os/Message;)V
    .locals 3
    .param p1, "response"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendEucResponseResponse;
    .param p2, "callback"    # Landroid/os/Message;

    .line 360
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleSendResponseResponse: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 362
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->mEucResponseStatusTranslator:Lcom/sec/internal/ims/translate/EucResponseStatusTranslator;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/translate/EucResponseStatusTranslator;->translate(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendEucResponseResponse;)Lcom/sec/internal/ims/euc/data/EucSendResponseStatus;

    move-result-object v0

    .line 365
    .local v0, "eucrSendResponseStatus":Lcom/sec/internal/ims/euc/data/EucSendResponseStatus;
    invoke-direct {p0, p2, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->sendCallback(Landroid/os/Message;Ljava/lang/Object;)V

    .line 366
    return-void
.end method

.method private handleSystemMessage(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage;)V
    .locals 5
    .param p1, "msg"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage;

    .line 231
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleSystemMessage"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 234
    :try_start_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/SystemMessage;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/SystemMessage;-><init>()V

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage;->message(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/SystemMessage;

    .line 235
    .local v0, "systemMessage":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/SystemMessage;
    if-nez v0, :cond_0

    .line 236
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Invalid message, ignoring!"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 237
    return-void

    .line 240
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->mSystemRequestMessageTranslator:Lcom/sec/internal/ims/translate/SystemRequestMessageTranslator;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/translate/SystemRequestMessageTranslator;->translate(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/SystemMessage;)Lcom/sec/internal/ims/euc/data/resip/IEucSystemRequest;

    move-result-object v1

    .line 243
    .local v1, "moduleSystemMessage":Lcom/sec/internal/ims/euc/data/resip/IEucSystemRequest;
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->mSystemMessageRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v3, Lcom/sec/internal/ims/util/AsyncResult;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v1, v4}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V
    :try_end_0
    .catch Lcom/sec/internal/ims/translate/TranslationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 247
    .end local v0    # "systemMessage":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/SystemMessage;
    .end local v1    # "moduleSystemMessage":Lcom/sec/internal/ims/euc/data/resip/IEucSystemRequest;
    goto :goto_0

    .line 245
    :catch_0
    move-exception v0

    .line 246
    .local v0, "e":Lcom/sec/internal/ims/translate/TranslationException;
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid message, ignoring! "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/translate/TranslationException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 248
    .end local v0    # "e":Lcom/sec/internal/ims/translate/TranslationException;
    :goto_0
    return-void
.end method

.method private handleVolatileMessage(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage;)V
    .locals 5
    .param p1, "msg"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage;

    .line 171
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleVolatileMessage"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 174
    :try_start_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/VolatileMessage;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/VolatileMessage;-><init>()V

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage;->message(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/VolatileMessage;

    .line 175
    .local v0, "volatileMessage":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/VolatileMessage;
    if-nez v0, :cond_0

    .line 176
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Invalid message, ignoring!"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 177
    return-void

    .line 180
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->mVolatileMessageTranslator:Lcom/sec/internal/ims/translate/VolatileMessageTranslator;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/translate/VolatileMessageTranslator;->translate(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/VolatileMessage;)Lcom/sec/internal/ims/euc/data/resip/IEucRequest;

    move-result-object v1

    .line 183
    .local v1, "moduleVolatileMessage":Lcom/sec/internal/ims/euc/data/resip/IEucRequest;
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->mVolatileMessageRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v3, Lcom/sec/internal/ims/util/AsyncResult;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v1, v4}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V
    :try_end_0
    .catch Lcom/sec/internal/ims/translate/TranslationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 187
    .end local v0    # "volatileMessage":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/EucMessage_/VolatileMessage;
    .end local v1    # "moduleVolatileMessage":Lcom/sec/internal/ims/euc/data/resip/IEucRequest;
    goto :goto_0

    .line 185
    :catch_0
    move-exception v0

    .line 186
    .local v0, "e":Lcom/sec/internal/ims/translate/TranslationException;
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid message, ignoring! "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/translate/TranslationException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    .end local v0    # "e":Lcom/sec/internal/ims/translate/TranslationException;
    :goto_0
    return-void
.end method

.method private parseStr(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "str"    # Ljava/lang/String;

    .line 396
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

    .line 391
    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lcom/sec/internal/ims/util/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Lcom/sec/internal/ims/util/AsyncResult;

    .line 392
    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    .line 393
    return-void
.end method

.method private sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;Lcom/sec/internal/ims/imsservice/UserAgent;)V
    .locals 2
    .param p1, "id"    # I
    .param p2, "request"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p3, "offset"    # I
    .param p4, "callback"    # Landroid/os/Message;
    .param p5, "ua"    # Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 383
    if-nez p5, :cond_0

    .line 384
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "sendRequestToStack(): UserAgent not found."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 385
    return-void

    .line 387
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipStackRequest;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipStackRequest;-><init>(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    invoke-virtual {p5, v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->sendRequestToStack(Lcom/sec/internal/ims/imsservice/handler/secims/ResipStackRequest;)V

    .line 388
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2
    .param p1, "msg"    # Landroid/os/Message;

    .line 102
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/16 v1, 0xa

    if-eq v0, v1, :cond_1

    const/16 v1, 0x64

    if-eq v0, v1, :cond_0

    .line 115
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleMessage: Undefined message, ignoring!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 112
    :cond_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    iget-object v0, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->handleNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 113
    goto :goto_0

    .line 107
    :cond_1
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    iget-object v0, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendEucResponseResponse;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    iget-object v1, v1, Lcom/sec/internal/ims/util/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v1, Landroid/os/Message;

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->handleSendResponseResponse(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/SendEucResponseResponse;Landroid/os/Message;)V

    .line 110
    goto :goto_0

    .line 104
    :cond_2
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/euc/data/EucResponseData;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->handleSendResponseRequest(Lcom/sec/internal/ims/euc/data/EucResponseData;)V

    .line 105
    nop

    .line 117
    :goto_0
    return-void
.end method

.method public registerForAckMessage(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 282
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->mAckMessageRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 283
    return-void
.end method

.method public registerForNotificationMessage(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 272
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->mNotificationMessageRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 273
    return-void
.end method

.method public registerForPersistentMessage(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 252
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->mPersistentMessageRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 253
    return-void
.end method

.method public registerForSystemMessage(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 292
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->mSystemMessageRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 293
    return-void
.end method

.method public registerForVolatileMessage(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 262
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->mVolatileMessageRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 263
    return-void
.end method

.method public sendEucResponse(Lcom/sec/internal/ims/euc/data/EucResponseData;)V
    .locals 1
    .param p1, "eucResponseData"    # Lcom/sec/internal/ims/euc/data/EucResponseData;

    .line 303
    const/4 v0, 0x1

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->sendMessage(Landroid/os/Message;)Z

    .line 304
    return-void
.end method

.method public unregisterForAckMessage(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 287
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->mAckMessageRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 288
    return-void
.end method

.method public unregisterForNotificationMessage(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 277
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->mNotificationMessageRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 278
    return-void
.end method

.method public unregisterForPersistentMessage(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 257
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->mPersistentMessageRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 258
    return-void
.end method

.method public unregisterForSystemMessage(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 297
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->mSystemMessageRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 298
    return-void
.end method

.method public unregisterForVolatileMessage(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 267
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;->mVolatileMessageRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 268
    return-void
.end method
