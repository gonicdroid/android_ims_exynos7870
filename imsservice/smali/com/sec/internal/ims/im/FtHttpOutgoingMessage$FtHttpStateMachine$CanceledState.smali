.class final Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;
.super Lcom/sec/internal/ims/util/State;
.source "FtHttpOutgoingMessage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "CanceledState"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;)V
    .locals 0

    .line 880
    iput-object p1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p2, "x1"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$1;

    .line 880
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;-><init>(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;)V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 6

    .line 883
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->access$100()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CanceledState enter msgId : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 884
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->updateState()V

    .line 885
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-boolean v0, v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mIsSlmSvcMsg:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 886
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iput-boolean v1, v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mIsSlmSvcMsg:Z

    .line 887
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    const/16 v2, 0x17

    invoke-static {v0, v2}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$5700(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;I)V

    .line 890
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-boolean v0, v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mIsNetworkRequested:Z

    if-eqz v0, :cond_1

    .line 891
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->releaseNetworkAcquiredForFT()V

    .line 893
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-boolean v0, v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mIsBootup:Z

    if-eqz v0, :cond_2

    .line 894
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Message is loaded from bootup, no need for notifications"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 895
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iput-boolean v1, v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mIsBootup:Z

    .line 896
    return-void

    .line 899
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->releaseWakeLock()V

    .line 901
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    iget-object v3, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-boolean v3, v3, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mIsGroupChat:Z

    iget-object v4, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    iget-object v5, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    .line 902
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->getTransferMech()I

    move-result v5

    .line 901
    invoke-interface {v1, v2, v3, v4, v5}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->getftResumableOption(Lcom/sec/internal/ims/im/CancelReason;ZLcom/sec/internal/ims/im/ImDirection;I)Lcom/sec/internal/ims/im/FtResumableOption;

    move-result-object v1

    .line 902
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtResumableOption;->getId()I

    move-result v1

    iput v1, v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mResumableOptionCode:I

    .line 904
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Status;->FAILED:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->updateStatus(Lcom/sec/internal/ims/im/MessageBase$Status;)V

    .line 905
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/FtMessageListener;->onTransferCanceled(Lcom/sec/internal/ims/im/FtMessage;)V

    .line 906
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->invokeFtQueueCallBack()V

    .line 907
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    invoke-static {v0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->access$5800(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;)V

    .line 908
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 912
    const/4 v0, 0x1

    .line 913
    .local v0, "retVal":Z
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1

    const/16 v2, 0x8

    if-eq v1, v2, :cond_0

    const/16 v2, 0xb

    if-eq v1, v2, :cond_1

    .line 926
    const/4 v0, 0x0

    goto :goto_0

    .line 922
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/im/FtMessageListener;->onCancelRequestFailed(Lcom/sec/internal/ims/im/FtMessage;)V

    .line 923
    goto :goto_0

    .line 916
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-boolean v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mIsResuming:Z

    if-eqz v1, :cond_2

    .line 917
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$1200(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InProgressState;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$5900(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 930
    :cond_2
    :goto_0
    return v0
.end method
