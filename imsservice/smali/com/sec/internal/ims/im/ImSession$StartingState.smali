.class Lcom/sec/internal/ims/im/ImSession$StartingState;
.super Lcom/sec/internal/ims/util/State;
.source "ImSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/ImSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "StartingState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/im/ImSession;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/im/ImSession;)V
    .locals 0

    .line 3614
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImSession$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p2, "x1"    # Lcom/sec/internal/ims/im/ImSession$1;

    .line 3614
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession$StartingState;-><init>(Lcom/sec/internal/ims/im/ImSession;)V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 3

    .line 3617
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession$StartingState;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " enter. "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/im/ImSession;->access$12700(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 3618
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v0}, Lcom/sec/internal/ims/im/ImSession;->access$6700(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImSessionListener;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v2, Lcom/sec/internal/ims/im/ImSession$SessionState;->STARTING:Lcom/sec/internal/ims/im/ImSession$SessionState;

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/im/ImSessionListener;->onChatStatusUpdate(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImSession$SessionState;)V

    .line 3620
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v1, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->NONE:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/im/ImSession;->access$12802(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImSession$ClosedReason;)Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    .line 3621
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v0}, Lcom/sec/internal/ims/im/ImSession;->access$6600(Lcom/sec/internal/ims/im/ImSession;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImSession;->isAutoRejoinSession()Z

    move-result v0

    if-nez v0, :cond_0

    .line 3622
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v0}, Lcom/sec/internal/ims/im/ImSession;->access$12900(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ChatData;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ChatData$State;->INACTIVE:Lcom/sec/internal/ims/im/ChatData$State;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ChatData;->updateState(Lcom/sec/internal/ims/im/ChatData$State;)V

    .line 3624
    :cond_0
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 11
    .param p1, "msg"    # Landroid/os/Message;

    .line 3629
    const/4 v0, 0x1

    .line 3631
    .local v0, "retVal":Z
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "StartingState, processMessage: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " ChatId: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/ImSession;->access$13000(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 3632
    iget v1, p1, Landroid/os/Message;->what:I

    const/16 v2, 0x3ea

    if-eq v1, v2, :cond_18

    const/16 v2, 0x3eb

    const-string/jumbo v3, "trigger_invite_after_18x"

    const/4 v4, 0x0

    if-eq v1, v2, :cond_12

    const/16 v2, 0x3f0

    if-eq v1, v2, :cond_e

    const/16 v2, 0x3f1

    if-eq v1, v2, :cond_d

    const/16 v2, 0x3fd

    if-eq v1, v2, :cond_b

    const/16 v2, 0x403

    if-eq v1, v2, :cond_a

    const/16 v2, 0x410

    if-eq v1, v2, :cond_9

    const/16 v2, 0x412

    if-eq v1, v2, :cond_9

    const/16 v2, 0x41a

    if-eq v1, v2, :cond_9

    const/16 v2, 0x41c

    if-eq v1, v2, :cond_9

    const/16 v2, 0x426

    if-eq v1, v2, :cond_9

    const/16 v2, 0x40b

    if-eq v1, v2, :cond_6

    const/16 v2, 0x40c

    if-eq v1, v2, :cond_1

    packed-switch v1, :pswitch_data_0

    .line 3797
    const/4 v0, 0x0

    goto/16 :goto_2

    .line 3687
    :pswitch_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/ImSession;->access$6800(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;)V

    .line 3688
    goto/16 :goto_2

    .line 3638
    :pswitch_1
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1, p1}, Lcom/sec/internal/ims/im/ImSession;->access$13200(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V

    .line 3639
    goto/16 :goto_2

    .line 3758
    :pswitch_2
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1}, Lcom/sec/internal/ims/im/ImSession;->access$6600(Lcom/sec/internal/ims/im/ImSession;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 3759
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const-string v2, "Voluntary departure in StartingState. DeferMessage."

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/ImSession;->access$14400(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 3760
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1, p1}, Lcom/sec/internal/ims/im/ImSession;->access$14500(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V

    goto/16 :goto_2

    .line 3762
    :cond_0
    const/4 v0, 0x0

    .line 3764
    goto/16 :goto_2

    .line 3768
    :cond_1
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    .line 3769
    .local v1, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v2, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/event/StartImSessionResult;

    .line 3770
    .local v2, "startResult":Lcom/sec/internal/ims/im/event/StartImSessionResult;
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v6, v2, Lcom/sec/internal/ims/im/event/StartImSessionResult;->mRawHandle:Ljava/lang/Object;

    invoke-static {v5, v6}, Lcom/sec/internal/ims/im/ImSession;->access$5900(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    move-result-object v5

    .line 3771
    .local v5, "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    iget-object v6, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "EVENT_START_SESSION_PROVISIONAL_RESPONSE : response="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/sec/internal/ims/im/ImSession;->access$14600(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 3772
    iget-object v6, v2, Lcom/sec/internal/ims/im/event/StartImSessionResult;->mResult:Lcom/sec/internal/ims/im/event/Result;

    invoke-virtual {v6}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v6

    .line 3773
    .local v6, "error":Lcom/sec/internal/ims/im/ImError;
    if-eqz v5, :cond_19

    .line 3774
    iget-object v7, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v7}, Lcom/sec/internal/ims/im/ImSession;->access$10000(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_5

    iget-object v7, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 3775
    invoke-static {v7}, Lcom/sec/internal/ims/im/ImSession;->access$10000(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/List;

    move-result-object v8

    invoke-interface {v8, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/sec/internal/ims/im/MessageBase;

    invoke-virtual {v8}, Lcom/sec/internal/ims/im/MessageBase;->getBody()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/sec/internal/ims/im/ImSession;->access$13500(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_5

    iget-object v7, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 3776
    invoke-static {v7}, Lcom/sec/internal/ims/im/ImSession;->access$13400(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    iget-object v7, v5, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mLastProvisionalResponse:Lcom/sec/internal/ims/im/ImError;

    if-eqz v7, :cond_2

    iget-object v7, v5, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mLastProvisionalResponse:Lcom/sec/internal/ims/im/ImError;

    sget-object v8, Lcom/sec/internal/ims/im/ImError;->TRYING:Lcom/sec/internal/ims/im/ImError;

    if-ne v7, v8, :cond_5

    .line 3779
    :cond_2
    iget-object v7, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v7}, Lcom/sec/internal/ims/im/ImSession;->access$3400(Lcom/sec/internal/ims/im/ImSession;)I

    move-result v8

    invoke-static {v7, v8}, Lcom/sec/internal/ims/im/ImSession;->access$3500(Lcom/sec/internal/ims/im/ImSession;I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v7

    invoke-interface {v7, v3}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 3780
    sget-object v3, Lcom/sec/internal/ims/im/ImError;->RINGING:Lcom/sec/internal/ims/im/ImError;

    if-eq v6, v3, :cond_3

    sget-object v3, Lcom/sec/internal/ims/im/ImError;->CALL_IS_BEING_FORWARDED:Lcom/sec/internal/ims/im/ImError;

    if-eq v6, v3, :cond_3

    sget-object v3, Lcom/sec/internal/ims/im/ImError;->SESSION_PROGRESS:Lcom/sec/internal/ims/im/ImError;

    if-ne v6, v3, :cond_5

    .line 3783
    :cond_3
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$10000(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v4}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/MessageBase;

    .line 3784
    .local v3, "message":Lcom/sec/internal/ims/im/MessageBase;
    iget-object v7, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v8, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->NORMAL:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    invoke-static {v7, v3, v8, v4}, Lcom/sec/internal/ims/im/ImSession;->access$10100(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;Z)V

    .line 3785
    .end local v3    # "message":Lcom/sec/internal/ims/im/MessageBase;
    goto :goto_0

    .line 3786
    :cond_4
    iget-object v3, v5, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mLastProvisionalResponse:Lcom/sec/internal/ims/im/ImError;

    if-nez v3, :cond_5

    .line 3787
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$10000(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v4}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/MessageBase;

    .line 3788
    .restart local v3    # "message":Lcom/sec/internal/ims/im/MessageBase;
    iget-object v7, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v8, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->NORMAL:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    invoke-static {v7, v3, v8, v4}, Lcom/sec/internal/ims/im/ImSession;->access$10100(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;Z)V

    .line 3791
    .end local v3    # "message":Lcom/sec/internal/ims/im/MessageBase;
    :cond_5
    :goto_0
    iput-object v6, v5, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mLastProvisionalResponse:Lcom/sec/internal/ims/im/ImError;

    goto/16 :goto_2

    .line 3743
    .end local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    .end local v2    # "startResult":Lcom/sec/internal/ims/im/event/StartImSessionResult;
    .end local v5    # "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    .end local v6    # "error":Lcom/sec/internal/ims/im/ImError;
    :cond_6
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/ImSession;->access$5900(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    move-result-object v1

    .line 3744
    .local v1, "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    if-eqz v1, :cond_8

    .line 3745
    iget-object v2, v1, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mState:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    sget-object v3, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->ESTABLISHED:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    if-eq v2, v3, :cond_7

    .line 3746
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const-string v3, "Stack response expires, close session and fallback"

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/ImSession;->access$14100(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 3747
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v3, v1, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mRawHandle:Ljava/lang/Object;

    sget-object v4, Lcom/sec/internal/ims/im/ImSessionStopReason;->NO_RESPONSE:Lcom/sec/internal/ims/im/ImSessionStopReason;

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/im/ImSession;->access$13900(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/Object;Lcom/sec/internal/ims/im/ImSessionStopReason;)V

    goto/16 :goto_2

    .line 3749
    :cond_7
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "EVENT_SESSION_ESTABLISHMENT_TIMEOUT : established "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/ImSession;->access$14200(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    goto/16 :goto_2

    .line 3752
    :cond_8
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "EVENT_SESSION_ESTABLISHMENT_TIMEOUT : unknown rawHandle="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/ImSession;->access$14300(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 3754
    goto/16 :goto_2

    .line 3738
    .end local v1    # "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    :cond_9
    :pswitch_3
    const/4 v1, 0x1

    iput v1, p1, Landroid/os/Message;->arg1:I

    .line 3739
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1, p1}, Lcom/sec/internal/ims/im/ImSession;->access$14000(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V

    .line 3740
    goto/16 :goto_2

    .line 3729
    :cond_a
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/ImSession;->access$7700(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;)V

    .line 3730
    goto/16 :goto_2

    .line 3672
    :cond_b
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/MessageBase;

    .line 3673
    .local v1, "message":Lcom/sec/internal/ims/im/MessageBase;
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/ImSession;->access$3800(Lcom/sec/internal/ims/im/ImSession;I)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    move-result-object v9

    .line 3674
    .local v9, "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    const/4 v2, 0x0

    .line 3675
    .local v2, "rawHandle":Ljava/lang/Object;
    if-eqz v9, :cond_c

    invoke-virtual {v9}, Lcom/sec/internal/ims/im/event/ImSessionInfo;->isSnFSession()Z

    move-result v3

    if-eqz v3, :cond_c

    iget-object v3, v9, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mState:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    sget-object v4, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->ESTABLISHED:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    if-ne v3, v4, :cond_c

    .line 3677
    iget-object v2, v9, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mRawHandle:Ljava/lang/Object;

    move-object v10, v2

    goto :goto_1

    .line 3679
    :cond_c
    move-object v10, v2

    .end local v2    # "rawHandle":Ljava/lang/Object;
    .local v10, "rawHandle":Ljava/lang/Object;
    :goto_1
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 3680
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getConversationId()Ljava/lang/String;

    move-result-object v4

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getContributionId()Ljava/lang/String;

    move-result-object v5

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const/16 v3, 0x3fe

    .line 3681
    invoke-virtual {v2, v3, v1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v6

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 3682
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getChatData()Lcom/sec/internal/ims/im/ChatData;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ChatData;->getOwnIMSI()Ljava/lang/String;

    move-result-object v7

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v8

    .line 3679
    move-object v2, v1

    move-object v3, v10

    invoke-virtual/range {v2 .. v8}, Lcom/sec/internal/ims/im/MessageBase;->sendDeliveredNotification(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;Ljava/lang/String;Z)V

    .line 3683
    goto/16 :goto_2

    .line 3642
    .end local v1    # "message":Lcom/sec/internal/ims/im/MessageBase;
    .end local v9    # "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    .end local v10    # "rawHandle":Ljava/lang/Object;
    :cond_d
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1, p1}, Lcom/sec/internal/ims/im/ImSession;->access$13300(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V

    .line 3643
    goto/16 :goto_2

    .line 3693
    :cond_e
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;

    .line 3694
    .local v1, "event":Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "race-condition : mRawHandle="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/ImSession;->access$13700(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 3695
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " race : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v3, 0x40000100    # 2.000061f

    invoke-static {v3, v2}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 3696
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$6600(Lcom/sec/internal/ims/im/ImSession;)Z

    move-result v2

    const/4 v5, 0x0

    if-eqz v2, :cond_f

    .line 3697
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const-string v4, "Explicit departure is in progress. Reject the incoming invite"

    invoke-static {v2, v4}, Lcom/sec/internal/ims/im/ImSession;->access$13800(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 3698
    const-string v2, "Explicit departure"

    invoke-static {v3, v2}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 3699
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$6200(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v2

    new-instance v3, Lcom/sec/internal/ims/im/event/RejectImSessionParams;

    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v4}, Lcom/sec/internal/ims/im/ImSession;->access$8400(Lcom/sec/internal/ims/im/ImSession;)Ljava/lang/String;

    move-result-object v4

    iget-object v6, v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mRawHandle:Ljava/lang/Object;

    sget-object v7, Lcom/sec/internal/ims/im/ImSessionRejectReason;->VOLUNTARILY:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    invoke-direct {v3, v4, v6, v7, v5}, Lcom/sec/internal/ims/im/event/RejectImSessionParams;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/sec/internal/ims/im/ImSessionRejectReason;Landroid/os/Message;)V

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/im/IImServiceInterface;->rejectImSession(Lcom/sec/internal/ims/im/event/RejectImSessionParams;)V

    .line 3701
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$3700(Lcom/sec/internal/ims/im/ImSession;)V

    .line 3703
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v3, v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mRawHandle:Ljava/lang/Object;

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/ImSession;->access$5500(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/Object;)V

    .line 3704
    goto/16 :goto_2

    .line 3707
    :cond_f
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v2

    if-nez v2, :cond_11

    .line 3708
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v2, v3, :cond_10

    .line 3709
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$6200(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v2

    new-instance v3, Lcom/sec/internal/ims/im/event/RejectImSessionParams;

    iget-object v6, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v6}, Lcom/sec/internal/ims/im/ImSession;->access$8400(Lcom/sec/internal/ims/im/ImSession;)Ljava/lang/String;

    move-result-object v6

    iget-object v7, v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mRawHandle:Ljava/lang/Object;

    sget-object v8, Lcom/sec/internal/ims/im/ImSessionRejectReason;->BUSY_HERE:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    invoke-direct {v3, v6, v7, v8, v5}, Lcom/sec/internal/ims/im/event/RejectImSessionParams;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/sec/internal/ims/im/ImSessionRejectReason;Landroid/os/Message;)V

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/im/IImServiceInterface;->rejectImSession(Lcom/sec/internal/ims/im/event/RejectImSessionParams;)V

    .line 3711
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v3, v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mReceivedMessage:Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/im/ImSession;->access$5200(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;Z)V

    .line 3712
    goto/16 :goto_2

    .line 3714
    :cond_10
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$3900(Lcom/sec/internal/ims/im/ImSession;)Ljava/lang/Object;

    move-result-object v3

    sget-object v5, Lcom/sec/internal/ims/im/ImSessionStopReason;->INVOLUNTARILY:Lcom/sec/internal/ims/im/ImSessionStopReason;

    invoke-static {v2, v3, v5}, Lcom/sec/internal/ims/im/ImSession;->access$13900(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/Object;Lcom/sec/internal/ims/im/ImSessionStopReason;)V

    .line 3717
    :cond_11
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v3, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->ACCEPTING:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    invoke-static {v2, v1, v3}, Lcom/sec/internal/ims/im/ImSession;->access$5000(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    move-result-object v2

    .line 3718
    .local v2, "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3, v2}, Lcom/sec/internal/ims/im/ImSession;->access$10800(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImSessionInfo;)V

    .line 3719
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3, v2}, Lcom/sec/internal/ims/im/ImSession;->access$5100(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImSessionInfo;)V

    .line 3721
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v5, v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mReceivedMessage:Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;

    invoke-static {v3, v5, v4}, Lcom/sec/internal/ims/im/ImSession;->access$5200(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;Z)V

    .line 3722
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$3700(Lcom/sec/internal/ims/im/ImSession;)V

    .line 3724
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v4, v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mRawHandle:Ljava/lang/Object;

    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/ImSession;->access$5500(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/Object;)V

    .line 3725
    goto/16 :goto_2

    .line 3646
    .end local v1    # "event":Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;
    .end local v2    # "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    :cond_12
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/MessageBase;

    .line 3647
    .local v1, "imMsg":Lcom/sec/internal/ims/im/MessageBase;
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImSession;->access$13400(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    move-result-object v2

    .line 3648
    .restart local v2    # "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase;->getBody()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/im/ImSession;->access$13500(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_17

    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    .line 3649
    invoke-static {v5}, Lcom/sec/internal/ims/im/ImSession;->access$10000(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_17

    if-eqz v2, :cond_13

    iget-object v5, v2, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mState:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    sget-object v6, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->STARTING:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    if-ne v5, v6, :cond_17

    iget-object v5, v2, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mLastProvisionalResponse:Lcom/sec/internal/ims/im/ImError;

    if-eqz v5, :cond_17

    .line 3652
    :cond_13
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v5}, Lcom/sec/internal/ims/im/ImSession;->access$3400(Lcom/sec/internal/ims/im/ImSession;)I

    move-result v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/im/ImSession;->access$3500(Lcom/sec/internal/ims/im/ImSession;I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v5

    invoke-interface {v5, v3}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_16

    .line 3653
    if-eqz v2, :cond_15

    iget-object v3, v2, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mLastProvisionalResponse:Lcom/sec/internal/ims/im/ImError;

    sget-object v5, Lcom/sec/internal/ims/im/ImError;->RINGING:Lcom/sec/internal/ims/im/ImError;

    if-eq v3, v5, :cond_14

    iget-object v3, v2, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mLastProvisionalResponse:Lcom/sec/internal/ims/im/ImError;

    sget-object v5, Lcom/sec/internal/ims/im/ImError;->CALL_IS_BEING_FORWARDED:Lcom/sec/internal/ims/im/ImError;

    if-eq v3, v5, :cond_14

    iget-object v3, v2, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mLastProvisionalResponse:Lcom/sec/internal/ims/im/ImError;

    sget-object v5, Lcom/sec/internal/ims/im/ImError;->SESSION_PROGRESS:Lcom/sec/internal/ims/im/ImError;

    if-ne v3, v5, :cond_15

    .line 3657
    :cond_14
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v5, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->NORMAL:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    invoke-static {v3, v1, v5, v4}, Lcom/sec/internal/ims/im/ImSession;->access$10100(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;Z)V

    goto :goto_2

    .line 3659
    :cond_15
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$10000(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/List;

    move-result-object v3

    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Lcom/sec/internal/ims/im/MessageBase;

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 3662
    :cond_16
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    sget-object v5, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->NORMAL:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    invoke-static {v3, v1, v5, v4}, Lcom/sec/internal/ims/im/ImSession;->access$10100(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;Z)V

    goto :goto_2

    .line 3665
    :cond_17
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    const-string v4, "Starting Session, send message after session establishment"

    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/ImSession;->access$13600(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 3666
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImSession;->access$10000(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/List;

    move-result-object v3

    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Lcom/sec/internal/ims/im/MessageBase;

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3668
    goto :goto_2

    .line 3634
    .end local v1    # "imMsg":Lcom/sec/internal/ims/im/MessageBase;
    .end local v2    # "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    :cond_18
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$StartingState;->this$0:Lcom/sec/internal/ims/im/ImSession;

    invoke-static {v1, p1}, Lcom/sec/internal/ims/im/ImSession;->access$13100(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V

    .line 3635
    nop

    .line 3801
    :cond_19
    :goto_2
    return v0

    :pswitch_data_0
    .packed-switch 0x3f6
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_3
    .end packed-switch
.end method
