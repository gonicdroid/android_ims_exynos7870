.class Lcom/sec/internal/ims/im/ImSession$DefaultState;
.super Lcom/sec/internal/ims/util/State;
.source "ImSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/ImSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DefaultState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/im/ImSession;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/im/ImSession;)V
    .locals 0

    .line 2837
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImSession$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p2, "x1"    # Lcom/sec/internal/ims/im/ImSession$1;

    .line 2837
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession$DefaultState;-><init>(Lcom/sec/internal/ims/im/ImSession;)V

    return-void
.end method

.method private onExtendToGroupChatDone(Landroid/os/Message;)V
    .locals 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 3220
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 3221
    .local v0, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/event/StartImSessionResult;

    .line 3222
    .local v1, "result":Lcom/sec/internal/ims/im/event/StartImSessionResult;
    iget-object v2, v0, Lcom/sec/internal/ims/util/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    .line 3223
    .local v2, "participants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    iget-object v3, v1, Lcom/sec/internal/ims/im/event/StartImSessionResult;->mResult:Lcom/sec/internal/ims/im/event/Result;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    if-ne v3, v4, :cond_0

    .line 3224
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/im/ImSession;->onAddParticipantsSucceeded(Ljava/util/List;)V

    goto :goto_0

    .line 3226
    :cond_0
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v4, Lcom/sec/internal/ims/im/ImErrorReason;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImErrorReason;

    invoke-virtual {v3, v2, v4}, Lcom/sec/internal/ims/im/ImSession;->onAddParticipantsFailed(Ljava/util/List;Lcom/sec/internal/ims/im/ImErrorReason;)V

    .line 3228
    :goto_0
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$3700(Lcom/sec/internal/ims/im/ImSession;)V

    .line 3229
    return-void
.end method


# virtual methods
.method public processMessage(Landroid/os/Message;)Z
    .locals 11
    .param p1, "msg"    # Landroid/os/Message;

    .line 2840
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DefaultState, processMessage: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " ChatId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/im/ImSession;->access$2900(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 2841
    const/4 v0, 0x1

    .line 2842
    .local v0, "retVal":Z
    iget v1, p1, Landroid/os/Message;->what:I

    const/16 v2, 0x3ec

    if-eq v1, v2, :cond_27

    const/16 v2, 0x3ed

    if-eq v1, v2, :cond_26

    const/16 v2, 0x3ef

    if-eq v1, v2, :cond_25

    const/16 v2, 0x3f8

    if-eq v1, v2, :cond_24

    const/16 v2, 0x406

    const/4 v3, 0x0

    if-eq v1, v2, :cond_23

    const/16 v2, 0x414

    if-eq v1, v2, :cond_20

    const/16 v2, 0x416

    if-eq v1, v2, :cond_1e

    const/16 v2, 0x409

    if-eq v1, v2, :cond_1d

    const/16 v2, 0x40a

    if-eq v1, v2, :cond_1b

    const/16 v2, 0x40c

    if-eq v1, v2, :cond_1a

    const/16 v2, 0x40d

    if-eq v1, v2, :cond_18

    const/16 v2, 0x418

    if-eq v1, v2, :cond_17

    const/16 v2, 0x419

    if-eq v1, v2, :cond_16

    const/16 v2, 0x428

    if-eq v1, v2, :cond_15

    const/16 v2, 0x429

    if-eq v1, v2, :cond_14

    const/4 v2, 0x1

    packed-switch v1, :pswitch_data_0

    packed-switch v1, :pswitch_data_1

    const/16 v4, 0x422

    packed-switch v1, :pswitch_data_2

    .line 3210
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unexpected event "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ". current state is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 3211
    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$9300(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/util/IState;

    move-result-object v3

    invoke-interface {v3}, Lcom/sec/internal/ims/util/IState;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 3210
    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/ImSession;->access$9400(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 3212
    const/4 v0, 0x0

    goto/16 :goto_8

    .line 3153
    :pswitch_0
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$8000(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 3154
    .local v1, "messageIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 3155
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 3156
    .local v3, "id":I
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v5}, Lcom/sec/internal/ims/im/ImSession;->access$8300(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/IGetter;

    move-result-object v5

    invoke-interface {v5, v3}, Lcom/sec/internal/ims/im/IGetter;->getMessage(I)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v5

    .line 3157
    .local v5, "message":Lcom/sec/internal/ims/im/MessageBase;
    if-eqz v5, :cond_0

    .line 3158
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/MessageBase;->getRevocationStatus()Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    move-result-object v6

    sget-object v7, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->SENDING:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    if-ne v6, v7, :cond_0

    .line 3159
    iget-object v6, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "EVENT_RESEND_MESSAGE_REVOKE_REQUEST : messageId:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/sec/internal/ims/im/ImSession;->access$8700(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 3160
    iget-object v6, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v6}, Lcom/sec/internal/ims/im/ImSession;->getConversationId()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 3161
    invoke-virtual {v7}, Lcom/sec/internal/ims/im/ImSession;->getContributionId()Ljava/lang/String;

    move-result-object v7

    iget-object v8, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 3162
    invoke-virtual {v8, v4, v5}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v8

    iget-object v9, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 3164
    invoke-virtual {v9}, Lcom/sec/internal/ims/im/ImSession;->getChatData()Lcom/sec/internal/ims/im/ChatData;

    move-result-object v9

    invoke-virtual {v9}, Lcom/sec/internal/ims/im/ChatData;->getOwnIMSI()Ljava/lang/String;

    move-result-object v9

    .line 3160
    invoke-virtual {v5, v6, v7, v8, v9}, Lcom/sec/internal/ims/im/MessageBase;->sendMessageRevokeRequest(Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;Ljava/lang/String;)V

    .line 3166
    .end local v3    # "id":I
    .end local v5    # "message":Lcom/sec/internal/ims/im/MessageBase;
    :cond_0
    goto :goto_0

    .line 3167
    :cond_1
    goto/16 :goto_8

    .line 3179
    .end local v1    # "messageIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    :pswitch_1
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    .line 3181
    .local v1, "imdnId":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$8000(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/Map;

    move-result-object v2

    const/4 v3, -0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v1, v4}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    move v4, v2

    .local v4, "id":I
    if-eq v2, v3, :cond_28

    .line 3182
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 3183
    .local v2, "message":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/MessageBase;>;"
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$8300(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/IGetter;

    move-result-object v3

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/im/IGetter;->getMessage(I)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 3184
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$6700(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImSessionListener;

    move-result-object v3

    sget-object v5, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->FAILED:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    iget-object v6, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-interface {v3, v5, v2, v6}, Lcom/sec/internal/ims/im/ImSessionListener;->onMessageRevocationDone(Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;Ljava/util/Collection;Lcom/sec/internal/ims/im/ImSession;)V

    .line 3185
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "EVENT_MESSAGE_REVOKE_OPERATION_TIMEOUT : msgId = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Lcom/sec/internal/ims/im/ImSession;->access$8900(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 3186
    .end local v2    # "message":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/MessageBase;>;"
    goto/16 :goto_8

    .line 3108
    .end local v1    # "imdnId":Ljava/lang/String;
    .end local v4    # "id":I
    :pswitch_2
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "EVENT_MESSAGE_REVOKE_TIMER_EXPIRED : "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v4}, Lcom/sec/internal/ims/im/ImSession;->access$8000(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/Map;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/ImSession;->access$8100(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 3109
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1, v3}, Lcom/sec/internal/ims/im/ImSession;->access$8202(Lcom/sec/internal/ims/im/ImSession;Z)Z

    .line 3110
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$8000(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 3111
    .local v1, "messageIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 3112
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 3113
    .restart local v3    # "id":I
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v4}, Lcom/sec/internal/ims/im/ImSession;->access$8300(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/IGetter;

    move-result-object v4

    invoke-interface {v4, v3}, Lcom/sec/internal/ims/im/IGetter;->getMessage(I)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v4

    .line 3114
    .local v4, "message":Lcom/sec/internal/ims/im/MessageBase;
    if-eqz v4, :cond_2

    .line 3115
    sget-object v5, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->PENDING:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/im/MessageBase;->updateRevocationStatus(Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;)V

    .line 3117
    .end local v3    # "id":I
    .end local v4    # "message":Lcom/sec/internal/ims/im/MessageBase;
    :cond_2
    goto :goto_1

    .line 3118
    :cond_3
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$6700(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImSessionListener;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$8400(Lcom/sec/internal/ims/im/ImSession;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 3119
    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ImSession;->getChatData()Lcom/sec/internal/ims/im/ChatData;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ChatData;->getOwnIMSI()Ljava/lang/String;

    move-result-object v4

    .line 3118
    invoke-interface {v2, v3, v1, v4}, Lcom/sec/internal/ims/im/ImSessionListener;->onMessageRevokeTimerExpired(Ljava/lang/String;Ljava/util/Collection;Ljava/lang/String;)V

    .line 3120
    goto/16 :goto_8

    .line 3170
    .end local v1    # "messageIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    :pswitch_3
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    .line 3171
    .local v1, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v2, v1, Lcom/sec/internal/ims/util/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/MessageBase;

    .line 3172
    .local v2, "message":Lcom/sec/internal/ims/im/MessageBase;
    iget-object v3, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/im/ImError;

    .line 3173
    .local v3, "error":Lcom/sec/internal/ims/im/ImError;
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "EVENT_SEND_MESSAGE_REVOKE_REQUEST_INTERNAL_DONE : msgId = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", result = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/im/ImSession;->access$8800(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 3175
    goto/16 :goto_8

    .line 3124
    .end local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    .end local v2    # "message":Lcom/sec/internal/ims/im/MessageBase;
    .end local v3    # "error":Lcom/sec/internal/ims/im/ImError;
    :pswitch_4
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    .line 3125
    .local v1, "messageIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "EVENT_SEND_MESSAGE_REVOKE_REQUEST : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Lcom/sec/internal/ims/im/ImSession;->access$8500(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 3126
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$6700(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImSessionListener;

    move-result-object v3

    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImSession;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v5

    iget-object v6, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v6}, Lcom/sec/internal/ims/im/ImSession;->getChatData()Lcom/sec/internal/ims/im/ChatData;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/im/ChatData;->getOwnIMSI()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v3, v5, v2, v6}, Lcom/sec/internal/ims/im/ImSessionListener;->setLegacyLatching(Lcom/sec/ims/util/ImsUri;ZLjava/lang/String;)V

    .line 3127
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 3128
    .local v2, "messages":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/MessageBase;>;"
    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 3129
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 3130
    .local v5, "id":I
    iget-object v6, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v6}, Lcom/sec/internal/ims/im/ImSession;->access$8300(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/IGetter;

    move-result-object v6

    invoke-interface {v6, v5}, Lcom/sec/internal/ims/im/IGetter;->getMessage(I)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v6

    .line 3131
    .local v6, "message":Lcom/sec/internal/ims/im/MessageBase;
    if-eqz v6, :cond_5

    invoke-virtual {v6}, Lcom/sec/internal/ims/im/MessageBase;->getRevocationStatus()Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    move-result-object v7

    sget-object v8, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->PENDING:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    if-ne v7, v8, :cond_5

    .line 3132
    iget-object v7, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v7}, Lcom/sec/internal/ims/im/ImSession;->getConversationId()Ljava/lang/String;

    move-result-object v7

    iget-object v8, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 3133
    invoke-virtual {v8}, Lcom/sec/internal/ims/im/ImSession;->getContributionId()Ljava/lang/String;

    move-result-object v8

    iget-object v9, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 3134
    invoke-virtual {v9, v4, v6}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v9

    iget-object v10, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 3135
    invoke-virtual {v10}, Lcom/sec/internal/ims/im/ImSession;->getChatData()Lcom/sec/internal/ims/im/ChatData;

    move-result-object v10

    invoke-virtual {v10}, Lcom/sec/internal/ims/im/ChatData;->getOwnIMSI()Ljava/lang/String;

    move-result-object v10

    .line 3132
    invoke-virtual {v6, v7, v8, v9, v10}, Lcom/sec/internal/ims/im/MessageBase;->sendMessageRevokeRequest(Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;Ljava/lang/String;)V

    .line 3136
    iget-object v7, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v7}, Lcom/sec/internal/ims/im/ImSession;->access$4000(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/internal/ims/im/ImConfig;->isCfsTrigger()Z

    move-result v7

    if-eqz v7, :cond_4

    .line 3137
    sget-object v7, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->SENDING:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/im/MessageBase;->updateRevocationStatus(Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;)V

    .line 3138
    iget-object v7, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v7}, Lcom/sec/internal/ims/im/ImSession;->access$6700(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImSessionListener;

    move-result-object v7

    invoke-virtual {v6}, Lcom/sec/internal/ims/im/MessageBase;->getImdnId()Ljava/lang/String;

    move-result-object v8

    iget-object v9, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v9}, Lcom/sec/internal/ims/im/ImSession;->access$8400(Lcom/sec/internal/ims/im/ImSession;)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v7, v8, v9}, Lcom/sec/internal/ims/im/ImSessionListener;->addToRevokingMessages(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 3140
    :cond_4
    invoke-interface {v2, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 3143
    :cond_5
    iget-object v7, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "EVENT_SEND_MESSAGE_REVOKE_REQUEST : message can\'t find - id : "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/sec/internal/ims/im/ImSession;->access$8600(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 3145
    .end local v5    # "id":I
    .end local v6    # "message":Lcom/sec/internal/ims/im/MessageBase;
    :goto_3
    goto/16 :goto_2

    .line 3146
    :cond_6
    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_28

    .line 3147
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$6700(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImSessionListener;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->NONE:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-interface {v3, v4, v2, v5}, Lcom/sec/internal/ims/im/ImSessionListener;->onMessageRevocationDone(Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;Ljava/util/Collection;Lcom/sec/internal/ims/im/ImSession;)V

    goto/16 :goto_8

    .line 3093
    .end local v1    # "messageIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v2    # "messages":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/MessageBase;>;"
    :pswitch_5
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1}, Lcom/sec/internal/ims/im/ImSession;->access$7800(Lcom/sec/internal/ims/im/ImSession;)V

    .line 3094
    goto/16 :goto_8

    .line 2953
    :pswitch_6
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/FtMessage;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/ImSession;->access$4600(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/FtMessage;)V

    .line 2954
    goto/16 :goto_8

    .line 3089
    :pswitch_7
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/ImSession;->access$7700(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;)V

    .line 3090
    goto/16 :goto_8

    .line 3018
    :pswitch_8
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/ImSession;->access$5700(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 3019
    goto/16 :goto_8

    .line 2939
    :pswitch_9
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    .line 2940
    .local v1, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v2, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/event/Result;

    .line 2941
    .local v2, "result":Lcom/sec/internal/ims/im/event/Result;
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    if-ne v3, v4, :cond_7

    .line 2942
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const-string v4, "There is ENGINE Error during sending DISPLAYED"

    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/ImSession;->access$4500(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    goto/16 :goto_8

    .line 2944
    :cond_7
    iget-object v3, v1, Lcom/sec/internal/ims/util/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    .line 2945
    .local v3, "l":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_4
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_8

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/MessageBase;

    .line 2946
    .local v5, "message":Lcom/sec/internal/ims/im/MessageBase;
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/MessageBase;->onSendDisplayedNotificationDone()V

    .line 2947
    .end local v5    # "message":Lcom/sec/internal/ims/im/MessageBase;
    goto :goto_4

    .line 2949
    .end local v3    # "l":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    :cond_8
    goto/16 :goto_8

    .line 2909
    .end local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    .end local v2    # "result":Lcom/sec/internal/ims/im/event/Result;
    :pswitch_a
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1}, Lcom/sec/internal/ims/im/ImSession;->access$4000(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImConfig;->isAggrImdnSupported()Z

    move-result v1

    if-eqz v1, :cond_9

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v1

    if-eqz v1, :cond_9

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 2910
    invoke-static {v1}, Lcom/sec/internal/ims/im/ImSession;->access$4100(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/ArrayDeque;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->size()I

    move-result v1

    if-le v1, v2, :cond_9

    .line 2911
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1}, Lcom/sec/internal/ims/im/ImSession;->access$4200(Lcom/sec/internal/ims/im/ImSession;)V

    goto/16 :goto_8

    .line 2913
    :cond_9
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2914
    .local v1, "l":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    :goto_5
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$4100(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/ArrayDeque;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_a

    .line 2915
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$3400(Lcom/sec/internal/ims/im/ImSession;)I

    move-result v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/ImSession;->access$3500(Lcom/sec/internal/ims/im/ImSession;I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v3

    const-string v4, "num_of_display_notification_atonce"

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->intSetting(Ljava/lang/String;)I

    move-result v3

    if-ge v2, v3, :cond_a

    .line 2917
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$4100(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/ArrayDeque;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->pollFirst()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/MessageBase;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 2919
    :cond_a
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2, v1}, Lcom/sec/internal/ims/im/ImSession;->access$4300(Lcom/sec/internal/ims/im/ImSession;Ljava/util/List;)V

    .line 2921
    .end local v1    # "l":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    goto/16 :goto_8

    .line 2926
    :pswitch_b
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    .line 2927
    .local v1, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v2, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/event/Result;

    .line 2928
    .restart local v2    # "result":Lcom/sec/internal/ims/im/event/Result;
    iget-object v3, v1, Lcom/sec/internal/ims/util/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/im/MessageBase;

    .line 2929
    .local v3, "message":Lcom/sec/internal/ims/im/MessageBase;
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    if-ne v4, v5, :cond_b

    .line 2930
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const-string v5, "There is ENGINE Error during sending DELIVERED"

    invoke-static {v4, v5}, Lcom/sec/internal/ims/im/ImSession;->access$4400(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    goto/16 :goto_8

    .line 2932
    :cond_b
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/MessageBase;->onSendDeliveredNotificationDone()V

    .line 2934
    goto/16 :goto_8

    .line 2894
    .end local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    .end local v2    # "result":Lcom/sec/internal/ims/im/event/Result;
    .end local v3    # "message":Lcom/sec/internal/ims/im/MessageBase;
    :pswitch_c
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/MessageBase;

    .line 2895
    .local v1, "message":Lcom/sec/internal/ims/im/MessageBase;
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/ImSession;->access$3800(Lcom/sec/internal/ims/im/ImSession;I)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    move-result-object v9

    .line 2896
    .local v9, "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$3900(Lcom/sec/internal/ims/im/ImSession;)Ljava/lang/Object;

    move-result-object v2

    .line 2897
    .local v2, "rawHandle":Ljava/lang/Object;
    if-eqz v9, :cond_c

    invoke-virtual {v9}, Lcom/sec/internal/ims/im/event/ImSessionInfo;->isSnFSession()Z

    move-result v3

    if-eqz v3, :cond_c

    iget-object v3, v9, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mState:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    sget-object v4, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->ESTABLISHED:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    if-ne v3, v4, :cond_c

    .line 2899
    iget-object v2, v9, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mRawHandle:Ljava/lang/Object;

    move-object v10, v2

    goto :goto_6

    .line 2901
    :cond_c
    move-object v10, v2

    .end local v2    # "rawHandle":Ljava/lang/Object;
    .local v10, "rawHandle":Ljava/lang/Object;
    :goto_6
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getConversationId()Ljava/lang/String;

    move-result-object v4

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 2902
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getContributionId()Ljava/lang/String;

    move-result-object v5

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const/16 v3, 0x3fe

    .line 2903
    invoke-virtual {v2, v3, v1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v6

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 2904
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getChatData()Lcom/sec/internal/ims/im/ChatData;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ChatData;->getOwnIMSI()Ljava/lang/String;

    move-result-object v7

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v8

    .line 2901
    move-object v2, v1

    move-object v3, v10

    invoke-virtual/range {v2 .. v8}, Lcom/sec/internal/ims/im/MessageBase;->sendDeliveredNotification(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;Ljava/lang/String;Z)V

    .line 2905
    goto/16 :goto_8

    .line 3195
    .end local v1    # "message":Lcom/sec/internal/ims/im/MessageBase;
    .end local v9    # "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    .end local v10    # "rawHandle":Ljava/lang/Object;
    :pswitch_d
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession$DefaultState;->onExtendToGroupChatDone(Landroid/os/Message;)V

    .line 3196
    goto/16 :goto_8

    .line 3191
    :pswitch_e
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1, p1}, Lcom/sec/internal/ims/im/ImSession;->access$9000(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V

    .line 3192
    goto/16 :goto_8

    .line 3044
    :pswitch_f
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1}, Lcom/sec/internal/ims/im/ImSession;->access$6300(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_d

    .line 3045
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1}, Lcom/sec/internal/ims/im/ImSession;->access$6400(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/List;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const/16 v3, 0x3f6

    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3046
    goto/16 :goto_8

    .line 3049
    :cond_d
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/ImSessionStopReason;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/ImSession;->access$6500(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImSessionStopReason;)V

    .line 3050
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1}, Lcom/sec/internal/ims/im/ImSession;->access$6600(Lcom/sec/internal/ims/im/ImSession;)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 3051
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v2, Lcom/sec/internal/ims/im/ChatData$State;->NONE:Lcom/sec/internal/ims/im/ChatData$State;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/ImSession;->updateChatState(Lcom/sec/internal/ims/im/ChatData$State;)V

    .line 3052
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1}, Lcom/sec/internal/ims/im/ImSession;->access$6700(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImSessionListener;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/im/ImSessionListener;->onChatDeparted(Lcom/sec/internal/ims/im/ImSession;)V

    .line 3054
    :cond_e
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1}, Lcom/sec/internal/ims/im/ImSession;->access$3700(Lcom/sec/internal/ims/im/ImSession;)V

    .line 3055
    goto/16 :goto_8

    .line 3074
    :pswitch_10
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "EVENT_SEND_ISCOMPOSING_NOTIFICATION received in "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 3075
    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$7300(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/util/IState;

    move-result-object v3

    invoke-interface {v3}, Lcom/sec/internal/ims/util/IState;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 3074
    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/ImSession;->access$7400(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 3077
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1}, Lcom/sec/internal/ims/im/ImSession;->access$3400(Lcom/sec/internal/ims/im/ImSession;)I

    move-result v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/ImSession;->access$3500(Lcom/sec/internal/ims/im/ImSession;I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v1

    .line 3078
    .local v1, "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    if-eqz v1, :cond_f

    .line 3079
    const-string/jumbo v2, "trigger_capex_when_starttyping"

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_28

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 3080
    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$4000(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImConfig;->isImCapAlwaysOn()Z

    move-result v2

    if-nez v2, :cond_28

    .line 3081
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$7500(Lcom/sec/internal/ims/im/ImSession;)V

    goto/16 :goto_8

    .line 3084
    :cond_f
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const-string v3, "EVENT_SEND_ISCOMPOSING_NOTIFICATION : Failed to get strategy"

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/ImSession;->access$7600(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 3086
    goto/16 :goto_8

    .line 2869
    .end local v1    # "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    :pswitch_11
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage;

    .line 2870
    .local v1, "ftMsg":Lcom/sec/internal/ims/im/FtMessage;
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImSession;->getParticipantsUri()Ljava/util/Set;

    move-result-object v3

    .line 2871
    .local v3, "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    instance-of v4, v1, Lcom/sec/internal/ims/im/FtMsrpMessage;

    if-eqz v4, :cond_10

    .line 2872
    sget v4, Lcom/sec/ims/options/Capabilities;->FEATURE_FT_SERVICE:I

    goto :goto_7

    :cond_10
    sget v4, Lcom/sec/ims/options/Capabilities;->FEATURE_FT_HTTP:I

    :goto_7
    move v10, v4

    .line 2873
    .local v10, "capa":I
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v4}, Lcom/sec/internal/ims/im/ImSession;->access$3400(Lcom/sec/internal/ims/im/ImSession;)I

    move-result v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/im/ImSession;->access$3500(Lcom/sec/internal/ims/im/ImSession;I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v4

    int-to-long v6, v10

    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 2874
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImSession;->getChatType()Lcom/sec/internal/ims/im/ChatData$ChatType;

    move-result-object v8

    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v5, v1}, Lcom/sec/internal/ims/im/ImSession;->isBroadcastMsg(Lcom/sec/internal/ims/im/MessageBase;)Z

    move-result v9

    .line 2873
    move-object v5, v3

    invoke-interface/range {v4 .. v9}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->checkCapability(Ljava/util/Set;JLcom/sec/internal/ims/im/ChatData$ChatType;Z)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    move-result-object v4

    .line 2876
    .local v4, "strategyResponse":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    invoke-virtual {v4}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;->getStatusCode()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    move-result-object v5

    sget-object v6, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_SLM:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    if-ne v5, v6, :cond_11

    .line 2877
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtMessage;->isFtSms()Z

    move-result v5

    if-nez v5, :cond_11

    .line 2878
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtMessage;->attachSlmFile()V

    goto/16 :goto_8

    .line 2879
    :cond_11
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v5

    if-eqz v5, :cond_12

    instance-of v5, v1, Lcom/sec/internal/ims/im/FtMsrpMessage;

    if-eqz v5, :cond_12

    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v5, v1}, Lcom/sec/internal/ims/im/ImSession;->isBroadcastMsg(Lcom/sec/internal/ims/im/MessageBase;)Z

    move-result v5

    if-nez v5, :cond_12

    .line 2881
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2, p1}, Lcom/sec/internal/ims/im/ImSession;->access$3600(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V

    .line 2882
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$3700(Lcom/sec/internal/ims/im/ImSession;)V

    goto/16 :goto_8

    .line 2884
    :cond_12
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/FtMessage;->attachFile(Z)V

    .line 2886
    goto/16 :goto_8

    .line 3003
    .end local v1    # "ftMsg":Lcom/sec/internal/ims/im/FtMessage;
    .end local v3    # "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    .end local v4    # "strategyResponse":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    .end local v10    # "capa":I
    :pswitch_12
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    .line 3004
    .local v1, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v2, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/event/StartImSessionResult;

    .line 3005
    .local v2, "acceptResult":Lcom/sec/internal/ims/im/event/StartImSessionResult;
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "EVENT_ACCEPT_SNF_SESSION_DONE : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/ImSession;->access$5300(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 3006
    iget-object v3, v2, Lcom/sec/internal/ims/im/event/StartImSessionResult;->mResult:Lcom/sec/internal/ims/im/event/Result;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    if-eq v3, v4, :cond_13

    .line 3007
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v4, v2, Lcom/sec/internal/ims/im/event/StartImSessionResult;->mRawHandle:Ljava/lang/Object;

    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/ImSession;->access$5400(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    .line 3010
    :cond_13
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v4, v2, Lcom/sec/internal/ims/im/event/StartImSessionResult;->mRawHandle:Ljava/lang/Object;

    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/ImSession;->access$5500(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/Object;)V

    .line 3011
    goto/16 :goto_8

    .line 2993
    .end local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    .end local v2    # "acceptResult":Lcom/sec/internal/ims/im/event/StartImSessionResult;
    :pswitch_13
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;

    .line 2994
    .local v1, "event":Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v4, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->PENDING_INVITE:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    invoke-static {v2, v1, v4}, Lcom/sec/internal/ims/im/ImSession;->access$5000(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    move-result-object v2

    .line 2996
    .local v2, "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v4, v2}, Lcom/sec/internal/ims/im/ImSession;->access$5100(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImSessionInfo;)V

    .line 2998
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v5, v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mReceivedMessage:Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;

    invoke-static {v4, v5, v3}, Lcom/sec/internal/ims/im/ImSession;->access$5200(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;Z)V

    .line 2999
    goto/16 :goto_8

    .line 3206
    .end local v1    # "event":Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;
    .end local v2    # "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    :cond_14
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1}, Lcom/sec/internal/ims/im/ImSession;->access$9200(Lcom/sec/internal/ims/im/ImSession;)V

    .line 3207
    goto/16 :goto_8

    .line 3199
    :cond_15
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/ImIconData;

    .line 3200
    .local v1, "iconData":Lcom/sec/internal/ims/im/ImIconData;
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "EVENT_DOWNLOAD_GROUP_ICON_DONE : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/ImSession;->access$9100(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 3201
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/im/ImSession;->updateIconData(Lcom/sec/internal/ims/im/ImIconData;)V

    .line 3202
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$6700(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImSessionListener;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$8400(Lcom/sec/internal/ims/im/ImSession;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ImSession;->getIconData()Lcom/sec/internal/ims/im/ImIconData;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Lcom/sec/internal/ims/im/ImSessionListener;->onGroupChatIconUpdated(Ljava/lang/String;Lcom/sec/internal/ims/im/ImIconData;)V

    .line 3203
    goto/16 :goto_8

    .line 3068
    .end local v1    # "iconData":Lcom/sec/internal/ims/im/ImIconData;
    :cond_16
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "EVENT_REFRESH_CAPEX_UPDATE. current state is "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 3069
    invoke-static {v4}, Lcom/sec/internal/ims/im/ImSession;->access$7000(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/util/IState;

    move-result-object v4

    invoke-interface {v4}, Lcom/sec/internal/ims/util/IState;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 3068
    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/ImSession;->access$7100(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 3070
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1, v3}, Lcom/sec/internal/ims/im/ImSession;->access$7202(Lcom/sec/internal/ims/im/ImSession;Z)Z

    .line 3071
    goto/16 :goto_8

    .line 3014
    :cond_17
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/MessageBase;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/ImSession;->access$5600(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/MessageBase;)V

    .line 3015
    goto/16 :goto_8

    .line 2858
    :cond_18
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage;

    .line 2859
    .local v1, "ftMsg":Lcom/sec/internal/ims/im/FtMessage;
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v2

    if-eqz v2, :cond_19

    instance-of v2, v1, Lcom/sec/internal/ims/im/FtMsrpMessage;

    if-eqz v2, :cond_19

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/im/ImSession;->isBroadcastMsg(Lcom/sec/internal/ims/im/MessageBase;)Z

    move-result v2

    if-nez v2, :cond_19

    .line 2860
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtMessage;->getIsSlmSvcMsg()Z

    move-result v2

    if-nez v2, :cond_19

    .line 2861
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const-string v3, "EVENT_SEND_FILE in defaultState, conference uri will be changed"

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/ImSession;->access$3200(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 2862
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtMessage;->conferenceUriChanged()V

    .line 2863
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2, p1}, Lcom/sec/internal/ims/im/ImSession;->access$3300(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V

    goto/16 :goto_8

    .line 2865
    :cond_19
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtMessage;->sendFile()V

    .line 2867
    goto/16 :goto_8

    .line 3097
    .end local v1    # "ftMsg":Lcom/sec/internal/ims/im/FtMessage;
    :cond_1a
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    .line 3098
    .local v1, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v2, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/event/StartImSessionResult;

    .line 3099
    .local v2, "startResult":Lcom/sec/internal/ims/im/event/StartImSessionResult;
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v4, v2, Lcom/sec/internal/ims/im/event/StartImSessionResult;->mRawHandle:Ljava/lang/Object;

    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/ImSession;->access$5900(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    move-result-object v3

    .line 3100
    .local v3, "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "EVENT_START_SESSION_PROVISIONAL_RESPONSE : response="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/im/ImSession;->access$7900(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 3101
    if-eqz v3, :cond_28

    .line 3102
    iget-object v4, v2, Lcom/sec/internal/ims/im/event/StartImSessionResult;->mResult:Lcom/sec/internal/ims/im/event/Result;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v4

    iput-object v4, v3, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mLastProvisionalResponse:Lcom/sec/internal/ims/im/ImError;

    goto/16 :goto_8

    .line 2965
    .end local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    .end local v2    # "startResult":Lcom/sec/internal/ims/im/event/StartImSessionResult;
    .end local v3    # "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    :cond_1b
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/ImMessage;

    .line 2966
    .local v1, "message":Lcom/sec/internal/ims/im/ImMessage;
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImMessage;->getStatus()Lcom/sec/internal/ims/im/MessageBase$Status;

    move-result-object v2

    .line 2972
    .local v2, "status":Lcom/sec/internal/ims/im/MessageBase$Status;
    sget-object v3, Lcom/sec/internal/ims/im/MessageBase$Status;->TO_SEND:Lcom/sec/internal/ims/im/MessageBase$Status;

    if-eq v2, v3, :cond_1c

    sget-object v3, Lcom/sec/internal/ims/im/MessageBase$Status;->SENDING:Lcom/sec/internal/ims/im/MessageBase$Status;

    if-ne v2, v3, :cond_28

    .line 2973
    :cond_1c
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImMessage;->onSendMessageResponseTimeout()V

    goto/16 :goto_8

    .line 2961
    .end local v1    # "message":Lcom/sec/internal/ims/im/ImMessage;
    .end local v2    # "status":Lcom/sec/internal/ims/im/MessageBase$Status;
    :cond_1d
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1}, Lcom/sec/internal/ims/im/ImSession;->access$4800(Lcom/sec/internal/ims/im/ImSession;)V

    .line 2962
    goto/16 :goto_8

    .line 2979
    :cond_1e
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/ImMessage;

    .line 2980
    .local v1, "pendingMsg":Lcom/sec/internal/ims/im/ImMessage;
    if-eqz v1, :cond_28

    .line 2981
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "pendingMsg status : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImMessage;->getStatus()Lcom/sec/internal/ims/im/MessageBase$Status;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/ImSession;->access$4900(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 2982
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImMessage;->getStatus()Lcom/sec/internal/ims/im/MessageBase$Status;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/im/MessageBase$Status;->TO_SEND:Lcom/sec/internal/ims/im/MessageBase$Status;

    if-eq v2, v3, :cond_1f

    .line 2983
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImMessage;->getStatus()Lcom/sec/internal/ims/im/MessageBase$Status;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/im/MessageBase$Status;->SENDING:Lcom/sec/internal/ims/im/MessageBase$Status;

    if-ne v2, v3, :cond_28

    .line 2984
    :cond_1f
    sget-object v2, Lcom/sec/internal/ims/im/ImError;->SESSION_TIMED_OUT:Lcom/sec/internal/ims/im/ImError;

    sget-object v3, Lcom/sec/internal/ims/im/event/Result$Type;->ENGINE_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 2985
    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v2

    new-instance v3, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v4, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->DISPLAY_ERROR:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v3, v4}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    .line 2984
    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/im/ImMessage;->onSendMessageDone(Lcom/sec/internal/ims/im/event/Result;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;)V

    goto/16 :goto_8

    .line 3022
    .end local v1    # "pendingMsg":Lcom/sec/internal/ims/im/ImMessage;
    :cond_20
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    .line 3023
    .local v1, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v2, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    .line 3024
    .local v2, "rawHandle":Ljava/lang/Object;
    iget-object v3, v1, Lcom/sec/internal/ims/util/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    .line 3026
    .local v3, "sessionKey":Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "EVENT_START_SESSION_SYNCHRONOUS_DONE : sessionKey="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", rawHandle="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/im/ImSession;->access$5800(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 3028
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v4, v3}, Lcom/sec/internal/ims/im/ImSession;->access$5900(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    move-result-object v4

    .line 3029
    .local v4, "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    if-eqz v4, :cond_22

    .line 3030
    sget-object v5, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->STARTING:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    iput-object v5, v4, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mState:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    .line 3031
    iput-object v2, v4, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mRawHandle:Ljava/lang/Object;

    .line 3032
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v5}, Lcom/sec/internal/ims/im/ImSession;->access$3900(Lcom/sec/internal/ims/im/ImSession;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_21

    .line 3033
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v5, v2}, Lcom/sec/internal/ims/im/ImSession;->access$3902(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3035
    :cond_21
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v5, v2}, Lcom/sec/internal/ims/im/ImSession;->access$6000(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/Object;)V

    goto :goto_8

    .line 3037
    :cond_22
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "cannot find the imSessionInfo using sessionKey : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/im/ImSession;->access$6100(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 3038
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v5}, Lcom/sec/internal/ims/im/ImSession;->access$6200(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v5

    new-instance v6, Lcom/sec/internal/ims/im/event/StopImSessionParams;

    sget-object v7, Lcom/sec/internal/ims/im/ImSessionStopReason;->INVOLUNTARILY:Lcom/sec/internal/ims/im/ImSessionStopReason;

    const/4 v8, 0x0

    invoke-direct {v6, v2, v7, v8}, Lcom/sec/internal/ims/im/event/StopImSessionParams;-><init>(Ljava/lang/Object;Lcom/sec/internal/ims/im/ImSessionStopReason;Landroid/os/Message;)V

    invoke-interface {v5, v6}, Lcom/sec/internal/ims/im/IImServiceInterface;->stopImSession(Lcom/sec/internal/ims/im/event/StopImSessionParams;)V

    .line 3041
    goto :goto_8

    .line 2957
    .end local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    .end local v2    # "rawHandle":Ljava/lang/Object;
    .end local v3    # "sessionKey":Ljava/lang/String;
    .end local v4    # "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    :cond_23
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1, v3}, Lcom/sec/internal/ims/im/ImSession;->access$4702(Lcom/sec/internal/ims/im/ImSession;Z)Z

    .line 2958
    goto :goto_8

    .line 3059
    :cond_24
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/ImSession;->access$6800(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;)V

    .line 3060
    goto :goto_8

    .line 3063
    :cond_25
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/event/ImSessionEstablishedEvent;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/ImSession;->access$6900(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImSessionEstablishedEvent;)V

    .line 3064
    goto :goto_8

    .line 2849
    :cond_26
    :pswitch_14
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/MessageBase;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/ImSession;->access$3100(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/MessageBase;)V

    .line 2850
    goto :goto_8

    .line 2844
    :cond_27
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$DefaultState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/ImSession;->access$3000(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 2845
    nop

    .line 3216
    :cond_28
    :goto_8
    return v0

    :pswitch_data_0
    .packed-switch 0x3f2
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x3fb
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_14
        :pswitch_8
        :pswitch_7
        :pswitch_6
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x420
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
