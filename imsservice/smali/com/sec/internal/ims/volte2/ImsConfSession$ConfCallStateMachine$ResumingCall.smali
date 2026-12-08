.class public Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ResumingCall;
.super Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;
.source "ImsConfSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ResumingCall"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    .line 663
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;-><init>(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;)V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 2

    .line 667
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    const/4 v1, 0x0

    iput v1, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->callType:I

    .line 668
    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->access$902(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;I)I

    .line 669
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    const-string v1, ""

    iput-object v1, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->errorMessage:Ljava/lang/String;

    .line 670
    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Enter [ResumingCall]"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 671
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 675
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[ResumingCall] processMessage "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 677
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    const/16 v1, 0x35

    if-eq v0, v1, :cond_2

    const/16 v1, 0x36

    if-eq v0, v1, :cond_2

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 688
    :cond_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/ims/util/SipError;

    .line 689
    .local v0, "err":Lcom/sec/ims/util/SipError;
    invoke-virtual {v0}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v1

    .line 690
    .local v1, "errorCode":I
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v3}, Lcom/sec/ims/volte2/data/CallProfile;->isConferenceCall()Z

    move-result v3

    if-eqz v3, :cond_1

    const/16 v3, 0x320

    if-ne v1, v3, :cond_1

    .line 691
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ResumingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[ResumingCall] conference error code: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ": errorMessage "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 692
    invoke-virtual {v0}, Lcom/sec/ims/util/SipError;->getReason()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "handle as NOT_HANDLED"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 691
    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 694
    return v2

    .line 697
    .end local v0    # "err":Lcom/sec/ims/util/SipError;
    .end local v1    # "errorCode":I
    :cond_1
    :goto_0
    invoke-super {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;->processMessage(Landroid/os/Message;)Z

    move-result v0

    return v0

    .line 686
    :cond_2
    :pswitch_0
    return v2

    :pswitch_data_0
    .packed-switch 0x65
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method
