.class Lcom/sec/internal/ims/csh/VideoShare$IncomingPendingState;
.super Lcom/sec/internal/ims/util/State;
.source "VideoShare.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/csh/VideoShare;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "IncomingPendingState"
.end annotation


# instance fields
.field acceptByUser:Z

.field final synthetic this$0:Lcom/sec/internal/ims/csh/VideoShare;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/csh/VideoShare;)V
    .locals 0

    .line 416
    iput-object p1, p0, Lcom/sec/internal/ims/csh/VideoShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    .line 417
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/sec/internal/ims/csh/VideoShare$IncomingPendingState;->acceptByUser:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/csh/VideoShare$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;
    .param p2, "x1"    # Lcom/sec/internal/ims/csh/VideoShare$1;

    .line 416
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/csh/VideoShare$IncomingPendingState;-><init>(Lcom/sec/internal/ims/csh/VideoShare;)V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 2

    .line 421
    invoke-static {}, Lcom/sec/internal/ims/csh/VideoShare;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "IncomingPendingState: enter"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 422
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v0}, Lcom/sec/internal/ims/csh/VideoShare;->access$200(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v0

    const/4 v1, 0x2

    iput v1, v0, Lcom/sec/internal/ims/csh/CshInfo;->shareState:I

    .line 423
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v0}, Lcom/sec/internal/ims/csh/VideoShare;->access$900(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/VideoShareModule;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/csh/VideoShareModule;->putSession(Lcom/sec/internal/ims/csh/IContentShare;)V

    .line 424
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v0}, Lcom/sec/internal/ims/csh/VideoShare;->access$900(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/VideoShareModule;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/csh/VideoShareModule;->notifyContentChange(Lcom/sec/internal/ims/csh/IContentShare;)V

    .line 425
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/csh/VideoShare$IncomingPendingState;->acceptByUser:Z

    .line 426
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 430
    const/4 v0, 0x1

    .line 431
    .local v0, "retVal":Z
    iget v1, p1, Landroid/os/Message;->what:I

    packed-switch v1, :pswitch_data_0

    .line 493
    :pswitch_0
    const/4 v0, 0x0

    goto/16 :goto_1

    .line 489
    :pswitch_1
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/VideoShare;->access$500(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/util/State;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/csh/VideoShare;->access$2900(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V

    .line 490
    goto/16 :goto_1

    .line 437
    :pswitch_2
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/VideoShare;->access$200(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v1

    sget-object v2, Lcom/gsma/services/rcs/sharing/video/VideoSharing$ReasonCode;->ABORTED_BY_SYSTEM:Lcom/gsma/services/rcs/sharing/video/VideoSharing$ReasonCode;

    invoke-virtual {v2}, Lcom/gsma/services/rcs/sharing/video/VideoSharing$ReasonCode;->toInt()I

    move-result v2

    iput v2, v1, Lcom/sec/internal/ims/csh/CshInfo;->reasonCode:I

    .line 438
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/VideoShare;->access$500(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/util/State;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/csh/VideoShare;->access$2200(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V

    .line 439
    goto/16 :goto_1

    .line 433
    :pswitch_3
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/VideoShare;->access$1300(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/util/State;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/csh/VideoShare;->access$2100(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V

    .line 434
    goto/16 :goto_1

    .line 462
    :pswitch_4
    iget-boolean v1, p0, Lcom/sec/internal/ims/csh/VideoShare$IncomingPendingState;->acceptByUser:Z

    if-nez v1, :cond_0

    .line 463
    new-instance v1, Lcom/sec/internal/ims/csh/event/CshRejectSessionParams;

    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    .line 464
    invoke-static {v2}, Lcom/sec/internal/ims/csh/VideoShare;->access$400(Lcom/sec/internal/ims/csh/VideoShare;)I

    move-result v2

    new-instance v3, Lcom/sec/internal/ims/csh/VideoShare$IncomingPendingState$1;

    invoke-direct {v3, p0}, Lcom/sec/internal/ims/csh/VideoShare$IncomingPendingState$1;-><init>(Lcom/sec/internal/ims/csh/VideoShare$IncomingPendingState;)V

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/csh/event/CshRejectSessionParams;-><init>(ILcom/sec/internal/ims/csh/ICshSuccessCallback;)V

    .line 478
    .local v1, "rejectParams":Lcom/sec/internal/ims/csh/event/CshRejectSessionParams;
    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v2}, Lcom/sec/internal/ims/csh/VideoShare;->access$300(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/IvshServiceInterface;

    move-result-object v2

    invoke-interface {v2, v1}, Lcom/sec/internal/ims/csh/IvshServiceInterface;->rejectVshSession(Lcom/sec/internal/ims/csh/event/CshRejectSessionParams;)V

    .line 479
    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v2}, Lcom/sec/internal/ims/csh/VideoShare;->access$200(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v2

    sget-object v3, Lcom/gsma/services/rcs/sharing/video/VideoSharing$ReasonCode;->REJECTED_BY_USER:Lcom/gsma/services/rcs/sharing/video/VideoSharing$ReasonCode;

    invoke-virtual {v3}, Lcom/gsma/services/rcs/sharing/video/VideoSharing$ReasonCode;->toInt()I

    move-result v3

    iput v3, v2, Lcom/sec/internal/ims/csh/CshInfo;->reasonCode:I

    .line 480
    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v2}, Lcom/sec/internal/ims/csh/VideoShare;->access$1700(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/util/State;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/csh/VideoShare;->access$2600(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V

    .line 481
    .end local v1    # "rejectParams":Lcom/sec/internal/ims/csh/event/CshRejectSessionParams;
    goto/16 :goto_1

    .line 482
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/VideoShare;->access$2700(Lcom/sec/internal/ims/csh/VideoShare;)V

    .line 483
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/VideoShare;->access$200(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v1

    sget-object v2, Lcom/gsma/services/rcs/sharing/video/VideoSharing$ReasonCode;->ABORTED_BY_USER:Lcom/gsma/services/rcs/sharing/video/VideoSharing$ReasonCode;

    invoke-virtual {v2}, Lcom/gsma/services/rcs/sharing/video/VideoSharing$ReasonCode;->toInt()I

    move-result v2

    iput v2, v1, Lcom/sec/internal/ims/csh/CshInfo;->reasonCode:I

    .line 484
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/VideoShare;->access$1700(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/util/State;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/csh/VideoShare;->access$2800(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V

    .line 486
    goto :goto_1

    .line 450
    :pswitch_5
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    .line 451
    .local v1, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v2, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/csh/event/CshSessionResult;

    .line 452
    .local v2, "sessionResult":Lcom/sec/internal/ims/csh/event/CshSessionResult;
    iget v3, v2, Lcom/sec/internal/ims/csh/event/CshSessionResult;->mSessionNumber:I

    if-ltz v3, :cond_2

    iget-object v3, v2, Lcom/sec/internal/ims/csh/event/CshSessionResult;->mReason:Lcom/sec/internal/ims/csh/CshErrorReason;

    sget-object v4, Lcom/sec/internal/ims/csh/CshErrorReason;->SUCCESS:Lcom/sec/internal/ims/csh/CshErrorReason;

    if-eq v3, v4, :cond_1

    goto :goto_0

    .line 457
    :cond_1
    iget-object v3, p0, Lcom/sec/internal/ims/csh/VideoShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v3}, Lcom/sec/internal/ims/csh/VideoShare;->access$1300(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/util/State;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/csh/VideoShare;->access$2400(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V

    .line 459
    goto :goto_1

    .line 454
    :cond_2
    :goto_0
    iget-object v3, p0, Lcom/sec/internal/ims/csh/VideoShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v3}, Lcom/sec/internal/ims/csh/VideoShare;->access$200(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v3

    sget-object v4, Lcom/gsma/services/rcs/sharing/video/VideoSharing$ReasonCode;->FAILED_SHARING:Lcom/gsma/services/rcs/sharing/video/VideoSharing$ReasonCode;

    invoke-virtual {v4}, Lcom/gsma/services/rcs/sharing/video/VideoSharing$ReasonCode;->toInt()I

    move-result v4

    iput v4, v3, Lcom/sec/internal/ims/csh/CshInfo;->reasonCode:I

    .line 455
    iget-object v3, p0, Lcom/sec/internal/ims/csh/VideoShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v3}, Lcom/sec/internal/ims/csh/VideoShare;->access$500(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/util/State;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/csh/VideoShare;->access$2300(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V

    goto :goto_1

    .line 442
    .end local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    .end local v2    # "sessionResult":Lcom/sec/internal/ims/csh/event/CshSessionResult;
    :pswitch_6
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    const/4 v2, 0x6

    iget v3, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/csh/VideoShare;->obtainMessage(II)Landroid/os/Message;

    move-result-object v1

    .line 443
    .local v1, "cb":Landroid/os/Message;
    new-instance v2, Lcom/sec/internal/ims/csh/event/CshAcceptSessionParams;

    iget-object v3, p0, Lcom/sec/internal/ims/csh/VideoShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v3}, Lcom/sec/internal/ims/csh/VideoShare;->access$400(Lcom/sec/internal/ims/csh/VideoShare;)I

    move-result v3

    invoke-direct {v2, v3, v1}, Lcom/sec/internal/ims/csh/event/CshAcceptSessionParams;-><init>(ILandroid/os/Message;)V

    .line 445
    .local v2, "aceeptParams":Lcom/sec/internal/ims/csh/event/CshAcceptSessionParams;
    iget-object v3, p0, Lcom/sec/internal/ims/csh/VideoShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v3}, Lcom/sec/internal/ims/csh/VideoShare;->access$300(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/IvshServiceInterface;

    move-result-object v3

    invoke-interface {v3, v2}, Lcom/sec/internal/ims/csh/IvshServiceInterface;->acceptVshSession(Lcom/sec/internal/ims/csh/event/CshAcceptSessionParams;)V

    .line 446
    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/sec/internal/ims/csh/VideoShare$IncomingPendingState;->acceptByUser:Z

    .line 447
    nop

    .line 496
    .end local v1    # "cb":Landroid/os/Message;
    .end local v2    # "aceeptParams":Lcom/sec/internal/ims/csh/event/CshAcceptSessionParams;
    :goto_1
    return v0

    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
