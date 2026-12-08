.class final Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$DefaultState;
.super Lcom/sec/internal/ims/util/State;
.source "FtMsrpMessage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "DefaultState"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    .line 128
    iput-object p1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$DefaultState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method


# virtual methods
.method public processMessage(Landroid/os/Message;)Z
    .locals 13
    .param p1, "msg"    # Landroid/os/Message;

    .line 131
    const/4 v0, 0x1

    .line 132
    .local v0, "retVal":Z
    iget v1, p1, Landroid/os/Message;->what:I

    const/16 v2, 0xd

    if-eq v1, v2, :cond_3

    const/16 v2, 0xf

    if-eq v1, v2, :cond_2

    const/16 v2, 0x17

    if-eq v1, v2, :cond_1

    .line 156
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$DefaultState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$500(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)Lcom/sec/internal/ims/util/IState;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 157
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$DefaultState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unexpected event, current state is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$DefaultState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    .line 158
    invoke-static {v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$600(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)Lcom/sec/internal/ims/util/IState;

    move-result-object v3

    invoke-interface {v3}, Lcom/sec/internal/ims/util/IState;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " event: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 157
    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$700(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V

    .line 160
    :cond_0
    const/4 v0, 0x0

    goto/16 :goto_0

    .line 150
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$DefaultState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "EVENT_TRANSFER_TIMER_TIMEOUT : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$DefaultState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage;->mId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$400(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V

    .line 151
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$DefaultState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_SYSTEM:Lcom/sec/internal/ims/im/CancelReason;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage;->cancelTransfer(Lcom/sec/internal/ims/im/CancelReason;)V

    .line 152
    goto/16 :goto_0

    .line 138
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$DefaultState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$DefaultState;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " EVENT_AUTOACCEPT_RESUMING : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$DefaultState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage;->mId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$100(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V

    .line 140
    new-instance v1, Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$DefaultState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget v4, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mId:I

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$DefaultState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v5, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mRawHandle:Ljava/lang/Object;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$DefaultState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v6, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFilePath:Ljava/lang/String;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$DefaultState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v7, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mUserAlias:Ljava/lang/String;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$DefaultState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    const/4 v3, 0x5

    .line 142
    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v8

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$DefaultState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-wide v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mTransferredBytes:J

    const-wide/16 v9, 0x1

    add-long/2addr v9, v2

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$DefaultState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-wide v11, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFileSize:J

    move-object v3, v1

    invoke-direct/range {v3 .. v12}, Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;-><init>(ILjava/lang/Object;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;JJ)V

    .line 144
    .local v1, "acceptParams":Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$DefaultState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mImsService:Lcom/sec/internal/ims/im/IImServiceInterface;

    invoke-interface {v2, v1}, Lcom/sec/internal/ims/im/IImServiceInterface;->acceptFtSession(Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;)V

    .line 145
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$DefaultState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtMsrpMessage;->acquireWakeLock()V

    .line 146
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$DefaultState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$200(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)Lcom/sec/internal/ims/util/State;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$300(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 147
    goto :goto_0

    .line 134
    .end local v1    # "acceptParams":Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$DefaultState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtMsrpMessage;->onSendDeliveredNotificationDone()V

    .line 135
    nop

    .line 164
    :goto_0
    return v0
.end method
