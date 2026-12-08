.class final Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CompletedState;
.super Lcom/sec/internal/ims/util/State;
.source "FtHttpOutgoingMessage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "CompletedState"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;)V
    .locals 0

    .line 936
    iput-object p1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p2, "x1"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$1;

    .line 936
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CompletedState;-><init>(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;)V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 5

    .line 939
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->access$100()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CompletedState enter msgId : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 940
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->updateState()V

    .line 941
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-boolean v0, v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mIsSlmSvcMsg:Z

    .line 942
    .local v0, "isSlmMsg":Z
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->isFtSms()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    if-eqz v0, :cond_1

    .line 943
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    const/16 v3, 0x17

    invoke-static {v1, v3}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$6100(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;I)V

    .line 944
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    sget-object v3, Lcom/sec/internal/ims/im/MessageBase$Status;->SENT:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->updateStatus(Lcom/sec/internal/ims/im/MessageBase$Status;)V

    .line 945
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->setSentTimestamp(J)V

    .line 946
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iput-boolean v2, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mIsSlmSvcMsg:Z

    .line 949
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-boolean v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mIsNetworkRequested:Z

    if-eqz v1, :cond_2

    .line 950
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->releaseNetworkAcquiredForFT()V

    .line 952
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-boolean v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mIsBootup:Z

    if-eqz v1, :cond_3

    .line 953
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->access$100()Ljava/lang/String;

    move-result-object v1

    const-string v3, "Message is loaded from bootup, no need for notifications"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 954
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iput-boolean v2, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mIsBootup:Z

    .line 955
    return-void

    .line 957
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->releaseWakeLock()V

    .line 959
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->isFtSms()Z

    move-result v1

    if-nez v1, :cond_5

    if-eqz v0, :cond_4

    goto :goto_0

    .line 962
    :cond_4
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->invokeFtQueueCallBack()V

    goto :goto_1

    .line 960
    :cond_5
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/im/FtMessageListener;->onTransferCompleted(Lcom/sec/internal/ims/im/FtMessage;)V

    .line 964
    :goto_1
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    invoke-static {v1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->access$5800(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;)V

    .line 965
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 969
    const/4 v0, 0x1

    .line 970
    .local v0, "retVal":Z
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1

    const/16 v2, 0x8

    if-eq v1, v2, :cond_0

    .line 982
    const/4 v0, 0x0

    goto :goto_0

    .line 978
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/im/FtMessageListener;->onCancelRequestFailed(Lcom/sec/internal/ims/im/FtMessage;)V

    .line 979
    goto :goto_0

    .line 972
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-boolean v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mIsResuming:Z

    if-eqz v1, :cond_2

    .line 973
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CompletedState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$1200(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InProgressState;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$6200(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 986
    :cond_2
    :goto_0
    return v0
.end method
