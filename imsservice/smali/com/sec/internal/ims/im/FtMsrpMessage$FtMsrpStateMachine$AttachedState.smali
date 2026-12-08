.class final Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AttachedState;
.super Lcom/sec/internal/ims/util/State;
.source "FtMsrpMessage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "AttachedState"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    .line 485
    iput-object p1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AttachedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 3

    .line 488
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AttachedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AttachedState;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " enter msgId : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AttachedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$2100(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V

    .line 490
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AttachedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-boolean v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mIsResuming:Z

    if-eqz v0, :cond_0

    .line 491
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AttachedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->sendMessage(I)V

    goto :goto_0

    .line 493
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AttachedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AttachedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/FtMessageListener;->onTransferCreated(Lcom/sec/internal/ims/im/FtMessage;)V

    .line 496
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AttachedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->updateState()V

    .line 497
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 501
    const/4 v0, 0x1

    .line 502
    .local v0, "retVal":Z
    iget v1, p1, Landroid/os/Message;->what:I

    const/16 v2, 0x8

    if-eq v1, v2, :cond_3

    const/16 v2, 0xa

    if-eq v1, v2, :cond_2

    const/16 v2, 0xb

    if-eq v1, v2, :cond_0

    .line 523
    const/4 v0, 0x0

    goto :goto_0

    .line 504
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AttachedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-boolean v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage;->mIsSlmSvcMsg:Z

    if-eqz v1, :cond_1

    .line 505
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AttachedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$2200(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)V

    goto :goto_0

    .line 507
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AttachedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$2300(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)V

    .line 509
    goto :goto_0

    .line 517
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AttachedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;

    iget-object v2, v2, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mRawHandle:Ljava/lang/Object;

    iput-object v2, v1, Lcom/sec/internal/ims/im/FtMsrpMessage;->mRawHandle:Ljava/lang/Object;

    .line 518
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AttachedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$200(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)Lcom/sec/internal/ims/util/State;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$2500(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 519
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AttachedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->sendMessage(I)V

    .line 520
    goto :goto_0

    .line 512
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AttachedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/CancelReason;

    iput-object v2, v1, Lcom/sec/internal/ims/im/FtMsrpMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 513
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$AttachedState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$900(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)Lcom/sec/internal/ims/util/State;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$2400(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 514
    nop

    .line 527
    :goto_0
    return v0
.end method
