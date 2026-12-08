.class public Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$AlertingCall;
.super Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;
.source "ImsEmergencySession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "AlertingCall"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    .line 562
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;-><init>(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;)V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 8

    .line 565
    const-string v0, "ImsEmergencySession"

    const-string v1, "[AlertingCall] enter "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 566
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    .line 567
    .local v1, "mno":Lcom/sec/internal/ims/util/Mno;
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    const/16 v3, 0x133

    invoke-static {v2, v3}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$2700(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V

    .line 568
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v2, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    const/16 v3, 0x12f

    invoke-static {v2, v3}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$2800(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 569
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->getLte911FailFromGlobalSettings()I

    move-result v2

    int-to-long v4, v2

    const-wide/16 v6, 0x3e8

    mul-long/2addr v4, v6

    .line 570
    .local v4, "delay":J
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {v2, v3}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$2900(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V

    .line 571
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[AlertingCall] refresh Tlte_911fail timer : "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, " millis."

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 572
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-virtual {v0, v3, v4, v5}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->sendMessageDelayed(IJ)V

    .line 574
    .end local v4    # "delay":J
    :cond_0
    invoke-super {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->enter()V

    .line 575
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 579
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[AlertingCall] processMessage "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsEmergencySession"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 580
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v2, 0x20

    const/16 v3, 0x12f

    if-eq v0, v2, :cond_3

    const/16 v2, 0x132

    if-eq v0, v2, :cond_2

    const/16 v2, 0x22

    if-eq v0, v2, :cond_3

    const/16 v2, 0x23

    if-eq v0, v2, :cond_3

    if-eq v0, v3, :cond_0

    const/16 v1, 0x130

    if-eq v0, v1, :cond_2

    .line 600
    invoke-super {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->processMessage(Landroid/os/Message;)Z

    move-result v0

    return v0

    .line 591
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isCanada()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->VODAFONE_UK:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v2, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 592
    :cond_1
    const-string v0, "[AlertingCall] Ignore ON_LTE_911_FAIL"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 593
    invoke-super {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->processMessage(Landroid/os/Message;)Z

    move-result v0

    return v0

    .line 597
    :cond_2
    const/4 v0, 0x0

    return v0

    .line 584
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->access$1600(Lcom/sec/internal/ims/volte2/ImsEmergencySession;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 585
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$AlertingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {v0, v3}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$3000(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V

    .line 587
    :cond_4
    invoke-super {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;->processMessage(Landroid/os/Message;)Z

    move-result v0

    return v0
.end method
