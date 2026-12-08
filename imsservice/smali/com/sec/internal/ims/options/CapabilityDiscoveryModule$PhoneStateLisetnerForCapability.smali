.class final Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;
.super Landroid/telephony/PhoneStateListener;
.source "CapabilityDiscoveryModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "PhoneStateLisetnerForCapability"
.end annotation


# instance fields
.field mNetworkType:I

.field final synthetic this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)V
    .locals 0

    .line 3764
    iput-object p1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-direct {p0}, Landroid/telephony/PhoneStateListener;-><init>()V

    .line 3765
    const/4 p1, 0x0

    iput p1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;->mNetworkType:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    .param p2, "x1"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$1;

    .line 3764
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;-><init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)V

    return-void
.end method

.method static synthetic access$4800(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;I)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;
    .param p1, "x1"    # I

    .line 3764
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;->hasCshFeature(I)Z

    move-result v0

    return v0
.end method

.method static synthetic access$5000(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;
    .param p1, "x1"    # I

    .line 3764
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;->fetchCapabilities(I)V

    return-void
.end method

.method private fetchCapabilities(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 3813
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    new-instance v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability$2;

    invoke-direct {v1, p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability$2;-><init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;I)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->post(Ljava/lang/Runnable;)Z

    .line 3820
    return-void
.end method

.method private hasCshFeature(I)Z
    .locals 2
    .param p1, "phoneId"    # I

    .line 3808
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$700(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Ljava/util/Map;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/ims/options/Capabilities;

    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_ISH:I

    invoke-virtual {v0, v1}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 3809
    invoke-static {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$700(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Ljava/util/Map;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/ims/options/Capabilities;

    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_VSH:I

    invoke-virtual {v0, v1}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 3808
    :goto_1
    return v0
.end method


# virtual methods
.method public onCallStateChanged(ILjava/lang/String;)V
    .locals 2
    .param p1, "state"    # I
    .param p2, "incomingNumber"    # Ljava/lang/String;

    .line 3769
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCallStateChanged: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CapabilityDiscModule"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3771
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$4200(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Z

    move-result v0

    if-nez v0, :cond_2

    if-eqz p1, :cond_2

    .line 3772
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$4202(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Z)Z

    .line 3774
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$4300(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;->hasCshFeature(I)Z

    move-result v0

    if-eqz v0, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 3778
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$4400(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;->fetchCapabilities(I)V

    goto :goto_2

    .line 3775
    :cond_1
    :goto_0
    return-void

    .line 3779
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$4200(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Z

    move-result v0

    if-eqz v0, :cond_5

    if-nez p1, :cond_5

    .line 3780
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$4202(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Z)Z

    .line 3782
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$4500(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;->hasCshFeature(I)Z

    move-result v0

    if-eqz v0, :cond_4

    if-nez p2, :cond_3

    goto :goto_1

    .line 3786
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$4600(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;->fetchCapabilities(I)V

    goto :goto_2

    .line 3783
    :cond_4
    :goto_1
    return-void

    .line 3788
    :cond_5
    :goto_2
    return-void
.end method

.method public onDataConnectionStateChanged(II)V
    .locals 2
    .param p1, "state"    # I
    .param p2, "networkType"    # I

    .line 3792
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    new-instance v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability$1;

    invoke-direct {v1, p0, p2, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability$1;-><init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;II)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->post(Ljava/lang/Runnable;)Z

    .line 3805
    return-void
.end method
