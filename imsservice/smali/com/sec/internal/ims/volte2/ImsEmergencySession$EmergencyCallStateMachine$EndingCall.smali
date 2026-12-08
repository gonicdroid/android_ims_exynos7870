.class public Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;
.super Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;
.source "ImsEmergencySession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "EndingCall"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    .line 605
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;-><init>(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;)V

    return-void
.end method


# virtual methods
.method public exit()V
    .locals 6

    .line 648
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 649
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->isEmergencyRegistered(I)Z

    move-result v1

    const-string v2, "ImsEmergencySession"

    if-nez v1, :cond_2

    .line 650
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_1

    .line 651
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v3, v3, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-interface {v1, v3}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->isEcbmMode(I)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$3300(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 652
    :cond_0
    const-string v1, "ECBM mode. Keep Emergency PDN."

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 653
    invoke-super {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;->exit()V

    .line 654
    return-void

    .line 657
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_2

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v1

    if-nez v1, :cond_2

    .line 658
    const-string v1, "Disconnect Emergency PDN."

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 659
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v3, v3, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-interface {v1, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopEmergencyRegistration(I)V

    .line 662
    :cond_2
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_3

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v3, v3, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-interface {v1, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->isVoWiFiSupported(I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 663
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->access$500(Lcom/sec/internal/ims/volte2/ImsEmergencySession;)Lcom/sec/ims/ImsRegistration;

    move-result-object v1

    .line 664
    .local v1, "emeregncyRegInfo":Lcom/sec/ims/ImsRegistration;
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->access$3400(Lcom/sec/internal/ims/volte2/ImsEmergencySession;)Lcom/sec/ims/ImsRegistration;

    move-result-object v3

    .line 665
    .local v3, "IMSRegInfo":Lcom/sec/ims/ImsRegistration;
    if-eqz v3, :cond_3

    if-eqz v1, :cond_3

    .line 666
    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->getEpdgStatus()Z

    move-result v4

    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getEpdgStatus()Z

    move-result v5

    if-eq v4, v5, :cond_3

    .line 667
    const-string v4, "RAT is different between current IMS and Emergencywhich is already made but not de-registered."

    invoke-static {v2, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 670
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-interface {v2, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopEmergencyRegistration(I)V

    .line 673
    .end local v1    # "emeregncyRegInfo":Lcom/sec/ims/ImsRegistration;
    .end local v3    # "IMSRegInfo":Lcom/sec/ims/ImsRegistration;
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$1202(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;Z)Z

    .line 674
    invoke-super {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;->exit()V

    .line 675
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 9
    .param p1, "msg"    # Landroid/os/Message;

    .line 608
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[EndingCall] processMessage "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsEmergencySession"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 609
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    const/16 v2, 0x12f

    invoke-static {v0, v2}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$3100(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V

    .line 610
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    const/16 v2, 0x133

    invoke-static {v0, v2}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$3200(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V

    .line 612
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x3

    if-eq v0, v2, :cond_0

    goto/16 :goto_1

    .line 614
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    const-wide/16 v3, 0x1f4

    const/4 v5, 0x1

    if-eq v0, v2, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isCanada()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->ORANGE:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v2, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 615
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isTelstra()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TWO_DEGREE:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_2

    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$1200(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 616
    const-string v0, "Disconnect Emergency PDN."

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 617
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopEmergencyRegistration(I)V

    .line 618
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {v0, v5}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$1202(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;Z)Z

    .line 619
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {p1}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1, v3, v4}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 620
    return v5

    .line 622
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->EE:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v2, :cond_3

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->EE_ESN:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_5

    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$1200(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 624
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getPdnController()Lcom/sec/internal/ims/imsservice/PdnController;

    move-result-object v0

    .line 626
    .local v0, "pdnController":Lcom/sec/internal/ims/imsservice/PdnController;
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/PdnController;->getVoiceRegState(I)I

    move-result v2

    if-eqz v2, :cond_4

    move v2, v5

    goto :goto_0

    :cond_4
    const/4 v2, 0x0

    .line 628
    .local v2, "csOutOfService":Z
    :goto_0
    iget-object v6, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v6, v6, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/imsservice/PdnController;->isEpdgConnected(I)Z

    move-result v6

    .line 629
    .local v6, "isEpdgConnected":Z
    iget-object v7, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v7, v7, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v7, v7, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/imsservice/PdnController;->isEmergencyEpdgConnected(I)Z

    move-result v7

    .line 631
    .local v7, "isEcEpdgConnected":Z
    if-eqz v2, :cond_5

    if-eqz v6, :cond_5

    if-nez v7, :cond_5

    .line 632
    const-string v8, "Disconnect Emergency PDN in LTE - No CS, Only Epdg"

    invoke-static {v1, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 633
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v8, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v8, v8, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-interface {v1, v8}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopEmergencyRegistration(I)V

    .line 634
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {v1, v5}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$1202(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;Z)Z

    .line 635
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {p1}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v8

    invoke-virtual {v1, v8, v3, v4}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 636
    return v5

    .line 643
    .end local v0    # "pdnController":Lcom/sec/internal/ims/imsservice/PdnController;
    .end local v2    # "csOutOfService":Z
    .end local v6    # "isEpdgConnected":Z
    .end local v7    # "isEcEpdgConnected":Z
    :cond_5
    :goto_1
    invoke-super {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;->processMessage(Landroid/os/Message;)Z

    move-result v0

    return v0
.end method
