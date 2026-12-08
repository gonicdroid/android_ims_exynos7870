.class public Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;
.super Lcom/sec/internal/ims/util/State;
.source "ImsCallSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ModifyRequested"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    .line 3671
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 2

    .line 3674
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Enter [ModifyRequested]"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3675
    return-void
.end method

.method public exit()V
    .locals 2

    .line 3832
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0, p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->setPreviousState(Lcom/sec/internal/ims/util/State;)V

    .line 3833
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModifyRequestedProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 3834
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iput-object v1, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModifyingProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 3835
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 9
    .param p1, "msg"    # Landroid/os/Message;

    .line 3679
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[ModifyRequested] processMessage "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-static {v2, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$300(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3681
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_18

    const/16 v3, 0x37

    const/4 v4, 0x3

    if-eq v0, v3, :cond_15

    const/16 v3, 0x3e

    if-eq v0, v3, :cond_14

    const/16 v3, 0x40

    if-eq v0, v3, :cond_13

    const/16 v3, 0x47

    if-eq v0, v3, :cond_12

    const/16 v3, 0x5b

    if-eq v0, v3, :cond_b

    const/16 v3, 0x64

    if-eq v0, v3, :cond_18

    const/16 v3, 0x190

    if-eq v0, v3, :cond_18

    const/16 v3, 0x1f6

    if-eq v0, v3, :cond_a

    const/16 v3, 0x1388

    if-eq v0, v3, :cond_18

    if-eq v0, v4, :cond_18

    const/4 v3, 0x4

    if-eq v0, v3, :cond_18

    const/16 v4, 0x16

    if-eq v0, v4, :cond_8

    const/16 v4, 0x17

    if-eq v0, v4, :cond_5

    const/16 v1, 0x33

    if-eq v0, v1, :cond_4

    const/16 v1, 0x34

    if-eq v0, v1, :cond_2

    const/16 v1, 0x50

    if-eq v0, v1, :cond_1

    const/16 v1, 0x51

    if-eq v0, v1, :cond_0

    .line 3825
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "["

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->getName()Ljava/lang/String;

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

    goto/16 :goto_5

    .line 3790
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Resume video defered"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3791
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iput-boolean v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->isDeferedVideoResume:Z

    .line 3792
    invoke-static {v0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$11300(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V

    .line 3793
    goto/16 :goto_5

    .line 3785
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Hold video defered"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3786
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-static {v0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$11200(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V

    .line 3787
    goto/16 :goto_5

    .line 3752
    :cond_2
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/Bundle;

    .line 3753
    .local v0, "bundle":Landroid/os/Bundle;
    const-string/jumbo v1, "profile"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Lcom/sec/ims/volte2/data/CallProfile;

    .line 3754
    .local v1, "modifyingProfile":Lcom/sec/ims/volte2/data/CallProfile;
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v3

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isTtyCall(I)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 3755
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "[ModifyRequested] defer setTty request."

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3756
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-static {v3, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$11100(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V

    .line 3757
    goto/16 :goto_5

    .line 3759
    :cond_3
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "[ModifyRequested] Modify request from remote is ongoing return fail to UPDATE from APP"

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3761
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iput-object v1, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModifyingProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 3762
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v4, 0x455

    const/16 v5, 0xa

    const-string v6, "Call switch failed"

    invoke-virtual {v3, v4, v6, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnError(ILjava/lang/String;I)V

    .line 3764
    goto/16 :goto_5

    .line 3767
    .end local v0    # "bundle":Landroid/os/Bundle;
    .end local v1    # "modifyingProfile":Lcom/sec/ims/volte2/data/CallProfile;
    :cond_4
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "[ModifyRequested] Rejecting hold request while processing modify"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3769
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x457

    const-string v3, "Call hold failed"

    invoke-virtual {v0, v1, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnError(ILjava/lang/String;)V

    .line 3771
    goto/16 :goto_5

    .line 3696
    :cond_5
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$6600(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 3697
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$6800(Lcom/sec/internal/ims/volte2/ImsCallSession;)I

    move-result v4

    invoke-static {v0, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$2102(Lcom/sec/internal/ims/volte2/ImsCallSession;I)I

    .line 3700
    :cond_6
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 3701
    .local v0, "reason":I
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v4, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->rejectModifyCallType(I)I

    move-result v4

    if-gez v4, :cond_7

    .line 3702
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/4 v5, -0x1

    new-instance v6, Lcom/sec/ims/util/SipError;

    const/16 v7, 0x3e9

    const-string v8, ""

    invoke-direct {v6, v7, v8}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v4, v3, v1, v5, v6}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 3704
    goto/16 :goto_5

    .line 3707
    :cond_7
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v1, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mInCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$InCall;

    invoke-static {v1, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$10900(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 3708
    goto/16 :goto_5

    .line 3683
    .end local v0    # "reason":I
    :cond_8
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/ims/volte2/data/CallProfile;

    .line 3684
    .local v0, "profile":Lcom/sec/ims/volte2/data/CallProfile;
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->isChangedCallType(Lcom/sec/ims/volte2/data/CallProfile;)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 3685
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v3, v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->modifyCallType(Lcom/sec/ims/volte2/data/CallProfile;Z)Z

    .line 3692
    :cond_9
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iput-object v0, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModifyRequestedProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 3693
    goto/16 :goto_5

    .line 3804
    .end local v0    # "profile":Lcom/sec/ims/volte2/data/CallProfile;
    :cond_a
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "[ModifyRequested] Re-INVITE defered"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3805
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-static {v0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$11400(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V

    .line 3806
    goto/16 :goto_5

    .line 3711
    :cond_b
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 3712
    .local v0, "modifiedCallType":I
    iget v1, p1, Landroid/os/Message;->arg2:I

    .line 3714
    .local v1, "orgCallType":I
    new-instance v3, Lcom/sec/ims/volte2/data/CallProfile;

    invoke-direct {v3}, Lcom/sec/ims/volte2/data/CallProfile;-><init>()V

    .line 3715
    .local v3, "modifiedProfile":Lcom/sec/ims/volte2/data/CallProfile;
    invoke-virtual {v3, v0}, Lcom/sec/ims/volte2/data/CallProfile;->setCallType(I)V

    .line 3717
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v5, :cond_d

    if-ne v1, v0, :cond_d

    .line 3718
    invoke-static {v0}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isTtyCall(I)Z

    move-result v4

    if-nez v4, :cond_11

    .line 3719
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMediaController:Lcom/sec/internal/ims/volte2/util/IImsMediaController;

    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v5

    const/16 v6, 0x1e7

    .line 3721
    iget-object v7, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModifyRequestedProfile:Lcom/sec/ims/volte2/data/CallProfile;

    if-nez v7, :cond_c

    iget-object v7, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    goto :goto_0

    .line 3722
    :cond_c
    iget-object v7, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModifyRequestedProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 3719
    :goto_0
    invoke-interface {v4, v5, v6, v7, v3}, Lcom/sec/internal/ims/volte2/util/IImsMediaController;->receiveSessionModifyResponse(IILcom/sec/ims/volte2/data/CallProfile;Lcom/sec/ims/volte2/data/CallProfile;)V

    goto/16 :goto_4

    .line 3726
    :cond_d
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModifyRequestedProfile:Lcom/sec/ims/volte2/data/CallProfile;

    if-nez v4, :cond_e

    .line 3727
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/MediaProfile;->getVideoQuality()I

    move-result v4

    .local v4, "videoQuality":I
    goto :goto_1

    .line 3729
    .end local v4    # "videoQuality":I
    :cond_e
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModifyRequestedProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v4

    .line 3730
    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/MediaProfile;->getVideoQuality()I

    move-result v4

    .line 3732
    .restart local v4    # "videoQuality":I
    :goto_1
    invoke-virtual {v3}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v5

    invoke-virtual {v5, v4}, Lcom/sec/ims/volte2/data/MediaProfile;->setVideoQuality(I)V

    .line 3734
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v5, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnModified(I)V

    .line 3735
    invoke-static {v0}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v5

    if-eqz v5, :cond_f

    .line 3736
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->startNetworkStatsOnPorts()V

    goto :goto_2

    .line 3738
    :cond_f
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->stopNetworkStatsOnPorts()V

    .line 3741
    :goto_2
    invoke-static {v0}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isTtyCall(I)Z

    move-result v5

    if-nez v5, :cond_11

    .line 3742
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMediaController:Lcom/sec/internal/ims/volte2/util/IImsMediaController;

    iget-object v6, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v6}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v6

    const/16 v7, 0xc8

    .line 3744
    iget-object v8, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModifyRequestedProfile:Lcom/sec/ims/volte2/data/CallProfile;

    if-nez v8, :cond_10

    iget-object v8, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    goto :goto_3

    .line 3745
    :cond_10
    iget-object v8, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModifyRequestedProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 3742
    :goto_3
    invoke-interface {v5, v6, v7, v8, v3}, Lcom/sec/internal/ims/volte2/util/IImsMediaController;->receiveSessionModifyResponse(IILcom/sec/ims/volte2/data/CallProfile;Lcom/sec/ims/volte2/data/CallProfile;)V

    .line 3748
    .end local v4    # "videoQuality":I
    :cond_11
    :goto_4
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mInCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$InCall;

    invoke-static {v4, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$11000(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 3749
    goto :goto_5

    .line 3774
    .end local v0    # "modifiedCallType":I
    .end local v1    # "orgCallType":I
    .end local v3    # "modifiedProfile":Lcom/sec/ims/volte2/data/CallProfile;
    :cond_12
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "[ModifyRequested] Rejecting resume request while processing modify"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3776
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x458

    const-string v3, "Call resume failed"

    invoke-virtual {v0, v1, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnError(ILjava/lang/String;)V

    .line 3778
    goto :goto_5

    .line 3809
    :cond_13
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "[ModifyRequested] SEND_TEXT defered"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3810
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-static {v0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$11500(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V

    .line 3811
    goto :goto_5

    .line 3781
    :cond_14
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->handleRemoteHeld(Z)V

    .line 3782
    goto :goto_5

    .line 3814
    :cond_15
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 3815
    .local v0, "modifyCallType":I
    iget v1, p1, Landroid/os/Message;->arg2:I

    .line 3816
    .local v1, "curCallType":I
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->CTC:Lcom/sec/internal/ims/util/Mno;

    if-eq v3, v5, :cond_16

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->CTCMO:Lcom/sec/internal/ims/util/Mno;

    if-ne v3, v5, :cond_17

    :cond_16
    const/4 v3, 0x2

    if-ne v1, v3, :cond_17

    if-ne v0, v4, :cond_17

    .line 3819
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "[ModifyRequested] CTC Bidirectional call switch defered"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3820
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ModifyRequested;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-static {v3, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$11600(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V

    .line 3827
    .end local v0    # "modifyCallType":I
    .end local v1    # "curCallType":I
    :cond_17
    :goto_5
    return v2

    .line 3801
    :cond_18
    return v1
.end method
