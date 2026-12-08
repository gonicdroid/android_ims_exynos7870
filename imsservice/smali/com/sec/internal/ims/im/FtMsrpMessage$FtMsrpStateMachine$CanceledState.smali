.class final Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;
.super Lcom/sec/internal/ims/util/State;
.source "FtMsrpMessage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "CanceledState"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    .line 1380
    iput-object p1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 10

    .line 1383
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " enter msgId : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$11000(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V

    .line 1384
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-boolean v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mIsBootup:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1385
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    const-string v2, "Message is loaded from bootup, no need for notifications"

    invoke-static {v0, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$11100(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V

    .line 1386
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iput-boolean v1, v0, Lcom/sec/internal/ims/im/FtMsrpMessage;->mIsBootup:Z

    .line 1387
    return-void

    .line 1389
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    .line 1390
    .local v0, "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    if-nez v0, :cond_1

    .line 1391
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    const-string v2, "mnoStrategy is null"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$11200(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V

    .line 1392
    return-void

    .line 1395
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-boolean v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mIsSlmSvcMsg:Z

    if-eqz v2, :cond_2

    .line 1396
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    const-string v3, "CanceledState FT NOTRESUMABLE mIsSlmSvcMsg=true"

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$11300(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V

    .line 1397
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    sget-object v3, Lcom/sec/internal/ims/im/FtResumableOption;->NOTRESUMABLE:Lcom/sec/internal/ims/im/FtResumableOption;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/FtResumableOption;->getId()I

    move-result v3

    iput v3, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mResumableOptionCode:I

    goto :goto_0

    .line 1399
    :cond_2
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-boolean v4, v4, Lcom/sec/internal/ims/im/FtMsrpMessage;->mIsGroupChat:Z

    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v5, v5, Lcom/sec/internal/ims/im/FtMsrpMessage;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    iget-object v6, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    .line 1400
    invoke-virtual {v6}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getTransferMech()I

    move-result v6

    .line 1399
    invoke-interface {v0, v3, v4, v5, v6}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->getftResumableOption(Lcom/sec/internal/ims/im/CancelReason;ZLcom/sec/internal/ims/im/ImDirection;I)Lcom/sec/internal/ims/im/FtResumableOption;

    move-result-object v3

    .line 1401
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/FtResumableOption;->getId()I

    move-result v3

    iput v3, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mResumableOptionCode:I

    .line 1403
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " mResumableOptionCode: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget v4, v4, Lcom/sec/internal/ims/im/FtMsrpMessage;->mResumableOptionCode:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$11400(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V

    .line 1408
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    sget-object v3, Lcom/sec/internal/ims/im/MessageBase$Status;->FAILED:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage;->updateStatus(Lcom/sec/internal/ims/im/MessageBase$Status;)V

    .line 1409
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage;->mRetryCount:I

    invoke-interface {v0, v2, v3}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->getNextFileTransferAutoResumeTimer(Lcom/sec/internal/ims/im/ImDirection;I)I

    move-result v2

    .line 1411
    .local v2, "ftResumeTimer":I
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage;->mResumableOptionCode:I

    sget-object v4, Lcom/sec/internal/ims/im/FtResumableOption;->MANUALLY_AUTOMATICALLY_RESUMABLE:Lcom/sec/internal/ims/im/FtResumableOption;

    .line 1412
    invoke-virtual {v4}, Lcom/sec/internal/ims/im/FtResumableOption;->getId()I

    move-result v4

    if-ne v3, v4, :cond_4

    if-ltz v2, :cond_4

    .line 1414
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " start ft auto resume timer: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$11500(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V

    .line 1426
    const/16 v3, 0xa

    const-wide/16 v4, 0x3e8

    const/16 v6, 0x15

    if-ge v2, v3, :cond_3

    .line 1427
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-virtual {v3, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v6

    int-to-long v7, v2

    mul-long/2addr v7, v4

    invoke-virtual {v3, v6, v7, v8}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->sendMessageDelayed(Landroid/os/Message;J)V

    goto :goto_1

    .line 1430
    :cond_3
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/PreciseAlarmManager;

    move-result-object v3

    .line 1431
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v7

    iget-object v8, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    .line 1432
    invoke-virtual {v8, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v6

    int-to-long v8, v2

    mul-long/2addr v8, v4

    .line 1430
    invoke-virtual {v3, v7, v6, v8, v9}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->sendMessageDelayed(Ljava/lang/String;Landroid/os/Message;J)V

    .line 1435
    :goto_1
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget v4, v3, Lcom/sec/internal/ims/im/FtMsrpMessage;->mRetryCount:I

    add-int/lit8 v4, v4, 0x1

    iput v4, v3, Lcom/sec/internal/ims/im/FtMsrpMessage;->mRetryCount:I

    .line 1437
    :cond_4
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$2602(Lcom/sec/internal/ims/im/FtMsrpMessage;Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    .line 1438
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {v3, v1}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$2702(Lcom/sec/internal/ims/im/FtMsrpMessage;Z)Z

    .line 1439
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/im/FtMessageListener;->onTransferCanceled(Lcom/sec/internal/ims/im/FtMessage;)V

    .line 1440
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iput-boolean v1, v3, Lcom/sec/internal/ims/im/FtMsrpMessage;->mIsConferenceUriChanged:Z

    .line 1442
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    const/16 v3, 0x17

    invoke-static {v1, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$11600(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;I)V

    .line 1443
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtMsrpMessage;->invokeFtQueueCallBack()V

    .line 1445
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtMsrpMessage;->updateState()V

    .line 1446
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtMsrpMessage;->releaseWakeLock()V

    .line 1447
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 10
    .param p1, "msg"    # Landroid/os/Message;

    .line 1451
    const/4 v0, 0x1

    .line 1452
    .local v0, "retVal":Z
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v1, v3, :cond_9

    const/16 v4, 0x8

    if-eq v1, v4, :cond_8

    const/16 v4, 0xa

    const/16 v5, 0x15

    if-eq v1, v4, :cond_5

    const/16 v6, 0x10

    if-eq v1, v6, :cond_4

    packed-switch v1, :pswitch_data_0

    .line 1544
    const/4 v0, 0x0

    goto/16 :goto_1

    .line 1494
    :pswitch_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    invoke-interface {v1}, Lcom/sec/internal/ims/im/FtMessageListener;->onRequestRegistrationType()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1495
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v1, v5}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$11900(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;I)V

    .line 1496
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/PreciseAlarmManager;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    .line 1497
    invoke-virtual {v2, v5}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    .line 1496
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->removeMessage(Landroid/os/Message;)V

    .line 1498
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/im/FtMessageListener;->onAutoResumeTransfer(Lcom/sec/internal/ims/im/FtMessage;)V

    goto/16 :goto_1

    .line 1500
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    const-string/jumbo v2, "unregistered, schedule auto resume"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$12000(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V

    .line 1505
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    iget-object v6, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget v6, v6, Lcom/sec/internal/ims/im/FtMsrpMessage;->mRetryCount:I

    .line 1506
    invoke-interface {v1, v2, v6}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->getNextFileTransferAutoResumeTimer(Lcom/sec/internal/ims/im/ImDirection;I)I

    move-result v1

    .line 1508
    .local v1, "ftResumeTimer":I
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mResumableOptionCode:I

    sget-object v6, Lcom/sec/internal/ims/im/FtResumableOption;->MANUALLY_AUTOMATICALLY_RESUMABLE:Lcom/sec/internal/ims/im/FtResumableOption;

    .line 1509
    invoke-virtual {v6}, Lcom/sec/internal/ims/im/FtResumableOption;->getId()I

    move-result v6

    if-ne v2, v6, :cond_2

    if-ltz v1, :cond_2

    .line 1511
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " start ft auto resume timer: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$12100(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V

    .line 1513
    const-wide/16 v6, 0x3e8

    if-ge v1, v4, :cond_1

    .line 1514
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-virtual {v2, v5}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v4

    int-to-long v8, v1

    mul-long/2addr v8, v6

    invoke-virtual {v2, v4, v8, v9}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->sendMessageDelayed(Landroid/os/Message;J)V

    goto :goto_0

    .line 1517
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/PreciseAlarmManager;

    move-result-object v2

    .line 1518
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    iget-object v8, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    .line 1519
    invoke-virtual {v8, v5}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v5

    int-to-long v8, v1

    mul-long/2addr v8, v6

    .line 1517
    invoke-virtual {v2, v4, v5, v8, v9}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->sendMessageDelayed(Ljava/lang/String;Landroid/os/Message;J)V

    .line 1522
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget v4, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mRetryCount:I

    add-int/2addr v4, v3

    iput v4, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mRetryCount:I

    .line 1525
    .end local v1    # "ftResumeTimer":I
    :cond_2
    goto/16 :goto_1

    .line 1528
    :pswitch_1
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/event/FileResizeResponse;

    .line 1529
    .local v1, "resizeResponse":Lcom/sec/internal/ims/im/event/FileResizeResponse;
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/im/FtMsrpMessage;->validateFileResizeResponse(Lcom/sec/internal/ims/im/event/FileResizeResponse;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 1530
    new-instance v2, Ljava/io/File;

    iget-object v3, v1, Lcom/sec/internal/ims/im/event/FileResizeResponse;->resizedFilePath:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1531
    .local v2, "file":Ljava/io/File;
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v4

    iput-wide v4, v3, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFileSize:J

    .line 1532
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFileName:Ljava/lang/String;

    .line 1533
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v4, v1, Lcom/sec/internal/ims/im/event/FileResizeResponse;->resizedFilePath:Ljava/lang/String;

    iput-object v4, v3, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFilePath:Ljava/lang/String;

    .line 1534
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    sget-object v4, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtMsrpMessage;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 1535
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$2200(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)V

    .line 1536
    .end local v2    # "file":Ljava/io/File;
    goto/16 :goto_1

    .line 1537
    :cond_3
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage;->setSlmSvcMsg(Z)V

    .line 1538
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {v2}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$1600(Lcom/sec/internal/ims/im/FtMsrpMessage;)V

    .line 1539
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$900(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)Lcom/sec/internal/ims/util/State;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$12200(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 1541
    goto/16 :goto_1

    .line 1463
    .end local v1    # "resizeResponse":Lcom/sec/internal/ims/im/event/FileResizeResponse;
    :pswitch_2
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    .line 1464
    .local v1, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v3, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iput-object v3, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mThumbnailPath:Ljava/lang/String;

    .line 1465
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$1200(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)V

    .line 1466
    goto/16 :goto_1

    .line 1459
    .end local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :cond_4
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$800(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)V

    .line 1460
    goto/16 :goto_1

    .line 1469
    :cond_5
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v1, v5}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$11700(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;I)V

    .line 1471
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;

    .line 1472
    .local v1, "event":Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/FtMsrpMessage;->isOutgoing()Z

    move-result v4

    if-nez v4, :cond_6

    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getIsSlmSvcMsg()Z

    move-result v4

    if-nez v4, :cond_6

    iget-boolean v4, v1, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mIsSlmSvcMsg:Z

    if-eqz v4, :cond_6

    .line 1473
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {v3}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$2000(Lcom/sec/internal/ims/im/FtMsrpMessage;)Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "updateFtMsrpMessageInfo: service has been changed to SLM by sender."

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1474
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {v3, v1}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$11800(Lcom/sec/internal/ims/im/FtMsrpMessage;Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;)V

    .line 1475
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v3, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$1300(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Z)V

    goto :goto_1

    .line 1476
    :cond_6
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtMsrpMessage;->isOutgoing()Z

    move-result v2

    if-eqz v2, :cond_7

    iget-boolean v2, v1, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mIsSlmSvcMsg:Z

    if-nez v2, :cond_7

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getIsSlmSvcMsg()Z

    move-result v2

    if-eqz v2, :cond_7

    .line 1477
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    sget-object v3, Lcom/sec/internal/ims/im/FtRejectReason;->DECLINE:Lcom/sec/internal/ims/im/FtRejectReason;

    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;

    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/im/FtMsrpMessage;->sendRejectFtSession(Lcom/sec/internal/ims/im/FtRejectReason;Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;)V

    .line 1479
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtMsrpMessage;->invokeFtQueueCallBack()V

    goto :goto_1

    .line 1481
    :cond_7
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v4, v1, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mRawHandle:Ljava/lang/Object;

    iput-object v4, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mRawHandle:Ljava/lang/Object;

    .line 1482
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$1300(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Z)V

    .line 1484
    goto :goto_1

    .line 1488
    .end local v1    # "event":Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;
    :cond_8
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/CancelReason;

    iput-object v2, v1, Lcom/sec/internal/ims/im/FtMsrpMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 1489
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/im/FtMessageListener;->onTransferCanceled(Lcom/sec/internal/ims/im/FtMessage;)V

    .line 1490
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtMsrpMessage;->invokeFtQueueCallBack()V

    .line 1491
    goto :goto_1

    .line 1455
    :cond_9
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$CanceledState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget v4, p1, Landroid/os/Message;->arg1:I

    if-ne v4, v3, :cond_a

    move v2, v3

    :cond_a
    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$1100(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Z)V

    .line 1456
    nop

    .line 1548
    :goto_1
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
