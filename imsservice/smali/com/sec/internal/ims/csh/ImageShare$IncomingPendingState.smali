.class Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;
.super Lcom/sec/internal/ims/util/State;
.source "ImageShare.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/csh/ImageShare;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "IncomingPendingState"
.end annotation


# instance fields
.field acceptByUser:Z

.field final synthetic this$0:Lcom/sec/internal/ims/csh/ImageShare;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/csh/ImageShare;)V
    .locals 0

    .line 276
    iput-object p1, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    .line 277
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->acceptByUser:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/csh/ImageShare$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/csh/ImageShare;
    .param p2, "x1"    # Lcom/sec/internal/ims/csh/ImageShare$1;

    .line 276
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;-><init>(Lcom/sec/internal/ims/csh/ImageShare;)V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 2

    .line 281
    sget-object v0, Lcom/sec/internal/ims/csh/ImageShare;->LOG_TAG:Ljava/lang/String;

    const-string v1, "IncomingPendingState: enter"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 282
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    iget-object v0, v0, Lcom/sec/internal/ims/csh/ImageShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    const/4 v1, 0x2

    iput v1, v0, Lcom/sec/internal/ims/csh/CshInfo;->shareState:I

    .line 283
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-static {v0}, Lcom/sec/internal/ims/csh/ImageShare;->access$100(Lcom/sec/internal/ims/csh/ImageShare;)Lcom/sec/internal/ims/csh/ImageShareModule;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/csh/ImageShareModule;->putSession(Lcom/sec/internal/ims/csh/IContentShare;)V

    .line 284
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-static {v0}, Lcom/sec/internal/ims/csh/ImageShare;->access$100(Lcom/sec/internal/ims/csh/ImageShare;)Lcom/sec/internal/ims/csh/ImageShareModule;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/csh/ImageShareModule;->notifyContentChange(Lcom/sec/internal/ims/csh/IContentShare;)V

    .line 286
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->acceptByUser:Z

    .line 287
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 7
    .param p1, "msg"    # Landroid/os/Message;

    .line 291
    const/4 v0, 0x1

    .line 292
    .local v0, "retVal":Z
    iget v1, p1, Landroid/os/Message;->what:I

    packed-switch v1, :pswitch_data_0

    .line 369
    const/4 v0, 0x0

    goto/16 :goto_2

    .line 365
    :pswitch_0
    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/ImageShare;->access$300(Lcom/sec/internal/ims/csh/ImageShare;)Lcom/sec/internal/ims/util/State;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/csh/ImageShare;->access$2400(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/util/IState;)V

    .line 366
    goto/16 :goto_2

    .line 294
    :pswitch_1
    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/ImageShare;->access$1400(Lcom/sec/internal/ims/csh/ImageShare;)Lcom/sec/internal/ims/util/State;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/csh/ImageShare;->access$1800(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/util/IState;)V

    .line 295
    goto/16 :goto_2

    .line 331
    :pswitch_2
    iget-boolean v1, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->acceptByUser:Z

    if-nez v1, :cond_0

    .line 332
    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/ImageShare;->access$2200(Lcom/sec/internal/ims/csh/ImageShare;)V

    .line 333
    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    iget-object v1, v1, Lcom/sec/internal/ims/csh/ImageShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    sget-object v2, Lcom/gsma/services/rcs/sharing/image/ImageSharing$ReasonCode;->REJECTED_BY_USER:Lcom/gsma/services/rcs/sharing/image/ImageSharing$ReasonCode;

    .line 334
    invoke-virtual {v2}, Lcom/gsma/services/rcs/sharing/image/ImageSharing$ReasonCode;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    .line 333
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iput v2, v1, Lcom/sec/internal/ims/csh/CshInfo;->reasonCode:I

    .line 335
    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/ImageShare;->access$300(Lcom/sec/internal/ims/csh/ImageShare;)Lcom/sec/internal/ims/util/State;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/csh/ImageShare;->access$2300(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/util/IState;)V

    goto/16 :goto_2

    .line 337
    :cond_0
    new-instance v1, Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;

    iget-object v2, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    iget v2, v2, Lcom/sec/internal/ims/csh/ImageShare;->mSessionId:I

    new-instance v3, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState$1;

    invoke-direct {v3, p0}, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState$1;-><init>(Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;)V

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;-><init>(ILcom/sec/internal/ims/csh/ICshSuccessCallback;)V

    .line 360
    .local v1, "params":Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;
    iget-object v2, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-static {v2}, Lcom/sec/internal/ims/csh/ImageShare;->access$200(Lcom/sec/internal/ims/csh/ImageShare;)Lcom/sec/internal/ims/csh/IIshServiceInterface;

    move-result-object v2

    invoke-interface {v2, v1}, Lcom/sec/internal/ims/csh/IIshServiceInterface;->stopIshSession(Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;)V

    .line 362
    .end local v1    # "params":Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;
    goto/16 :goto_2

    .line 318
    :pswitch_3
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    .line 319
    .local v1, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v2, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/csh/event/CshSessionResult;

    .line 320
    .local v2, "sessionResult":Lcom/sec/internal/ims/csh/event/CshSessionResult;
    iget v3, v2, Lcom/sec/internal/ims/csh/event/CshSessionResult;->mSessionNumber:I

    if-ltz v3, :cond_2

    iget-object v3, v2, Lcom/sec/internal/ims/csh/event/CshSessionResult;->mReason:Lcom/sec/internal/ims/csh/CshErrorReason;

    sget-object v4, Lcom/sec/internal/ims/csh/CshErrorReason;->SUCCESS:Lcom/sec/internal/ims/csh/CshErrorReason;

    if-eq v3, v4, :cond_1

    goto :goto_0

    .line 326
    :cond_1
    iget-object v3, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-static {v3}, Lcom/sec/internal/ims/csh/ImageShare;->access$1400(Lcom/sec/internal/ims/csh/ImageShare;)Lcom/sec/internal/ims/util/State;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/csh/ImageShare;->access$2100(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/util/IState;)V

    .line 328
    goto/16 :goto_2

    .line 322
    :cond_2
    :goto_0
    iget-object v3, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    iget-object v3, v3, Lcom/sec/internal/ims/csh/ImageShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    sget-object v4, Lcom/gsma/services/rcs/sharing/image/ImageSharing$ReasonCode;->FAILED_SHARING:Lcom/gsma/services/rcs/sharing/image/ImageSharing$ReasonCode;

    .line 323
    invoke-virtual {v4}, Lcom/gsma/services/rcs/sharing/image/ImageSharing$ReasonCode;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    .line 322
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iput v4, v3, Lcom/sec/internal/ims/csh/CshInfo;->reasonCode:I

    .line 324
    iget-object v3, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-static {v3}, Lcom/sec/internal/ims/csh/ImageShare;->access$300(Lcom/sec/internal/ims/csh/ImageShare;)Lcom/sec/internal/ims/util/State;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/csh/ImageShare;->access$2000(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/util/IState;)V

    goto/16 :goto_2

    .line 298
    .end local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    .end local v2    # "sessionResult":Lcom/sec/internal/ims/csh/event/CshSessionResult;
    :pswitch_4
    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/ImageShare;->access$100(Lcom/sec/internal/ims/csh/ImageShare;)Lcom/sec/internal/ims/csh/ImageShareModule;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/csh/ImageShareModule;->getMaxSize()J

    move-result-wide v1

    .line 299
    .local v1, "maxSize":J
    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-eqz v3, :cond_4

    iget-object v3, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    iget-object v3, v3, Lcom/sec/internal/ims/csh/ImageShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    iget-wide v3, v3, Lcom/sec/internal/ims/csh/CshInfo;->dataSize:J

    cmp-long v3, v3, v1

    if-gez v3, :cond_3

    goto :goto_1

    .line 306
    :cond_3
    sget-object v3, Lcom/sec/internal/ims/csh/ImageShare;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "File size("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    iget-object v5, v5, Lcom/sec/internal/ims/csh/ImageShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    iget-wide v5, v5, Lcom/sec/internal/ims/csh/CshInfo;->dataSize:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, ") is larger than Max size("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 308
    iget-object v3, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-static {v3}, Lcom/sec/internal/ims/csh/ImageShare;->access$100(Lcom/sec/internal/ims/csh/ImageShare;)Lcom/sec/internal/ims/csh/ImageShareModule;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    iget-object v4, v4, Lcom/sec/internal/ims/csh/ImageShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    iget-wide v4, v4, Lcom/sec/internal/ims/csh/CshInfo;->shareId:J

    iget-object v6, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    iget-object v6, v6, Lcom/sec/internal/ims/csh/ImageShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    iget-object v6, v6, Lcom/sec/internal/ims/csh/CshInfo;->shareContactUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v3, v4, v5, v6}, Lcom/sec/internal/ims/csh/ImageShareModule;->notifyLimitExceeded(JLcom/sec/ims/util/ImsUri;)V

    .line 310
    iget-object v3, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    iget-object v3, v3, Lcom/sec/internal/ims/csh/ImageShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    sget-object v4, Lcom/gsma/services/rcs/sharing/image/ImageSharing$ReasonCode;->REJECTED_MAX_SIZE:Lcom/gsma/services/rcs/sharing/image/ImageSharing$ReasonCode;

    .line 311
    invoke-virtual {v4}, Lcom/gsma/services/rcs/sharing/image/ImageSharing$ReasonCode;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    .line 310
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iput v4, v3, Lcom/sec/internal/ims/csh/CshInfo;->reasonCode:I

    .line 312
    iget-object v3, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-static {v3}, Lcom/sec/internal/ims/csh/ImageShare;->access$300(Lcom/sec/internal/ims/csh/ImageShare;)Lcom/sec/internal/ims/util/State;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/csh/ImageShare;->access$1900(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/util/IState;)V

    .line 315
    goto :goto_2

    .line 300
    :cond_4
    :goto_1
    iget-object v3, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    const/4 v4, 0x6

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/csh/ImageShare;->obtainMessage(I)Landroid/os/Message;

    move-result-object v3

    .line 301
    .local v3, "cb":Landroid/os/Message;
    new-instance v4, Lcom/sec/internal/ims/csh/event/IshAcceptSessionParams;

    iget-object v5, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    iget v5, v5, Lcom/sec/internal/ims/csh/ImageShare;->mSessionId:I

    iget-object v6, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    iget-object v6, v6, Lcom/sec/internal/ims/csh/ImageShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    iget-object v6, v6, Lcom/sec/internal/ims/csh/CshInfo;->dataPath:Ljava/lang/String;

    invoke-direct {v4, v5, v6, v3}, Lcom/sec/internal/ims/csh/event/IshAcceptSessionParams;-><init>(ILjava/lang/String;Landroid/os/Message;)V

    .line 303
    .local v4, "aceeptParams":Lcom/sec/internal/ims/csh/event/IshAcceptSessionParams;
    iget-object v5, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-static {v5}, Lcom/sec/internal/ims/csh/ImageShare;->access$200(Lcom/sec/internal/ims/csh/ImageShare;)Lcom/sec/internal/ims/csh/IIshServiceInterface;

    move-result-object v5

    invoke-interface {v5, v4}, Lcom/sec/internal/ims/csh/IIshServiceInterface;->acceptIshSession(Lcom/sec/internal/ims/csh/event/IshAcceptSessionParams;)V

    .line 304
    const/4 v5, 0x1

    iput-boolean v5, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->acceptByUser:Z

    .line 305
    .end local v3    # "cb":Landroid/os/Message;
    .end local v4    # "aceeptParams":Lcom/sec/internal/ims/csh/event/IshAcceptSessionParams;
    nop

    .line 372
    .end local v1    # "maxSize":J
    :goto_2
    return v0

    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
