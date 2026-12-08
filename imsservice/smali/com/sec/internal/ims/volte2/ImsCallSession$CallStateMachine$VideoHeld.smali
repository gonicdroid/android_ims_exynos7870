.class public Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$VideoHeld;
.super Lcom/sec/internal/ims/util/State;
.source "ImsCallSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "VideoHeld"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    .line 3898
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$VideoHeld;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 3

    .line 3901
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$VideoHeld;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$VideoHeld;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    sget-object v2, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->IncomingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getSessionByState(ILcom/sec/internal/ims/volte2/ImsCallSession$STATE;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$VideoHeld;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 3902
    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    .line 3904
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$VideoHeld;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->stopCamera()V

    .line 3906
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$VideoHeld;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMediaController:Lcom/sec/internal/ims/volte2/util/IImsMediaController;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$VideoHeld;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v1

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/volte2/util/IImsMediaController;->setVideoPause(IZ)V

    .line 3907
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$VideoHeld;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Enter [VideoHeld]"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3908
    return-void
.end method

.method public exit()V
    .locals 1

    .line 3940
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$VideoHeld;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0, p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->setPreviousState(Lcom/sec/internal/ims/util/State;)V

    .line 3941
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 3912
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$VideoHeld;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[VideoHeld] processMessage "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$VideoHeld;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-static {v2, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$300(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3914
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x50

    if-eq v0, v1, :cond_2

    const/16 v1, 0x51

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    .line 3933
    return v2

    .line 3920
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$VideoHeld;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_3

    .line 3921
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$VideoHeld;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v1}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v1

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->determineCamera(IZ)I

    move-result v0

    .line 3922
    .local v0, "cameraId":I
    if-ltz v0, :cond_1

    .line 3923
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$VideoHeld;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->startCamera(I)V

    .line 3926
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$VideoHeld;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iput-boolean v2, v1, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->isDeferedVideoResume:Z

    .line 3927
    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMediaController:Lcom/sec/internal/ims/volte2/util/IImsMediaController;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$VideoHeld;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mSessionId:I

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/volte2/util/IImsMediaController;->resumeVideo(I)V

    .line 3928
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$VideoHeld;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v1, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mResumingVideo:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingVideo;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$12300(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 3929
    .end local v0    # "cameraId":I
    goto :goto_0

    .line 3916
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$VideoHeld;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "[VideoHeld] already held. ignore."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3917
    nop

    .line 3935
    :cond_3
    :goto_0
    const/4 v0, 0x1

    return v0
.end method
