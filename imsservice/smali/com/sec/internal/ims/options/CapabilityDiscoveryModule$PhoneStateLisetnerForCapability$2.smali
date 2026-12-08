.class Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability$2;
.super Ljava/lang/Object;
.source "CapabilityDiscoveryModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;->fetchCapabilities(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;

.field final synthetic val$phoneId:I


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;I)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;

    .line 3813
    iput-object p1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability$2;->this$1:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;

    iput p2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability$2;->val$phoneId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 3816
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability$2;->this$1:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;

    iget-object v0, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability$2;->val$phoneId:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->updateOwnCapabilities(I)V

    .line 3817
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability$2;->this$1:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;

    iget-object v0, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability$2;->val$phoneId:I

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->setOwnCapabilities(IZ)V

    .line 3818
    return-void
.end method
