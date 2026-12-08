.class final Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;
.super Lcom/sec/internal/ims/util/State;
.source "FtMsrpMessage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "SendingState"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    .line 633
    iput-object p1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method private onSendFileDone(Lcom/sec/internal/ims/util/AsyncResult;)V
    .locals 9
    .param p1, "ar"    # Lcom/sec/internal/ims/util/AsyncResult;

    .line 766
    iget-object v0, p1, Lcom/sec/internal/ims/util/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v0, :cond_0

    .line 767
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$900(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)Lcom/sec/internal/ims/util/State;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$5200(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 768
    return-void

    .line 771
    :cond_0
    iget-object v0, p1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/im/event/FtResult;

    .line 772
    .local v0, "result":Lcom/sec/internal/ims/im/event/FtResult;
    iget-object v1, v0, Lcom/sec/internal/ims/im/event/FtResult;->mResult:Lcom/sec/internal/ims/im/event/Result;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v1

    .line 773
    .local v1, "ftError":Lcom/sec/internal/ims/im/ImError;
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget v3, v0, Lcom/sec/internal/ims/im/event/FtResult;->mRetryTimer:I

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$5302(Lcom/sec/internal/ims/im/FtMsrpMessage;I)I

    .line 775
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    const-string v3, "onSendFileDone: removeMessages(EVENT_SEND_FILE_REQUEST_TIMEOUT)"

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$5400(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V

    .line 776
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    const/16 v3, 0x11

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$5500(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;I)V

    .line 778
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onSendFileDone : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " retryTimer: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {v4}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$5300(Lcom/sec/internal/ims/im/FtMsrpMessage;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " newContactValue: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    .line 779
    invoke-static {v4}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$2600(Lcom/sec/internal/ims/im/FtMsrpMessage;)Lcom/sec/ims/util/ImsUri;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 778
    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$5600(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V

    .line 781
    sget-object v2, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    if-ne v1, v2, :cond_1

    .line 782
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v3, v0, Lcom/sec/internal/ims/im/event/FtResult;->mRawHandle:Ljava/lang/Object;

    iput-object v3, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mRawHandle:Ljava/lang/Object;

    .line 783
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$3400(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)Lcom/sec/internal/ims/util/State;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$5700(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 784
    return-void

    .line 787
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    .line 788
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    .line 789
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getCurrentRetryCount()I

    move-result v4

    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {v3}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$5300(Lcom/sec/internal/ims/im/FtMsrpMessage;)I

    move-result v5

    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {v3}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$2600(Lcom/sec/internal/ims/im/FtMsrpMessage;)Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    iget-object v7, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v7, v7, Lcom/sec/internal/ims/im/FtMsrpMessage;->mChatId:Ljava/lang/String;

    .line 790
    invoke-interface {v3, v7}, Lcom/sec/internal/ims/im/FtMessageListener;->onRequestChatType(Ljava/lang/String;)Lcom/sec/internal/ims/im/ChatData$ChatType;

    move-result-object v7

    const/4 v8, 0x0

    .line 788
    move-object v3, v1

    invoke-interface/range {v2 .. v8}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->handleSendingFtMsrpMessageFailure(Lcom/sec/internal/ims/im/ImError;IILcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/ChatData$ChatType;Z)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    move-result-object v2

    .line 791
    .local v2, "strategyResponseFtFailure":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;->getErrorNotificationId()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;

    move-result-object v4

    iput-object v4, v3, Lcom/sec/internal/ims/im/FtMsrpMessage;->mErrorNotificationId:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;

    .line 792
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;->getStatusCode()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    move-result-object v3

    .line 793
    .local v3, "statusCode":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "SendingState: onSendFileDone. statusCode : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$5800(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V

    .line 795
    const/4 v4, -0x1

    .line 796
    .local v4, "code":I
    iget-object v5, v0, Lcom/sec/internal/ims/im/event/FtResult;->mResult:Lcom/sec/internal/ims/im/event/Result;

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/event/Result;->getWarningHdr()Lcom/sec/internal/ims/im/event/Result$WarningHeader;

    move-result-object v5

    if-eqz v5, :cond_2

    .line 797
    iget-object v5, v0, Lcom/sec/internal/ims/im/event/FtResult;->mResult:Lcom/sec/internal/ims/im/event/Result;

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/event/Result;->getWarningHdr()Lcom/sec/internal/ims/im/event/Result$WarningHeader;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/event/Result$WarningHeader;->getCode()I

    move-result v4

    .line 799
    :cond_2
    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v5

    invoke-interface {v5, v1, v4}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->isNeedToReportToRegiGvn(Lcom/sec/internal/ims/im/ImError;I)Z

    move-result v5

    if-eqz v5, :cond_3

    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v5, v5, Lcom/sec/internal/ims/im/FtMsrpMessage;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    sget-object v6, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v5, v6, :cond_3

    .line 801
    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v5, v5, Lcom/sec/internal/ims/im/FtMsrpMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    invoke-interface {v5, v1}, Lcom/sec/internal/ims/im/FtMessageListener;->onFtErrorReport(Lcom/sec/internal/ims/im/ImError;)V

    .line 804
    :cond_3
    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {v5}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$1900(Lcom/sec/internal/ims/im/FtMsrpMessage;)Z

    move-result v5

    if-eqz v5, :cond_5

    sget-object v5, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    if-eq v3, v5, :cond_4

    sget-object v5, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_SLM:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    if-eq v3, v5, :cond_4

    sget-object v5, Lcom/sec/internal/ims/im/ImError;->GONE:Lcom/sec/internal/ims/im/ImError;

    if-eq v1, v5, :cond_4

    sget-object v5, Lcom/sec/internal/ims/im/ImError;->REQUEST_PENDING:Lcom/sec/internal/ims/im/ImError;

    if-ne v1, v5, :cond_5

    .line 807
    :cond_4
    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    sget-object v6, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->DISPLAY_ERROR:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    sget-object v7, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_SERVICE_NOT_AUTHORISED:Lcom/sec/internal/ims/im/ImError;

    invoke-static {v5, v6, v7}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$5900(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;Lcom/sec/internal/ims/im/ImError;)V

    goto :goto_0

    .line 809
    :cond_5
    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v5, v3, v1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$5900(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;Lcom/sec/internal/ims/im/ImError;)V

    .line 811
    :goto_0
    return-void
.end method


# virtual methods
.method public enter()V
    .locals 3

    .line 636
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " enter msgId : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$2900(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V

    .line 637
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Status;->SENDING:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/FtMsrpMessage;->updateStatus(Lcom/sec/internal/ims/im/MessageBase$Status;)V

    .line 639
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->updateState()V

    .line 640
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMsrpMessage;->acquireWakeLock()V

    .line 641
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 9
    .param p1, "msg"    # Landroid/os/Message;

    .line 645
    const/4 v0, 0x1

    .line 647
    .local v0, "retVal":Z
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x2

    if-eq v1, v2, :cond_11

    const/4 v2, 0x3

    const/16 v3, 0x11

    if-eq v1, v2, :cond_c

    const/16 v2, 0x8

    if-eq v1, v2, :cond_9

    const/16 v2, 0xa

    if-eq v1, v2, :cond_8

    const/16 v2, 0xc

    const/16 v4, 0x12

    if-eq v1, v2, :cond_5

    const/16 v2, 0x14

    if-eq v1, v2, :cond_3

    const/16 v2, 0x16

    if-eq v1, v2, :cond_2

    if-eq v1, v3, :cond_1

    if-eq v1, v4, :cond_0

    .line 758
    const/4 v0, 0x0

    goto/16 :goto_1

    .line 712
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateContributionId()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/sec/internal/ims/im/FtMsrpMessage;->mContributionId:Ljava/lang/String;

    .line 713
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$2300(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)V

    .line 714
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtMsrpMessage;->incrementRetryCount()V

    .line 715
    goto/16 :goto_1

    .line 705
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    const-string v2, "Stack response timer expires, cancel file and fallback"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$4200(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V

    .line 706
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->DEDICATED_BEARER_UNAVAILABLE_TIMEOUT:Lcom/sec/internal/ims/im/CancelReason;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage;->sendCancelFtSession(Lcom/sec/internal/ims/im/CancelReason;)V

    .line 707
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$3900(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)Lcom/sec/internal/ims/util/State;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$4300(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 708
    goto/16 :goto_1

    .line 653
    :cond_2
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    .line 654
    .local v1, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v3, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/im/event/FtResult;

    iget-object v3, v3, Lcom/sec/internal/ims/im/event/FtResult;->mRawHandle:Ljava/lang/Object;

    iput-object v3, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mRawHandle:Ljava/lang/Object;

    .line 655
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "update session handle mRawHandle="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtMsrpMessage;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " id = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    .line 656
    invoke-virtual {v4}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getId()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 655
    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$3000(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V

    .line 657
    goto/16 :goto_1

    .line 718
    .end local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :cond_3
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/event/FileResizeResponse;

    .line 719
    .local v1, "resizeResponse":Lcom/sec/internal/ims/im/event/FileResizeResponse;
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/im/FtMsrpMessage;->validateFileResizeResponse(Lcom/sec/internal/ims/im/event/FileResizeResponse;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 720
    new-instance v2, Ljava/io/File;

    iget-object v3, v1, Lcom/sec/internal/ims/im/event/FileResizeResponse;->resizedFilePath:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 721
    .local v2, "file":Ljava/io/File;
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v4

    iput-wide v4, v3, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFileSize:J

    .line 722
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFileName:Ljava/lang/String;

    .line 723
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v4, v1, Lcom/sec/internal/ims/im/event/FileResizeResponse;->resizedFilePath:Ljava/lang/String;

    iput-object v4, v3, Lcom/sec/internal/ims/im/FtMsrpMessage;->mFilePath:Ljava/lang/String;

    .line 724
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    sget-object v4, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtMsrpMessage;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 725
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$2200(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)V

    .line 726
    .end local v2    # "file":Ljava/io/File;
    goto/16 :goto_1

    .line 727
    :cond_4
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage;->setSlmSvcMsg(Z)V

    .line 728
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {v2}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$1600(Lcom/sec/internal/ims/im/FtMsrpMessage;)V

    .line 729
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$900(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)Lcom/sec/internal/ims/util/State;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$4400(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 731
    goto/16 :goto_1

    .line 660
    .end local v1    # "resizeResponse":Lcom/sec/internal/ims/im/event/FileResizeResponse;
    :cond_5
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    .line 661
    .local v1, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v2, v1, Lcom/sec/internal/ims/util/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_12

    .line 662
    iget-object v2, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/event/FtResult;

    .line 664
    .local v2, "result":Lcom/sec/internal/ims/im/event/FtResult;
    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "SLM send file done : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v2, Lcom/sec/internal/ims/im/event/FtResult;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$3100(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V

    .line 665
    iget-object v5, v2, Lcom/sec/internal/ims/im/event/FtResult;->mResult:Lcom/sec/internal/ims/im/event/Result;

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v5

    sget-object v6, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    if-ne v5, v6, :cond_7

    .line 666
    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v6, v2, Lcom/sec/internal/ims/im/event/FtResult;->mRawHandle:Ljava/lang/Object;

    iput-object v6, v5, Lcom/sec/internal/ims/im/FtMsrpMessage;->mRawHandle:Ljava/lang/Object;

    .line 667
    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v5

    const-string/jumbo v6, "session_establish_timer"

    invoke-interface {v5, v6}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->intSetting(Ljava/lang/String;)I

    move-result v5

    if-lez v5, :cond_6

    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v5, v5, Lcom/sec/internal/ims/im/FtMsrpMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    .line 668
    invoke-interface {v5}, Lcom/sec/internal/ims/im/FtMessageListener;->onRequestRegistrationType()Ljava/lang/Integer;

    move-result-object v5

    if-eqz v5, :cond_6

    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v5, v5, Lcom/sec/internal/ims/im/FtMsrpMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    .line 669
    invoke-interface {v5}, Lcom/sec/internal/ims/im/FtMessageListener;->onRequestRegistrationType()Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-eq v5, v4, :cond_6

    .line 671
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " Stack response timer starts"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$3200(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V

    .line 672
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v4, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$3300(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;I)V

    .line 673
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-virtual {v4, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v3

    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    .line 674
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v5

    invoke-interface {v5, v6}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->intSetting(Ljava/lang/String;)I

    move-result v5

    int-to-long v5, v5

    const-wide/16 v7, 0x3e8

    mul-long/2addr v5, v7

    .line 673
    invoke-virtual {v4, v3, v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->sendMessageDelayed(Landroid/os/Message;J)V

    goto :goto_0

    .line 676
    :cond_6
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$3400(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)Lcom/sec/internal/ims/util/State;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$3500(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    goto :goto_0

    .line 679
    :cond_7
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {v3}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$1600(Lcom/sec/internal/ims/im/FtMsrpMessage;)V

    .line 680
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$900(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)Lcom/sec/internal/ims/util/State;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$3600(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 682
    .end local v2    # "result":Lcom/sec/internal/ims/im/event/FtResult;
    :goto_0
    goto/16 :goto_1

    .line 701
    .end local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :cond_8
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$4100(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;)V

    .line 702
    goto/16 :goto_1

    .line 686
    :cond_9
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/CancelReason;

    iput-object v2, v1, Lcom/sec/internal/ims/im/FtMsrpMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 687
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage;->mRawHandle:Ljava/lang/Object;

    if-nez v1, :cond_a

    .line 688
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {v1}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$2000(Lcom/sec/internal/ims/im/FtMsrpMessage;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "mRawHandle is null"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 689
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$900(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)Lcom/sec/internal/ims/util/State;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$3700(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    goto/16 :goto_1

    .line 691
    :cond_a
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage;->sendCancelFtSession(Lcom/sec/internal/ims/im/CancelReason;)V

    .line 692
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtMsrpMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_SYSTEM:Lcom/sec/internal/ims/im/CancelReason;

    if-ne v1, v2, :cond_b

    .line 693
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$900(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)Lcom/sec/internal/ims/util/State;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$3800(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    goto/16 :goto_1

    .line 695
    :cond_b
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$3900(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)Lcom/sec/internal/ims/util/State;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$4000(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 698
    goto/16 :goto_1

    .line 734
    :cond_c
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;

    .line 735
    .local v1, "event":Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mRawHandle:Ljava/lang/Object;

    iget-object v4, v1, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;->mRawHandle:Ljava/lang/Object;

    invoke-static {v2, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_d

    .line 736
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "EVENT_TRANSFER_PROGRESS: unknown rawHandle, ignore it: mRawHandle="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtMsrpMessage;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", event.mRawHandle="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$4500(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V

    .line 738
    goto :goto_1

    .line 740
    :cond_d
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$4600(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;I)V

    .line 742
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SendingState: EVENT_TRANSFER_PROGRESS event.mState = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;->mState:Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$4700(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Ljava/lang/String;)V

    .line 743
    iget-object v2, v1, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;->mState:Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;

    sget-object v3, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;->COMPLETED:Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;

    if-ne v2, v3, :cond_e

    .line 744
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$4800(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)Lcom/sec/internal/ims/util/State;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$4900(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    goto :goto_1

    .line 745
    :cond_e
    iget-object v2, v1, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;->mState:Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;

    sget-object v3, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;->TRANSFERRING:Lcom/sec/internal/ims/im/event/FtTransferProgressEvent$State;

    if-ne v2, v3, :cond_f

    .line 746
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$3400(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)Lcom/sec/internal/ims/util/State;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$5000(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    goto :goto_1

    .line 748
    :cond_f
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-object v3, v1, Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;->mReason:Lcom/sec/internal/ims/im/event/Result;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/internal/ims/im/FtMessage;->translateToCancelReason(Lcom/sec/internal/ims/im/ImError;)Lcom/sec/internal/ims/im/CancelReason;

    move-result-object v3

    iput-object v3, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 749
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    iget-boolean v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;->mIsSlmSvcMsg:Z

    if-eqz v2, :cond_10

    .line 751
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-static {v2}, Lcom/sec/internal/ims/im/FtMsrpMessage;->access$1600(Lcom/sec/internal/ims/im/FtMsrpMessage;)V

    .line 753
    :cond_10
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;

    invoke-static {v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$900(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;)Lcom/sec/internal/ims/util/State;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;->access$5100(Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 755
    goto :goto_1

    .line 649
    .end local v1    # "event":Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;
    :cond_11
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/FtMsrpMessage$FtMsrpStateMachine$SendingState;->onSendFileDone(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 650
    nop

    .line 762
    :cond_12
    :goto_1
    return v0
.end method
