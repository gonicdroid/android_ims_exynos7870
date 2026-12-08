.class final Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;
.super Lcom/sec/internal/ims/util/State;
.source "FtMsrpMessage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "AcceptingState"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    .line 912
    iput-object p1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 3

    .line 915
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " enter msgId : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$6000(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V

    .line 916
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mImsService:Lcom/sec/internal/ims/im/IImServiceInterface;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage;->mRawHandle:Ljava/lang/Object;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mId:I

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/im/IImServiceInterface;->setFtMessageId(Ljava/lang/Object;I)V

    .line 918
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->updateState()V

    .line 919
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 19
    .param p1, "msg"    # Landroid/os/Message;

    .line 923
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x1

    .line 926
    .local v2, "retVal":Z
    iget v3, v1, Landroid/os/Message;->what:I

    const/4 v4, 0x3

    if-eq v3, v4, :cond_9

    const/4 v4, 0x4

    const/4 v5, 0x5

    if-eq v3, v4, :cond_5

    if-eq v3, v5, :cond_3

    const/4 v4, 0x6

    if-eq v3, v4, :cond_2

    const/16 v4, 0x8

    if-eq v3, v4, :cond_0

    .line 1017
    const/4 v2, 0x0

    goto/16 :goto_1

    .line 968
    :cond_0
    iget-object v3, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v4, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Lcom/sec/internal/ims/im/CancelReason;

    iput-object v4, v3, Lcom/sec/internal/ims/im/FtMsrpMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 969
    iget-object v3, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v4, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtMsrpMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtMsrpMessage;->sendCancelFtSession(Lcom/sec/internal/ims/im/CancelReason;)V

    .line 970
    iget-object v3, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    sget-object v4, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_SYSTEM:Lcom/sec/internal/ims/im/CancelReason;

    if-ne v3, v4, :cond_1

    .line 971
    iget-object v3, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$900(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)Lcom/sec/internal/ims/util/State;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$6400(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    goto/16 :goto_1

    .line 973
    :cond_1
    iget-object v3, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$3900(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)Lcom/sec/internal/ims/util/State;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$6500(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 975
    goto/16 :goto_1

    .line 978
    :cond_2
    iget-object v3, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    sget-object v4, Lcom/sec/internal/ims/im/FtRejectReason;->DECLINE:Lcom/sec/internal/ims/im/FtRejectReason;

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtMsrpMessage;->sendRejectFtSession(Lcom/sec/internal/ims/im/FtRejectReason;)V

    .line 979
    iget-object v3, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    sget-object v4, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_USER:Lcom/sec/internal/ims/im/CancelReason;

    iput-object v4, v3, Lcom/sec/internal/ims/im/FtMsrpMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 980
    iget-object v3, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$3900(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)Lcom/sec/internal/ims/util/State;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$6600(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 981
    goto/16 :goto_1

    .line 984
    :cond_3
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/util/AsyncResult;

    .line 985
    .local v3, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v4, v3, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v4, Lcom/sec/internal/ims/im/event/FtResult;

    .line 986
    .local v4, "result":Lcom/sec/internal/ims/im/event/FtResult;
    iget-object v5, v4, Lcom/sec/internal/ims/im/event/FtResult;->mResult:Lcom/sec/internal/ims/im/event/Result;

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v5

    sget-object v6, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    if-ne v5, v6, :cond_4

    .line 987
    iget-object v5, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v5}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$3400(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)Lcom/sec/internal/ims/util/State;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$6700(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    goto/16 :goto_1

    .line 989
    :cond_4
    iget-object v5, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    const-string v6, "AcceptingState: Failed to accept transfer."

    invoke-static {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$6800(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V

    .line 990
    iget-object v5, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v6, v4, Lcom/sec/internal/ims/im/event/FtResult;->mResult:Lcom/sec/internal/ims/im/event/Result;

    invoke-virtual {v6}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v6

    invoke-static {v6}, Lcom/sec/internal/ims/im/FtMessage;->translateToCancelReason(Lcom/sec/internal/ims/im/ImError;)Lcom/sec/internal/ims/im/CancelReason;

    move-result-object v6

    iput-object v6, v5, Lcom/sec/internal/ims/im/FtMsrpMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 991
    iget-object v5, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v5}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$900(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)Lcom/sec/internal/ims/util/State;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$6900(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 994
    goto/16 :goto_1

    .line 929
    .end local v3    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    .end local v4    # "result":Lcom/sec/internal/ims/im/event/FtResult;
    :cond_5
    const-wide/16 v3, 0x0

    .line 930
    .local v3, "start":J
    const-wide/16 v6, 0x0

    .line 931
    .local v6, "end":J
    iget-object v8, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-wide v8, v8, Lcom/sec/internal/ims/im/FtMsrpMessage;->mTransferredBytes:J

    const-wide/16 v10, 0x0

    cmp-long v8, v8, v10

    if-lez v8, :cond_6

    .line 936
    iget-object v8, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-wide v8, v8, Lcom/sec/internal/ims/im/FtMsrpMessage;->mTransferredBytes:J

    const-wide/16 v10, 0x1

    add-long v3, v8, v10

    .line 937
    iget-object v8, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-wide v6, v8, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFileSize:J

    .line 938
    iget-object v8, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v8}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v8

    iget-object v9, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-boolean v9, v9, Lcom/sec/internal/ims/im/FtMsrpMessage;->mIsGroupChat:Z

    invoke-interface {v8, v9}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->isResendFTResume(Z)Z

    move-result v8

    if-eqz v8, :cond_6

    .line 939
    iget-object v8, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    const-string v9, "Force FT to resume from the beginning"

    invoke-static {v8, v9}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$6100(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V

    .line 940
    const-wide/16 v3, 0x0

    .line 941
    const-wide/16 v6, 0x0

    .line 948
    :cond_6
    iget-object v8, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v8}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v8

    const-string/jumbo v9, "resume_with_complete_file"

    invoke-interface {v8, v9}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_7

    .line 949
    iget-object v8, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    const-string v9, "Request complete file"

    invoke-static {v8, v9}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$6200(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V

    .line 950
    const-wide/16 v3, 0x1

    .line 951
    iget-object v8, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-wide v6, v8, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFileSize:J

    .line 954
    :cond_7
    new-instance v18, Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;

    iget-object v8, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget v9, v8, Lcom/sec/internal/ims/im/FtMsrpMessage;->mId:I

    iget-object v8, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v10, v8, Lcom/sec/internal/ims/im/FtMsrpMessage;->mRawHandle:Ljava/lang/Object;

    iget-object v8, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v11, v8, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFilePath:Ljava/lang/String;

    iget-object v8, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v12, v8, Lcom/sec/internal/ims/im/FtMsrpMessage;->mUserAlias:Ljava/lang/String;

    iget-object v8, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    .line 956
    invoke-virtual {v8, v5}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v13

    move-object/from16 v8, v18

    move-wide v14, v3

    move-wide/from16 v16, v6

    invoke-direct/range {v8 .. v17}, Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;-><init>(ILjava/lang/Object;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;JJ)V

    move-object/from16 v5, v18

    .line 958
    .local v5, "acceptParams":Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;
    iget-object v8, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-boolean v8, v8, Lcom/sec/internal/ims/im/FtMsrpMessage;->mIsSlmSvcMsg:Z

    if-eqz v8, :cond_8

    .line 959
    iget-object v8, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Accepting SLM message, msgId : "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v10, v10, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget v10, v10, Lcom/sec/internal/ims/im/FtMsrpMessage;->mId:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$6300(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V

    .line 960
    iget-object v8, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtMsrpMessage;->mSlmService:Lcom/sec/internal/ims/im/ISlmServiceInterface;

    invoke-interface {v8, v5}, Lcom/sec/internal/ims/im/ISlmServiceInterface;->acceptFtSlmMessage(Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;)V

    goto :goto_0

    .line 962
    :cond_8
    iget-object v8, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtMsrpMessage;->mImsService:Lcom/sec/internal/ims/im/IImServiceInterface;

    invoke-interface {v8, v5}, Lcom/sec/internal/ims/im/IImServiceInterface;->acceptFtSession(Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;)V

    .line 964
    :goto_0
    iget-object v8, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v8}, Lcom/sec/internal/ims/im/FtMsrpMessage;->acquireWakeLock()V

    .line 965
    goto/16 :goto_1

    .line 997
    .end local v3    # "start":J
    .end local v5    # "acceptParams":Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;
    .end local v6    # "end":J
    :cond_9
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;

    .line 998
    .local v3, "event":Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;
    iget-object v4, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtMsrpMessage;->mRawHandle:Ljava/lang/Object;

    iget-object v5, v3, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;->mRawHandle:Ljava/lang/Object;

    invoke-static {v4, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_a

    .line 999
    iget-object v4, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "EVENT_TRANSFER_PROGRESS: unknown rawHandle, ignore it: mRawHandle="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v6, v6, Lcom/sec/internal/ims/im/FtMsrpMessage;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, ", event.mRawHandle="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v3, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$7000(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V

    .line 1001
    goto :goto_1

    .line 1003
    :cond_a
    iget-object v4, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    const/16 v5, 0x17

    invoke-static {v4, v5}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$7100(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;I)V

    .line 1004
    iget-object v4, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v5

    const-wide/32 v6, 0x493e0

    invoke-virtual {v4, v5, v6, v7}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 1007
    iget-object v4, v3, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;->mState:Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;

    sget-object v5, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;->CANCELED:Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;

    if-ne v4, v5, :cond_b

    .line 1008
    iget-object v4, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v5, v3, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;->mReason:Lcom/sec/internal/ims/im/event/Result;

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v5

    invoke-static {v5}, Lcom/sec/internal/ims/im/FtMessage;->translateToCancelReason(Lcom/sec/internal/ims/im/ImError;)Lcom/sec/internal/ims/im/CancelReason;

    move-result-object v5

    iput-object v5, v4, Lcom/sec/internal/ims/im/FtMsrpMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 1009
    iget-object v4, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v4}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$900(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)Lcom/sec/internal/ims/util/State;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$7200(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    goto :goto_1

    .line 1011
    :cond_b
    iget-object v4, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AcceptingState;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ": Unexpected progress state "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v3, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;->mState:Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$7300(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V

    .line 1014
    nop

    .line 1021
    .end local v3    # "event":Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;
    :goto_1
    return v2
.end method
