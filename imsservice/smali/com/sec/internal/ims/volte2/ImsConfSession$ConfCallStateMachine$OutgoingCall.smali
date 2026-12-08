.class public Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$OutgoingCall;
.super Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;
.source "ImsConfSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "OutgoingCall"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    .line 322
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;-><init>(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;)V

    return-void
.end method

.method private onConferenceFailError(Landroid/os/Message;)V
    .locals 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 374
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    sget-object v1, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;->UNKNOWN:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->access$1102(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;)Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    .line 375
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$1200(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 376
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->access$1300(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;)V

    .line 377
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mEndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->access$1400(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 378
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->sendMessage(I)V

    .line 381
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v0

    const/4 v1, 0x5

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 383
    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v0

    const/4 v1, 0x6

    if-eq v0, v1, :cond_2

    .line 386
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->access$700(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;)I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getSession(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v0

    .line 387
    .local v0, "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-eqz v0, :cond_1

    .line 388
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "conf fail; resume session:: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->access$700(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 389
    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->resume()V

    .line 391
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    const/4 v2, -0x1

    invoke-static {v1, v2}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->access$702(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;I)I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 394
    nop

    .end local v0    # "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    goto :goto_0

    .line 392
    :catch_0
    move-exception v0

    .line 393
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 396
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method public enter()V
    .locals 3

    .line 325
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    const/4 v1, 0x0

    iput v1, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->callType:I

    .line 326
    const/4 v2, -0x1

    invoke-static {v0, v2}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->access$902(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;I)I

    .line 327
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    const-string v2, ""

    iput-object v2, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->errorMessage:Ljava/lang/String;

    .line 328
    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "Enter [OutgoingCall]"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 330
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    if-eqz v0, :cond_0

    .line 331
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v2

    iput v2, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->callType:I

    .line 333
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget v2, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->callType:I

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->determineCamera(IZ)I

    move-result v0

    .line 334
    .local v0, "cameraId":I
    if-ltz v0, :cond_1

    .line 335
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/volte2/ImsConfSession;->startCamera(I)V

    .line 337
    :cond_1
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 7
    .param p1, "msg"    # Landroid/os/Message;

    .line 341
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[OutgoingCall] processMessage "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 342
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x4

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq v0, v1, :cond_3

    const/16 v1, 0x29

    if-eq v0, v1, :cond_1

    const/16 v1, 0x68

    if-eq v0, v1, :cond_0

    .line 369
    invoke-super {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->processMessage(Landroid/os/Message;)Z

    move-result v0

    return v0

    .line 366
    :cond_0
    return v3

    .line 344
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->isConferenceCall()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 345
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->access$1000(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;)V

    .line 346
    return v2

    .line 348
    :cond_2
    invoke-super {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->processMessage(Landroid/os/Message;)Z

    move-result v0

    return v0

    .line 351
    :cond_3
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 352
    .local v0, "retryafter":I
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v1}, Lcom/sec/ims/volte2/data/CallProfile;->isConferenceCall()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 353
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/ims/util/SipError;

    .line 354
    .local v1, "err":Lcom/sec/ims/util/SipError;
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[OutgoingCall] conference error code: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ": errorMessage "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 355
    invoke-virtual {v1}, Lcom/sec/ims/util/SipError;->getReason()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ": Retry After "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 354
    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 357
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    const/16 v5, 0x450

    iget-object v6, v4, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->errorMessage:Ljava/lang/String;

    .line 359
    if-lez v0, :cond_4

    move v3, v0

    .line 357
    :cond_4
    invoke-virtual {v4, v5, v6, v3}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->notifyOnError(ILjava/lang/String;I)V

    .line 360
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$OutgoingCall;->onConferenceFailError(Landroid/os/Message;)V

    .line 361
    return v2

    .line 363
    .end local v1    # "err":Lcom/sec/ims/util/SipError;
    :cond_5
    invoke-super {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->processMessage(Landroid/os/Message;)Z

    move-result v1

    return v1
.end method
