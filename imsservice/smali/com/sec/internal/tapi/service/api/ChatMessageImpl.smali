.class public Lcom/sec/internal/tapi/service/api/ChatMessageImpl;
.super Lcom/gsma/services/rcs/chat/IChatMessage$Stub;
.source "ChatMessageImpl.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private mMsgId:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 29
    const-class v0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1
    .param p1, "msgId"    # Ljava/lang/String;

    .line 36
    invoke-direct {p0}, Lcom/gsma/services/rcs/chat/IChatMessage$Stub;-><init>()V

    .line 31
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->mMsgId:Ljava/lang/String;

    .line 37
    iput-object p1, p0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->mMsgId:Ljava/lang/String;

    .line 38
    return-void
.end method

.method private convertMessageStatus(I)Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;
    .locals 1
    .param p1, "status"    # I

    .line 189
    sget-object v0, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;->FAILED:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;

    .line 190
    .local v0, "result":Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;
    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 216
    :pswitch_0
    sget-object v0, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;->REJECTED:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;

    .line 217
    goto :goto_0

    .line 213
    :pswitch_1
    sget-object v0, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;->QUEUED:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;

    .line 214
    goto :goto_0

    .line 210
    :pswitch_2
    sget-object v0, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;->DISPLAY_REPORT_REQUESTED:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;

    .line 211
    goto :goto_0

    .line 207
    :pswitch_3
    sget-object v0, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;->QUEUED:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;

    .line 208
    goto :goto_0

    .line 204
    :pswitch_4
    sget-object v0, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;->FAILED:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;

    .line 205
    goto :goto_0

    .line 201
    :pswitch_5
    sget-object v0, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;->SENT:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;

    .line 202
    goto :goto_0

    .line 198
    :pswitch_6
    sget-object v0, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;->SENDING:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;

    .line 199
    goto :goto_0

    .line 195
    :pswitch_7
    sget-object v0, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;->DISPLAYED:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;

    .line 196
    goto :goto_0

    .line 192
    :pswitch_8
    sget-object v0, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;->DELIVERED:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;

    .line 193
    nop

    .line 221
    :goto_0
    return-object v0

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
.method public getChatId()Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 75
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "start : getChatId() mMsgId:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->mMsgId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 76
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v0

    .line 77
    .local v0, "cache":Lcom/sec/internal/ims/im/ImCache;
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->mMsgId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImCache;->queryMessageForOpenApi(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v1

    .line 78
    .local v1, "msg":Lcom/sec/internal/ims/im/MessageBase;
    if-eqz v1, :cond_0

    .line 79
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase;->getChatId()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 81
    :cond_0
    const/4 v2, 0x0

    return-object v2
.end method

.method public getContact()Lcom/gsma/services/rcs/contact/ContactId;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 87
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "start : getContact() mMsgId:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->mMsgId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v0

    .line 89
    .local v0, "cache":Lcom/sec/internal/ims/im/ImCache;
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->mMsgId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImCache;->queryMessageForOpenApi(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v1

    .line 90
    .local v1, "msg":Lcom/sec/internal/ims/im/MessageBase;
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 91
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v2

    .line 92
    .local v2, "contact":Ljava/lang/String;
    new-instance v3, Lcom/gsma/services/rcs/contact/ContactId;

    invoke-direct {v3, v2}, Lcom/gsma/services/rcs/contact/ContactId;-><init>(Ljava/lang/String;)V

    return-object v3

    .line 94
    .end local v2    # "contact":Ljava/lang/String;
    :cond_0
    const/4 v2, 0x0

    return-object v2
.end method

.method public getContent()Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 100
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "start : getTimestampDelivered() mMsgId:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->mMsgId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v0

    .line 102
    .local v0, "cache":Lcom/sec/internal/ims/im/ImCache;
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->mMsgId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImCache;->queryMessageForOpenApi(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v1

    .line 103
    .local v1, "msg":Lcom/sec/internal/ims/im/MessageBase;
    if-eqz v1, :cond_0

    .line 104
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase;->getBody()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 106
    :cond_0
    const/4 v2, 0x0

    return-object v2
.end method

.method public getDirection()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 112
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "start : getDirection() mMsgId:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->mMsgId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v0

    .line 114
    .local v0, "cache":Lcom/sec/internal/ims/im/ImCache;
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->mMsgId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImCache;->queryMessageForOpenApi(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v1

    .line 115
    .local v1, "msg":Lcom/sec/internal/ims/im/MessageBase;
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 116
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImDirection;->ordinal()I

    move-result v2

    return v2

    .line 118
    :cond_0
    const/4 v2, 0x0

    return v2
.end method

.method public getId()Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 124
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "start : getId() mMsgId:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->mMsgId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 125
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v0

    .line 126
    .local v0, "cache":Lcom/sec/internal/ims/im/ImCache;
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->mMsgId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImCache;->queryMessageForOpenApi(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v1

    .line 127
    .local v1, "msg":Lcom/sec/internal/ims/im/MessageBase;
    if-eqz v1, :cond_0

    .line 128
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 130
    :cond_0
    const/4 v2, 0x0

    return-object v2
.end method

.method public getMaapTrafficType()Ljava/lang/String;
    .locals 6
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 154
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "start : getMaapTrafficType() mMsgId:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->mMsgId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v0

    .line 156
    .local v0, "cache":Lcom/sec/internal/ims/im/ImCache;
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->mMsgId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImCache;->queryMessageForOpenApi(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v1

    .line 157
    .local v1, "msg":Lcom/sec/internal/ims/im/MessageBase;
    if-eqz v1, :cond_0

    .line 158
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase;->getMaapTrafficType()Ljava/lang/String;

    move-result-object v2

    .line 159
    .local v2, "maapTrafficType":Ljava/lang/String;
    sget-object v3, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getMaapTrafficType, maapTrafficType = ["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "]"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 160
    return-object v2

    .line 162
    .end local v2    # "maapTrafficType":Ljava/lang/String;
    :cond_0
    const/4 v2, 0x0

    return-object v2
.end method

.method public getMimeType()Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 136
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "start : getMimeType() mMsgId:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->mMsgId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v0

    .line 138
    .local v0, "cache":Lcom/sec/internal/ims/im/ImCache;
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->mMsgId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImCache;->queryMessageForOpenApi(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v1

    .line 139
    .local v1, "msg":Lcom/sec/internal/ims/im/MessageBase;
    if-eqz v1, :cond_0

    .line 140
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase;->getContentType()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 142
    :cond_0
    const/4 v2, 0x0

    return-object v2
.end method

.method public getReasonCode()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 168
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "start : getReasonCode() mMsgId:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->mMsgId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 169
    sget-object v0, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$ReasonCode;

    invoke-virtual {v0}, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$ReasonCode;->toInt()I

    move-result v0

    return v0
.end method

.method public getStatus()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 175
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "start : getId() mMsgId:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->mMsgId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 176
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v0

    .line 177
    .local v0, "cache":Lcom/sec/internal/ims/im/ImCache;
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->mMsgId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImCache;->queryMessageForOpenApi(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v1

    .line 178
    .local v1, "msg":Lcom/sec/internal/ims/im/MessageBase;
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase;->getStatus()Lcom/sec/internal/ims/im/MessageBase$Status;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 179
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase;->getStatus()Lcom/sec/internal/ims/im/MessageBase$Status;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/MessageBase$Status;->ordinal()I

    move-result v2

    invoke-direct {p0, v2}, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->convertMessageStatus(I)Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;

    move-result-object v2

    invoke-virtual {v2}, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;->toInt()I

    move-result v2

    return v2

    .line 181
    :cond_0
    const/4 v2, 0x0

    return v2
.end method

.method public getTimestamp()J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 227
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "start : getTimestamp() mMsgId:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->mMsgId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v0

    .line 229
    .local v0, "cache":Lcom/sec/internal/ims/im/ImCache;
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->mMsgId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImCache;->queryMessageForOpenApi(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v1

    .line 230
    .local v1, "msg":Lcom/sec/internal/ims/im/MessageBase;
    if-eqz v1, :cond_0

    .line 231
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase;->getInsertedTimestamp()J

    move-result-wide v2

    return-wide v2

    .line 233
    :cond_0
    const-wide/16 v2, 0x0

    return-wide v2
.end method

.method public getTimestampDelivered()J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 47
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : getTimestampDelivered()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 48
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v0

    .line 49
    .local v0, "cache":Lcom/sec/internal/ims/im/ImCache;
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->mMsgId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImCache;->queryMessageForOpenApi(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v1

    .line 50
    .local v1, "msg":Lcom/sec/internal/ims/im/MessageBase;
    if-eqz v1, :cond_0

    .line 51
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase;->getDeliveredTimestamp()J

    move-result-wide v2

    return-wide v2

    .line 53
    :cond_0
    const-wide/16 v2, 0x0

    return-wide v2
.end method

.method public getTimestampDisplayed()J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 63
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "start : getTimestampDelivered() msgId:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->mMsgId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 64
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v0

    .line 65
    .local v0, "cache":Lcom/sec/internal/ims/im/ImCache;
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->mMsgId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImCache;->queryMessageForOpenApi(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v1

    .line 66
    .local v1, "msg":Lcom/sec/internal/ims/im/MessageBase;
    if-eqz v1, :cond_0

    .line 67
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase;->getDisplayedTimestamp()Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    return-wide v2

    .line 69
    :cond_0
    const-wide/16 v2, 0x0

    return-wide v2
.end method

.method public getTimestampSent()J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 239
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "start : getTimestampSent() mMsgId:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->mMsgId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 240
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v0

    .line 241
    .local v0, "cache":Lcom/sec/internal/ims/im/ImCache;
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->mMsgId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImCache;->queryMessageForOpenApi(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v1

    .line 242
    .local v1, "msg":Lcom/sec/internal/ims/im/MessageBase;
    if-eqz v1, :cond_0

    .line 243
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase;->getSentTimestamp()J

    move-result-wide v2

    return-wide v2

    .line 245
    :cond_0
    const-wide/16 v2, 0x0

    return-wide v2
.end method

.method public isExpiredDelivery()Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 258
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "start : getTimestampSent() mMsgId:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->mMsgId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v0

    .line 260
    .local v0, "cache":Lcom/sec/internal/ims/im/ImCache;
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;->mMsgId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImCache;->queryMessageForOpenApi(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v1

    .line 261
    .local v1, "msg":Lcom/sec/internal/ims/im/MessageBase;
    if-eqz v1, :cond_0

    .line 262
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase;->getNotificationStatus()Lcom/sec/internal/ims/im/NotificationStatus;

    move-result-object v2

    .line 263
    .local v2, "status":Lcom/sec/internal/ims/im/NotificationStatus;
    sget-object v3, Lcom/sec/internal/ims/im/NotificationStatus;->NONE:Lcom/sec/internal/ims/im/NotificationStatus;

    if-ne v2, v3, :cond_0

    .line 264
    const/4 v3, 0x1

    return v3

    .line 267
    .end local v2    # "status":Lcom/sec/internal/ims/im/NotificationStatus;
    :cond_0
    const/4 v2, 0x0

    return v2
.end method

.method public isRead()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 252
    const/4 v0, 0x1

    return v0
.end method
