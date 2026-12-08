.class public Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;
.super Lcom/sec/internal/ims/util/State;
.source "ImsCallSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ResumingCall"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    .line 3338
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 2

    .line 3341
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/4 v1, 0x0

    iput v1, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    .line 3342
    const/4 v1, -0x1

    iput v1, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    .line 3343
    const-string v1, ""

    iput-object v1, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    .line 3344
    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Enter [ResumingCall]"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3345
    return-void
.end method

.method public exit()V
    .locals 1

    .line 3466
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0, p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->setPreviousState(Lcom/sec/internal/ims/util/State;)V

    .line 3467
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 8
    .param p1, "msg"    # Landroid/os/Message;

    .line 3349
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[ResumingCall] processMessage "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-static {v2, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$300(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3350
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_f

    const/16 v3, 0x29

    if-eq v0, v3, :cond_c

    const/16 v3, 0x37

    const/4 v4, 0x4

    if-eq v0, v3, :cond_b

    const/16 v3, 0x47

    const-string v5, "Call resume failed"

    const/16 v6, 0x458

    if-eq v0, v3, :cond_a

    const/16 v3, 0x5b

    if-eq v0, v3, :cond_8

    const/16 v3, 0x64

    if-eq v0, v3, :cond_f

    const/16 v3, 0x190

    if-eq v0, v3, :cond_f

    const/16 v3, 0x1f6

    if-eq v0, v3, :cond_7

    const/16 v3, 0x1388

    if-eq v0, v3, :cond_f

    const/4 v7, 0x3

    if-eq v0, v7, :cond_6

    if-eq v0, v4, :cond_3

    const/16 v3, 0x33

    if-eq v0, v3, :cond_2

    const/16 v3, 0x34

    if-eq v0, v3, :cond_1

    packed-switch v0, :pswitch_data_0

    .line 3459
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "["

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "] msg:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " ignored !!!"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1

    .line 3371
    :pswitch_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->handleRemoteHeld(Z)V

    .line 3372
    goto/16 :goto_1

    .line 3379
    :pswitch_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->TELSTRA:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v3, :cond_0

    .line 3381
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iput-boolean v1, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRemoteHeld:Z

    .line 3383
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnResumed(Z)V

    .line 3384
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->handleRemoteHeld(Z)V

    .line 3385
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mInCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$InCall;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$9200(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 3386
    goto/16 :goto_1

    .line 3375
    :pswitch_2
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->handleRemoteHeld(Z)V

    .line 3376
    goto/16 :goto_1

    .line 3416
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x455

    const/16 v3, 0xa

    const-string v4, "Call switch failed"

    invoke-virtual {v0, v1, v4, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnError(ILjava/lang/String;I)V

    .line 3418
    goto/16 :goto_1

    .line 3452
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "[ResumingCall] Rejecting hold request while processing modify"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3454
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x457

    const-string v3, "Call hold failed"

    invoke-virtual {v0, v1, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnError(ILjava/lang/String;)V

    .line 3456
    goto/16 :goto_1

    .line 3421
    :cond_3
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/ims/util/SipError;

    .line 3422
    .local v0, "err":Lcom/sec/ims/util/SipError;
    invoke-virtual {v0}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v4

    if-lt v4, v3, :cond_4

    .line 3423
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "[Resuming] big data code over 5000 means call ended"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3424
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v1, v6, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnError(ILjava/lang/String;)V

    .line 3425
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v1, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mEndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;

    invoke-static {v1, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$9500(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 3426
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v1, v7}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 3427
    goto/16 :goto_1

    .line 3430
    :cond_4
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v3, v6, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnError(ILjava/lang/String;)V

    .line 3433
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getCallCount(I)[I

    move-result-object v3

    .line 3434
    .local v3, "callsCount":[I
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$9600(Lcom/sec/internal/ims/volte2/ImsCallSession;)I

    move-result v4

    if-eqz v4, :cond_5

    aget v1, v3, v1

    if-ne v1, v2, :cond_5

    .line 3435
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$9600(Lcom/sec/internal/ims/volte2/ImsCallSession;)I

    move-result v4

    int-to-long v4, v4

    invoke-virtual {v1, v4, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->startRetriggerTimer(J)V

    .line 3437
    :cond_5
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v1, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mHeldCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;

    invoke-static {v1, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$9700(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 3438
    goto/16 :goto_1

    .line 3409
    .end local v0    # "err":Lcom/sec/ims/util/SipError;
    .end local v3    # "callsCount":[I
    :cond_6
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iput v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    .line 3410
    iget v1, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnError(ILjava/lang/String;)V

    .line 3411
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mEndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$9400(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 3412
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 3413
    goto/16 :goto_1

    .line 3447
    :cond_7
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "[ResumingCall] Re-INVITE defered"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3448
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-static {v0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$9800(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V

    .line 3449
    goto/16 :goto_1

    .line 3352
    :cond_8
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 3353
    .local v0, "modifiedCallType":I
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnModified(I)V

    .line 3354
    invoke-static {v0}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isTtyCall(I)Z

    move-result v1

    if-nez v1, :cond_e

    .line 3355
    new-instance v1, Lcom/sec/ims/volte2/data/CallProfile;

    invoke-direct {v1}, Lcom/sec/ims/volte2/data/CallProfile;-><init>()V

    .line 3356
    .local v1, "modifiedProfile":Lcom/sec/ims/volte2/data/CallProfile;
    invoke-virtual {v1, v0}, Lcom/sec/ims/volte2/data/CallProfile;->setCallType(I)V

    .line 3357
    invoke-virtual {v1}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/MediaProfile;->getVideoQuality()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/ims/volte2/data/MediaProfile;->setVideoQuality(I)V

    .line 3358
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMediaController:Lcom/sec/internal/ims/volte2/util/IImsMediaController;

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v4

    const/16 v5, 0xc8

    .line 3360
    iget-object v6, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModifyRequestedProfile:Lcom/sec/ims/volte2/data/CallProfile;

    if-nez v6, :cond_9

    iget-object v6, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    goto :goto_0

    .line 3361
    :cond_9
    iget-object v6, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModifyRequestedProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 3358
    :goto_0
    invoke-interface {v3, v4, v5, v6, v1}, Lcom/sec/internal/ims/volte2/util/IImsMediaController;->receiveSessionModifyResponse(IILcom/sec/ims/volte2/data/CallProfile;Lcom/sec/ims/volte2/data/CallProfile;)V

    .line 3362
    .end local v1    # "modifiedProfile":Lcom/sec/ims/volte2/data/CallProfile;
    goto/16 :goto_1

    .line 3366
    .end local v0    # "modifiedCallType":I
    :cond_a
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "ignore resume request while processing resume"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3367
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0, v6, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnError(ILjava/lang/String;)V

    .line 3368
    goto/16 :goto_1

    .line 3401
    :cond_b
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "Rejecting switch request - send 603 to remote party"

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3402
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v3, 0x25b

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->rejectModifyCallType(I)I

    move-result v0

    if-gez v0, :cond_e

    .line 3403
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/4 v3, -0x1

    new-instance v5, Lcom/sec/ims/util/SipError;

    const/16 v6, 0x3e9

    const-string v7, ""

    invoke-direct {v5, v6, v7}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v0, v4, v1, v3, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    goto :goto_1

    .line 3389
    :cond_c
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMdecType:I

    if-nez v0, :cond_d

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->isMdecRegExist(I)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 3390
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getSessionByMdecType(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v0

    .line 3391
    .local v0, "pdSession":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-nez v0, :cond_d

    .line 3392
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v3, "try sendPublishDialogInternal() in Resuming state"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3393
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-interface {v1, v3}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->sendPublishDialogInternal(I)V

    .line 3396
    .end local v0    # "pdSession":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :cond_d
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnResumed(Z)V

    .line 3397
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mInCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$InCall;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$9300(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 3398
    nop

    .line 3461
    :cond_e
    :goto_1
    return v2

    .line 3444
    :cond_f
    return v1

    :pswitch_data_0
    .packed-switch 0x3d
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
