.class Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability$1;
.super Ljava/lang/Object;
.source "CapabilityDiscoveryModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;->onDataConnectionStateChanged(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;

.field final synthetic val$networkType:I

.field final synthetic val$state:I


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;II)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;

    .line 3792
    iput-object p1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability$1;->this$1:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;

    iput p2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability$1;->val$networkType:I

    iput p3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability$1;->val$state:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 3795
    iget v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability$1;->val$networkType:I

    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability$1;->this$1:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;

    iget v1, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;->mNetworkType:I

    if-eq v0, v1, :cond_0

    .line 3796
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability$1;->this$1:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;

    iget v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability$1;->val$networkType:I

    iput v1, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;->mNetworkType:I

    .line 3797
    iget-object v1, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$4700(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)I

    move-result v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;->access$4800(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability$1;->this$1:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;

    iget-object v0, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$4200(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3798
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onDataConnectionStateChanged(): state="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability$1;->val$state:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", networkType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability$1;->val$networkType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CapabilityDiscModule"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3800
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability$1;->this$1:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;

    iget-object v1, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$4900(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)I

    move-result v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;->access$5000(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;I)V

    .line 3803
    :cond_0
    return-void
.end method
