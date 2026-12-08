.class public Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;
.super Lcom/sec/internal/ims/util/State;
.source "ImsCallSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "OutgoingCall"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    .line 1727
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 11

    .line 1730
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/4 v1, -0x1

    iput v1, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    .line 1731
    const-string v1, ""

    iput-object v1, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorMessage:Ljava/lang/String;

    .line 1732
    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mTryingReceived:Z

    .line 1734
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v2

    iput v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    .line 1735
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getDialingNumber()Ljava/lang/String;

    move-result-object v0

    .line 1736
    .local v0, "dialingNumber":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    const-wide/16 v4, 0x2ee0

    const/16 v6, 0xc

    const/4 v7, 0x1

    if-ne v2, v3, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v2

    if-nez v2, :cond_0

    .line 1737
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getPdnController()Lcom/sec/internal/ims/imsservice/PdnController;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/PdnController;->isEpdgConnected(I)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    .line 1738
    invoke-interface {v2, v3}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getSessionCount(I)I

    move-result v2

    if-ne v2, v7, :cond_0

    .line 1739
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "[OutgoingCall] start Timer_VZW "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v8}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getTimerVzw()I

    move-result v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " msec."

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1740
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v3, 0x12d

    iget-object v8, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 1741
    invoke-virtual {v8}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getTimerVzw()I

    move-result v8

    int-to-long v8, v8

    .line 1740
    invoke-virtual {v2, v3, v8, v9}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessageDelayed(IJ)V

    goto/16 :goto_0

    .line 1742
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    const/16 v8, 0xcb

    if-ne v2, v3, :cond_1

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    if-eq v2, v6, :cond_1

    .line 1743
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "[OutgoingCall] Start Session Progress Timer (10 sec)."

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1744
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const-wide/16 v9, 0x2710

    invoke-virtual {v2, v8, v9, v10}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessageDelayed(IJ)V

    goto/16 :goto_0

    .line 1745
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->ELISA_EE:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_2

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    if-eq v2, v6, :cond_2

    .line 1746
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "[OutgoingCall] Start Session Progress Timer (15 sec)."

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1747
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const-wide/16 v9, 0x3a98

    invoke-virtual {v2, v8, v9, v10}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessageDelayed(IJ)V

    goto/16 :goto_0

    .line 1748
    :cond_2
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_3

    invoke-static {}, Lcom/sec/internal/ims/util/os/ImsGateConfig;->isGateEnabled()Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    .line 1749
    invoke-static {v2}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1751
    const-string v2, "GATE"

    const-string v3, "<GATE-M>MO_VIDEO_CALL</GATE-M>"

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->g(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 1753
    :cond_3
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_4

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isE911Call(I)Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 1754
    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 1755
    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->isSoftphoneEnabled()Z

    move-result v2

    if-ne v2, v7, :cond_4

    .line 1756
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v2, v8, v4, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessageDelayed(IJ)V

    goto/16 :goto_0

    .line 1757
    :cond_4
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_6

    if-eqz v0, :cond_6

    .line 1758
    const-string v2, "*272"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_5

    const-string v2, "#31#*272"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_5

    .line 1759
    const-string v2, "*31#*272"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 1761
    :cond_5
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const-wide/16 v9, 0x1f40

    invoke-virtual {v2, v8, v9, v10}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessageDelayed(IJ)V

    .line 1762
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2, v7}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$3902(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z

    goto :goto_0

    .line 1763
    :cond_6
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->EE:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v3, :cond_7

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->EE_ESN:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v3, :cond_7

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->BTOP:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_8

    :cond_7
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    if-eq v2, v6, :cond_8

    .line 1764
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "[OutgoingCall] Start EE-UK Session Progress Timer (20 sec)."

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1765
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const-wide/16 v9, 0x4c2c

    invoke-virtual {v2, v8, v9, v10}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessageDelayed(IJ)V

    goto :goto_0

    .line 1766
    :cond_8
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMdecType:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_9

    .line 1767
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "[OutgoingCall] Start Session Progress Timer for SD (12 sec)."

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1768
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v2, v8, v4, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessageDelayed(IJ)V

    .line 1772
    :cond_9
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v2, :cond_c

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    if-eqz v2, :cond_c

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 1773
    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->get100tryingTimer()I

    move-result v2

    if-lez v2, :cond_c

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    if-eq v2, v6, :cond_c

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    .line 1775
    invoke-static {v2}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isE911Call(I)Z

    move-result v2

    if-nez v2, :cond_c

    .line 1776
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->get100tryingTimer()I

    move-result v2

    .line 1777
    .local v2, "timer_100trying":I
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->USCC:Lcom/sec/internal/ims/util/Mno;

    const/16 v8, 0xd0

    if-ne v3, v6, :cond_a

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v6, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-interface {v3, v6}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getSessionCount(I)I

    move-result v3

    if-ne v3, v7, :cond_a

    .line 1778
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v3

    const-string v6, "[OutgoingCall] USCC G30 Timer (12 sec)"

    invoke-static {v3, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1779
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v3, v8, v4, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessageDelayed(IJ)V

    goto :goto_1

    .line 1781
    :cond_a
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->SFR:Lcom/sec/internal/ims/util/Mno;

    if-ne v3, v4, :cond_b

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->isEpdgCall()Z

    move-result v3

    if-nez v3, :cond_b

    .line 1782
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "[OutgoingCall] Skip 100 Trying Timer ()"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 1784
    :cond_b
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[OutgoingCall] Start 100 Trying Timer ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " msec)."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1786
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    int-to-long v4, v2

    invoke-virtual {v3, v8, v4, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessageDelayed(IJ)V

    .line 1791
    .end local v2    # "timer_100trying":I
    :cond_c
    :goto_1
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "Enter [OutgoingCall]"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1793
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v2, :cond_f

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    if-eqz v2, :cond_f

    .line 1794
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getUsePrecondition()I

    move-result v2

    if-eqz v2, :cond_d

    goto :goto_2

    :cond_d
    move v7, v1

    :goto_2
    move v2, v7

    .line 1795
    .local v2, "isPrecondition":Z
    if-eqz v2, :cond_e

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-eq v3, v4, :cond_f

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-eq v3, v4, :cond_f

    .line 1796
    :cond_e
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v4, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    invoke-virtual {v3, v4, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->determineCamera(IZ)I

    move-result v1

    .line 1797
    .local v1, "cameraId":I
    if-ltz v1, :cond_f

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$1600(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v3

    if-nez v3, :cond_f

    .line 1798
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->startCamera(I)V

    .line 1802
    .end local v1    # "cameraId":I
    .end local v2    # "isPrecondition":Z
    :cond_f
    return-void
.end method

.method public exit()V
    .locals 2

    .line 2238
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0xcb

    invoke-static {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$5700(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)V

    .line 2239
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0xd0

    invoke-static {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$5800(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)V

    .line 2240
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x12d

    invoke-static {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$5900(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)V

    .line 2241
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0, p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->setPreviousState(Lcom/sec/internal/ims/util/State;)V

    .line 2242
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 19
    .param p1, "msg"    # Landroid/os/Message;

    .line 1806
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[OutgoingCall] processMessage "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v1, Landroid/os/Message;->what:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v5, v1, Landroid/os/Message;->what:I

    invoke-static {v4, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$300(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1807
    iget v2, v1, Landroid/os/Message;->what:I

    const/16 v3, 0x64

    const/16 v4, 0x1388

    const/16 v5, 0x6a5

    const/4 v6, 0x3

    const/4 v7, 0x4

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-eq v2, v8, :cond_33

    const-string v10, "Session Progress Timeout"

    const/16 v11, 0x1a

    const/16 v12, 0x1f7

    if-eq v2, v11, :cond_32

    const/16 v13, 0x29

    if-eq v2, v13, :cond_31

    const/16 v13, 0x34

    if-eq v2, v13, :cond_2f

    const/16 v13, 0x11

    const/16 v14, 0xcb

    if-eq v2, v14, :cond_28

    const/16 v10, 0x12d

    if-eq v2, v10, :cond_24

    const/16 v15, 0x12f

    if-eq v2, v15, :cond_3c

    const/16 v15, 0x1f6

    if-eq v2, v15, :cond_23

    if-eq v2, v4, :cond_3a

    if-eq v2, v6, :cond_3c

    const/16 v4, 0x190

    if-eq v2, v7, :cond_13

    const/16 v5, 0x5d

    if-eq v2, v5, :cond_3c

    const/16 v5, 0x5e

    if-eq v2, v5, :cond_3c

    if-eq v2, v3, :cond_3c

    const/16 v5, 0x65

    if-eq v2, v5, :cond_12

    const/16 v5, 0x132

    if-eq v2, v5, :cond_3c

    const/16 v5, 0x133

    if-eq v2, v5, :cond_3c

    if-eq v2, v4, :cond_11

    const/16 v3, 0x191

    if-eq v2, v3, :cond_b

    packed-switch v2, :pswitch_data_0

    packed-switch v2, :pswitch_data_1

    .line 2231
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "] msg:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v1, Landroid/os/Message;->what:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " ignored !!!"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_a

    .line 2227
    :pswitch_0
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "[OutGoingCall] deferMessage Downgrade Rtt to voice call"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2228
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-static {v2, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$5600(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V

    .line 2229
    goto/16 :goto_a

    .line 2084
    :pswitch_1
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_0

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v2

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isE911Call(I)Z

    move-result v2

    if-nez v2, :cond_0

    .line 2085
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "[OutgoingCall] TMOUS, 100 Trying Timeout"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2086
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v3, 0x1c

    iput v3, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    .line 2087
    goto/16 :goto_a

    .line 2089
    :cond_0
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "[OutgoingCall] 100 Trying Timeout - Call Terminate/CSFB"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2091
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const-string v3, "100 Trying Timeout"

    invoke-virtual {v2, v12, v3, v9}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnError(ILjava/lang/String;I)V

    .line 2093
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/Mno;->isChn()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 2094
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "Force to change END_REASON to terminate client socket with RST"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2096
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v3, 0x8

    invoke-virtual {v2, v8, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(II)V

    goto :goto_0

    .line 2099
    :cond_1
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v2, v8, v13}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(II)V

    .line 2106
    :goto_0
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->USCC:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_3b

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v2, :cond_3b

    .line 2107
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "[OutgoingCall] USCC 12 sec 100 Trying Timer expired."

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2108
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 2109
    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v3

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getRegistrationGovernor(I)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    move-result-object v2

    .line 2110
    .local v2, "governor":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    if-eqz v2, :cond_3

    .line 2111
    const-string v3, "mmtel"

    .line 2112
    .local v3, "service":Ljava/lang/String;
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v4

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 2113
    const-string v3, "mmtel-video"

    .line 2115
    :cond_2
    new-instance v4, Lcom/sec/ims/util/SipError;

    invoke-direct {v4, v12}, Lcom/sec/ims/util/SipError;-><init>(I)V

    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;

    .line 2118
    .end local v2    # "governor":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    .end local v3    # "service":Ljava/lang/String;
    :cond_3
    goto/16 :goto_a

    .line 2199
    :pswitch_2
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->stopRingTimer()V

    .line 2200
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnCallForwarded()V

    .line 2201
    goto/16 :goto_a

    .line 1856
    :pswitch_3
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-static {v2, v14}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$4400(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)V

    .line 1857
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v3, 0xd0

    invoke-static {v2, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$4500(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)V

    .line 1858
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-static {v2, v10}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$4600(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)V

    .line 1860
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mKaSender:Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;

    if-eqz v2, :cond_4

    .line 1861
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mKaSender:Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->stop()V

    .line 1864
    :cond_4
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v3, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    invoke-virtual {v2, v3, v9}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->determineCamera(IZ)I

    move-result v2

    .line 1865
    .local v2, "cameraId":I
    if-ltz v2, :cond_3b

    .line 1866
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->startCamera(I)V

    goto/16 :goto_a

    .line 1843
    .end local v2    # "cameraId":I
    :pswitch_4
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnRingingBack()V

    .line 1844
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mAlertingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;

    invoke-static {v2, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$4300(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 1847
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v2, :cond_3b

    .line 1848
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getRingbackTimer()I

    move-result v2

    .line 1849
    .local v2, "ringbacktimer":I
    if-lez v2, :cond_5

    .line 1850
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    int-to-long v4, v2

    const-wide/16 v6, 0x3e8

    mul-long/2addr v4, v6

    invoke-virtual {v3, v4, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->startRingTimer(J)V

    .line 1852
    .end local v2    # "ringbacktimer":I
    :cond_5
    goto/16 :goto_a

    .line 1830
    :pswitch_5
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnCalling()V

    .line 1831
    goto/16 :goto_a

    .line 1834
    :pswitch_6
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "mCallProfile.isVideoCRBT: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/CallProfile;->isVideoCRBT()Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1835
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v2, :cond_6

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->isVideoCRBT()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 1836
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v3

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->startVideoEarlyMedia(I)I

    .line 1838
    :cond_6
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v3, v1, Landroid/os/Message;->arg1:I

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnEarlyMediaStarted(I)V

    .line 1839
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mAlertingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;

    invoke-static {v2, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$4200(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 1840
    goto/16 :goto_a

    .line 1809
    :pswitch_7
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iput-boolean v8, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mTryingReceived:Z

    .line 1810
    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnTrying()V

    .line 1812
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v3, :cond_7

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->VIVA_BAHRAIN:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v3, :cond_7

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->ETISALAT_UAE:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v3, :cond_7

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mKaSender:Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;

    if-eqz v2, :cond_7

    .line 1813
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mKaSender:Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->start()V

    .line 1815
    :cond_7
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v3, 0xd0

    invoke-static {v2, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$4000(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)V

    .line 1816
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-static {v2, v10}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$4100(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;I)V

    .line 1817
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v3, :cond_8

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_9

    .line 1819
    :cond_8
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const-wide/32 v3, 0x2bf20

    invoke-virtual {v2, v14, v3, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessageDelayed(IJ)V

    .line 1821
    :cond_9
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->CTC:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v3, :cond_a

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->CTCMO:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_3b

    .line 1823
    :cond_a
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v2, :cond_3b

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    if-eqz v2, :cond_3b

    .line 1824
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->getTimerB()I

    move-result v3

    int-to-long v3, v3

    invoke-virtual {v2, v14, v3, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessageDelayed(IJ)V

    goto/16 :goto_a

    .line 2151
    :cond_b
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "[OutgoingCall] RRC connection released."

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2153
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_d

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$5300(Lcom/sec/internal/ims/volte2/ImsCallSession;)Lcom/sec/internal/ims/util/os/ITelephonyManager;

    move-result-object v2

    invoke-interface {v2}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isNetworkRoaming()Z

    move-result v2

    if-nez v2, :cond_c

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-static {v2}, Lcom/sec/internal/ims/config/ImsUtil;->isCdmalessEnabled(I)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 2154
    :cond_c
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "Socket close with NO_LINGER in case RRC Non-Depriorization Reject in MO case"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2155
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v3, 0x17

    invoke-virtual {v2, v8, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(II)V

    goto :goto_1

    .line 2157
    :cond_d
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/4 v3, -0x1

    new-instance v4, Lcom/sec/ims/util/SipError;

    const/16 v5, 0x6a6

    const-string v6, "RRC connection released"

    invoke-direct {v4, v5, v6}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v2, v7, v9, v3, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 2162
    :goto_1
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->DOCOMO:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_e

    .line 2163
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v3

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v4

    invoke-interface {v2, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->DeleteTcpSocket(II)I

    .line 2166
    :cond_e
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v2, :cond_3b

    .line 2167
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 2168
    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v3

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getRegistrationGovernor(I)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    move-result-object v2

    .line 2169
    .local v2, "governor":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    if-eqz v2, :cond_10

    .line 2170
    const-string v3, "mmtel"

    .line 2171
    .restart local v3    # "service":Ljava/lang/String;
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v4

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v4

    if-eqz v4, :cond_f

    .line 2172
    const-string v3, "mmtel-video"

    .line 2174
    :cond_f
    new-instance v4, Lcom/sec/ims/util/SipError;

    const/16 v5, 0x6a6

    invoke-direct {v4, v5}, Lcom/sec/ims/util/SipError;-><init>(I)V

    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;

    .line 2177
    .end local v2    # "governor":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    .end local v3    # "service":Ljava/lang/String;
    :cond_10
    goto/16 :goto_a

    .line 1945
    :cond_11
    return v9

    .line 2187
    :cond_12
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "[OutGoingCall] sendInfo"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2188
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v3}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v3

    iput v3, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    .line 2189
    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Landroid/os/Bundle;

    .line 2190
    .local v2, "bundle":Landroid/os/Bundle;
    const-string v3, "info"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 2191
    .local v3, "info":Ljava/lang/String;
    const-string/jumbo v4, "type"

    invoke-virtual {v2, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    .line 2192
    .local v4, "ussdType":I
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "info callType= %d"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", request=%s"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ", ussdType=%d"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2194
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v6}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v6

    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    invoke-interface {v5, v6, v7, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->sendInfo(IILjava/lang/String;I)I

    .line 2195
    goto/16 :goto_a

    .line 1948
    .end local v2    # "bundle":Landroid/os/Bundle;
    .end local v3    # "info":Ljava/lang/String;
    .end local v4    # "ussdType":I
    :cond_13
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_18

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v2, :cond_18

    .line 1949
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "[OutgoingCall] on error."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1950
    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/ims/util/SipError;

    .line 1951
    .local v2, "err":Lcom/sec/ims/util/SipError;
    invoke-virtual {v2}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v3

    .line 1954
    .local v3, "code":I
    const/16 v6, 0x1e6

    if-eq v3, v6, :cond_17

    const/16 v6, 0x1e7

    if-eq v3, v6, :cond_17

    const/16 v6, 0x198

    if-ne v3, v6, :cond_14

    goto :goto_2

    .line 1958
    :cond_14
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 1959
    invoke-virtual {v7}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v7

    invoke-interface {v6, v7}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getRegistrationGovernor(I)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    move-result-object v6

    .line 1960
    .local v6, "governor":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    if-eqz v6, :cond_18

    .line 1961
    const-string v7, "mmtel"

    .line 1962
    .local v7, "service":Ljava/lang/String;
    iget-object v10, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v10}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v10

    invoke-static {v10}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v10

    if-eqz v10, :cond_15

    .line 1963
    const-string v7, "mmtel-video"

    .line 1966
    :cond_15
    if-lt v3, v4, :cond_16

    const/16 v4, 0x2bb

    if-gt v3, v4, :cond_16

    .line 1967
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v4

    const-string v10, "[OutgoingCall] 4xx,5xx,6xx error. trigger cs fallback"

    invoke-static {v4, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1970
    new-instance v4, Lcom/sec/ims/util/SipError;

    invoke-direct {v4, v3}, Lcom/sec/ims/util/SipError;-><init>(I)V

    invoke-virtual {v6, v7, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;

    .line 1972
    invoke-virtual {v2, v5}, Lcom/sec/ims/util/SipError;->setCode(I)V

    .line 1976
    :cond_16
    const/16 v4, 0x2c5

    if-ne v3, v4, :cond_18

    .line 1977
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v4

    const-string v10, "[OutgoingCall] 709 error. trigger cs fallback"

    invoke-static {v4, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1978
    new-instance v4, Lcom/sec/ims/util/SipError;

    invoke-direct {v4, v3}, Lcom/sec/ims/util/SipError;-><init>(I)V

    invoke-virtual {v6, v7, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;

    .line 1980
    invoke-virtual {v2, v5}, Lcom/sec/ims/util/SipError;->setCode(I)V

    goto :goto_3

    .line 1955
    .end local v6    # "governor":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    .end local v7    # "service":Ljava/lang/String;
    :cond_17
    :goto_2
    return v9

    .line 1986
    .end local v2    # "err":Lcom/sec/ims/util/SipError;
    .end local v3    # "code":I
    :cond_18
    :goto_3
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v3, :cond_19

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->DOCOMO:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_1a

    .line 1987
    :cond_19
    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/ims/util/SipError;

    .line 1988
    .restart local v2    # "err":Lcom/sec/ims/util/SipError;
    invoke-virtual {v2}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v3

    .line 1989
    .restart local v3    # "code":I
    const/16 v4, 0x2c5

    if-ne v3, v4, :cond_1a

    .line 1990
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "on error 709."

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1991
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v5, 0x19

    invoke-virtual {v4, v8, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(II)V

    .line 1992
    goto/16 :goto_a

    .line 1996
    .end local v2    # "err":Lcom/sec/ims/util/SipError;
    .end local v3    # "code":I
    :cond_1a
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_1b

    .line 1997
    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/ims/util/SipError;

    .line 1998
    .restart local v2    # "err":Lcom/sec/ims/util/SipError;
    invoke-virtual {v2}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v3

    .line 1999
    .restart local v3    # "code":I
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$5200(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v4

    if-nez v4, :cond_1b

    if-ne v3, v12, :cond_1b

    invoke-virtual {v2}, Lcom/sec/ims/util/SipError;->getReason()Ljava/lang/String;

    move-result-object v4

    const-string v5, "DBR Timeout - CSFB"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1b

    .line 2000
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4, v8}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$5202(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z

    .line 2001
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-static/range {p1 .. p1}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v5

    const-wide/16 v6, 0x12c

    invoke-virtual {v4, v5, v6, v7}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 2002
    goto/16 :goto_a

    .line 2006
    .end local v2    # "err":Lcom/sec/ims/util/SipError;
    .end local v3    # "code":I
    :cond_1b
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$3900(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v2

    if-eqz v2, :cond_1c

    .line 2007
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const-wide/16 v3, 0x7d0

    invoke-virtual {v2, v11, v3, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessageDelayed(IJ)V

    .line 2008
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    sget-object v4, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->HeldCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    invoke-interface {v2, v3, v4}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->releaseSessionByState(ILcom/sec/internal/ims/volte2/ImsCallSession$STATE;)V

    .line 2009
    goto/16 :goto_a

    .line 2012
    :cond_1c
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_22

    .line 2013
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "[OutgoingCall] check delay!"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2014
    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/ims/util/SipError;

    .line 2015
    .restart local v2    # "err":Lcom/sec/ims/util/SipError;
    invoke-virtual {v2}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v3

    .line 2016
    .restart local v3    # "code":I
    invoke-virtual {v2}, Lcom/sec/ims/util/SipError;->getReason()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_1d

    const-string v4, ""

    goto :goto_4

    :cond_1d
    invoke-virtual {v2}, Lcom/sec/ims/util/SipError;->getReason()Ljava/lang/String;

    move-result-object v4

    .line 2017
    .local v4, "errorMessage":Ljava/lang/String;
    :goto_4
    const/16 v5, 0x17c

    if-eq v3, v5, :cond_1e

    const/16 v5, 0x17e

    if-ne v3, v5, :cond_1f

    :cond_1e
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 2018
    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v7

    new-instance v10, Lcom/sec/ims/util/SipError;

    invoke-direct {v10, v3, v4}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    .line 2017
    invoke-interface {v5, v6, v7, v10}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->isCsfbErrorCode(IILcom/sec/ims/util/SipError;)Z

    move-result v5

    if-eqz v5, :cond_1f

    move v5, v8

    goto :goto_5

    :cond_1f
    move v5, v9

    .line 2019
    .local v5, "needEndHeldCall":Z
    :goto_5
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v6}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "needEndHeldCall : "

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v10, ", mOnErrorDelayed : "

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v10}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$5200(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v10

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2021
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v6}, Lcom/sec/ims/volte2/data/CallProfile;->isConferenceCall()Z

    move-result v6

    if-nez v6, :cond_22

    if-eqz v5, :cond_22

    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v6}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$5200(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v6

    if-nez v6, :cond_22

    .line 2022
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-interface {v6, v7}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getSessionList(I)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_6
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_21

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 2023
    .local v7, "s":Lcom/sec/internal/ims/volte2/ImsCallSession;
    iget-object v10, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v10}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v12, "phoneId["

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, "] session Id : "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, ", state : "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2024
    invoke-virtual {v7}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v10

    iget-object v11, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v11, v11, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v11, v11, Lcom/sec/internal/ims/volte2/ImsCallSession;->mSessionId:I

    if-eq v10, v11, :cond_20

    invoke-virtual {v7}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v10

    sget-object v11, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->HeldCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-ne v10, v11, :cond_20

    .line 2025
    iget-object v10, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v15, Lcom/sec/internal/ims/util/SipReason;

    const/4 v13, 0x0

    const/16 v16, 0x1

    new-array v14, v9, [Ljava/lang/String;

    const-string v12, "SIP"

    const-string v17, "User triggered"

    move-object v11, v15

    move-object/from16 v18, v14

    move-object/from16 v14, v17

    move-object v9, v15

    move/from16 v15, v16

    move-object/from16 v16, v18

    invoke-direct/range {v11 .. v16}, Lcom/sec/internal/ims/util/SipReason;-><init>(Ljava/lang/String;ILjava/lang/String;Z[Ljava/lang/String;)V

    iput-object v9, v10, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sipReason:Lcom/sec/internal/ims/util/SipReason;

    .line 2026
    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    invoke-virtual {v7}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v10

    invoke-virtual {v7}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v11

    invoke-virtual {v11}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v11

    iget-object v12, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sipReason:Lcom/sec/internal/ims/util/SipReason;

    invoke-interface {v9, v10, v11, v12}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->endCall(IILcom/sec/internal/ims/util/SipReason;)I

    .line 2027
    iget-object v9, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v9, v8}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$5202(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z

    .line 2029
    .end local v7    # "s":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :cond_20
    const/4 v9, 0x0

    goto/16 :goto_6

    .line 2031
    :cond_21
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v6}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$5200(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v6

    if-eqz v6, :cond_22

    .line 2032
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v6}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "error notify delayed!"

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2033
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-static/range {p1 .. p1}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v7

    const-wide/16 v9, 0xc8

    invoke-virtual {v6, v7, v9, v10}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 2034
    goto/16 :goto_a

    .line 2039
    .end local v2    # "err":Lcom/sec/ims/util/SipError;
    .end local v3    # "code":I
    .end local v4    # "errorMessage":Ljava/lang/String;
    .end local v5    # "needEndHeldCall":Z
    :cond_22
    const/4 v2, 0x0

    return v2

    .line 2181
    :cond_23
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iput-boolean v8, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mReinvite:Z

    .line 2182
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "[OutgoingCall] Re-INVITE defered"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2183
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-static {v2, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$5400(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Landroid/os/Message;)V

    .line 2184
    goto/16 :goto_a

    .line 2122
    :cond_24
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "[OutgoingCall] TimerVzw expired."

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2123
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mContext:Landroid/content/Context;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/sec/internal/ims/config/ImsUtil;->getAirplaneModeStatus(Landroid/content/Context;Z)Z

    move-result v2

    const/16 v3, 0x9c5

    if-eqz v2, :cond_25

    .line 2124
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "[OutgoingCall] But AirplainModeOn, cannot fallback to 1x"

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2126
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const-string v4, "Timer_VZW expired"

    const/4 v5, 0x0

    invoke-virtual {v2, v8, v3, v5, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 2129
    goto/16 :goto_a

    .line 2132
    :cond_25
    const/4 v5, 0x0

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/4 v4, -0x1

    new-instance v6, Lcom/sec/ims/util/SipError;

    const-string v9, "Timer_VZW expired"

    invoke-direct {v6, v3, v9}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v2, v7, v5, v4, v6}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 2135
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v2, :cond_27

    .line 2136
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 2137
    invoke-virtual {v4}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v4

    invoke-interface {v2, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getRegistrationGovernor(I)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    move-result-object v2

    .line 2138
    .local v2, "governor":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    if-eqz v2, :cond_27

    .line 2139
    const-string v4, "mmtel"

    .line 2140
    .local v4, "service":Ljava/lang/String;
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v5}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v5

    invoke-static {v5}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v5

    if-eqz v5, :cond_26

    .line 2141
    const-string v4, "mmtel-video"

    .line 2143
    :cond_26
    new-instance v5, Lcom/sec/ims/util/SipError;

    invoke-direct {v5, v3}, Lcom/sec/ims/util/SipError;-><init>(I)V

    invoke-virtual {v2, v4, v5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;

    .line 2147
    .end local v2    # "governor":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    .end local v4    # "service":Ljava/lang/String;
    :cond_27
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v3

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v4

    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sipReason:Lcom/sec/internal/ims/util/SipReason;

    invoke-interface {v2, v3, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->endCall(IILcom/sec/internal/ims/util/SipReason;)I

    .line 2148
    goto/16 :goto_a

    .line 2042
    :cond_28
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "[OutgoingCall] SessionProgress Timeout - Call Terminate/CSFB"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2045
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v3, :cond_2d

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->CTC:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v3, :cond_2d

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->CTCMO:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_29

    goto/16 :goto_7

    .line 2048
    :cond_29
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_2a

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getSessionCount(I)I

    move-result v2

    if-le v2, v8, :cond_2a

    .line 2049
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iput v12, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->errorCode:I

    goto/16 :goto_8

    .line 2050
    :cond_2a
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMdecType:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_2b

    .line 2051
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v3, 0x1e0

    const-string v4, "REJECT_REASON_PD_UNREACHABLE"

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v4, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnError(ILjava/lang/String;I)V

    goto/16 :goto_8

    .line 2054
    :cond_2b
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$3900(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v2

    if-eqz v2, :cond_2c

    .line 2055
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2, v8}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$5102(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z

    .line 2056
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "[OutgoingCall], CANCEL now CSFB after 2s"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2057
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v3, v13}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSipReasonFromUserReason(I)Lcom/sec/internal/ims/util/SipReason;

    move-result-object v3

    iput-object v3, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sipReason:Lcom/sec/internal/ims/util/SipReason;

    .line 2059
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v3

    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->callType:I

    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sipReason:Lcom/sec/internal/ims/util/SipReason;

    invoke-interface {v2, v3, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->endCall(IILcom/sec/internal/ims/util/SipReason;)I

    .line 2060
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const-wide/16 v3, 0x7d0

    invoke-virtual {v2, v11, v3, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessageDelayed(IJ)V

    .line 2061
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    sget-object v4, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->HeldCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    invoke-interface {v2, v3, v4}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->releaseSessionByState(ILcom/sec/internal/ims/volte2/ImsCallSession$STATE;)V

    .line 2062
    goto/16 :goto_a

    .line 2064
    :cond_2c
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/4 v3, 0x0

    invoke-virtual {v2, v12, v10, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnError(ILjava/lang/String;I)V

    .line 2067
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->EE:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_2e

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v2

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isE911Call(I)Z

    move-result v2

    if-nez v2, :cond_2e

    .line 2068
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v2, :cond_2e

    .line 2069
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v3, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 2070
    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v3

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getRegistrationGovernor(I)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    move-result-object v2

    .line 2071
    .restart local v2    # "governor":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    if-eqz v2, :cond_2e

    .line 2072
    sget-object v3, Lcom/sec/internal/ims/util/SipErrorBase;->SIP_INVITE_TIMEOUT:Lcom/sec/ims/util/SipError;

    const-string v4, "mmtel"

    invoke-virtual {v2, v4, v3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;

    goto :goto_8

    .line 2046
    .end local v2    # "governor":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    :cond_2d
    :goto_7
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    sget-object v3, Lcom/sec/internal/ims/util/SipErrorBase;->REQUEST_TIMEOUT:Lcom/sec/ims/util/SipError;

    invoke-virtual {v3}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v3

    sget-object v4, Lcom/sec/internal/ims/util/SipErrorBase;->REQUEST_TIMEOUT:Lcom/sec/ims/util/SipError;

    .line 2047
    invoke-virtual {v4}, Lcom/sec/ims/util/SipError;->getReason()Ljava/lang/String;

    move-result-object v4

    .line 2046
    const/4 v5, 0x0

    invoke-virtual {v2, v3, v4, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnError(ILjava/lang/String;I)V

    .line 2079
    :cond_2e
    :goto_8
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v2, v8, v13}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(II)V

    .line 2081
    goto/16 :goto_a

    .line 2204
    :cond_2f
    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Landroid/os/Bundle;

    .line 2207
    .local v2, "bundle":Landroid/os/Bundle;
    const-string/jumbo v3, "profile"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/volte2/data/CallProfile;

    .line 2208
    .local v3, "profile":Lcom/sec/ims/volte2/data/CallProfile;
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "Received srvcc H/O event"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2209
    iget-object v4, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsCallSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-interface {v4, v5}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getSrvccVersion(I)I

    move-result v4

    .line 2210
    .local v4, "srvccVersion":I
    if-nez v3, :cond_3b

    if-eqz v4, :cond_3b

    const/16 v5, 0xa

    if-ge v4, v5, :cond_30

    .line 2211
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_3b

    .line 2212
    :cond_30
    iget-object v5, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "MO bsrvcc support"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2213
    new-instance v5, Lcom/sec/internal/ims/util/SipReason;

    const-string v6, "cause"

    invoke-virtual {v2, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v6

    .line 2214
    const-string/jumbo v7, "reasonText"

    invoke-virtual {v2, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/4 v9, 0x0

    new-array v9, v9, [Ljava/lang/String;

    const-string v10, "SIP"

    invoke-direct {v5, v10, v6, v7, v9}, Lcom/sec/internal/ims/util/SipReason;-><init>(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    .line 2215
    .local v5, "reason":Lcom/sec/internal/ims/util/SipReason;
    iget-object v6, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v7, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v7}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v7

    invoke-interface {v6, v7, v5}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->sendReInvite(ILcom/sec/internal/ims/util/SipReason;)I

    .line 2216
    .end local v5    # "reason":Lcom/sec/internal/ims/util/SipReason;
    goto/16 :goto_a

    .line 1871
    .end local v2    # "bundle":Landroid/os/Bundle;
    .end local v3    # "profile":Lcom/sec/ims/volte2/data/CallProfile;
    .end local v4    # "srvccVersion":I
    :cond_31
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mInCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$InCall;

    invoke-static {v2, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$4700(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 1872
    goto/16 :goto_a

    .line 2221
    :cond_32
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/4 v3, 0x0

    invoke-virtual {v2, v12, v10, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnError(ILjava/lang/String;I)V

    .line 2223
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mEndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;

    invoke-static {v2, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$5500(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 2224
    goto/16 :goto_a

    .line 1875
    :cond_33
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-boolean v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mTryingReceived:Z

    if-nez v2, :cond_35

    iget v2, v1, Landroid/os/Message;->arg1:I

    if-ne v2, v7, :cond_35

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-boolean v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->srvccStarted:Z

    if-nez v2, :cond_35

    .line 1877
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v7, "Network Handover on dialing (before get 100 TRYING)"

    invoke-static {v2, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1878
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v7, :cond_34

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 1879
    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v2

    .line 1878
    invoke-static {v2}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v2

    if-eqz v2, :cond_34

    .line 1880
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v7, 0x453

    invoke-virtual {v2, v7}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnEnded(I)V

    goto :goto_9

    .line 1882
    :cond_34
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v7, 0x45d

    invoke-virtual {v2, v7}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnEnded(I)V

    .line 1888
    :cond_35
    :goto_9
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-boolean v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mTryingReceived:Z

    if-nez v2, :cond_37

    iget v2, v1, Landroid/os/Message;->arg1:I

    const/16 v7, 0xe

    if-eq v2, v7, :cond_36

    iget v2, v1, Landroid/os/Message;->arg2:I

    if-ne v2, v6, :cond_37

    .line 1893
    :cond_36
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "Deregistered. notify error 1701 for CSFB"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1894
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const-string v3, "deregistered"

    invoke-virtual {v2, v5, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnError(ILjava/lang/String;)V

    .line 1896
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mEndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;

    invoke-static {v2, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$4800(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 1897
    goto/16 :goto_a

    .line 1900
    :cond_37
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-boolean v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mTryingReceived:Z

    if-nez v2, :cond_38

    iget v2, v1, Landroid/os/Message;->arg1:I

    const/16 v5, 0xd

    if-ne v2, v5, :cond_38

    .line 1901
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "PS Barred. notify error call barred by network!"

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1902
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v5, 0xaf1

    const-string/jumbo v7, "ps Barred"

    invoke-virtual {v2, v5, v7}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnError(ILjava/lang/String;)V

    .line 1904
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v5, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mEndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;

    invoke-static {v2, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$4900(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 1907
    :cond_38
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v5, :cond_39

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->DOCOMO:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v5, :cond_3a

    :cond_39
    iget v2, v1, Landroid/os/Message;->arg1:I

    const/16 v5, 0x19

    if-ne v2, v5, :cond_3a

    .line 1908
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "on terminate out of service."

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1909
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v3, 0x45a

    const-string v4, "CALL_INVITE_TIMEOUT"

    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->notifyOnError(ILjava/lang/String;)V

    .line 1911
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v3, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->mEndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;

    invoke-static {v2, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->access$5000(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 1912
    goto :goto_a

    .line 1917
    :cond_3a
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->PLAY:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v5, :cond_3c

    iget v2, v1, Landroid/os/Message;->what:I

    if-ne v2, v4, :cond_3c

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v4, v1, Landroid/os/Message;->arg1:I

    .line 1918
    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getDedicatedBearerState(I)I

    move-result v2

    if-eq v2, v6, :cond_3c

    .line 1919
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "dedicated bearer was re-established, the call is not terminated"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1920
    nop

    .line 2233
    :cond_3b
    :goto_a
    return v8

    .line 1933
    :cond_3c
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v4, :cond_3d

    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v4, :cond_3e

    :cond_3d
    iget v2, v1, Landroid/os/Message;->what:I

    if-ne v2, v3, :cond_3e

    .line 1935
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "[OutgoingCall] Skip FORCE_NOTIFY_CURRENT_CODEC"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1936
    return v8

    .line 1937
    :cond_3e
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$5100(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v2

    if-eqz v2, :cond_3f

    .line 1938
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "[OutgoingCall] need to Wait Endcall"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1939
    iget-object v2, v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$5102(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z

    .line 1940
    return v8

    .line 1942
    :cond_3f
    const/4 v3, 0x0

    return v3

    :pswitch_data_0
    .packed-switch 0x1f
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0xd0
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method
