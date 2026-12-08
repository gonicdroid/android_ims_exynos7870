.class public Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;
.super Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;
.source "ImsEmergencySession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "OutgoingCall"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    .line 456
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;-><init>(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;)V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 12

    .line 459
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    sget-object v2, Lcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;->EMERGENCY:Lcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;

    .line 460
    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getImsProfile(ILcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    .line 461
    .local v0, "emergencyProfile":Lcom/sec/ims/settings/ImsProfile;
    const-string v1, " msec)."

    const-string v2, "[OutgoingCall] Start 100 Trying Timer ("

    const/4 v3, 0x1

    const/16 v4, 0xd0

    const-string v5, "ImsEmergencySession"

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->get100tryingTimer()I

    move-result v6

    if-lez v6, :cond_3

    .line 462
    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->get100tryingTimer()I

    move-result v6

    .line 463
    .local v6, "timer_100trying":I
    iget-object v7, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->USCC:Lcom/sec/internal/ims/util/Mno;

    if-ne v7, v8, :cond_0

    iget-object v7, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v8, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v8, v8, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-interface {v7, v8}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getSessionCount(I)I

    move-result v7

    if-ne v7, v3, :cond_0

    .line 464
    const-string v1, "[OutgoingCall] USCC G30 Timer (12 sec)"

    invoke-static {v5, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 465
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    const-wide/16 v2, 0x2ee0

    invoke-virtual {v1, v4, v2, v3}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->sendMessageDelayed(IJ)V

    goto :goto_1

    .line 467
    :cond_0
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v3, v7, :cond_1

    .line 468
    const-string v1, "[OutgoingCall] TMO_E911 start E2 Timer"

    invoke-static {v5, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 470
    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 472
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    int-to-long v2, v6

    invoke-virtual {v1, v4, v2, v3}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->sendMessageDelayed(IJ)V

    .line 475
    :goto_1
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_2

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    const/16 v2, 0x133

    invoke-static {v1, v2}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$1400(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)Z

    move-result v1

    if-nez v1, :cond_2

    .line 476
    const-string v1, "[OutgoingCall] TMO_E911 start E3 Timer"

    invoke-static {v5, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 477
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    const-wide/16 v3, 0x61a8

    invoke-virtual {v1, v2, v3, v4}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->sendMessageDelayed(IJ)V

    .line 480
    .end local v6    # "timer_100trying":I
    :cond_2
    goto :goto_3

    .line 481
    :cond_3
    iget-object v6, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v6, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v6

    .line 482
    .local v6, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->isSimMobilityFeatureEnabled()Z

    move-result v7

    .line 483
    .local v7, "isSimMobility":Z
    if-nez v6, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/SimManager;->hasNoSim()Z

    move-result v3

    .line 484
    .local v3, "isNoSim":Z
    :goto_2
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "isSimMobility : "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v9, ", isNoSim : "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 485
    if-eqz v7, :cond_5

    if-eqz v3, :cond_5

    .line 486
    const/16 v8, 0x2710

    .line 487
    .local v8, "timer_100trying":I
    iget-object v9, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    int-to-long v10, v8

    invoke-virtual {v9, v4, v10, v11}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->sendMessageDelayed(IJ)V

    .line 488
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 491
    .end local v3    # "isNoSim":Z
    .end local v6    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .end local v7    # "isSimMobility":Z
    .end local v8    # "timer_100trying":I
    :cond_5
    :goto_3
    invoke-super {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->enter()V

    .line 492
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 7
    .param p1, "msg"    # Landroid/os/Message;

    .line 496
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[OutgoingCall] processMessage "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsEmergencySession"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 497
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v2, 0x1f

    const/16 v3, 0xd0

    if-eq v0, v2, :cond_a

    const/16 v2, 0x20

    const-string v4, "[OutgoingCall] TMO_E911 stop E2, E3 Timer"

    const/16 v5, 0x12f

    const/16 v6, 0x133

    if-eq v0, v2, :cond_7

    const/16 v2, 0x22

    if-eq v0, v2, :cond_7

    const/16 v2, 0x23

    if-eq v0, v2, :cond_7

    const/16 v2, 0x29

    if-eq v0, v2, :cond_5

    if-eq v0, v3, :cond_1

    const/16 v1, 0x132

    if-eq v0, v1, :cond_0

    if-eq v0, v5, :cond_0

    const/16 v1, 0x130

    if-eq v0, v1, :cond_0

    .line 557
    invoke-super {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->processMessage(Landroid/os/Message;)Z

    move-result v0

    return v0

    .line 521
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 532
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_4

    .line 533
    const-string v0, "[OutgoingCall] TMO_E911 E2 Timer expired"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 534
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isRttEmergencyCall(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 535
    const-string v0, "[OutgoingCall] TMO_E911 RTT stop E3 timer and end call"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 536
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {v0, v6}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$2200(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V

    goto :goto_0

    .line 538
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {v0, v6}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$2300(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 539
    const-string v0, "[OutgoingCall] TMO_E911 E3 Timer active"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 540
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-static {v0, v2}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->access$2400(Lcom/sec/internal/ims/volte2/ImsEmergencySession;I)Z

    move-result v0

    if-nez v0, :cond_3

    .line 541
    const-string v0, "[OutgoingCall] TMO_E911 redial to next p-cscf"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 542
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    const/16 v1, 0x192

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 543
    .local v0, "result":Landroid/os/Message;
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-interface {v1, v2, v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->moveNextPcscf(ILandroid/os/Message;)V

    .line 544
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$902(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;Z)Z

    .line 545
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v3, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mReadyToCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;

    invoke-static {v1, v3}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$2500(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 546
    return v2

    .line 548
    .end local v0    # "result":Landroid/os/Message;
    :cond_3
    const-string v0, "[OutgoingCall] TMO_E911 stop E3 timer and CSFB"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 549
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {v0, v6}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$2600(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V

    .line 554
    :cond_4
    :goto_0
    invoke-super {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->processMessage(Landroid/os/Message;)Z

    move-result v0

    return v0

    .line 524
    :cond_5
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_6

    .line 525
    invoke-static {v1, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 526
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {v0, v3}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$2000(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V

    .line 527
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {v0, v6}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$2100(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V

    .line 529
    :cond_6
    invoke-super {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->processMessage(Landroid/os/Message;)Z

    move-result v0

    return v0

    .line 508
    :cond_7
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->access$1600(Lcom/sec/internal/ims/volte2/ImsEmergencySession;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 509
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {v0, v5}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$1700(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V

    goto :goto_1

    .line 510
    :cond_8
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_9

    .line 511
    invoke-static {v1, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 512
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {v0, v3}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$1800(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V

    .line 513
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {v0, v6}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$1900(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V

    .line 515
    :cond_9
    :goto_1
    invoke-super {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->processMessage(Landroid/os/Message;)Z

    move-result v0

    return v0

    .line 499
    :cond_a
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_b

    .line 500
    const-string v0, "[OutgoingCall] TMO_E911 stop E2 Timer"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 501
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {v0, v3}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$1500(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V

    .line 503
    :cond_b
    invoke-super {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;->processMessage(Landroid/os/Message;)Z

    move-result v0

    return v0
.end method
