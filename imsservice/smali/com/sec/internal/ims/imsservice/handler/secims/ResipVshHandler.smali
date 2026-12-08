.class public Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;
.super Lcom/sec/internal/ims/imsservice/handler/VshHandler;
.source "ResipVshHandler.java"


# static fields
.field private static final EVENT_ACCEPT_SESSION_DONE:I = 0x65

.field private static final EVENT_ACCEPT_VSH_SESSION:I = 0x1

.field private static final EVENT_CANCEL_SESSION_DONE:I = 0x68

.field private static final EVENT_CANCEL_VSH_SESSION:I = 0x3

.field private static final EVENT_REJECT_SESSION_DONE:I = 0x66

.field private static final EVENT_REJECT_VSH_SESSION:I = 0x2

.field private static final EVENT_RESET_VIDEO_DISPLAY:I = 0x7

.field private static final EVENT_SET_VIDEO_DISPLAY:I = 0x6

.field private static final EVENT_SET_VSH_PHONE_ORIENTATION:I = 0x5

.field private static final EVENT_STACK_NOTIFY:I = 0x3e8

.field private static final EVENT_START_SESSION_DONE:I = 0x64

.field private static final EVENT_START_VSH_SESSION:I = 0x0

.field private static final EVENT_STOP_SESSION_DONE:I = 0x67

.field private static final EVENT_STOP_VSH_SESSION:I = 0x4

.field private static final EVENT_SWITCH_CAMERA:I = 0x8

.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final mIncomingSessionRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mSessionEstablishedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mSessionTerminatedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

.field private mSveManager:Lcom/sec/sve/SecVideoEngineManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 67
    const-class v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;)V
    .locals 3
    .param p1, "looper"    # Landroid/os/Looper;

    .line 95
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/VshHandler;-><init>(Landroid/os/Looper;)V

    .line 88
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    .line 90
    new-instance v1, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v1}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->mIncomingSessionRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 91
    new-instance v1, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v1}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->mSessionEstablishedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 92
    new-instance v1, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v1}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->mSessionTerminatedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 97
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getInstance()Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    .line 98
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    const/16 v2, 0x3e8

    invoke-virtual {v1, p0, v2, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->registerVshEvent(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 100
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 101
    .local v0, "context":Landroid/content/Context;
    new-instance v1, Lcom/sec/sve/SecVideoEngineManager;

    new-instance v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler$1;

    invoke-direct {v2, p0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler$1;-><init>(Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;)V

    invoke-direct {v1, v0, v2}, Lcom/sec/sve/SecVideoEngineManager;-><init>(Landroid/content/Context;Lcom/sec/sve/SecVideoEngineManager$ConnectionListener;)V

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    .line 113
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v1}, Lcom/sec/sve/SecVideoEngineManager;->connectService()V

    .line 114
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 66
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method private getUserAgent()Lcom/sec/internal/ims/imsservice/UserAgent;
    .locals 2

    .line 550
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 551
    .local v0, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    const-string/jumbo v1, "vs"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v1

    return-object v1
.end method

.method private handleIncomingSessionNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 9
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 207
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v0

    const/16 v1, 0x41

    if-eq v0, v1, :cond_0

    .line 208
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Invalid notify"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 209
    return-void

    .line 212
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/VshIncomingSession;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/VshIncomingSession;-><init>()V

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/VshIncomingSession;

    .line 215
    .local v0, "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/VshIncomingSession;
    const/4 v7, 0x1

    .line 217
    .local v7, "source":I
    new-instance v8, Lcom/sec/internal/ims/csh/event/VshIncomingSessionEvent;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/VshIncomingSession;->sessionId()J

    move-result-wide v1

    long-to-int v2, v1

    .line 218
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/VshIncomingSession;->remoteUri()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object v1, v8

    move v5, v7

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/csh/event/VshIncomingSessionEvent;-><init>(ILcom/sec/ims/util/ImsUri;Ljava/lang/String;ILjava/lang/String;)V

    .line 220
    .local v1, "event":Lcom/sec/internal/ims/csh/event/VshIncomingSessionEvent;
    sget-object v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "handleIncomingSessionNotify: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 222
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->mIncomingSessionRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v3, Lcom/sec/internal/ims/util/AsyncResult;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v1, v4}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 223
    return-void
.end method

.method private handleNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 2
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 191
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notifyid()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 202
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleNotify(): unexpected id"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 199
    :pswitch_0
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->handleSessionTerminatedNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 200
    goto :goto_0

    .line 196
    :pswitch_1
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->handleSessionEstablishedNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 197
    goto :goto_0

    .line 193
    :pswitch_2
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->handleIncomingSessionNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 194
    nop

    .line 204
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x4269
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private handleSessionEstablishedNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 5
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 226
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v0

    const/16 v1, 0x42

    if-eq v0, v1, :cond_0

    .line 227
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Invalid notify"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    return-void

    .line 231
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/VshSessionEstablished;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/VshSessionEstablished;-><init>()V

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/VshSessionEstablished;

    .line 233
    .local v0, "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/VshSessionEstablished;
    new-instance v1, Lcom/sec/internal/ims/csh/event/VshSessionEstablishedEvent;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/VshSessionEstablished;->sessionId()J

    move-result-wide v2

    long-to-int v2, v2

    .line 234
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/VshSessionEstablished;->resolution()I

    move-result v3

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->translateToVshResolution(I)Lcom/sec/internal/ims/csh/VshResolution;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/csh/event/VshSessionEstablishedEvent;-><init>(ILcom/sec/internal/ims/csh/VshResolution;)V

    .line 236
    .local v1, "event":Lcom/sec/internal/ims/csh/event/VshSessionEstablishedEvent;
    sget-object v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "handleIncomingSessionNotify: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 238
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->mSessionEstablishedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v3, Lcom/sec/internal/ims/util/AsyncResult;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v1, v4}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 239
    return-void
.end method

.method private handleSessionTerminatedNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 5
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 242
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notiType()B

    move-result v0

    const/16 v1, 0x43

    if-eq v0, v1, :cond_0

    .line 243
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Invalid notify"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    return-void

    .line 247
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/VshSessionTerminated;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/VshSessionTerminated;-><init>()V

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/VshSessionTerminated;

    .line 249
    .local v0, "proto":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/VshSessionTerminated;
    new-instance v1, Lcom/sec/internal/ims/csh/event/VshSessionTerminatedEvent;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/VshSessionTerminated;->sessionId()J

    move-result-wide v2

    long-to-int v2, v2

    .line 250
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/VshSessionTerminated;->reason()I

    move-result v3

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->translateToCshResult(I)Lcom/sec/internal/ims/csh/CshErrorReason;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/csh/event/VshSessionTerminatedEvent;-><init>(ILcom/sec/internal/ims/csh/CshErrorReason;)V

    .line 252
    .local v1, "event":Lcom/sec/internal/ims/csh/event/VshSessionTerminatedEvent;
    sget-object v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "handleSessionTerminatedNotify: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 254
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->mSessionTerminatedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v3, Lcom/sec/internal/ims/util/AsyncResult;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v1, v4}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 255
    return-void
.end method

.method private onAcceptVshSession(Lcom/sec/internal/ims/csh/event/CshAcceptSessionParams;)V
    .locals 7
    .param p1, "params"    # Lcom/sec/internal/ims/csh/event/CshAcceptSessionParams;

    .line 337
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onAcceptVshSession(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 339
    iget v0, p1, Lcom/sec/internal/ims/csh/event/CshAcceptSessionParams;->mSessionId:I

    .line 341
    .local v0, "sessionHandle":I
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->getUserAgent()Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v1

    .line 342
    .local v1, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v1, :cond_1

    .line 343
    sget-object v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->LOG_TAG:Ljava/lang/String;

    const-string v3, "UA not found."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 344
    iget-object v2, p1, Lcom/sec/internal/ims/csh/event/CshAcceptSessionParams;->mCallback:Landroid/os/Message;

    if-eqz v2, :cond_0

    .line 345
    iget-object v2, p1, Lcom/sec/internal/ims/csh/event/CshAcceptSessionParams;->mCallback:Landroid/os/Message;

    new-instance v3, Lcom/sec/internal/ims/csh/event/CshSessionResult;

    sget-object v4, Lcom/sec/internal/ims/csh/CshErrorReason;->ENGINE_ERROR:Lcom/sec/internal/ims/csh/CshErrorReason;

    invoke-direct {v3, v0, v4}, Lcom/sec/internal/ims/csh/event/CshSessionResult;-><init>(ILcom/sec/internal/ims/csh/CshErrorReason;)V

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/util/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Lcom/sec/internal/ims/util/AsyncResult;

    .line 347
    iget-object v2, p1, Lcom/sec/internal/ims/csh/event/CshAcceptSessionParams;->mCallback:Landroid/os/Message;

    invoke-virtual {v2}, Landroid/os/Message;->sendToTarget()V

    .line 349
    :cond_0
    return-void

    .line 352
    :cond_1
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 353
    sget-object v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "bind network for VSH "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/ims/ImsRegistration;->getNetwork()Landroid/net/Network;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 354
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->getNetwork()Landroid/net/Network;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/sve/SecVideoEngineManager;->bindToNetwork(Landroid/net/Network;)V

    .line 357
    :cond_2
    new-instance v2, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 359
    .local v2, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestVshAcceptSession;->startRequestVshAcceptSession(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 360
    int-to-long v3, v0

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestVshAcceptSession;->addSessionId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 361
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestVshAcceptSession;->endRequestVshAcceptSession(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 363
    .local v3, "offset":I
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 364
    const/16 v4, 0x44e

    invoke-static {v2, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 365
    const/16 v5, 0x5f

    invoke-static {v2, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 366
    invoke-static {v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 367
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 369
    const/16 v5, 0x65

    iget-object v6, p1, Lcom/sec/internal/ims/csh/event/CshAcceptSessionParams;->mCallback:Landroid/os/Message;

    .line 370
    invoke-virtual {p0, v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v5

    .line 369
    invoke-direct {p0, v4, v2, v3, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 371
    return-void
.end method

.method private onCancelVshSession(Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;)V
    .locals 6
    .param p1, "params"    # Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;

    .line 394
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCancelVshSession(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 396
    iget v0, p1, Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;->mSessionId:I

    .line 397
    .local v0, "sessionHandle":I
    new-instance v1, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 398
    .local v1, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestVshStopSession;->startRequestVshStopSession(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 399
    int-to-long v2, v0

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestVshStopSession;->addSessionId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 400
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestVshStopSession;->endRequestVshStopSession(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 401
    .local v2, "offset":I
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 402
    const/16 v3, 0x44f

    invoke-static {v1, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 403
    const/16 v4, 0x60

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 404
    invoke-static {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 405
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 407
    iget-object v4, p1, Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;->mCallback:Lcom/sec/internal/ims/csh/ICshSuccessCallback;

    .line 408
    const/16 v5, 0x68

    invoke-virtual {p0, v5, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    .line 407
    invoke-direct {p0, v3, v1, v2, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 409
    return-void
.end method

.method private onRejectVshSession(Lcom/sec/internal/ims/csh/event/CshRejectSessionParams;)V
    .locals 6
    .param p1, "params"    # Lcom/sec/internal/ims/csh/event/CshRejectSessionParams;

    .line 374
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRejectVshSession(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 376
    iget v0, p1, Lcom/sec/internal/ims/csh/event/CshRejectSessionParams;->mSessionId:I

    .line 377
    .local v0, "sessionHandle":I
    new-instance v1, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 379
    .local v1, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestVshStopSession;->startRequestVshStopSession(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 380
    int-to-long v2, v0

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestVshStopSession;->addSessionId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 381
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestVshStopSession;->endRequestVshStopSession(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 383
    .local v2, "offset":I
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 384
    const/16 v3, 0x44f

    invoke-static {v1, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 385
    invoke-static {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 386
    const/16 v4, 0x60

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 387
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 389
    iget-object v4, p1, Lcom/sec/internal/ims/csh/event/CshRejectSessionParams;->mCallback:Lcom/sec/internal/ims/csh/ICshSuccessCallback;

    .line 390
    const/16 v5, 0x66

    invoke-virtual {p0, v5, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    .line 389
    invoke-direct {p0, v3, v1, v2, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 391
    return-void
.end method

.method private onResetVshVideoDisplay(Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;)V
    .locals 0
    .param p1, "params"    # Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;

    .line 463
    return-void
.end method

.method private onSetOrientation(Lcom/sec/internal/ims/csh/VshOrientation;)V
    .locals 3
    .param p1, "orientation"    # Lcom/sec/internal/ims/csh/VshOrientation;

    .line 430
    const/4 v0, 0x0

    .line 431
    .local v0, "value":I
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler$2;->$SwitchMap$com$sec$internal$ims$csh$VshOrientation:[I

    invoke-virtual {p1}, Lcom/sec/internal/ims/csh/VshOrientation;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x1

    if-eq v1, v2, :cond_3

    const/4 v2, 0x2

    if-eq v1, v2, :cond_2

    const/4 v2, 0x3

    if-eq v1, v2, :cond_1

    const/4 v2, 0x4

    if-eq v1, v2, :cond_0

    goto :goto_0

    .line 442
    :cond_0
    const/4 v0, 0x2

    .line 443
    goto :goto_0

    .line 439
    :cond_1
    const/4 v0, 0x3

    .line 440
    goto :goto_0

    .line 436
    :cond_2
    const/4 v0, 0x0

    .line 437
    goto :goto_0

    .line 433
    :cond_3
    const/4 v0, 0x1

    .line 434
    nop

    .line 447
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v1, v0}, Lcom/sec/sve/SecVideoEngineManager;->setOrientation(I)V

    .line 448
    return-void
.end method

.method private onSetVshVideoDisplay(Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;)V
    .locals 3
    .param p1, "params"    # Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;

    .line 451
    iget-object v0, p1, Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;->mViewType:Lcom/sec/internal/ims/csh/VshViewType;

    sget-object v1, Lcom/sec/internal/ims/csh/VshViewType;->LOCAL:Lcom/sec/internal/ims/csh/VshViewType;

    if-ne v0, v1, :cond_0

    .line 452
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    iget-object v1, p1, Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;->mVideoDisplay:Lcom/sec/internal/ims/csh/VideoDisplay;

    invoke-virtual {v1}, Lcom/sec/internal/ims/csh/VideoDisplay;->getWindowHandle()Landroid/view/Surface;

    move-result-object v1

    iget-object v2, p1, Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;->mVideoDisplay:Lcom/sec/internal/ims/csh/VideoDisplay;

    .line 453
    invoke-virtual {v2}, Lcom/sec/internal/ims/csh/VideoDisplay;->getColor()I

    move-result v2

    .line 452
    invoke-virtual {v0, v1, v2}, Lcom/sec/sve/SecVideoEngineManager;->setPreviewSurface(Landroid/view/Surface;I)V

    goto :goto_0

    .line 455
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    iget-object v1, p1, Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;->mVideoDisplay:Lcom/sec/internal/ims/csh/VideoDisplay;

    invoke-virtual {v1}, Lcom/sec/internal/ims/csh/VideoDisplay;->getWindowHandle()Landroid/view/Surface;

    move-result-object v1

    iget-object v2, p1, Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;->mVideoDisplay:Lcom/sec/internal/ims/csh/VideoDisplay;

    .line 456
    invoke-virtual {v2}, Lcom/sec/internal/ims/csh/VideoDisplay;->getColor()I

    move-result v2

    .line 455
    invoke-virtual {v0, v1, v2}, Lcom/sec/sve/SecVideoEngineManager;->setDisplaySurface(Landroid/view/Surface;I)V

    .line 459
    :goto_0
    iget-object v0, p1, Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;->mCallback:Lcom/sec/internal/ims/csh/ICshSuccessCallback;

    invoke-interface {v0}, Lcom/sec/internal/ims/csh/ICshSuccessCallback;->onSuccess()V

    .line 460
    return-void
.end method

.method private onStartVshSession(Lcom/sec/internal/ims/csh/event/VshStartSessionParams;)V
    .locals 7
    .param p1, "params"    # Lcom/sec/internal/ims/csh/event/VshStartSessionParams;

    .line 300
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onStartVshSession(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 302
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->getUserAgent()Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    .line 303
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v0, :cond_1

    .line 304
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "UA not found."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 305
    iget-object v1, p1, Lcom/sec/internal/ims/csh/event/VshStartSessionParams;->mCallback:Landroid/os/Message;

    if-eqz v1, :cond_0

    .line 306
    iget-object v1, p1, Lcom/sec/internal/ims/csh/event/VshStartSessionParams;->mCallback:Landroid/os/Message;

    new-instance v2, Lcom/sec/internal/ims/csh/event/CshSessionResult;

    const/4 v3, -0x1

    sget-object v4, Lcom/sec/internal/ims/csh/CshErrorReason;->ENGINE_ERROR:Lcom/sec/internal/ims/csh/CshErrorReason;

    invoke-direct {v2, v3, v4}, Lcom/sec/internal/ims/csh/event/CshSessionResult;-><init>(ILcom/sec/internal/ims/csh/CshErrorReason;)V

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Lcom/sec/internal/ims/util/AsyncResult;

    .line 308
    iget-object v1, p1, Lcom/sec/internal/ims/csh/event/VshStartSessionParams;->mCallback:Landroid/os/Message;

    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 310
    :cond_0
    return-void

    .line 313
    :cond_1
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 314
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "bind network for VSH "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->getNetwork()Landroid/net/Network;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 315
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->getNetwork()Landroid/net/Network;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/sve/SecVideoEngineManager;->bindToNetwork(Landroid/net/Network;)V

    .line 318
    :cond_2
    new-instance v1, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 319
    .local v1, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    iget-object v2, p1, Lcom/sec/internal/ims/csh/event/VshStartSessionParams;->mReceiver:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v2

    .line 321
    .local v2, "remoteUriOffset":I
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestVshStartSession;->startRequestVshStartSession(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 322
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->getHandle()I

    move-result v3

    int-to-long v3, v3

    invoke-static {v1, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestVshStartSession;->addRegistrationHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 323
    invoke-static {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestVshStartSession;->addRemoteUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 324
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestVshStartSession;->endRequestVshStartSession(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 326
    .local v3, "offset":I
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 327
    const/16 v4, 0x44d

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 328
    const/16 v5, 0x5e

    invoke-static {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 329
    invoke-static {v1, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 330
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    .line 332
    const/16 v5, 0x64

    iget-object v6, p1, Lcom/sec/internal/ims/csh/event/VshStartSessionParams;->mCallback:Landroid/os/Message;

    .line 333
    invoke-virtual {p0, v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v5

    .line 332
    invoke-direct {p0, v4, v1, v3, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 334
    return-void
.end method

.method private onStopVshSession(Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;)V
    .locals 6
    .param p1, "params"    # Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;

    .line 412
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onStopVshSession(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 414
    iget v0, p1, Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;->mSessionId:I

    .line 415
    .local v0, "sessionHandle":I
    new-instance v1, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 416
    .local v1, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestVshStopSession;->startRequestVshStopSession(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 417
    int-to-long v2, v0

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestVshStopSession;->addSessionId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 418
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestVshStopSession;->endRequestVshStopSession(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 419
    .local v2, "offset":I
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->startRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 420
    const/16 v3, 0x44f

    invoke-static {v1, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 421
    const/16 v4, 0x60

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReqType(Lcom/google/flatbuffers/FlatBufferBuilder;B)V

    .line 422
    invoke-static {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->addReq(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 423
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request;->endRequest(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v2

    .line 425
    iget-object v4, p1, Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;->mCallback:Lcom/sec/internal/ims/csh/ICshSuccessCallback;

    .line 426
    const/16 v5, 0x67

    invoke-virtual {p0, v5, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    .line 425
    invoke-direct {p0, v3, v1, v2, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    .line 427
    return-void
.end method

.method private onSwitchCamera(Lcom/sec/internal/ims/csh/event/VshSwitchCameraParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/csh/event/VshSwitchCameraParams;

    .line 466
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->mSveManager:Lcom/sec/sve/SecVideoEngineManager;

    invoke-virtual {v0}, Lcom/sec/sve/SecVideoEngineManager;->switchCamera()V

    .line 469
    iget-object v0, p1, Lcom/sec/internal/ims/csh/event/VshSwitchCameraParams;->mCallback:Lcom/sec/internal/ims/csh/ICshSuccessCallback;

    invoke-interface {v0}, Lcom/sec/internal/ims/csh/ICshSuccessCallback;->onSuccess()V

    .line 470
    return-void
.end method

.method private sendRequestToStack(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V
    .locals 3
    .param p1, "id"    # I
    .param p2, "request"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p3, "offset"    # I
    .param p4, "callback"    # Landroid/os/Message;

    .line 555
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->getUserAgent()Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    .line 556
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v0, :cond_0

    .line 557
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "sendRequestToStack(): UserAgent not found."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 558
    return-void

    .line 560
    :cond_0
    new-instance v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipStackRequest;

    invoke-direct {v1, p1, p2, p3, p4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipStackRequest;-><init>(ILcom/google/flatbuffers/FlatBufferBuilder;ILandroid/os/Message;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->sendRequestToStack(Lcom/sec/internal/ims/imsservice/handler/secims/ResipStackRequest;)V

    .line 561
    return-void
.end method

.method private translateToCshResult(I)Lcom/sec/internal/ims/csh/CshErrorReason;
    .locals 1
    .param p1, "error"    # I

    .line 259
    if-eqz p1, :cond_3

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    const/4 v0, 0x6

    if-eq p1, v0, :cond_1

    const/4 v0, 0x7

    if-eq p1, v0, :cond_0

    .line 269
    sget-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->UNKNOWN:Lcom/sec/internal/ims/csh/CshErrorReason;

    return-object v0

    .line 267
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->CSH_CAM_ERROR:Lcom/sec/internal/ims/csh/CshErrorReason;

    return-object v0

    .line 265
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->RTP_RTCP_TIMEOUT:Lcom/sec/internal/ims/csh/CshErrorReason;

    return-object v0

    .line 263
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->CANCELED:Lcom/sec/internal/ims/csh/CshErrorReason;

    return-object v0

    .line 261
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/csh/CshErrorReason;->SUCCESS:Lcom/sec/internal/ims/csh/CshErrorReason;

    return-object v0
.end method

.method private translateToVshResolution(I)Lcom/sec/internal/ims/csh/VshResolution;
    .locals 1
    .param p1, "resolution"    # I

    .line 275
    packed-switch p1, :pswitch_data_0

    .line 295
    sget-object v0, Lcom/sec/internal/ims/csh/VshResolution;->QCIF:Lcom/sec/internal/ims/csh/VshResolution;

    return-object v0

    .line 293
    :pswitch_0
    sget-object v0, Lcom/sec/internal/ims/csh/VshResolution;->CIF_PORTRAIT:Lcom/sec/internal/ims/csh/VshResolution;

    return-object v0

    .line 291
    :pswitch_1
    sget-object v0, Lcom/sec/internal/ims/csh/VshResolution;->VGA_PORTRAIT:Lcom/sec/internal/ims/csh/VshResolution;

    return-object v0

    .line 289
    :pswitch_2
    sget-object v0, Lcom/sec/internal/ims/csh/VshResolution;->QVGA_PORTRAIT:Lcom/sec/internal/ims/csh/VshResolution;

    return-object v0

    .line 287
    :pswitch_3
    sget-object v0, Lcom/sec/internal/ims/csh/VshResolution;->QCIF_PORTRAIT:Lcom/sec/internal/ims/csh/VshResolution;

    return-object v0

    .line 285
    :pswitch_4
    sget-object v0, Lcom/sec/internal/ims/csh/VshResolution;->CIF:Lcom/sec/internal/ims/csh/VshResolution;

    return-object v0

    .line 283
    :pswitch_5
    sget-object v0, Lcom/sec/internal/ims/csh/VshResolution;->VGA:Lcom/sec/internal/ims/csh/VshResolution;

    return-object v0

    .line 281
    :pswitch_6
    sget-object v0, Lcom/sec/internal/ims/csh/VshResolution;->QVGA:Lcom/sec/internal/ims/csh/VshResolution;

    return-object v0

    .line 279
    :pswitch_7
    sget-object v0, Lcom/sec/internal/ims/csh/VshResolution;->QCIF:Lcom/sec/internal/ims/csh/VshResolution;

    return-object v0

    .line 277
    :pswitch_8
    sget-object v0, Lcom/sec/internal/ims/csh/VshResolution;->NONE:Lcom/sec/internal/ims/csh/VshResolution;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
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
.method public acceptVshSession(Lcom/sec/internal/ims/csh/event/CshAcceptSessionParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/csh/event/CshAcceptSessionParams;

    .line 484
    const/4 v0, 0x1

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->sendMessage(Landroid/os/Message;)Z

    .line 485
    return-void
.end method

.method public cancelVshSession(Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;

    .line 494
    const/4 v0, 0x3

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->sendMessage(Landroid/os/Message;)Z

    .line 495
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 122
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x3e8

    if-eq v0, v1, :cond_1

    packed-switch v0, :pswitch_data_0

    packed-switch v0, :pswitch_data_1

    .line 186
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleMessage: Undefined message."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 173
    :pswitch_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 174
    .local v0, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CshGeneralResponse;

    .line 175
    .local v1, "response":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CshGeneralResponse;
    iget-object v2, v0, Lcom/sec/internal/ims/util/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/csh/ICshSuccessCallback;

    .line 176
    .local v2, "mCallback":Lcom/sec/internal/ims/csh/ICshSuccessCallback;
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CshGeneralResponse;->error()I

    move-result v3

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->translateToCshResult(I)Lcom/sec/internal/ims/csh/CshErrorReason;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/csh/CshErrorReason;->SUCCESS:Lcom/sec/internal/ims/csh/CshErrorReason;

    if-ne v3, v4, :cond_0

    .line 177
    invoke-interface {v2}, Lcom/sec/internal/ims/csh/ICshSuccessCallback;->onSuccess()V

    goto/16 :goto_0

    .line 179
    :cond_0
    invoke-interface {v2}, Lcom/sec/internal/ims/csh/ICshSuccessCallback;->onFailure()V

    .line 181
    goto/16 :goto_0

    .line 161
    .end local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    .end local v1    # "response":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CshGeneralResponse;
    .end local v2    # "mCallback":Lcom/sec/internal/ims/csh/ICshSuccessCallback;
    :pswitch_1
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 162
    .restart local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CshGeneralResponse;

    .line 163
    .restart local v1    # "response":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CshGeneralResponse;
    iget-object v2, v0, Lcom/sec/internal/ims/util/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v2, Landroid/os/Message;

    .line 164
    .local v2, "callback":Landroid/os/Message;
    if-eqz v2, :cond_2

    .line 165
    new-instance v3, Lcom/sec/internal/ims/csh/event/CshSessionResult;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CshGeneralResponse;->sessionId()J

    move-result-wide v4

    long-to-int v4, v4

    .line 166
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CshGeneralResponse;->error()I

    move-result v5

    invoke-direct {p0, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->translateToCshResult(I)Lcom/sec/internal/ims/csh/CshErrorReason;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Lcom/sec/internal/ims/csh/event/CshSessionResult;-><init>(ILcom/sec/internal/ims/csh/CshErrorReason;)V

    const/4 v4, 0x0

    .line 165
    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/util/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Lcom/sec/internal/ims/util/AsyncResult;

    .line 167
    invoke-virtual {v2}, Landroid/os/Message;->sendToTarget()V

    goto :goto_0

    .line 156
    .end local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    .end local v1    # "response":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CshGeneralResponse;
    .end local v2    # "callback":Landroid/os/Message;
    :pswitch_2
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/csh/event/VshSwitchCameraParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->onSwitchCamera(Lcom/sec/internal/ims/csh/event/VshSwitchCameraParams;)V

    .line 157
    goto :goto_0

    .line 152
    :pswitch_3
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->onResetVshVideoDisplay(Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;)V

    .line 153
    goto :goto_0

    .line 148
    :pswitch_4
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->onSetVshVideoDisplay(Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;)V

    .line 149
    goto :goto_0

    .line 144
    :pswitch_5
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/csh/VshOrientation;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->onSetOrientation(Lcom/sec/internal/ims/csh/VshOrientation;)V

    .line 145
    goto :goto_0

    .line 140
    :pswitch_6
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->onStopVshSession(Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;)V

    .line 141
    goto :goto_0

    .line 136
    :pswitch_7
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->onCancelVshSession(Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;)V

    .line 137
    goto :goto_0

    .line 132
    :pswitch_8
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/csh/event/CshRejectSessionParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->onRejectVshSession(Lcom/sec/internal/ims/csh/event/CshRejectSessionParams;)V

    .line 133
    goto :goto_0

    .line 128
    :pswitch_9
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/csh/event/CshAcceptSessionParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->onAcceptVshSession(Lcom/sec/internal/ims/csh/event/CshAcceptSessionParams;)V

    .line 129
    goto :goto_0

    .line 124
    :pswitch_a
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/csh/event/VshStartSessionParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->onStartVshSession(Lcom/sec/internal/ims/csh/event/VshStartSessionParams;)V

    .line 125
    goto :goto_0

    .line 183
    :cond_1
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    iget-object v0, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->handleNotify(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 184
    nop

    .line 188
    :cond_2
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x64
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public registerForVshIncomingSession(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 520
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->mIncomingSessionRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 521
    return-void
.end method

.method public registerForVshSessionEstablished(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 530
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->mSessionEstablishedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 531
    return-void
.end method

.method public registerForVshSessionTerminated(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 540
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->mSessionTerminatedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 541
    return-void
.end method

.method public rejectVshSession(Lcom/sec/internal/ims/csh/event/CshRejectSessionParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/csh/event/CshRejectSessionParams;

    .line 489
    const/4 v0, 0x2

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->sendMessage(Landroid/os/Message;)Z

    .line 490
    return-void
.end method

.method public resetVshVideoDisplay(Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;

    .line 514
    const/4 v0, 0x7

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->sendMessage(Landroid/os/Message;)Z

    .line 515
    return-void
.end method

.method public setVshPhoneOrientation(Lcom/sec/internal/ims/csh/VshOrientation;)V
    .locals 1
    .param p1, "orientation"    # Lcom/sec/internal/ims/csh/VshOrientation;

    .line 474
    const/4 v0, 0x5

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->sendMessage(Landroid/os/Message;)Z

    .line 475
    return-void
.end method

.method public setVshVideoDisplay(Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;

    .line 509
    const/4 v0, 0x6

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->sendMessage(Landroid/os/Message;)Z

    .line 510
    return-void
.end method

.method public startVshSession(Lcom/sec/internal/ims/csh/event/VshStartSessionParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/csh/event/VshStartSessionParams;

    .line 479
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->sendMessage(Landroid/os/Message;)Z

    .line 480
    return-void
.end method

.method public stopVshSession(Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;

    .line 499
    const/4 v0, 0x4

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->sendMessage(Landroid/os/Message;)Z

    .line 500
    return-void
.end method

.method public switchCamera(Lcom/sec/internal/ims/csh/event/VshSwitchCameraParams;)V
    .locals 1
    .param p1, "params"    # Lcom/sec/internal/ims/csh/event/VshSwitchCameraParams;

    .line 504
    const/16 v0, 0x8

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->sendMessage(Landroid/os/Message;)Z

    .line 505
    return-void
.end method

.method public unregisterForVshIncomingSession(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 525
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->mIncomingSessionRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 526
    return-void
.end method

.method public unregisterForVshSessionEstablished(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 535
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->mSessionEstablishedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 536
    return-void
.end method

.method public unregisterForVshSessionTerminated(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 545
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;->mSessionTerminatedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 546
    return-void
.end method
