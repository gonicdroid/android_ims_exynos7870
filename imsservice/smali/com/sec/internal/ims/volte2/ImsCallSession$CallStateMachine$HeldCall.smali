.class public Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;
.super Lcom/sec/internal/ims/util/State;
.source "ImsCallSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "HeldCall"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    .line 3167
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 2

    .line 3170
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/4 v1, 0x0

    iput v1, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    .line 3171
    const/4 v1, -0x1

    iput v1, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    .line 3172
    const-string v1, ""

    iput-object v1, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    .line 3174
    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$8000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3175
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    invoke-interface {v0}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->pushCallInternal()V

    goto :goto_0

    .line 3177
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnHeld(Z)V

    .line 3180
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Enter [HeldCall]"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3181
    return-void
.end method

.method public exit()V
    .locals 2

    .line 3332
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->stopRetriggerTimer()V

    .line 3333
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0, p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->setPreviousState(Lcom/sec/internal/ims/util/State;)V

    .line 3334
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mHeldProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 3335
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 10
    .param p1, "msg"    # Landroid/os/Message;

    .line 3185
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[HeldCall] processMessage "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-static {v2, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$300(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3186
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x3

    const/4 v2, 0x0

    if-eq v0, v1, :cond_11

    const/4 v1, 0x4

    if-eq v0, v1, :cond_11

    const/16 v3, 0x33

    const/4 v4, 0x1

    if-eq v0, v3, :cond_f

    const/16 v3, 0x34

    const/16 v5, 0xc8

    if-eq v0, v3, :cond_6

    const-string v3, ""

    const/16 v6, 0x3e9

    const/16 v7, 0x47

    const/4 v8, -0x1

    sparse-switch v0, :sswitch_data_0

    .line 3325
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "] msg:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " ignored !!!"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_4

    .line 3321
    :sswitch_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "[Heldcall] ignore re-INVITE request"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3322
    goto/16 :goto_4

    .line 3299
    :sswitch_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 3300
    goto/16 :goto_4

    .line 3303
    :sswitch_2
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 3304
    .local v0, "modifiedCallType":I
    iget v1, p1, Landroid/os/Message;->arg2:I

    .line 3305
    .local v1, "orgCallType":I
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnModified(I)V

    .line 3306
    invoke-static {v0}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isTtyCall(I)Z

    move-result v2

    if-nez v2, :cond_10

    .line 3307
    new-instance v2, Lcom/sec/ims/volte2/data/CallProfile;

    invoke-direct {v2}, Lcom/sec/ims/volte2/data/CallProfile;-><init>()V

    .line 3308
    .local v2, "modifiedProfile":Lcom/sec/ims/volte2/data/CallProfile;
    invoke-virtual {v2, v0}, Lcom/sec/ims/volte2/data/CallProfile;->setCallType(I)V

    .line 3309
    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v3

    iget-object v6, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v6}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/ims/volte2/data/MediaProfile;->getVideoQuality()I

    move-result v6

    invoke-virtual {v3, v6}, Lcom/sec/ims/volte2/data/MediaProfile;->setVideoQuality(I)V

    .line 3310
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMediaController:Lcom/sec/internal/ims/volte2/util/IImsMediaController;

    iget-object v6, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v6}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v6

    .line 3312
    iget-object v7, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModifyRequestedProfile:Lcom/sec/ims/volte2/data/CallProfile;

    if-nez v7, :cond_0

    iget-object v7, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    goto :goto_0

    .line 3313
    :cond_0
    iget-object v7, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModifyRequestedProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 3310
    :goto_0
    invoke-interface {v3, v6, v5, v7, v2}, Lcom/sec/internal/ims/volte2/util/IImsMediaController;->receiveSessionModifyResponse(IILcom/sec/ims/volte2/data/CallProfile;Lcom/sec/ims/volte2/data/CallProfile;)V

    .line 3314
    invoke-static {v0}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isRttCall(I)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isRttCall(I)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 3315
    :cond_1
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallId()I

    move-result v5

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isRttCall(I)Z

    move-result v6

    invoke-interface {v3, v5, v6}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->onSendRttSessionModifyRequest(IZ)V

    .line 3317
    .end local v2    # "modifiedProfile":Lcom/sec/ims/volte2/data/CallProfile;
    :cond_2
    goto/16 :goto_4

    .line 3213
    .end local v0    # "modifiedCallType":I
    .end local v1    # "orgCallType":I
    :sswitch_3
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-boolean v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mTransferRequested:Z

    if-eqz v0, :cond_10

    .line 3214
    iget v0, p1, Landroid/os/Message;->arg1:I

    const-string v3, ")"

    if-ne v0, v5, :cond_3

    .line 3215
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v5, Lcom/sec/ims/util/SipError;

    const/16 v6, 0x45e

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "call transfer success ("

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v5, v6, v3}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v0, v1, v2, v8, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    goto :goto_1

    .line 3220
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x45f

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "call transfer failed ("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnError(ILjava/lang/String;)V

    .line 3222
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$8000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 3223
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 3226
    :cond_4
    :goto_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$8002(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z

    .line 3227
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iput-boolean v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mTransferRequested:Z

    goto/16 :goto_4

    .line 3193
    :sswitch_4
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v5

    invoke-interface {v0, v5}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->resumeCall(I)I

    move-result v0

    if-gez v0, :cond_5

    .line 3194
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v5, Lcom/sec/ims/util/SipError;

    invoke-direct {v5, v6, v3}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v0, v1, v2, v8, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 3196
    goto/16 :goto_4

    .line 3198
    :cond_5
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mResumingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$9100(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 3199
    goto/16 :goto_4

    .line 3202
    :sswitch_5
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->handleRemoteHeld(Z)V

    .line 3203
    goto/16 :goto_4

    .line 3206
    :sswitch_6
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, [Ljava/lang/String;

    aget-object v0, v0, v2

    .line 3207
    .local v0, "msisdn":Ljava/lang/String;
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, [Ljava/lang/String;

    aget-object v1, v1, v4

    .line 3209
    .local v1, "deviceId":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v2, v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->transferCall(Ljava/lang/String;Ljava/lang/String;)V

    .line 3210
    goto/16 :goto_4

    .line 3272
    .end local v0    # "msisdn":Ljava/lang/String;
    .end local v1    # "deviceId":Ljava/lang/String;
    :sswitch_7
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v5, "Rejecting switch request - send 603 to remote party"

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3273
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v5, 0x25b

    invoke-virtual {v0, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->rejectModifyCallType(I)I

    move-result v0

    if-gez v0, :cond_10

    .line 3274
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v4, Lcom/sec/ims/util/SipError;

    invoke-direct {v4, v6, v3}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v0, v1, v2, v8, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 3276
    return v2

    .line 3287
    :sswitch_8
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->handleRemoteHeld(Z)V

    .line 3288
    goto/16 :goto_4

    .line 3232
    :cond_6
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/Bundle;

    .line 3233
    .local v0, "bundle":Landroid/os/Bundle;
    const-string/jumbo v1, "profile"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Lcom/sec/ims/volte2/data/CallProfile;

    .line 3234
    .local v1, "profile":Lcom/sec/ims/volte2/data/CallProfile;
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v6, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-interface {v3, v6}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getSrvccVersion(I)I

    move-result v3

    .line 3235
    .local v3, "srvccVersion":I
    if-nez v1, :cond_b

    if-eqz v3, :cond_b

    .line 3236
    const/16 v6, 0x9

    if-ge v3, v6, :cond_7

    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    if-eqz v6, :cond_10

    .line 3237
    :cond_7
    iget-object v6, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v6}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "mid-call sRVCC supported [during held state]"

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3238
    const-string v6, "cause"

    invoke-virtual {v0, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v6

    .line 3239
    .local v6, "cause":I
    const/16 v7, 0x64

    const-string v8, ","

    if-ne v6, v7, :cond_8

    .line 3240
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "SRVCC HO STARTED"

    invoke-static {v2, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3241
    const v2, 0x3000000e

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v7}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 3242
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iput-boolean v4, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->srvccStarted:Z

    goto/16 :goto_2

    .line 3243
    :cond_8
    if-ne v6, v5, :cond_9

    .line 3244
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v5

    const-string v7, "SRVCC HO SUCCESS"

    invoke-static {v5, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3245
    const v5, 0x3000000f

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v8}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 3246
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iput-boolean v2, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->srvccStarted:Z

    goto :goto_2

    .line 3247
    :cond_9
    const/16 v5, 0x1e7

    if-ne v6, v5, :cond_a

    .line 3248
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v5

    const-string v7, "SRVCC HO FAILURE OR CANCELED"

    invoke-static {v5, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3249
    const v5, 0x30000010

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v8}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 3250
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iput-boolean v2, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->srvccStarted:Z

    .line 3251
    new-instance v5, Lcom/sec/internal/ims/util/SipReason;

    .line 3252
    const-string/jumbo v7, "reasonText"

    invoke-virtual {v0, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-array v2, v2, [Ljava/lang/String;

    const-string v8, "SIP"

    invoke-direct {v5, v8, v6, v7, v2}, Lcom/sec/internal/ims/util/SipReason;-><init>(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    move-object v2, v5

    .line 3253
    .local v2, "reason":Lcom/sec/internal/ims/util/SipReason;
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v7, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v7}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v7

    invoke-interface {v5, v7, v2}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->sendReInvite(ILcom/sec/internal/ims/util/SipReason;)I

    .line 3255
    .end local v2    # "reason":Lcom/sec/internal/ims/util/SipReason;
    .end local v6    # "cause":I
    :cond_a
    :goto_2
    goto :goto_4

    .line 3257
    :cond_b
    if-eqz v1, :cond_e

    .line 3258
    invoke-virtual {v1}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v2

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v2

    if-eqz v2, :cond_c

    .line 3259
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "[HeldCall] Held request is ongoing return fail to UPDATE from APP"

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3260
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iput-object v1, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mHeldProfile:Lcom/sec/ims/volte2/data/CallProfile;

    goto :goto_3

    .line 3261
    :cond_c
    invoke-virtual {v1}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v2

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isRttCall(I)Z

    move-result v2

    if-nez v2, :cond_d

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v2

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isRttCall(I)Z

    move-result v2

    if-eqz v2, :cond_e

    .line 3262
    :cond_d
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iput-object v1, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mHeldProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 3266
    :cond_e
    :goto_3
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v5, 0x455

    const/16 v6, 0xa

    const-string v7, "Call switch failed"

    invoke-virtual {v2, v5, v7, v6}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnError(ILjava/lang/String;I)V

    .line 3269
    goto :goto_4

    .line 3188
    .end local v0    # "bundle":Landroid/os/Bundle;
    .end local v1    # "profile":Lcom/sec/ims/volte2/data/CallProfile;
    .end local v3    # "srvccVersion":I
    :cond_f
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "[HeldCall] already in HOLD"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3189
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnHeld(Z)V

    .line 3190
    nop

    .line 3327
    :cond_10
    :goto_4
    return v4

    .line 3296
    :cond_11
    :sswitch_9
    return v2

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_9
        0x29 -> :sswitch_8
        0x37 -> :sswitch_7
        0x3b -> :sswitch_6
        0x3d -> :sswitch_8
        0x3f -> :sswitch_5
        0x47 -> :sswitch_4
        0x4b -> :sswitch_3
        0x5b -> :sswitch_2
        0x64 -> :sswitch_9
        0xca -> :sswitch_1
        0x190 -> :sswitch_9
        0x1f6 -> :sswitch_0
        0x1388 -> :sswitch_9
    .end sparse-switch
.end method
