.class final Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;
.super Lcom/sec/internal/ims/util/State;
.source "FtHttpIncomingMessage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "CanceledState"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;)V
    .locals 0

    .line 825
    iput-object p1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/im/FtHttpIncomingMessage$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
    .param p2, "x1"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$1;

    .line 825
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;-><init>(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;)V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 6

    .line 828
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->access$200()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " enter msgId : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget v2, v2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 829
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->updateState()V

    .line 831
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-boolean v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mIsNetworkRequested:Z

    if-eqz v0, :cond_0

    .line 832
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->releaseNetworkAcquiredForFT()V

    .line 834
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-boolean v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mIsBootup:Z

    if-eqz v0, :cond_1

    .line 835
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->access$200()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Message is loaded from bootup, no need for notifications"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 836
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mIsBootup:Z

    .line 837
    return-void

    .line 840
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    iget-object v3, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-boolean v3, v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mIsGroupChat:Z

    iget-object v4, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    iget-object v5, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    .line 841
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->getTransferMech()I

    move-result v5

    .line 840
    invoke-interface {v1, v2, v3, v4, v5}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->getftResumableOption(Lcom/sec/internal/ims/im/CancelReason;ZLcom/sec/internal/ims/im/ImDirection;I)Lcom/sec/internal/ims/im/FtResumableOption;

    move-result-object v1

    .line 841
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtResumableOption;->getId()I

    move-result v1

    iput v1, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mResumableOptionCode:I

    .line 843
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->access$200()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mResumableOptionCode : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget v2, v2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mResumableOptionCode:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 845
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Status;->FAILED:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->updateStatus(Lcom/sec/internal/ims/im/MessageBase$Status;)V

    .line 846
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/FtMessageListener;->onTransferCanceled(Lcom/sec/internal/ims/im/FtMessage;)V

    .line 847
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->releaseWakeLock()V

    .line 848
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 852
    const/4 v0, 0x1

    .line 853
    .local v0, "retVal":Z
    iget v1, p1, Landroid/os/Message;->what:I

    const/16 v2, 0x8

    if-eq v1, v2, :cond_1

    const/16 v2, 0xa

    if-eq v1, v2, :cond_0

    .line 865
    const/4 v0, 0x0

    goto :goto_0

    .line 861
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->access$800(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InProgressState;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->access$4500(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 862
    goto :goto_0

    .line 855
    :cond_1
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/CancelReason;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->INVALID_FT_FILE_SIZE:Lcom/sec/internal/ims/im/CancelReason;

    if-eq v1, v2, :cond_2

    .line 856
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/im/FtMessageListener;->onCancelRequestFailed(Lcom/sec/internal/ims/im/FtMessage;)V

    .line 869
    :cond_2
    :goto_0
    return v0
.end method
