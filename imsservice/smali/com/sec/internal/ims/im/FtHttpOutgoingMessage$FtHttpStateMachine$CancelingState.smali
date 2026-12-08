.class final Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;
.super Lcom/sec/internal/ims/util/State;
.source "FtHttpOutgoingMessage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "CancelingState"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;)V
    .locals 0

    .line 789
    iput-object p1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p2, "x1"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$1;

    .line 789
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;-><init>(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;)V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 3

    .line 793
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->access$100()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CancelingState enter msgId : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 794
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->updateState()V

    .line 795
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 7
    .param p1, "msg"    # Landroid/os/Message;

    .line 799
    const/4 v0, 0x1

    .line 801
    .local v0, "retVal":Z
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x3

    const/16 v3, 0x17

    if-eq v1, v2, :cond_3

    if-eq v1, v3, :cond_2

    const/16 v2, 0x8

    if-eq v1, v2, :cond_1

    const/16 v2, 0x9

    if-eq v1, v2, :cond_0

    .line 872
    const/4 v0, 0x0

    goto/16 :goto_0

    .line 817
    :cond_0
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    .line 818
    .local v1, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    if-eqz v1, :cond_b

    .line 819
    iget-object v2, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/event/FtResult;

    .line 820
    .local v2, "result":Lcom/sec/internal/ims/im/event/FtResult;
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->access$100()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "CancelingState: cancel transfer result = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v2, Lcom/sec/internal/ims/im/event/FtResult;->mResult:Lcom/sec/internal/ims/im/event/Result;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 822
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    invoke-static {v3}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$500(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$4900(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 823
    .end local v2    # "result":Lcom/sec/internal/ims/im/event/FtResult;
    goto/16 :goto_0

    .line 808
    .end local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :cond_1
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/CancelReason;

    .line 809
    .local v1, "reason":Lcom/sec/internal/ims/im/CancelReason;
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "cancel transfer in cancelingState reason = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$4700(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Ljava/lang/String;)V

    .line 810
    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_SYSTEM:Lcom/sec/internal/ims/im/CancelReason;

    if-ne v1, v2, :cond_b

    .line 811
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    sget-object v3, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_SYSTEM:Lcom/sec/internal/ims/im/CancelReason;

    iput-object v3, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 812
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    invoke-static {v2}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$500(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$4800(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    goto/16 :goto_0

    .line 803
    .end local v1    # "reason":Lcom/sec/internal/ims/im/CancelReason;
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "EVENT_TRANSFER_TIMER_TIMEOUT : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget v3, v3, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$4600(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Ljava/lang/String;)V

    .line 804
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_SYSTEM:Lcom/sec/internal/ims/im/CancelReason;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->cancelTransfer(Lcom/sec/internal/ims/im/CancelReason;)V

    .line 805
    goto/16 :goto_0

    .line 827
    :cond_3
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;

    .line 828
    .local v1, "event":Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mRawHandle:Ljava/lang/Object;

    iget-object v5, v1, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;->mRawHandle:Ljava/lang/Object;

    invoke-static {v4, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    .line 829
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "EVENT_TRANSFER_PROGRESS: unknown rawHandle, ignore it: mRawHandle="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", event.mRawHandle="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$5000(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Ljava/lang/String;)V

    .line 831
    goto/16 :goto_0

    .line 833
    :cond_4
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    invoke-static {v4, v3}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$5100(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;I)V

    .line 834
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    invoke-virtual {v4, v3}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v3

    const-wide/32 v5, 0x493e0

    invoke-virtual {v4, v3, v5, v6}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 837
    sget-object v3, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$1;->$SwitchMap$com$sec$internal$ims$im$event$FtTransferProgressEvent$State:[I

    iget-object v4, v1, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;->mState:Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;->ordinal()I

    move-result v4

    aget v3, v3, v4

    const/4 v4, 0x1

    if-eq v3, v4, :cond_a

    const/4 v4, 0x2

    if-eq v3, v4, :cond_8

    if-eq v3, v2, :cond_7

    const/4 v2, 0x4

    if-eq v3, v2, :cond_5

    .line 867
    goto/16 :goto_0

    .line 855
    :cond_5
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v3, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-wide v3, v3, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mFileSize:J

    iget-wide v5, v1, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;->mTotal:J

    sub-long/2addr v3, v5

    iget-wide v5, v1, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;->mTransferred:J

    add-long/2addr v3, v5

    iput-wide v3, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mTransferredBytes:J

    .line 857
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "INTERRUPTED mFileSize: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-wide v4, v4, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mFileSize:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " mTotal: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v4, v1, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;->mTotal:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " mTransferred: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v4, v1, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;->mTransferred:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$5400(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Ljava/lang/String;)V

    .line 860
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImConfig;->getFtFallbackAllFail()Z

    move-result v2

    if-eqz v2, :cond_6

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-boolean v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mIsGroupChat:Z

    if-nez v2, :cond_6

    .line 861
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    sget-object v3, Lcom/sec/internal/ims/im/CancelReason;->REMOTE_TEMPORARILY_UNAVAILABLE:Lcom/sec/internal/ims/im/CancelReason;

    iput-object v3, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 863
    :cond_6
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    invoke-static {v2}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$500(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$5500(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 864
    goto :goto_0

    .line 851
    :cond_7
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    invoke-static {v2}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$2900(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CompletedState;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$5300(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 852
    goto :goto_0

    .line 844
    :cond_8
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImConfig;->getFtFallbackAllFail()Z

    move-result v2

    if-eqz v2, :cond_9

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-boolean v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mIsGroupChat:Z

    if-nez v2, :cond_9

    .line 845
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    sget-object v3, Lcom/sec/internal/ims/im/CancelReason;->REMOTE_TEMPORARILY_UNAVAILABLE:Lcom/sec/internal/ims/im/CancelReason;

    iput-object v3, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 847
    :cond_9
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    invoke-static {v2}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$500(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$5200(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 848
    goto :goto_0

    .line 839
    :cond_a
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-wide v3, v1, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;->mTransferred:J

    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->updateTransferredBytes(J)V

    .line 840
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    iget-object v3, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/im/FtMessageListener;->onTransferProgressReceived(Lcom/sec/internal/ims/im/FtMessage;)V

    .line 841
    nop

    .line 874
    .end local v1    # "event":Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;
    :cond_b
    :goto_0
    return v0
.end method
