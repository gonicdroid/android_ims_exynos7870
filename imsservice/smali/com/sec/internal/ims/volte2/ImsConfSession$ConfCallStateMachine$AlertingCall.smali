.class public Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$AlertingCall;
.super Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;
.source "ImsConfSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "AlertingCall"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    .line 400
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;-><init>(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;)V

    return-void
.end method

.method private onConferenceFailError(Landroid/os/Message;)V
    .locals 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 443
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    sget-object v1, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;->UNKNOWN:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->access$1102(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;)Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    .line 444
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$1200(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 445
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->access$1300(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;)V

    .line 446
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mEndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->access$1500(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 447
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->sendMessage(I)V

    .line 450
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v0

    const/4 v1, 0x5

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 452
    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v0

    const/4 v1, 0x6

    if-eq v0, v1, :cond_2

    .line 455
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->access$700(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;)I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getSession(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v0

    .line 456
    .local v0, "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-eqz v0, :cond_1

    .line 457
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "conf fail; resume session:: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->access$700(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 458
    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->resume()V

    .line 460
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    const/4 v2, -0x1

    invoke-static {v1, v2}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->access$702(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;I)I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 463
    nop

    .end local v0    # "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    goto :goto_0

    .line 461
    :catch_0
    move-exception v0

    .line 462
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 465
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method public enter()V
    .locals 2

    .line 404
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    const/4 v1, 0x0

    iput v1, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->callType:I

    .line 405
    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->access$902(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;I)I

    .line 406
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    const-string v1, ""

    iput-object v1, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->errorMessage:Ljava/lang/String;

    .line 407
    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Enter [AlertingCall]"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 408
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 412
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[AlertingCall] processMessage "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 413
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x4

    const/4 v2, 0x1

    if-eq v0, v1, :cond_3

    const/16 v1, 0x29

    if-eq v0, v1, :cond_1

    const/16 v1, 0x68

    if-eq v0, v1, :cond_0

    .line 438
    invoke-super {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->processMessage(Landroid/os/Message;)Z

    move-result v0

    return v0

    .line 435
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 415
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->isConferenceCall()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 416
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->access$1000(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;)V

    .line 417
    return v2

    .line 419
    :cond_2
    invoke-super {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->processMessage(Landroid/os/Message;)Z

    move-result v0

    return v0

    .line 422
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->isConferenceCall()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 423
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/ims/util/SipError;

    .line 424
    .local v0, "err":Lcom/sec/ims/util/SipError;
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[AlertingCall] conference error code: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ": errorMessage "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 425
    invoke-virtual {v0}, Lcom/sec/ims/util/SipError;->getReason()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 424
    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 426
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    const/16 v3, 0x450

    iget-object v4, v1, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->errorMessage:Ljava/lang/String;

    invoke-virtual {v1, v3, v4}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->notifyOnError(ILjava/lang/String;)V

    .line 429
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$AlertingCall;->onConferenceFailError(Landroid/os/Message;)V

    .line 430
    return v2

    .line 432
    .end local v0    # "err":Lcom/sec/ims/util/SipError;
    :cond_4
    invoke-super {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->processMessage(Landroid/os/Message;)Z

    move-result v0

    return v0
.end method
