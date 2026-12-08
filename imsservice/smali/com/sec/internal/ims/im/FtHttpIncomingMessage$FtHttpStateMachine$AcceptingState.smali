.class final Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$AcceptingState;
.super Lcom/sec/internal/ims/util/State;
.source "FtHttpIncomingMessage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "AcceptingState"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;)V
    .locals 0

    .line 514
    iput-object p1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/im/FtHttpIncomingMessage$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;
    .param p2, "x1"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$1;

    .line 514
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$AcceptingState;-><init>(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;)V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 3

    .line 517
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->access$200()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$AcceptingState;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " enter msgId : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget v2, v2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 518
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->updateState()V

    .line 519
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 523
    const/4 v0, 0x1

    .line 524
    .local v0, "retVal":Z
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x4

    if-eq v1, v2, :cond_1

    const/4 v2, 0x6

    if-eq v1, v2, :cond_0

    .line 534
    const/4 v0, 0x0

    goto :goto_0

    .line 529
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    sget-object v2, Lcom/sec/internal/ims/im/FtRejectReason;->DECLINE:Lcom/sec/internal/ims/im/FtRejectReason;

    iput-object v2, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mRejectReason:Lcom/sec/internal/ims/im/FtRejectReason;

    .line 530
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->REJECTED_BY_USER:Lcom/sec/internal/ims/im/CancelReason;

    iput-object v2, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 531
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->access$600(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$CanceledState;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->access$2100(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 532
    goto :goto_0

    .line 526
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$AcceptingState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->access$800(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InProgressState;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->access$2000(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 527
    nop

    .line 538
    :goto_0
    return v0
.end method
