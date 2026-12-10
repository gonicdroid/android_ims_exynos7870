.class Lcom/google/ims/SecCompatImsService$SecMmTelFeature$2;
.super Lcom/android/ims/internal/IImsRegistrationListener$Stub;
.source "SecCompatImsService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/ims/SecCompatImsService$SecMmTelFeature;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;


# direct methods
.method constructor <init>(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;)V
    .registers 2

    .line 590
    iput-object p1, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$2;->this$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

    invoke-direct {p0}, Lcom/android/ims/internal/IImsRegistrationListener$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public registrationAssociatedUriChanged([Landroid/net/Uri;)V
    .registers 3

    .line 654
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$2;->this$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

    # getter for: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mReg:Lcom/google/ims/SecCompatImsService$SecImsRegistration;
    invoke-static {v0}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$600(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;)Lcom/google/ims/SecCompatImsService$SecImsRegistration;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/google/ims/SecCompatImsService$SecImsRegistration;->onSubscriberAssociatedUriChanged([Landroid/net/Uri;)V

    .line 655
    return-void
.end method

.method public registrationChangeFailed(ILandroid/telephony/ims/ImsReasonInfo;)V
    .registers 4

    .line 659
    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->toImsRegTech(I)I
    invoke-static {p1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$700(I)I

    move-result p1

    .line 660
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$2;->this$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

    # getter for: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mReg:Lcom/google/ims/SecCompatImsService$SecImsRegistration;
    invoke-static {v0}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$600(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;)Lcom/google/ims/SecCompatImsService$SecImsRegistration;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/google/ims/SecCompatImsService$SecImsRegistration;->onTechnologyChangeFailed(ILandroid/telephony/ims/ImsReasonInfo;)V

    .line 661
    return-void
.end method

.method public registrationConnected()V
    .registers 3

    .line 593
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$2;->this$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

    # getter for: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mReg:Lcom/google/ims/SecCompatImsService$SecImsRegistration;
    invoke-static {v0}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$600(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;)Lcom/google/ims/SecCompatImsService$SecImsRegistration;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/google/ims/SecCompatImsService$SecImsRegistration;->onRegistered(I)V

    .line 594
    return-void
.end method

.method public registrationConnectedWithRadioTech(I)V
    .registers 5

    .line 603
    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->toImsRegTech(I)I
    invoke-static {p1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$700(I)I

    move-result v0

    .line 604
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "registrationConnectedWithRadioTech slot="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$2;->this$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

    # getter for: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSlotId:I
    invoke-static {v2}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$300(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " raw="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " regTech="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "SecCompatImsService"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 606
    const/4 p1, -0x1

    if-eq v0, p1, :cond_3c

    .line 607
    iget-object p1, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$2;->this$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

    # getter for: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mReg:Lcom/google/ims/SecCompatImsService$SecImsRegistration;
    invoke-static {p1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$600(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;)Lcom/google/ims/SecCompatImsService$SecImsRegistration;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/google/ims/SecCompatImsService$SecImsRegistration;->onRegistered(I)V

    .line 609
    :cond_3c
    return-void
.end method

.method public registrationDisconnected(Landroid/telephony/ims/ImsReasonInfo;)V
    .registers 4

    .line 621
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "registrationDisconnected slot="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$2;->this$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

    # getter for: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSlotId:I
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$300(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " info="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SecCompatImsService"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 622
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$2;->this$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

    new-instance v1, Landroid/telephony/ims/feature/MmTelFeature$MmTelCapabilities;

    invoke-direct {v1}, Landroid/telephony/ims/feature/MmTelFeature$MmTelCapabilities;-><init>()V

    invoke-virtual {v0, v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->notifyCapabilitiesStatusChanged(Landroid/telephony/ims/feature/MmTelFeature$MmTelCapabilities;)V

    .line 623
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$2;->this$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

    # getter for: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mReg:Lcom/google/ims/SecCompatImsService$SecImsRegistration;
    invoke-static {v0}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$600(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;)Lcom/google/ims/SecCompatImsService$SecImsRegistration;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/google/ims/SecCompatImsService$SecImsRegistration;->onDeregistered(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 624
    return-void
.end method

.method public registrationFeatureCapabilityChanged(I[I[I)V
    .registers 5

    .line 641
    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->convertCapabilities([I)Landroid/telephony/ims/feature/MmTelFeature$MmTelCapabilities;
    invoke-static {p2}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$800([I)Landroid/telephony/ims/feature/MmTelFeature$MmTelCapabilities;

    move-result-object p2

    .line 642
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "registrationFeatureCapabilityChanged slot="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$2;->this$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

    # getter for: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSlotId:I
    invoke-static {v0}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$300(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;)I

    move-result v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " class="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " caps="

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "SecCompatImsService"

    invoke-static {p3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 644
    iget-object p1, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$2;->this$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

    invoke-virtual {p1, p2}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->notifyCapabilitiesStatusChanged(Landroid/telephony/ims/feature/MmTelFeature$MmTelCapabilities;)V

    .line 645
    return-void
.end method

.method public registrationProgressing()V
    .registers 3

    .line 598
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$2;->this$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

    # getter for: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mReg:Lcom/google/ims/SecCompatImsService$SecImsRegistration;
    invoke-static {v0}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$600(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;)Lcom/google/ims/SecCompatImsService$SecImsRegistration;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/google/ims/SecCompatImsService$SecImsRegistration;->onRegistering(I)V

    .line 599
    return-void
.end method

.method public registrationProgressingWithRadioTech(I)V
    .registers 3

    .line 613
    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->toImsRegTech(I)I
    invoke-static {p1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$700(I)I

    move-result p1

    .line 614
    const/4 v0, -0x1

    if-eq p1, v0, :cond_10

    .line 615
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$2;->this$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

    # getter for: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mReg:Lcom/google/ims/SecCompatImsService$SecImsRegistration;
    invoke-static {v0}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$600(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;)Lcom/google/ims/SecCompatImsService$SecImsRegistration;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/google/ims/SecCompatImsService$SecImsRegistration;->onRegistering(I)V

    .line 617
    :cond_10
    return-void
.end method

.method public registrationResumed()V
    .registers 1

    .line 628
    return-void
.end method

.method public registrationServiceCapabilityChanged(II)V
    .registers 3

    .line 636
    return-void
.end method

.method public registrationSuspended()V
    .registers 1

    .line 632
    return-void
.end method

.method public voiceMessageCountUpdate(I)V
    .registers 3

    .line 649
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$2;->this$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

    invoke-virtual {v0, p1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->notifyVoiceMessageCountUpdate(I)V

    .line 650
    return-void
.end method
