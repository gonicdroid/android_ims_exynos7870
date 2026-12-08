.class final Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InitialState;
.super Lcom/sec/internal/ims/util/State;
.source "FtHttpOutgoingMessage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "InitialState"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;)V
    .locals 0

    .line 155
    iput-object p1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
    .param p2, "x1"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$1;

    .line 155
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InitialState;-><init>(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;)V

    return-void
.end method


# virtual methods
.method public processMessage(Landroid/os/Message;)Z
    .locals 7
    .param p1, "msg"    # Landroid/os/Message;

    .line 158
    const/4 v0, 0x1

    .line 159
    .local v0, "retVal":Z
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_2

    const/16 v2, 0x8

    if-eq v1, v2, :cond_1

    const/16 v2, 0x10

    if-eq v1, v2, :cond_0

    .line 187
    const/4 v0, 0x0

    goto/16 :goto_0

    .line 182
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    iput-object v2, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 183
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$1000(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;)V

    .line 184
    goto/16 :goto_0

    .line 177
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/CancelReason;

    iput-object v2, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 178
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$500(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$900(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 179
    goto/16 :goto_0

    .line 162
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImConfig;->getMaxSizeExtraFileTr()J

    move-result-wide v1

    iget-object v3, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 163
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImConfig;->getMaxSizeFileTr()J

    move-result-wide v3

    .line 162
    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    .line 165
    .local v1, "maxSizeFileTr":J
    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-eqz v3, :cond_3

    iget-object v3, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-wide v3, v3, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mFileSize:J

    cmp-long v3, v3, v1

    if-lez v3, :cond_3

    .line 166
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->access$100()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Attached file ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-wide v5, v5, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mFileSize:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, ") exceeds MaxSizeFileTr ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    sget-object v4, Lcom/sec/internal/ims/im/CancelReason;->TOO_LARGE:Lcom/sec/internal/ims/im/CancelReason;

    iput-object v4, v3, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 169
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    invoke-static {v3}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$500(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$600(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    goto :goto_0

    .line 171
    :cond_3
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    iget-object v4, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/im/FtMessageListener;->onTransferCreated(Lcom/sec/internal/ims/im/FtMessage;)V

    .line 172
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    invoke-static {v3}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$700(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$AttachedState;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$800(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 174
    nop

    .line 191
    .end local v1    # "maxSizeFileTr":J
    :goto_0
    return v0
.end method
