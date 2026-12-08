.class public Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;
.super Lcom/sec/internal/ims/util/State;
.source "ImsCallSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "AlertingCall"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    .line 2285
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 3

    .line 2288
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/4 v1, 0x0

    iput v1, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    .line 2289
    const/4 v2, -0x1

    iput v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    .line 2290
    const-string v2, ""

    iput-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    .line 2291
    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "Enter [AlertingCall]"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2293
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v2, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->VIVA_BAHRAIN:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v2, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->ETISALAT_UAE:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mKaSender:Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;

    if-eqz v0, :cond_1

    .line 2294
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mKaSender:Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->start()V

    .line 2297
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v2

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->determineCamera(IZ)I

    move-result v0

    .line 2298
    .local v0, "cameraId":I
    if-ltz v0, :cond_2

    .line 2299
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->startCamera(I)V

    .line 2301
    :cond_2
    return-void
.end method

.method public exit()V
    .locals 1

    .line 2487
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0, p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->setPreviousState(Lcom/sec/internal/ims/util/State;)V

    .line 2488
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mKaSender:Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;

    if-eqz v0, :cond_0

    .line 2489
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mKaSender:Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->stop()V

    .line 2491
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->stopRingTimer()V

    .line 2492
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 10
    .param p1, "msg"    # Landroid/os/Message;

    .line 2305
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[AlertingCall] processMessage "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-static {v2, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$300(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2306
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_18

    const/16 v3, 0x1a

    if-eq v0, v3, :cond_16

    const/16 v4, 0x34

    if-eq v0, v4, :cond_14

    const/16 v4, 0x38

    if-eq v0, v4, :cond_13

    const/16 v4, 0x40

    if-eq v0, v4, :cond_12

    const/16 v4, 0x64

    if-eq v0, v4, :cond_18

    const/16 v4, 0xcc

    if-eq v0, v4, :cond_11

    const/16 v4, 0x190

    if-eq v0, v4, :cond_18

    const/16 v5, 0x1f6

    if-eq v0, v5, :cond_10

    const/16 v5, 0x1388

    if-eq v0, v5, :cond_e

    const/4 v5, 0x3

    if-eq v0, v5, :cond_18

    const/4 v6, 0x4

    if-eq v0, v6, :cond_7

    const/16 v3, 0x29

    if-eq v0, v3, :cond_4

    const/16 v3, 0x2a

    if-eq v0, v3, :cond_3

    const/16 v3, 0x5d

    if-eq v0, v3, :cond_18

    const/16 v3, 0x5e

    if-eq v0, v3, :cond_18

    const/16 v2, 0xd1

    if-eq v0, v2, :cond_2

    const/16 v2, 0xd2

    if-eq v0, v2, :cond_2

    packed-switch v0, :pswitch_data_0

    .line 2480
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "] msg:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " ignored !!!"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_3

    .line 2462
    :pswitch_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->stopRingTimer()V

    .line 2463
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v0

    if-nez v0, :cond_17

    .line 2464
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnCallForwarded()V

    goto/16 :goto_3

    .line 2332
    :pswitch_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_17

    .line 2333
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getAudioEarlyMediaDir()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnSessionProgress(I)V

    goto/16 :goto_3

    .line 2325
    :pswitch_2
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v0, :cond_0

    .line 2326
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v0}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getRingbackTimer()I

    move-result v0

    .line 2327
    .local v0, "ringbacktimer":I
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    int-to-long v3, v0

    const-wide/16 v5, 0x3e8

    mul-long/2addr v3, v5

    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->startRingTimer(J)V

    .line 2329
    .end local v0    # "ringbacktimer":I
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnRingingBack()V

    .line 2330
    goto/16 :goto_3

    .line 2313
    :pswitch_3
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "Ignore."

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2314
    goto/16 :goto_3

    .line 2441
    :pswitch_4
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mCallProfile.isVideoCRBT: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v3}, Lcom/sec/ims/volte2/data/CallProfile;->isVideoCRBT()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2442
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->isVideoCRBT()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2443
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v2

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->startVideoEarlyMedia(I)I

    .line 2445
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v2, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnEarlyMediaStarted(I)V

    .line 2446
    goto/16 :goto_3

    .line 2308
    :pswitch_5
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v2, "response from network by re-invite. do nothing."

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2309
    goto/16 :goto_3

    .line 2391
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "[AlertingCall] deferMessage Downgrade Rtt to voice call"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2392
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-static {v0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$6200(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V

    .line 2393
    goto/16 :goto_3

    .line 2337
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mEndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;

    invoke-static {v0, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$6000(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 2338
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 2339
    goto/16 :goto_3

    .line 2342
    :cond_4
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mInCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$InCall;

    invoke-static {v0, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$6100(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 2345
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v0, :cond_17

    .line 2346
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 2348
    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v2

    .line 2347
    invoke-interface {v0, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getRegistrationGovernor(I)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    move-result-object v0

    .line 2349
    .local v0, "regGov":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    if-eqz v0, :cond_6

    .line 2350
    sget-object v2, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;->EVENT_CALL_ESTABLISHED:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    const/4 v3, 0x0

    .line 2352
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/CallProfile;->isDowngradedVideoCall()Z

    move-result v4

    if-eqz v4, :cond_5

    .line 2353
    const/4 v4, 0x2

    goto :goto_0

    .line 2354
    :cond_5
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v4

    .line 2350
    :goto_0
    invoke-virtual {v0, v2, v3, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->onCallStatus(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;Lcom/sec/ims/util/SipError;I)V

    .line 2356
    .end local v0    # "regGov":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    :cond_6
    goto/16 :goto_3

    .line 2395
    :cond_7
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v5, :cond_c

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v0, :cond_c

    .line 2396
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v5, "[AlertingCall] on error."

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2397
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/ims/util/SipError;

    .line 2398
    .local v0, "err":Lcom/sec/ims/util/SipError;
    invoke-virtual {v0}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v5

    .line 2401
    .local v5, "code":I
    const/16 v6, 0x1e6

    if-eq v5, v6, :cond_b

    const/16 v6, 0x1e7

    if-eq v5, v6, :cond_b

    const/16 v6, 0x198

    if-ne v5, v6, :cond_8

    goto :goto_1

    .line 2405
    :cond_8
    iget-object v6, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v7, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 2406
    invoke-virtual {v7}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v7

    invoke-interface {v6, v7}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getRegistrationGovernor(I)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    move-result-object v6

    .line 2407
    .local v6, "governor":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    if-eqz v6, :cond_c

    .line 2408
    const-string v7, "mmtel"

    .line 2409
    .local v7, "service":Ljava/lang/String;
    iget-object v8, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v8}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v8

    invoke-static {v8}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v8

    if-eqz v8, :cond_9

    .line 2410
    const-string v7, "mmtel-video"

    .line 2413
    :cond_9
    const/16 v8, 0x6a5

    if-lt v5, v4, :cond_a

    const/16 v4, 0x2bb

    if-gt v5, v4, :cond_a

    .line 2414
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v4

    const-string v9, "[AlertingCall] 4xx,5xx,6xx error. trigger cs fallback"

    invoke-static {v4, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2417
    new-instance v4, Lcom/sec/ims/util/SipError;

    invoke-direct {v4, v5}, Lcom/sec/ims/util/SipError;-><init>(I)V

    invoke-virtual {v6, v7, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;

    .line 2419
    invoke-virtual {v0, v8}, Lcom/sec/ims/util/SipError;->setCode(I)V

    .line 2423
    :cond_a
    const/16 v4, 0x2c5

    if-ne v5, v4, :cond_c

    .line 2424
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v4

    const-string v9, "[AlertingCall] 709 error. trigger cs fallback"

    invoke-static {v4, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2425
    new-instance v4, Lcom/sec/ims/util/SipError;

    invoke-direct {v4, v5}, Lcom/sec/ims/util/SipError;-><init>(I)V

    invoke-virtual {v6, v7, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;

    .line 2427
    invoke-virtual {v0, v8}, Lcom/sec/ims/util/SipError;->setCode(I)V

    goto :goto_2

    .line 2402
    .end local v6    # "governor":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    .end local v7    # "service":Ljava/lang/String;
    :cond_b
    :goto_1
    return v2

    .line 2433
    .end local v0    # "err":Lcom/sec/ims/util/SipError;
    .end local v5    # "code":I
    :cond_c
    :goto_2
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$3900(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 2434
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const-wide/16 v4, 0x7d0

    invoke-virtual {v0, v3, v4, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessageDelayed(IJ)V

    .line 2435
    goto/16 :goto_3

    .line 2438
    :cond_d
    return v2

    .line 2376
    :cond_e
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->VIVA_KUWAIT:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v3, :cond_f

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->TELEFONICA_GERMANY:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v3, :cond_f

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->ETISALAT_UAE:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v3, :cond_f

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->TELE2_SWE:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v3, :cond_18

    .line 2378
    :cond_f
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "[AlertingCall] processMessage DBR LOST ignored!"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2379
    goto/16 :goto_3

    .line 2469
    :cond_10
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "[AlertingCall] Re-INVITE defered"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2470
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-static {v0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$6300(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V

    .line 2471
    goto/16 :goto_3

    .line 2317
    :cond_11
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v3, "ringback timer expired."

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2318
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v3, 0x70a

    const-string v4, "Ringback timer expired"

    invoke-virtual {v0, v1, v3, v2, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 2321
    goto/16 :goto_3

    .line 2367
    :cond_12
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/Bundle;

    .line 2368
    .local v0, "bundle1":Landroid/os/Bundle;
    const-string/jumbo v2, "text"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 2369
    .local v2, "text":Ljava/lang/String;
    const-string v3, "len"

    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    .line 2370
    .local v3, "len":I
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "text="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", len="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2372
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v5

    invoke-interface {v4, v5, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->sendText(ILjava/lang/String;I)I

    .line 2373
    goto/16 :goto_3

    .line 2360
    .end local v0    # "bundle1":Landroid/os/Bundle;
    .end local v2    # "text":Ljava/lang/String;
    .end local v3    # "len":I
    :cond_13
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/Bundle;

    .line 2361
    .local v0, "dtmfData":Landroid/os/Bundle;
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v4

    const-string v2, "code"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v5

    .line 2362
    const-string v2, "mode"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v6

    const-string/jumbo v2, "operation"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v7

    .line 2363
    const-string/jumbo v2, "result"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Landroid/os/Message;

    .line 2361
    invoke-interface/range {v3 .. v8}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->handleDtmf(IIIILandroid/os/Message;)I

    .line 2364
    goto :goto_3

    .line 2449
    .end local v0    # "dtmfData":Landroid/os/Bundle;
    :cond_14
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/Bundle;

    .line 2450
    .local v0, "bundle":Landroid/os/Bundle;
    const-string/jumbo v3, "profile"

    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/volte2/data/CallProfile;

    .line 2451
    .local v3, "profile":Lcom/sec/ims/volte2/data/CallProfile;
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-interface {v4, v5}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getSrvccVersion(I)I

    move-result v4

    .line 2452
    .local v4, "srvccVersion":I
    if-nez v3, :cond_17

    if-eqz v4, :cond_17

    const/16 v5, 0xa

    if-ge v4, v5, :cond_15

    .line 2453
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_17

    .line 2454
    :cond_15
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "MO aSRVCC supported"

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2455
    new-instance v5, Lcom/sec/internal/ims/util/SipReason;

    const-string v6, "cause"

    invoke-virtual {v0, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v6

    .line 2456
    const-string/jumbo v7, "reasonText"

    invoke-virtual {v0, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-array v2, v2, [Ljava/lang/String;

    const-string v8, "SIP"

    invoke-direct {v5, v8, v6, v7, v2}, Lcom/sec/internal/ims/util/SipReason;-><init>(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    move-object v2, v5

    .line 2457
    .local v2, "reason":Lcom/sec/internal/ims/util/SipReason;
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v6, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v6}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v6

    invoke-interface {v5, v6, v2}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->sendReInvite(ILcom/sec/internal/ims/util/SipReason;)I

    .line 2458
    .end local v2    # "reason":Lcom/sec/internal/ims/util/SipReason;
    goto :goto_3

    .line 2474
    .end local v0    # "bundle":Landroid/os/Bundle;
    .end local v3    # "profile":Lcom/sec/ims/volte2/data/CallProfile;
    .end local v4    # "srvccVersion":I
    :cond_16
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v3, 0x1f7

    const-string v4, "Session Progress Timeout"

    invoke-virtual {v0, v3, v4, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnError(ILjava/lang/String;I)V

    .line 2476
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mEndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;

    invoke-static {v0, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$6400(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 2477
    nop

    .line 2482
    :cond_17
    :goto_3
    return v1

    .line 2387
    :cond_18
    return v2

    nop

    :pswitch_data_0
    .packed-switch 0x1f
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
