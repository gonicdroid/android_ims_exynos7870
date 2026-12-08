.class public Lcom/sec/internal/tapi/service/api/MultimediaMessagingSessionImpl;
.super Lcom/gsma/services/rcs/extension/IMultimediaMessagingSession$Stub;
.source "MultimediaMessagingSessionImpl.java"


# static fields
.field private static final ENRICHED_CALL_PREFIX:Ljava/lang/String; = "+g.3gpp.icsi-ref=\"urn%3Aurn-7%3A3gpp-service.ims.icsi.gsma."

.field static final LOG_TAG:Ljava/lang/String; = "MMessagingSessionImpl"


# instance fields
.field private final mModule:Lcom/sec/internal/ims/session/SessionModule;

.field private final mSession:Lcom/sec/internal/ims/im/ImSession;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/session/SessionModule;Lcom/sec/internal/ims/im/ImSession;)V
    .locals 0
    .param p1, "module"    # Lcom/sec/internal/ims/session/SessionModule;
    .param p2, "session"    # Lcom/sec/internal/ims/im/ImSession;

    .line 57
    invoke-direct {p0}, Lcom/gsma/services/rcs/extension/IMultimediaMessagingSession$Stub;-><init>()V

    .line 61
    iput-object p1, p0, Lcom/sec/internal/tapi/service/api/MultimediaMessagingSessionImpl;->mModule:Lcom/sec/internal/ims/session/SessionModule;

    .line 62
    iput-object p2, p0, Lcom/sec/internal/tapi/service/api/MultimediaMessagingSessionImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    .line 70
    return-void
.end method

.method private static translateErrorCode(Lcom/sec/internal/ims/im/ImError;)Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;
    .locals 2
    .param p0, "error"    # Lcom/sec/internal/ims/im/ImError;

    .line 260
    sget-object v0, Lcom/sec/internal/tapi/service/api/MultimediaMessagingSessionImpl$1;->$SwitchMap$com$sec$internal$ims$im$ImError:[I

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImError;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 288
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;

    return-object v0

    .line 286
    :pswitch_0
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;->REJECT_REASON_SERVER_TIMEOUT:Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;

    return-object v0

    .line 284
    :pswitch_1
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;->REJECT_REASON_NOT_IMPLEMENTED:Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;

    return-object v0

    .line 282
    :pswitch_2
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;->REJECT_REASON_REMOTE_USER_INVALID:Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;

    return-object v0

    .line 280
    :pswitch_3
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;->REJECT_REASON_REQUEST_PENDING:Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;

    return-object v0

    .line 278
    :pswitch_4
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;->REJECT_REASON_TEMP_NOT_ACCEPTABLE:Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;

    return-object v0

    .line 276
    :pswitch_5
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;->REJECTED_BY_TIMEOUT:Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;

    return-object v0

    .line 274
    :pswitch_6
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;->REJECT_REASON_USER_CALL_BLOCK:Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;

    return-object v0

    .line 272
    :pswitch_7
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;->REJECT_REASON_SERVICE_UNAVAILABLE:Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;

    return-object v0

    .line 270
    :pswitch_8
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;->REJECT_REASON_REQ_TERMINATED:Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;

    return-object v0

    .line 268
    :pswitch_9
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;->REJECT_REASON_BAD_REQUEST:Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;

    return-object v0

    .line 266
    :pswitch_a
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;->REJECT_REASON_TEMP_UNAVAILABLE:Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;

    return-object v0

    .line 264
    :pswitch_b
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;->REJECT_REASON_DECLINE:Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;

    return-object v0

    .line 262
    :pswitch_c
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;->REJECT_REASON_BUSY:Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;

    return-object v0

    nop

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

.method private static translateServiceId(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p0, "serviceId"    # Ljava/lang/String;

    .line 155
    invoke-static {p0}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 156
    const-string v0, "+g.3gpp.icsi-ref=\"urn%3Aurn-7%3A3gpp-service.ims.icsi.gsma."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 157
    const-string v0, "gsma"

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 160
    :cond_0
    return-object p0
.end method


# virtual methods
.method public abortSession()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 79
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mypid: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 80
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " calling pid:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " calling uid:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " called abortSession"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 79
    const-string v1, "MMessagingSessionImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    const-string v0, "abortSession"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaMessagingSessionImpl;->mModule:Lcom/sec/internal/ims/session/SessionModule;

    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/MultimediaMessagingSessionImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/session/SessionModule;->abortSession(Ljava/lang/String;)V

    .line 85
    return-void
.end method

.method public acceptInvitation()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mypid: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " calling pid:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " calling uid:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 96
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " called acceptInvitation"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 94
    const-string v1, "MMessagingSessionImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaMessagingSessionImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImSession;->acceptSession(Z)V

    .line 99
    return-void
.end method

.method public flushMessages()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 257
    return-void
.end method

.method public getDirection()Lcom/gsma/services/rcs/RcsService$Direction;
    .locals 2

    .line 108
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaMessagingSessionImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImSession;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v0, v1, :cond_0

    .line 109
    sget-object v0, Lcom/gsma/services/rcs/RcsService$Direction;->OUTGOING:Lcom/gsma/services/rcs/RcsService$Direction;

    return-object v0

    .line 111
    :cond_0
    sget-object v0, Lcom/gsma/services/rcs/RcsService$Direction;->INCOMING:Lcom/gsma/services/rcs/RcsService$Direction;

    return-object v0
.end method

.method public getReasonCode()Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;
    .locals 4

    .line 120
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;

    .line 121
    .local v0, "reasonCode":Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/MultimediaMessagingSessionImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImSession;->getImSessionClosedEvent()Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;

    move-result-object v1

    .line 122
    .local v1, "event":Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;
    if-eqz v1, :cond_0

    .line 123
    iget-object v2, v1, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;->mResult:Lcom/sec/internal/ims/im/event/Result;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/internal/tapi/service/api/MultimediaMessagingSessionImpl;->translateErrorCode(Lcom/sec/internal/ims/im/ImError;)Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;

    move-result-object v0

    .line 124
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getReasonCode, event.mReason="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;->mResult:Lcom/sec/internal/ims/im/event/Result;

    .line 125
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " reasonCode="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 124
    const-string v3, "MMessagingSessionImpl"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    :cond_0
    return-object v0
.end method

.method public getRemoteContact()Lcom/gsma/services/rcs/contact/ContactId;
    .locals 3

    .line 138
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaMessagingSessionImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImSession;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    .line 139
    .local v0, "uri":Lcom/sec/ims/util/ImsUri;
    if-eqz v0, :cond_0

    .line 140
    new-instance v1, Lcom/gsma/services/rcs/contact/ContactId;

    invoke-virtual {v0}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/gsma/services/rcs/contact/ContactId;-><init>(Ljava/lang/String;)V

    return-object v1

    .line 142
    :cond_0
    const/4 v1, 0x0

    return-object v1
.end method

.method public getServiceId()Ljava/lang/String;
    .locals 1

    .line 151
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaMessagingSessionImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImSession;->getServiceId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/tapi/service/api/MultimediaMessagingSessionImpl;->translateServiceId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSessionId()Ljava/lang/String;
    .locals 1

    .line 169
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaMessagingSessionImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getState()Lcom/gsma/services/rcs/extension/MultimediaSession$State;
    .locals 2

    .line 178
    sget-object v0, Lcom/sec/internal/tapi/service/api/MultimediaMessagingSessionImpl$1;->$SwitchMap$com$sec$internal$ims$im$ImSession$SessionState:[I

    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/MultimediaMessagingSessionImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImSession;->getDetailedState()Lcom/sec/internal/ims/im/ImSession$SessionState;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImSession$SessionState;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_5

    const/4 v1, 0x2

    if-eq v0, v1, :cond_3

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    const/4 v1, 0x4

    if-eq v0, v1, :cond_1

    const/4 v1, 0x5

    if-eq v0, v1, :cond_0

    .line 198
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$State;->FAILED:Lcom/gsma/services/rcs/extension/MultimediaSession$State;

    return-object v0

    .line 196
    :cond_0
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$State;->ABORTED:Lcom/gsma/services/rcs/extension/MultimediaSession$State;

    return-object v0

    .line 194
    :cond_1
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$State;->ABORTED:Lcom/gsma/services/rcs/extension/MultimediaSession$State;

    return-object v0

    .line 192
    :cond_2
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$State;->STARTED:Lcom/gsma/services/rcs/extension/MultimediaSession$State;

    return-object v0

    .line 186
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaMessagingSessionImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImSession;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v0, v1, :cond_4

    .line 187
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$State;->INITIATING:Lcom/gsma/services/rcs/extension/MultimediaSession$State;

    return-object v0

    .line 189
    :cond_4
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$State;->ACCEPTING:Lcom/gsma/services/rcs/extension/MultimediaSession$State;

    return-object v0

    .line 180
    :cond_5
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaMessagingSessionImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImSession;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v0, v1, :cond_6

    .line 181
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$State;->INITIATING:Lcom/gsma/services/rcs/extension/MultimediaSession$State;

    return-object v0

    .line 183
    :cond_6
    sget-object v0, Lcom/gsma/services/rcs/extension/MultimediaSession$State;->INVITED:Lcom/gsma/services/rcs/extension/MultimediaSession$State;

    return-object v0
.end method

.method public rejectInvitation()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 206
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mypid: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 207
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " calling pid:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " calling uid:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 208
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " called rejectInvitation"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 206
    const-string v1, "MMessagingSessionImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 213
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaMessagingSessionImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImSession;->rejectSession()V

    .line 214
    return-void
.end method

.method public rejectInvitation2(Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;)V
    .locals 2
    .param p1, "reason"    # Lcom/gsma/services/rcs/extension/MultimediaSession$ReasonCode;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 222
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mypid: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 223
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " calling pid:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " calling uid:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 224
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " called rejectInvitation2 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 222
    const-string v1, "MMessagingSessionImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaMessagingSessionImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImSession;->rejectSession()V

    .line 231
    return-void
.end method

.method public sendMessage([BLjava/lang/String;)V
    .locals 3
    .param p1, "content"    # [B
    .param p2, "contentType"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 244
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "contentType: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MMessagingSessionImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 245
    invoke-virtual {p0}, Lcom/sec/internal/tapi/service/api/MultimediaMessagingSessionImpl;->getState()Lcom/gsma/services/rcs/extension/MultimediaSession$State;

    move-result-object v0

    .line 246
    .local v0, "state":Lcom/gsma/services/rcs/extension/MultimediaSession$State;
    sget-object v1, Lcom/gsma/services/rcs/extension/MultimediaSession$State;->INITIATING:Lcom/gsma/services/rcs/extension/MultimediaSession$State;

    if-eq v0, v1, :cond_1

    sget-object v1, Lcom/gsma/services/rcs/extension/MultimediaSession$State;->ACCEPTING:Lcom/gsma/services/rcs/extension/MultimediaSession$State;

    if-eq v0, v1, :cond_1

    sget-object v1, Lcom/gsma/services/rcs/extension/MultimediaSession$State;->STARTED:Lcom/gsma/services/rcs/extension/MultimediaSession$State;

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 247
    :cond_0
    new-instance v1, Lcom/sec/internal/tapi/service/api/ServerApiException;

    const-string v2, "Session not started"

    invoke-direct {v1, v2}, Lcom/sec/internal/tapi/service/api/ServerApiException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 250
    :cond_1
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/MultimediaMessagingSessionImpl;->mModule:Lcom/sec/internal/ims/session/SessionModule;

    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/MultimediaMessagingSessionImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, p1, p2}, Lcom/sec/internal/ims/session/SessionModule;->sendMultimediaMessage(Ljava/lang/String;[BLjava/lang/String;)V

    .line 251
    return-void
.end method
