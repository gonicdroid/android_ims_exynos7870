.class public Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;
.super Lcom/gsma/services/rcs/extension/IMultimediaSessionService$Stub;
.source "MultimediaSessionServiceImpl.java"

# interfaces
.implements Lcom/sec/internal/ims/session/IMessagingSessionListener;
.implements Lcom/sec/internal/tapi/service/broadcaster/IRegistrationStatusBroadcaster;


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final lock:Ljava/lang/Object;

.field private final mContext:Landroid/content/Context;

.field private final mMultimediaMessagingCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/gsma/services/rcs/extension/IMultimediaMessagingSession;",
            ">;"
        }
    .end annotation
.end field

.field private final mMultimediaMessagingSessionEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/MultimediaMessagingSessionEventBroadcaster;

.field private final mMultimediaStreamingCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/gsma/services/rcs/extension/IMultimediaStreamingSession;",
            ">;"
        }
    .end annotation
.end field

.field private final mMultimediaStreamingSessionEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/MultimediaStreamingSessionEventBroadcaster;

.field private final mSessionEstablishCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final mSessionModule:Lcom/sec/internal/ims/session/SessionModule;

.field private mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

.field private serviceListeners:Landroid/os/RemoteCallbackList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/RemoteCallbackList<",
            "Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 63
    const-class v0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/sec/internal/ims/ServiceModuleBase;)V
    .locals 2
    .param p1, "service"    # Lcom/sec/internal/ims/ServiceModuleBase;

    .line 97
    invoke-direct {p0}, Lcom/gsma/services/rcs/extension/IMultimediaSessionService$Stub;-><init>()V

    .line 67
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->lock:Ljava/lang/Object;

    .line 71
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->mMultimediaMessagingCache:Ljava/util/Map;

    .line 74
    new-instance v0, Lcom/sec/internal/tapi/service/broadcaster/MultimediaMessagingSessionEventBroadcaster;

    invoke-direct {v0}, Lcom/sec/internal/tapi/service/broadcaster/MultimediaMessagingSessionEventBroadcaster;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->mMultimediaMessagingSessionEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/MultimediaMessagingSessionEventBroadcaster;

    .line 78
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->mMultimediaStreamingCache:Ljava/util/Map;

    .line 80
    new-instance v0, Lcom/sec/internal/tapi/service/broadcaster/MultimediaStreamingSessionEventBroadcaster;

    invoke-direct {v0}, Lcom/sec/internal/tapi/service/broadcaster/MultimediaStreamingSessionEventBroadcaster;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->mMultimediaStreamingSessionEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/MultimediaStreamingSessionEventBroadcaster;

    .line 86
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->mSessionEstablishCache:Ljava/util/Map;

    .line 91
    new-instance v0, Landroid/os/RemoteCallbackList;

    invoke-direct {v0}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->serviceListeners:Landroid/os/RemoteCallbackList;

    .line 98
    move-object v0, p1

    check-cast v0, Lcom/sec/internal/ims/session/SessionModule;

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->mSessionModule:Lcom/sec/internal/ims/session/SessionModule;

    .line 99
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->mContext:Landroid/content/Context;

    .line 100
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->mSessionModule:Lcom/sec/internal/ims/session/SessionModule;

    invoke-virtual {v0, p0}, Lcom/sec/internal/ims/session/SessionModule;->registerMessagingSessionListener(Lcom/sec/internal/ims/session/IMessagingSessionListener;)V

    .line 101
    invoke-static {}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->getInstance()Lcom/sec/internal/ims/util/UriGeneratorFactory;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->get(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    .line 102
    return-void
.end method

.method private addMultimediaMessaging(Lcom/sec/internal/tapi/service/api/MultimediaMessagingSessionImpl;)V
    .locals 3
    .param p1, "multimediaMessaging"    # Lcom/sec/internal/tapi/service/api/MultimediaMessagingSessionImpl;

    .line 152
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->mMultimediaMessagingCache:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/sec/internal/tapi/service/api/MultimediaMessagingSessionImpl;->getSessionId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 153
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->mSessionEstablishCache:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/sec/internal/tapi/service/api/MultimediaMessagingSessionImpl;->getSessionId()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 154
    return-void
.end method

.method private static translateError(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/ImSession$SessionState;)Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;
    .locals 2
    .param p0, "error"    # Lcom/sec/internal/ims/im/ImError;
    .param p1, "state"    # Lcom/sec/internal/ims/im/ImSession$SessionState;

    .line 530
    sget-object v0, Lcom/sec/internal/ims/im/ImSession$SessionState;->FAILED_MEDIA:Lcom/sec/internal/ims/im/ImSession$SessionState;

    if-ne p1, v0, :cond_0

    .line 531
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;->FAILED_MEDIA:Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;

    return-object v0

    .line 534
    :cond_0
    sget-object v0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl$1;->$SwitchMap$com$sec$internal$ims$im$ImError:[I

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImError;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 562
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;

    return-object v0

    .line 560
    :pswitch_0
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;->REJECT_REASON_SERVER_TIMEOUT:Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;

    return-object v0

    .line 558
    :pswitch_1
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;->REJECT_REASON_NOT_IMPLEMENTED:Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;

    return-object v0

    .line 556
    :pswitch_2
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;->REJECT_REASON_REMOTE_USER_INVALID:Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;

    return-object v0

    .line 554
    :pswitch_3
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;->REJECT_REASON_REQUEST_PENDING:Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;

    return-object v0

    .line 552
    :pswitch_4
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;->REJECT_REASON_TEMP_NOT_ACCEPTABLE:Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;

    return-object v0

    .line 550
    :pswitch_5
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;->REJECTED_BY_TIMEOUT:Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;

    return-object v0

    .line 548
    :pswitch_6
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;->REJECT_REASON_USER_CALL_BLOCK:Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;

    return-object v0

    .line 546
    :pswitch_7
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;->REJECT_REASON_SERVICE_UNAVAILABLE:Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;

    return-object v0

    .line 544
    :pswitch_8
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;->REJECT_REASON_REQ_TERMINATED:Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;

    return-object v0

    .line 542
    :pswitch_9
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;->REJECT_REASON_BAD_REQUEST:Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;

    return-object v0

    .line 540
    :pswitch_a
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;->REJECT_REASON_TEMP_UNAVAILABLE:Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;

    return-object v0

    .line 538
    :pswitch_b
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;->REJECT_REASON_DECLINE:Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;

    return-object v0

    .line 536
    :pswitch_c
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;->REJECT_REASON_BUSY:Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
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

.method private static translateState(Lcom/sec/internal/ims/im/ImSession$SessionState;Lcom/sec/internal/ims/im/ImDirection;)Lcom/gsma/services/rcs/extension/MultimediaSession$State;
    .locals 2
    .param p0, "state"    # Lcom/sec/internal/ims/im/ImSession$SessionState;
    .param p1, "direction"    # Lcom/sec/internal/ims/im/ImDirection;

    .line 568
    sget-object v0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl$1;->$SwitchMap$com$sec$internal$ims$im$ImSession$SessionState:[I

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession$SessionState;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 590
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$State;->FAILED:Lcom/gsma/services/rcs/extension/MultimediaSession$State;

    return-object v0

    .line 588
    :pswitch_0
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$State;->ABORTED:Lcom/gsma/services/rcs/extension/MultimediaSession$State;

    return-object v0

    .line 586
    :pswitch_1
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$State;->ABORTED:Lcom/gsma/services/rcs/extension/MultimediaSession$State;

    return-object v0

    .line 584
    :pswitch_2
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$State;->ABORTED:Lcom/gsma/services/rcs/extension/MultimediaSession$State;

    return-object v0

    .line 582
    :pswitch_3
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$State;->STARTED:Lcom/gsma/services/rcs/extension/MultimediaSession$State;

    return-object v0

    .line 576
    :pswitch_4
    sget-object v0, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne p1, v0, :cond_0

    .line 577
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$State;->RINGING:Lcom/gsma/services/rcs/extension/MultimediaSession$State;

    return-object v0

    .line 579
    :cond_0
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$State;->ACCEPTING:Lcom/gsma/services/rcs/extension/MultimediaSession$State;

    return-object v0

    .line 570
    :pswitch_5
    sget-object v0, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne p1, v0, :cond_1

    .line 571
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$State;->INITIATING:Lcom/gsma/services/rcs/extension/MultimediaSession$State;

    return-object v0

    .line 573
    :cond_1
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$State;->INVITED:Lcom/gsma/services/rcs/extension/MultimediaSession$State;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public addEventListener(Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;

    .line 112
    sget-object v0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "addEventListener:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 114
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->serviceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    .line 115
    monitor-exit v0

    .line 116
    return-void

    .line 115
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public addEventListener2(Lcom/gsma/services/rcs/extension/IMultimediaMessagingSessionListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/gsma/services/rcs/extension/IMultimediaMessagingSessionListener;

    .line 126
    sget-object v0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "addEventListener2:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 128
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->mMultimediaMessagingSessionEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/MultimediaMessagingSessionEventBroadcaster;

    .line 129
    invoke-virtual {v1, p1}, Lcom/sec/internal/tapi/service/broadcaster/MultimediaMessagingSessionEventBroadcaster;->addMultimediaMessagingEventListener(Lcom/gsma/services/rcs/extension/IMultimediaMessagingSessionListener;)V

    .line 130
    monitor-exit v0

    .line 131
    return-void

    .line 130
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public addEventListener3(Lcom/gsma/services/rcs/extension/IMultimediaStreamingSessionListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/gsma/services/rcs/extension/IMultimediaStreamingSessionListener;

    .line 142
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 143
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->mMultimediaStreamingSessionEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/MultimediaStreamingSessionEventBroadcaster;

    .line 144
    invoke-virtual {v1, p1}, Lcom/sec/internal/tapi/service/broadcaster/MultimediaStreamingSessionEventBroadcaster;->addMultimediaStreamingEventListener(Lcom/gsma/services/rcs/extension/IMultimediaStreamingSessionListener;)V

    .line 145
    monitor-exit v0

    .line 146
    return-void

    .line 145
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public getConfiguration()Lcom/gsma/services/rcs/extension/IMultimediaSessionServiceConfiguration;
    .locals 2

    .line 183
    sget-object v0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getConfiguration"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->mSessionModule:Lcom/sec/internal/ims/session/SessionModule;

    invoke-static {v0}, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceConfigurationImpl;->getInstance(Lcom/sec/internal/ims/session/SessionModule;)Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceConfigurationImpl;

    move-result-object v0

    return-object v0
.end method

.method public getMessagingSession(Ljava/lang/String;)Lcom/gsma/services/rcs/extension/IMultimediaMessagingSession;
    .locals 4
    .param p1, "sessionId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 197
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->mMultimediaMessagingCache:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gsma/services/rcs/extension/IMultimediaMessagingSession;

    .line 198
    .local v0, "result":Lcom/gsma/services/rcs/extension/IMultimediaMessagingSession;
    if-eqz v0, :cond_0

    .line 199
    return-object v0

    .line 202
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->mSessionModule:Lcom/sec/internal/ims/session/SessionModule;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/session/SessionModule;->getMessagingSession(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v1

    .line 203
    .local v1, "session":Lcom/sec/internal/ims/im/ImSession;
    if-nez v1, :cond_1

    .line 204
    sget-object v2, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Session not exists."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    const/4 v2, 0x0

    return-object v2

    .line 208
    :cond_1
    new-instance v2, Lcom/sec/internal/tapi/service/api/MultimediaMessagingSessionImpl;

    iget-object v3, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->mSessionModule:Lcom/sec/internal/ims/session/SessionModule;

    invoke-direct {v2, v3, v1}, Lcom/sec/internal/tapi/service/api/MultimediaMessagingSessionImpl;-><init>(Lcom/sec/internal/ims/session/SessionModule;Lcom/sec/internal/ims/im/ImSession;)V

    .line 210
    .local v2, "impl":Lcom/sec/internal/tapi/service/api/MultimediaMessagingSessionImpl;
    invoke-direct {p0, v2}, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->addMultimediaMessaging(Lcom/sec/internal/tapi/service/api/MultimediaMessagingSessionImpl;)V

    .line 212
    return-object v2
.end method

.method public getMessagingSessions(Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .param p1, "serviceId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Landroid/os/IBinder;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 226
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 227
    .local v0, "multimediaMessagingSessions":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->mMultimediaMessagingCache:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gsma/services/rcs/extension/IMultimediaMessagingSession;

    .line 229
    .local v2, "session":Lcom/gsma/services/rcs/extension/IMultimediaMessagingSession;
    invoke-interface {v2}, Lcom/gsma/services/rcs/extension/IMultimediaMessagingSession;->getServiceId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 230
    invoke-interface {v2}, Lcom/gsma/services/rcs/extension/IMultimediaMessagingSession;->asBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 232
    .end local v2    # "session":Lcom/gsma/services/rcs/extension/IMultimediaMessagingSession;
    :cond_0
    goto :goto_0

    .line 233
    :cond_1
    return-object v0

    .line 235
    .end local v0    # "multimediaMessagingSessions":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    :catch_0
    move-exception v0

    .line 237
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Lcom/sec/internal/tapi/service/api/ServerApiException;

    invoke-virtual {v0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/sec/internal/tapi/service/api/ServerApiException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public getStreamingSession(Ljava/lang/String;)Lcom/gsma/services/rcs/extension/IMultimediaStreamingSession;
    .locals 2
    .param p1, "sessionId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 250
    new-instance v0, Lcom/sec/internal/tapi/service/api/ServerApiException;

    const-string v1, "Unsupported operation"

    invoke-direct {v0, v1}, Lcom/sec/internal/tapi/service/api/ServerApiException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getStreamingSessions(Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .param p1, "serviceId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Landroid/os/IBinder;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 264
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 265
    .local v0, "multimediaStreamingSessions":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->mMultimediaStreamingCache:Ljava/util/Map;

    .line 266
    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    .line 265
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gsma/services/rcs/extension/IMultimediaStreamingSession;

    .line 267
    .local v2, "multimediaStreamingSession":Lcom/gsma/services/rcs/extension/IMultimediaStreamingSession;
    invoke-interface {v2}, Lcom/gsma/services/rcs/extension/IMultimediaStreamingSession;->getServiceId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 268
    invoke-interface {v2}, Lcom/gsma/services/rcs/extension/IMultimediaStreamingSession;->asBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 270
    .end local v2    # "multimediaStreamingSession":Lcom/gsma/services/rcs/extension/IMultimediaStreamingSession;
    :cond_0
    goto :goto_0

    .line 271
    :cond_1
    return-object v0

    .line 273
    .end local v0    # "multimediaStreamingSessions":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    :catch_0
    move-exception v0

    .line 275
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Lcom/sec/internal/tapi/service/api/ServerApiException;

    invoke-virtual {v0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/sec/internal/tapi/service/api/ServerApiException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public initiateMessagingSession(Ljava/lang/String;Lcom/gsma/services/rcs/contact/ContactId;[Ljava/lang/String;[Ljava/lang/String;)Lcom/gsma/services/rcs/extension/IMultimediaMessagingSession;
    .locals 6
    .param p1, "serviceId"    # Ljava/lang/String;
    .param p2, "contact"    # Lcom/gsma/services/rcs/contact/ContactId;
    .param p3, "acceptType"    # [Ljava/lang/String;
    .param p4, "acceptWrappedType"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 294
    sget-object v0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "initiateMessagingSession: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ContactId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 296
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->mSessionModule:Lcom/sec/internal/ims/session/SessionModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/session/SessionModule;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    .line 297
    .local v0, "imsRegInfo":Lcom/sec/ims/ImsRegistration;
    invoke-virtual {v0}, Lcom/sec/ims/ImsRegistration;->getPreferredImpu()Lcom/sec/ims/util/NameAddr;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    .line 298
    .local v1, "impu":Lcom/sec/ims/util/ImsUri;
    invoke-static {}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->getInstance()Lcom/sec/internal/ims/util/UriGeneratorFactory;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    invoke-virtual {v2, v1, v3}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->get(Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    .line 299
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    invoke-virtual {p2}, Lcom/gsma/services/rcs/contact/ContactId;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/util/UriGenerator;->getNormalizedUri(Ljava/lang/String;Z)Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    .line 301
    .local v2, "mUri":Lcom/sec/ims/util/ImsUri;
    iget-object v3, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->mSessionModule:Lcom/sec/internal/ims/session/SessionModule;

    invoke-virtual {v3, p1, v2, p3, p4}, Lcom/sec/internal/ims/session/SessionModule;->initiateMessagingSession(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;[Ljava/lang/String;[Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v3

    .line 304
    .local v3, "session":Lcom/sec/internal/ims/im/ImSession;
    new-instance v4, Lcom/sec/internal/tapi/service/api/MultimediaMessagingSessionImpl;

    iget-object v5, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->mSessionModule:Lcom/sec/internal/ims/session/SessionModule;

    invoke-direct {v4, v5, v3}, Lcom/sec/internal/tapi/service/api/MultimediaMessagingSessionImpl;-><init>(Lcom/sec/internal/ims/session/SessionModule;Lcom/sec/internal/ims/im/ImSession;)V

    .line 306
    .local v4, "impl":Lcom/sec/internal/tapi/service/api/MultimediaMessagingSessionImpl;
    invoke-direct {p0, v4}, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->addMultimediaMessaging(Lcom/sec/internal/tapi/service/api/MultimediaMessagingSessionImpl;)V

    .line 308
    return-object v4
.end method

.method public initiateStreamingSession(Ljava/lang/String;Lcom/gsma/services/rcs/contact/ContactId;)Lcom/gsma/services/rcs/extension/IMultimediaStreamingSession;
    .locals 2
    .param p1, "serviceId"    # Ljava/lang/String;
    .param p2, "contact"    # Lcom/gsma/services/rcs/contact/ContactId;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 327
    new-instance v0, Lcom/sec/internal/tapi/service/api/ServerApiException;

    const-string v1, "Unsupported operation"

    invoke-direct {v0, v1}, Lcom/sec/internal/tapi/service/api/ServerApiException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public isServiceRegistered()Z
    .locals 1

    .line 338
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->mSessionModule:Lcom/sec/internal/ims/session/SessionModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/session/SessionModule;->isServiceRegistered()Z

    move-result v0

    return v0
.end method

.method public notifyRegistrationEvent(ZLcom/gsma/services/rcs/RcsServiceRegistration$ReasonCode;)V
    .locals 4
    .param p1, "registered"    # Z
    .param p2, "code"    # Lcom/gsma/services/rcs/RcsServiceRegistration$ReasonCode;

    .line 350
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 351
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->serviceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 352
    .local v1, "N":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v1, :cond_1

    .line 354
    if-eqz p1, :cond_0

    .line 355
    :try_start_1
    iget-object v3, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->serviceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v3, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;

    invoke-interface {v3}, Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;->onServiceRegistered()V

    goto :goto_1

    .line 357
    :cond_0
    iget-object v3, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->serviceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v3, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;

    invoke-interface {v3, p2}, Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;->onServiceUnregistered(Lcom/gsma/services/rcs/RcsServiceRegistration$ReasonCode;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 361
    :catch_0
    move-exception v3

    .line 362
    .local v3, "e":Ljava/lang/NullPointerException;
    :try_start_2
    invoke-virtual {v3}, Ljava/lang/NullPointerException;->printStackTrace()V

    goto :goto_2

    .line 359
    .end local v3    # "e":Ljava/lang/NullPointerException;
    :catch_1
    move-exception v3

    .line 360
    .local v3, "e":Landroid/os/RemoteException;
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 363
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    nop

    .line 352
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 365
    .end local v2    # "i":I
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->serviceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 366
    .end local v1    # "N":I
    monitor-exit v0

    .line 367
    return-void

    .line 366
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public onIncomingSessionInvited(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 3
    .param p1, "session"    # Lcom/sec/internal/ims/im/ImSession;
    .param p2, "mimeType"    # Ljava/lang/String;

    .line 461
    sget-object v0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onIncomingSessionInvited: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 463
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.gsma.services.rcs.extension.action.NEW_MESSAGING_SESSION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 464
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "android.intent.category.DEFAULT"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 465
    const-string v1, "android.intent.category.LAUNCHER"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 466
    const/high16 v1, 0x1000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 467
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 468
    invoke-virtual {v0, p2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 469
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "sessionId"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 470
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 471
    return-void
.end method

.method public onMessageReceived(Lcom/sec/internal/ims/im/ImSession;[BLjava/lang/String;)V
    .locals 4
    .param p1, "session"    # Lcom/sec/internal/ims/im/ImSession;
    .param p2, "content"    # [B
    .param p3, "contentType"    # Ljava/lang/String;

    .line 510
    const/4 v0, 0x0

    .line 511
    .local v0, "contactId":Lcom/gsma/services/rcs/contact/ContactId;
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    .line 512
    .local v1, "uri":Lcom/sec/ims/util/ImsUri;
    if-eqz v1, :cond_0

    .line 513
    new-instance v2, Lcom/gsma/services/rcs/contact/ContactId;

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/gsma/services/rcs/contact/ContactId;-><init>(Ljava/lang/String;)V

    move-object v0, v2

    .line 515
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->mMultimediaMessagingSessionEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/MultimediaMessagingSessionEventBroadcaster;

    .line 517
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v3

    .line 515
    invoke-virtual {v2, v0, v3, p2, p3}, Lcom/sec/internal/tapi/service/broadcaster/MultimediaMessagingSessionEventBroadcaster;->broadcastMessageReceived(Lcom/gsma/services/rcs/contact/ContactId;Ljava/lang/String;[BLjava/lang/String;)V

    .line 518
    return-void
.end method

.method public onMessagesFlushed(Lcom/sec/internal/ims/im/ImSession;)V
    .locals 3
    .param p1, "session"    # Lcom/sec/internal/ims/im/ImSession;

    .line 522
    sget-object v0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onMessagesFlushed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 523
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->mMultimediaMessagingSessionEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/MultimediaMessagingSessionEventBroadcaster;

    new-instance v1, Lcom/gsma/services/rcs/contact/ContactId;

    .line 524
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/gsma/services/rcs/contact/ContactId;-><init>(Ljava/lang/String;)V

    .line 525
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v2

    .line 523
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/tapi/service/broadcaster/MultimediaMessagingSessionEventBroadcaster;->broadcastMessagesFlushed(Lcom/gsma/services/rcs/contact/ContactId;Ljava/lang/String;)V

    .line 526
    return-void
.end method

.method public onStateChanged(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImSession$SessionState;)V
    .locals 8
    .param p1, "session"    # Lcom/sec/internal/ims/im/ImSession;
    .param p2, "state"    # Lcom/sec/internal/ims/im/ImSession$SessionState;

    .line 475
    sget-object v0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onStateChanged: id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", state="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 476
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    .line 477
    .local v0, "remoteUri":Lcom/sec/ims/util/ImsUri;
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getImSessionClosedEvent()Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;

    move-result-object v1

    .line 478
    .local v1, "event":Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->isTimerExpired()Z

    move-result v2

    .line 479
    .local v2, "isTimerForSessionExpired":Z
    sget-object v3, Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;

    .line 481
    .local v3, "reasonCode":Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;
    if-eqz v0, :cond_5

    .line 482
    sget-object v4, Lcom/sec/internal/ims/im/ImSession$SessionState;->ESTABLISHED:Lcom/sec/internal/ims/im/ImSession$SessionState;

    if-ne p2, v4, :cond_0

    .line 483
    iget-object v4, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->mSessionEstablishCache:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 486
    :cond_0
    if-eqz v1, :cond_1

    .line 487
    iget-object v4, v1, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;->mResult:Lcom/sec/internal/ims/im/event/Result;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v4

    invoke-static {v4, p2}, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->translateError(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/ImSession$SessionState;)Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;

    move-result-object v3

    .line 490
    :cond_1
    sget-object v4, Lcom/sec/internal/ims/im/ImSession$SessionState;->CLOSED:Lcom/sec/internal/ims/im/ImSession$SessionState;

    if-ne p2, v4, :cond_2

    if-eqz v2, :cond_2

    .line 491
    sget-object v4, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v5, "onStateChanged: Timer is expired"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 492
    sget-object v3, Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;->ABORTED_BY_INACTIVITY:Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;

    .line 497
    :cond_2
    sget-object v4, Lcom/sec/internal/ims/im/ImSession$SessionState;->CLOSED:Lcom/sec/internal/ims/im/ImSession$SessionState;

    if-eq p2, v4, :cond_3

    sget-object v4, Lcom/sec/internal/ims/im/ImSession$SessionState;->FAILED_MEDIA:Lcom/sec/internal/ims/im/ImSession$SessionState;

    if-ne p2, v4, :cond_4

    .line 499
    :cond_3
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->removeMultimediaMessaging(Ljava/lang/String;)V

    .line 502
    :cond_4
    iget-object v4, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->mMultimediaMessagingSessionEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/MultimediaMessagingSessionEventBroadcaster;

    new-instance v5, Lcom/gsma/services/rcs/contact/ContactId;

    .line 503
    invoke-virtual {v0}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Lcom/gsma/services/rcs/contact/ContactId;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v6

    .line 504
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v7

    invoke-static {p2, v7}, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->translateState(Lcom/sec/internal/ims/im/ImSession$SessionState;Lcom/sec/internal/ims/im/ImDirection;)Lcom/gsma/services/rcs/extension/MultimediaSession$State;

    move-result-object v7

    .line 502
    invoke-virtual {v4, v5, v6, v7, v3}, Lcom/sec/internal/tapi/service/broadcaster/MultimediaMessagingSessionEventBroadcaster;->broadcastStateChanged(Lcom/gsma/services/rcs/contact/ContactId;Ljava/lang/String;Lcom/gsma/services/rcs/extension/MultimediaSession$State;Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;)V

    .line 506
    :cond_5
    return-void
.end method

.method public removeEventListener(Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;

    .line 377
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 378
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->serviceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    .line 379
    monitor-exit v0

    .line 380
    return-void

    .line 379
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public removeEventListener2(Lcom/gsma/services/rcs/extension/IMultimediaMessagingSessionListener;)V
    .locals 3
    .param p1, "listener"    # Lcom/gsma/services/rcs/extension/IMultimediaMessagingSessionListener;

    .line 391
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 392
    :try_start_0
    sget-object v1, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "removeEventListener2"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 393
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->mMultimediaMessagingSessionEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/MultimediaMessagingSessionEventBroadcaster;

    .line 394
    invoke-virtual {v1, p1}, Lcom/sec/internal/tapi/service/broadcaster/MultimediaMessagingSessionEventBroadcaster;->removeMultimediaMessagingEventListener(Lcom/gsma/services/rcs/extension/IMultimediaMessagingSessionListener;)V

    .line 395
    monitor-exit v0

    .line 396
    return-void

    .line 395
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public removeEventListener3(Lcom/gsma/services/rcs/extension/IMultimediaStreamingSessionListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/gsma/services/rcs/extension/IMultimediaStreamingSessionListener;

    .line 407
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 408
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->mMultimediaStreamingSessionEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/MultimediaStreamingSessionEventBroadcaster;

    invoke-virtual {v1, p1}, Lcom/sec/internal/tapi/service/broadcaster/MultimediaStreamingSessionEventBroadcaster;->removeMultimediaStreamingEventListener(Lcom/gsma/services/rcs/extension/IMultimediaStreamingSessionListener;)V

    .line 410
    monitor-exit v0

    .line 411
    return-void

    .line 410
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method removeMultimediaMessaging(Ljava/lang/String;)V
    .locals 1
    .param p1, "sessionId"    # Ljava/lang/String;

    .line 445
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->mMultimediaMessagingCache:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 446
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->mSessionEstablishCache:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 447
    return-void
.end method

.method public sendInstantMultimediaMessage(Ljava/lang/String;Lcom/gsma/services/rcs/contact/ContactId;[BLjava/lang/String;)V
    .locals 3
    .param p1, "serviceId"    # Ljava/lang/String;
    .param p2, "contact"    # Lcom/gsma/services/rcs/contact/ContactId;
    .param p3, "content"    # [B
    .param p4, "contentType"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 424
    const-string v0, "MultimediaSessionServiceImpl"

    if-nez p2, :cond_0

    .line 425
    const-string v1, "Cannot sendInstantMultimediaMessage, contact is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 426
    return-void

    .line 429
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "sendInstantMultimediaMessage,serviceId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "contactId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 430
    invoke-virtual {p2}, Lcom/gsma/services/rcs/contact/ContactId;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 429
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 432
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->mSessionModule:Lcom/sec/internal/ims/session/SessionModule;

    invoke-virtual {p2}, Lcom/gsma/services/rcs/contact/ContactId;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/util/UriUtil;->parseNumber(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-virtual {v0, p1, v1, p3, p4}, Lcom/sec/internal/ims/session/SessionModule;->sendInstantMultimediaMessage(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;[BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 436
    nop

    .line 437
    return-void

    .line 434
    :catch_0
    move-exception v0

    .line 435
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Lcom/sec/internal/tapi/service/api/ServerApiException;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/sec/internal/tapi/service/api/ServerApiException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public setInactivityTimeout(J)V
    .locals 3
    .param p1, "timeout"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 414
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setInactivityTimeout,timeout="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MultimediaSessionServiceImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 416
    :try_start_0
    invoke-static {p1, p2}, Lcom/sec/internal/ims/session/SessionModule;->setInactivityTimeout(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 419
    nop

    .line 420
    return-void

    .line 417
    :catch_0
    move-exception v0

    .line 418
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Lcom/sec/internal/tapi/service/api/ServerApiException;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/sec/internal/tapi/service/api/ServerApiException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
