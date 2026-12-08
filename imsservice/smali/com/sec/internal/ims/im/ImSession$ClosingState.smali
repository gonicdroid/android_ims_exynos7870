.class Lcom/sec/internal/ims/im/ImSession$ClosingState;
.super Lcom/sec/internal/ims/util/State;
.source "ImSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/ImSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ClosingState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/im/ImSession;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/im/ImSession;)V
    .locals 0

    .line 4920
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImSession$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p2, "x1"    # Lcom/sec/internal/ims/im/ImSession$1;

    .line 4920
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession$ClosingState;-><init>(Lcom/sec/internal/ims/im/ImSession;)V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 3

    .line 4923
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession$ClosingState;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " enter. "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/im/ImSession;->access$18400(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 4924
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v0}, Lcom/sec/internal/ims/im/ImSession;->access$6700(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImSessionListener;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v2, Lcom/sec/internal/ims/im/ImSession$SessionState;->CLOSING:Lcom/sec/internal/ims/im/ImSession$SessionState;

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/im/ImSessionListener;->onChatStatusUpdate(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImSession$SessionState;)V

    .line 4925
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 14
    .param p1, "msg"    # Landroid/os/Message;

    .line 4929
    const/4 v0, 0x1

    .line 4930
    .local v0, "retVal":Z
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ClosingState, processMessage: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " ChatId: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/ImSession;->access$18500(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 4931
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x0

    sparse-switch v1, :sswitch_data_0

    .line 5032
    const/4 v0, 0x0

    goto/16 :goto_2

    .line 4967
    :sswitch_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/ImSession;->access$7700(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;)V

    .line 4968
    goto/16 :goto_2

    .line 4992
    :sswitch_1
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1}, Lcom/sec/internal/ims/im/ImSession;->access$4100(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/ArrayDeque;

    move-result-object v1

    monitor-enter v1

    .line 4993
    :try_start_0
    new-instance v3, Ljava/util/ArrayList;

    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v4}, Lcom/sec/internal/ims/im/ImSession;->access$4100(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/ArrayDeque;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 4994
    .local v3, "l":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/MessageBase;

    .line 4995
    .local v5, "message":Lcom/sec/internal/ims/im/MessageBase;
    iget-object v6, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v7

    invoke-static {v6, v7}, Lcom/sec/internal/ims/im/ImSession;->access$3800(Lcom/sec/internal/ims/im/ImSession;I)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    move-result-object v6

    move-object v13, v6

    .line 4996
    .local v13, "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    if-eqz v13, :cond_1

    invoke-virtual {v13}, Lcom/sec/internal/ims/im/event/ImSessionInfo;->isSnFSession()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 4997
    nop

    .line 4998
    iget-object v6, v13, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mState:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    sget-object v7, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->ESTABLISHED:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    if-ne v6, v7, :cond_0

    iget-object v6, v13, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mRawHandle:Ljava/lang/Object;

    move-object v7, v6

    goto :goto_1

    :cond_0
    move-object v7, v2

    :goto_1
    iget-object v6, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 4999
    invoke-virtual {v6}, Lcom/sec/internal/ims/im/ImSession;->getConversationId()Ljava/lang/String;

    move-result-object v8

    iget-object v6, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v6}, Lcom/sec/internal/ims/im/ImSession;->getContributionId()Ljava/lang/String;

    move-result-object v9

    iget-object v6, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const/16 v10, 0x400

    .line 5000
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/MessageBase;->toList()Ljava/util/List;

    move-result-object v11

    invoke-virtual {v6, v10, v11}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v10

    iget-object v6, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 5001
    invoke-virtual {v6}, Lcom/sec/internal/ims/im/ImSession;->getChatData()Lcom/sec/internal/ims/im/ChatData;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/im/ChatData;->getOwnIMSI()Ljava/lang/String;

    move-result-object v11

    iget-object v6, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v6}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v12

    .line 4997
    move-object v6, v5

    invoke-virtual/range {v6 .. v12}, Lcom/sec/internal/ims/im/MessageBase;->sendDisplayedNotification(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;Ljava/lang/String;Z)V

    .line 5002
    iget-object v6, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v6}, Lcom/sec/internal/ims/im/ImSession;->access$4100(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/ArrayDeque;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/util/ArrayDeque;->remove(Ljava/lang/Object;)Z

    .line 5004
    .end local v5    # "message":Lcom/sec/internal/ims/im/MessageBase;
    .end local v13    # "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    :cond_1
    goto :goto_0

    .line 5005
    :cond_2
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$4100(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/ArrayDeque;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3

    .line 5006
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2, p1}, Lcom/sec/internal/ims/im/ImSession;->access$19000(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V

    .line 5008
    :cond_3
    monitor-exit v1

    .line 5009
    goto/16 :goto_2

    .line 5008
    .end local v3    # "l":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    :catchall_0
    move-exception v2

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v2

    .line 4976
    :sswitch_2
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/MessageBase;

    .line 4977
    .local v1, "message":Lcom/sec/internal/ims/im/MessageBase;
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/ImSession;->access$3800(Lcom/sec/internal/ims/im/ImSession;I)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    move-result-object v10

    .line 4978
    .local v10, "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    if-eqz v10, :cond_5

    invoke-virtual {v10}, Lcom/sec/internal/ims/im/event/ImSessionInfo;->isSnFSession()Z

    move-result v3

    if-eqz v3, :cond_5

    .line 4979
    nop

    .line 4980
    iget-object v3, v10, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mState:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    sget-object v4, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->ESTABLISHED:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    if-ne v3, v4, :cond_4

    iget-object v2, v10, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mRawHandle:Ljava/lang/Object;

    :cond_4
    move-object v4, v2

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 4981
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getConversationId()Ljava/lang/String;

    move-result-object v5

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getContributionId()Ljava/lang/String;

    move-result-object v6

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const/16 v3, 0x3fe

    .line 4982
    invoke-virtual {v2, v3, v1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v7

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 4983
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getChatData()Lcom/sec/internal/ims/im/ChatData;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ChatData;->getOwnIMSI()Ljava/lang/String;

    move-result-object v8

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v9

    .line 4979
    move-object v3, v1

    invoke-virtual/range {v3 .. v9}, Lcom/sec/internal/ims/im/MessageBase;->sendDeliveredNotification(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;Ljava/lang/String;Z)V

    goto/16 :goto_2

    .line 4985
    :cond_5
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2, p1}, Lcom/sec/internal/ims/im/ImSession;->access$18900(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V

    .line 4987
    goto/16 :goto_2

    .line 5018
    .end local v1    # "message":Lcom/sec/internal/ims/im/MessageBase;
    .end local v10    # "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    :sswitch_3
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1, p1}, Lcom/sec/internal/ims/im/ImSession;->access$19100(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V

    .line 5019
    goto/16 :goto_2

    .line 4947
    :sswitch_4
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/ImSession;->access$6800(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;)V

    .line 4948
    goto :goto_2

    .line 4938
    :sswitch_5
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1, p1}, Lcom/sec/internal/ims/im/ImSession;->access$13200(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V

    .line 4939
    goto :goto_2

    .line 5022
    :sswitch_6
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1}, Lcom/sec/internal/ims/im/ImSession;->access$6600(Lcom/sec/internal/ims/im/ImSession;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 5023
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const-string v2, "Voluntary departure in ClosingState. DeferMessage"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/ImSession;->access$19200(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 5024
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1, p1}, Lcom/sec/internal/ims/im/ImSession;->access$19300(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V

    goto :goto_2

    .line 5026
    :cond_6
    const/4 v0, 0x0

    .line 5028
    goto :goto_2

    .line 4951
    :sswitch_7
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1}, Lcom/sec/internal/ims/im/ImSession;->access$6600(Lcom/sec/internal/ims/im/ImSession;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 4952
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;

    .line 4953
    .local v1, "event":Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const-string v4, "Explicit departure is in progress. Reject the incoming invite"

    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/ImSession;->access$18700(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 4954
    const v3, 0x40000100    # 2.000061f

    const-string v4, "Explicit departure"

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 4955
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$6200(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v3

    new-instance v4, Lcom/sec/internal/ims/im/event/RejectImSessionParams;

    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v5}, Lcom/sec/internal/ims/im/ImSession;->access$8400(Lcom/sec/internal/ims/im/ImSession;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mRawHandle:Ljava/lang/Object;

    sget-object v7, Lcom/sec/internal/ims/im/ImSessionRejectReason;->VOLUNTARILY:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    invoke-direct {v4, v5, v6, v7, v2}, Lcom/sec/internal/ims/im/event/RejectImSessionParams;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/sec/internal/ims/im/ImSessionRejectReason;Landroid/os/Message;)V

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/im/IImServiceInterface;->rejectImSession(Lcom/sec/internal/ims/im/event/RejectImSessionParams;)V

    .line 4957
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$3700(Lcom/sec/internal/ims/im/ImSession;)V

    .line 4959
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v3, v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mRawHandle:Ljava/lang/Object;

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/ImSession;->access$5500(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/Object;)V

    .line 4960
    .end local v1    # "event":Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;
    goto :goto_2

    .line 4961
    :cond_7
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1, p1}, Lcom/sec/internal/ims/im/ImSession;->access$18800(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V

    .line 4963
    goto :goto_2

    .line 4934
    :sswitch_8
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$ClosingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1, p1}, Lcom/sec/internal/ims/im/ImSession;->access$18600(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V

    .line 4935
    nop

    .line 5036
    :goto_2
    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x3e9 -> :sswitch_8
        0x3eb -> :sswitch_8
        0x3f0 -> :sswitch_7
        0x3f6 -> :sswitch_6
        0x3f7 -> :sswitch_5
        0x3f8 -> :sswitch_4
        0x3f9 -> :sswitch_3
        0x3fd -> :sswitch_2
        0x3ff -> :sswitch_1
        0x403 -> :sswitch_0
        0x410 -> :sswitch_3
        0x412 -> :sswitch_3
        0x41a -> :sswitch_3
        0x41c -> :sswitch_3
        0x426 -> :sswitch_3
    .end sparse-switch
.end method
