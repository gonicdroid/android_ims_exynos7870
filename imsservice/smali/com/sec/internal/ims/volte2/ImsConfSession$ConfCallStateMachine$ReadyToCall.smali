.class public Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;
.super Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;
.source "ImsConfSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ReadyToCall"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    .line 105
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;-><init>(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;)V

    return-void
.end method

.method private conference(Ljava/util/List;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 166
    .local p1, "participants":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v0, -0x1

    .line 167
    .local v0, "sessionId":I
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v2, v1, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v2

    iput v2, v1, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->callType:I

    .line 169
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    const-string v2, "Not enough participant."

    const/16 v3, 0x3e9

    const/4 v4, -0x1

    const/4 v5, 0x4

    const/4 v6, 0x0

    if-lez v1, :cond_2

    .line 171
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsConfSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    .line 173
    .local v1, "profile":Lcom/sec/ims/settings/ImsProfile;
    new-instance v7, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;

    iget-object v8, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v8, v1}, Lcom/sec/internal/ims/volte2/ImsConfSession;->getConferenceUri(Lcom/sec/ims/settings/ImsProfile;)Ljava/lang/String;

    move-result-object v8

    iget-object v9, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget v9, v9, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->callType:I

    invoke-direct {v7, v8, p1, v9}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;-><init>(Ljava/lang/String;Ljava/util/List;I)V

    .line 175
    .local v7, "data":Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;
    iget-object v8, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v8, v1}, Lcom/sec/internal/ims/volte2/ImsConfSession;->getConfSubscribeEnabled(Lcom/sec/ims/settings/ImsProfile;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->enableSubscription(Ljava/lang/String;)V

    .line 176
    iget-object v8, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v8, v1}, Lcom/sec/internal/ims/volte2/ImsConfSession;->getConfSubscribeDialogType(Lcom/sec/ims/settings/ImsProfile;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->setSubscribeDialogType(Ljava/lang/String;)V

    .line 177
    iget-object v8, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v8, v1}, Lcom/sec/internal/ims/volte2/ImsConfSession;->getConfReferUriType(Lcom/sec/ims/settings/ImsProfile;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->setReferUriType(Ljava/lang/String;)V

    .line 178
    iget-object v8, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v8, v1}, Lcom/sec/internal/ims/volte2/ImsConfSession;->getConfRemoveReferUriType(Lcom/sec/ims/settings/ImsProfile;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->setRemoveReferUriType(Ljava/lang/String;)V

    .line 179
    iget-object v8, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v8, v1}, Lcom/sec/internal/ims/volte2/ImsConfSession;->getConfReferUriAsserted(Lcom/sec/ims/settings/ImsProfile;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->setReferUriAsserted(Ljava/lang/String;)V

    .line 180
    iget-object v8, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v8}, Lcom/sec/internal/ims/volte2/ImsConfSession;->getOriginatingUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->setOriginatingUri(Lcom/sec/ims/util/ImsUri;)V

    .line 181
    iget-object v8, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v8, v1}, Lcom/sec/internal/ims/volte2/ImsConfSession;->getConfUseAnonymousUpdate(Lcom/sec/ims/settings/ImsProfile;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->setUseAnonymousUpdate(Ljava/lang/String;)V

    .line 182
    iget-object v8, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v8, v1}, Lcom/sec/internal/ims/volte2/ImsConfSession;->getConfSupportPrematureEnd(Lcom/sec/ims/settings/ImsProfile;)Z

    move-result v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->setSupportPrematureEnd(Z)V

    .line 183
    iget-object v8, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsConfSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v9, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsConfSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v9}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v9

    invoke-interface {v8, v9, v7}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->startNWayConferenceCall(ILcom/sec/internal/ims/volte2/data/ConfCallSetupData;)I

    move-result v0

    .line 185
    if-gez v0, :cond_0

    .line 186
    iget-object v8, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v9, Lcom/sec/ims/util/SipError;

    invoke-direct {v9, v3, v2}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v8, v5, v6, v4, v9}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 189
    return-void

    .line 191
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$400(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 192
    .end local v1    # "profile":Lcom/sec/ims/settings/ImsProfile;
    .end local v7    # "data":Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;
    nop

    .line 199
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[ReadyToCall] startNWayConferenceCall() returned session id "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/volte2/ImsConfSession;->setSessionId(I)V

    .line 203
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v1, v6}, Lcom/sec/ims/volte2/data/CallProfile;->setDirection(I)V

    .line 205
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget v2, v1, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->callType:I

    invoke-virtual {v1, v2, v6}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->determineCamera(IZ)I

    move-result v1

    .line 206
    .local v1, "cameraId":I
    if-ltz v1, :cond_1

    .line 207
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/volte2/ImsConfSession;->startCamera(I)V

    .line 210
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v3, v2, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mOutgoingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;

    invoke-static {v2, v3}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->access$500(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 211
    return-void

    .line 193
    .end local v1    # "cameraId":I
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v7, Lcom/sec/ims/util/SipError;

    invoke-direct {v7, v3, v2}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v1, v5, v6, v4, v7}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 196
    return-void
.end method

.method private merge(II)V
    .locals 16
    .param p1, "heldCallId"    # I
    .param p2, "activeCallId"    # I

    .line 214
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "HeldCallId : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " AcitveCallId : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 216
    const/4 v3, -0x1

    .line 217
    .local v3, "activeSessionId":I
    const/4 v4, -0x1

    .line 218
    .local v4, "heldSessionId":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 220
    .local v5, "sessions":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/volte2/ImsCallSession;>;"
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsConfSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    invoke-interface {v6, v1}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getSessionByCallId(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v6

    .line 221
    .local v6, "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-eqz v6, :cond_0

    .line 222
    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v7}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Held Session Id : "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 223
    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 224
    invoke-virtual {v6}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v4

    .line 227
    :cond_0
    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsConfSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    invoke-interface {v7, v2}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getSessionByCallId(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v6

    .line 228
    if-eqz v6, :cond_1

    .line 229
    invoke-virtual {v6}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v7

    sget-object v8, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ResumingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-eq v7, v8, :cond_1

    .line 230
    invoke-virtual {v6}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v7

    sget-object v8, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ResumingVideo:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-eq v7, v8, :cond_1

    .line 231
    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v7}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Active Session Id : "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 232
    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 233
    invoke-virtual {v6}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v3

    .line 236
    :cond_1
    const v7, 0x30000008

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Merge,"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget v9, v9, Lcom/sec/internal/ims/volte2/ImsConfSession;->mPhoneId:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, ","

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 239
    const/16 v7, 0x3e9

    if-ltz v3, :cond_d

    if-gez v4, :cond_2

    const/4 v8, 0x4

    const/4 v9, -0x1

    const/4 v10, 0x0

    goto/16 :goto_3

    .line 249
    :cond_2
    iget-object v11, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v11, v11, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v11, v11, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v11}, Lcom/sec/ims/volte2/data/CallProfile;->getForegroundSessionId()I

    move-result v11

    if-ltz v11, :cond_3

    iget-object v11, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v11, v11, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v11, v11, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 250
    invoke-virtual {v11}, Lcom/sec/ims/volte2/data/CallProfile;->getForegroundSessionId()I

    move-result v11

    if-eq v11, v3, :cond_3

    .line 251
    move v11, v3

    .line 252
    .local v11, "tmp":I
    move v3, v4

    .line 253
    move v4, v11

    .line 256
    .end local v11    # "tmp":I
    :cond_3
    if-eqz v6, :cond_4

    .line 258
    iget-object v11, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v11, v11, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v11, v11, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v6}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getOriginatingUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v12

    invoke-virtual {v11, v12}, Lcom/sec/ims/volte2/data/CallProfile;->setOriginatingUri(Lcom/sec/ims/util/ImsUri;)V

    .line 261
    :cond_4
    const/4 v11, -0x1

    .line 262
    .local v11, "sessionId":I
    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v13, v12, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v13, v13, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v13}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v13

    iput v13, v12, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->callType:I

    .line 264
    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v12}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$600(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/List;

    move-result-object v12

    invoke-interface {v12, v5}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 266
    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsConfSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v12, :cond_c

    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsConfSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v12}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v12

    if-nez v12, :cond_5

    goto/16 :goto_2

    .line 273
    :cond_5
    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget v12, v12, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->callType:I

    const/4 v13, 0x5

    if-eq v12, v13, :cond_7

    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget v12, v12, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->callType:I

    const/4 v13, 0x6

    if-ne v12, v13, :cond_6

    goto :goto_0

    :cond_6
    const/4 v12, 0x0

    goto :goto_1

    :cond_7
    :goto_0
    const/4 v12, 0x1

    .line 276
    .local v12, "isConfCallType":Z
    :goto_1
    iget-object v13, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v13, v13, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v13, v13, Lcom/sec/internal/ims/volte2/ImsConfSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v14, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v14, v14, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget v14, v14, Lcom/sec/internal/ims/volte2/ImsConfSession;->mPhoneId:I

    invoke-interface {v13, v14, v12}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getMergeCallType(IZ)I

    move-result v13

    .line 278
    .local v13, "mergeCallType":I
    iget-object v14, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v14, v14, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v14, v14, Lcom/sec/internal/ims/volte2/ImsConfSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v14}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v14

    .line 279
    .local v14, "profile":Lcom/sec/ims/settings/ImsProfile;
    iget-object v15, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v15, v15, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v15, v14}, Lcom/sec/internal/ims/volte2/ImsConfSession;->getConferenceUri(Lcom/sec/ims/settings/ImsProfile;)Ljava/lang/String;

    move-result-object v15

    .line 280
    .local v15, "confUri":Ljava/lang/String;
    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsConfSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v9, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-ne v8, v9, :cond_8

    .line 281
    iget-object v8, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v8}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "[KDDI]Change ConfUri for Threeway merge call."

    invoke-static {v8, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 282
    const-string/jumbo v15, "sip:mmtel@3pty-factory.ims.mnc051.mcc440.3gppnetwork.org"

    .line 284
    :cond_8
    new-instance v8, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;

    invoke-direct {v8, v15, v3, v4, v13}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;-><init>(Ljava/lang/String;III)V

    .line 286
    .local v8, "data":Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;
    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v9, v14}, Lcom/sec/internal/ims/volte2/ImsConfSession;->getConfSubscribeEnabled(Lcom/sec/ims/settings/ImsProfile;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->enableSubscription(Ljava/lang/String;)V

    .line 287
    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v9, v14}, Lcom/sec/internal/ims/volte2/ImsConfSession;->getConfSubscribeDialogType(Lcom/sec/ims/settings/ImsProfile;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->setSubscribeDialogType(Ljava/lang/String;)V

    .line 288
    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v9, v14}, Lcom/sec/internal/ims/volte2/ImsConfSession;->getConfReferUriType(Lcom/sec/ims/settings/ImsProfile;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->setReferUriType(Ljava/lang/String;)V

    .line 289
    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v9, v14}, Lcom/sec/internal/ims/volte2/ImsConfSession;->getConfRemoveReferUriType(Lcom/sec/ims/settings/ImsProfile;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->setRemoveReferUriType(Ljava/lang/String;)V

    .line 290
    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v9, v14}, Lcom/sec/internal/ims/volte2/ImsConfSession;->getConfReferUriAsserted(Lcom/sec/ims/settings/ImsProfile;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->setReferUriAsserted(Ljava/lang/String;)V

    .line 291
    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v9, v14}, Lcom/sec/internal/ims/volte2/ImsConfSession;->getConfUseAnonymousUpdate(Lcom/sec/ims/settings/ImsProfile;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->setUseAnonymousUpdate(Ljava/lang/String;)V

    .line 292
    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v9}, Lcom/sec/internal/ims/volte2/ImsConfSession;->getOriginatingUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->setOriginatingUri(Lcom/sec/ims/util/ImsUri;)V

    .line 293
    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v9, v14}, Lcom/sec/internal/ims/volte2/ImsConfSession;->getConfSupportPrematureEnd(Lcom/sec/ims/settings/ImsProfile;)Z

    move-result v9

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->setSupportPrematureEnd(Z)V

    .line 295
    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v9}, Lcom/sec/ims/volte2/data/CallProfile;->getAdditionalSipHeaders()Ljava/util/HashMap;

    move-result-object v9

    if-eqz v9, :cond_9

    .line 296
    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v9}, Lcom/sec/ims/volte2/data/CallProfile;->getAdditionalSipHeaders()Ljava/util/HashMap;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->setExtraSipHeaders(Ljava/util/HashMap;)V

    .line 298
    :cond_9
    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsConfSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v10, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsConfSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v10}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v10

    invoke-interface {v9, v10, v8}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->startNWayConferenceCall(ILcom/sec/internal/ims/volte2/data/ConfCallSetupData;)I

    move-result v9

    .line 299
    .end local v11    # "sessionId":I
    .local v9, "sessionId":I
    if-gez v9, :cond_a

    .line 300
    iget-object v10, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v11, Lcom/sec/ims/util/SipError;

    const-string/jumbo v1, "remote exception."

    invoke-direct {v11, v7, v1}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    const/4 v1, 0x4

    const/4 v2, 0x0

    const/4 v7, -0x1

    invoke-virtual {v10, v1, v2, v7, v11}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 303
    return-void

    .line 305
    :cond_a
    const/4 v2, 0x0

    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v1, v9}, Lcom/sec/internal/ims/volte2/ImsConfSession;->setSessionId(I)V

    .line 307
    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    invoke-virtual {v1, v13, v2}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->determineCamera(IZ)I

    move-result v1

    .line 308
    .local v1, "cameraId":I
    if-ltz v1, :cond_b

    .line 310
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    const/4 v7, -0x1

    invoke-virtual {v2, v7}, Lcom/sec/internal/ims/volte2/ImsConfSession;->startCamera(I)V

    .line 312
    :cond_b
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    invoke-static {v2, v3}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->access$702(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;I)I

    .line 314
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    const/4 v7, 0x0

    invoke-virtual {v2, v7}, Lcom/sec/ims/volte2/data/CallProfile;->setDirection(I)V

    .line 316
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mThisConfSm:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    const/16 v7, 0x68

    const-wide/32 v10, 0xafc8

    invoke-virtual {v2, v7, v10, v11}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->sendMessageDelayed(IJ)V

    .line 318
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v7, v2, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mOutgoingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;

    invoke-static {v2, v7}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->access$800(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 319
    return-void

    .line 267
    .end local v1    # "cameraId":I
    .end local v8    # "data":Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;
    .end local v9    # "sessionId":I
    .end local v12    # "isConfCallType":Z
    .end local v13    # "mergeCallType":I
    .end local v14    # "profile":Lcom/sec/ims/settings/ImsProfile;
    .end local v15    # "confUri":Ljava/lang/String;
    .restart local v11    # "sessionId":I
    :cond_c
    :goto_2
    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v2, Lcom/sec/ims/util/SipError;

    const-string v8, "Not Registration."

    invoke-direct {v2, v7, v8}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    const/4 v8, 0x4

    const/4 v9, -0x1

    const/4 v10, 0x0

    invoke-virtual {v1, v8, v10, v9, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 270
    return-void

    .line 239
    .end local v11    # "sessionId":I
    :cond_d
    const/4 v8, 0x4

    const/4 v9, -0x1

    const/4 v10, 0x0

    .line 240
    :goto_3
    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v2, Lcom/sec/ims/util/SipError;

    const-string v11, "Not enough participant."

    invoke-direct {v2, v7, v11}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v1, v8, v10, v9, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 243
    return-void
.end method


# virtual methods
.method public processMessage(Landroid/os/Message;)Z
    .locals 8
    .param p1, "msg"    # Landroid/os/Message;

    .line 110
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[ReadyToCall] processMessage "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0xb

    const/4 v2, 0x1

    const-string v3, "No registration."

    const/4 v4, 0x0

    const/16 v5, 0xd3

    if-eq v0, v1, :cond_2

    const/16 v1, 0x48

    if-eq v0, v1, :cond_1

    if-eq v0, v5, :cond_0

    .line 160
    invoke-super {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->processMessage(Landroid/os/Message;)Z

    move-result v0

    return v0

    .line 152
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "registration is not available."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    const/16 v1, 0x7d5

    invoke-virtual {v0, v1, v3, v4}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->notifyOnError(ILjava/lang/String;I)V

    .line 155
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v1, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mEndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->access$300(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 156
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->sendMessage(I)V

    .line 157
    goto/16 :goto_1

    .line 148
    :cond_1
    iget v0, p1, Landroid/os/Message;->arg1:I

    iget v1, p1, Landroid/os/Message;->arg2:I

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->merge(II)V

    .line 149
    goto/16 :goto_1

    .line 113
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget v1, v1, Lcom/sec/internal/ims/volte2/ImsConfSession;->mPhoneId:I

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->isProhibited(I)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_0

    .line 133
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mThisConfSm:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    invoke-static {v0, v5}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->access$100(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;I)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 134
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mThisConfSm:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    invoke-static {v0, v5}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->access$200(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;I)V

    .line 137
    :cond_4
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getConferenceType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_5

    .line 138
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "bindToNetwork for Group call"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mMediaController:Lcom/sec/internal/ims/volte2/util/IImsMediaController;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsConfSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getNetwork()Landroid/net/Network;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/volte2/util/IImsMediaController;->bindToNetwork(Landroid/net/Network;)V

    .line 140
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iput-boolean v2, v0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mIsExtendToConference:Z

    .line 141
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->conference(Ljava/util/List;)V

    goto :goto_1

    .line 143
    :cond_5
    invoke-super {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;->processMessage(Landroid/os/Message;)Z

    move-result v0

    return v0

    .line 114
    :cond_6
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v0

    const/4 v1, -0x1

    const/4 v6, 0x4

    if-eqz v0, :cond_8

    .line 115
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->isForceCSFB()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 116
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v3, "start: Volte not registered. ForceCSFB"

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v3, Lcom/sec/ims/util/SipError;

    const/16 v5, 0x177a

    const-string v7, "VOLTE_NOT_REGISTERED"

    invoke-direct {v3, v5, v7}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v0, v6, v4, v1, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    goto :goto_1

    .line 121
    :cond_7
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "IMS is not registered. Wait to 10 sec"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 122
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const-wide/16 v3, 0x2710

    invoke-virtual {v0, v5, v3, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessageDelayed(IJ)V

    goto :goto_1

    .line 125
    :cond_8
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v5, "start: registration is not available."

    invoke-static {v0, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 126
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;->this$1:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v5, Lcom/sec/ims/util/SipError;

    const/16 v7, 0x3e9

    invoke-direct {v5, v7, v3}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v0, v6, v4, v1, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 130
    nop

    .line 162
    :goto_1
    return v2
.end method
