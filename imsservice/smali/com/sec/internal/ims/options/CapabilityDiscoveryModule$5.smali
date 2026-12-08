.class Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$5;
.super Ljava/lang/Object;
.source "CapabilityDiscoveryModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->processDeregistered(Lcom/sec/ims/ImsRegistration;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

.field final synthetic val$regiInfo:Lcom/sec/ims/ImsRegistration;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Lcom/sec/ims/ImsRegistration;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 969
    iput-object p1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$5;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iput-object p2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$5;->val$regiInfo:Lcom/sec/ims/ImsRegistration;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 972
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$5;->val$regiInfo:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v0}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v0

    .line 973
    .local v0, "phoneId":I
    const-string v1, "CapabilityDiscModule"

    const-string/jumbo v2, "processDeregistered"

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 975
    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$5;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$1600(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Ljava/util/Map;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 976
    const-string/jumbo v2, "processDeregistered: already deregistered"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 977
    return-void

    .line 980
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$5;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$700(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Ljava/util/Map;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/options/Capabilities;

    .line 981
    .local v2, "ownCap":Lcom/sec/ims/options/Capabilities;
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/sec/ims/options/Capabilities;->setAvailiable(Z)V

    .line 982
    iget-object v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$5;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v4}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$700(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Ljava/util/Map;

    move-result-object v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 983
    const-string/jumbo v4, "processDeregistered: mIsConfiguredOnCapability sets as false."

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 984
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$5;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v1, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$1902(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Z)Z

    .line 986
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$5;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$1600(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Ljava/util/Map;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 992
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$5;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x5

    invoke-virtual {v1, v5, v4}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->removeMessages(ILjava/lang/Object;)V

    .line 993
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$5;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v5, v3, v3, v4}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    const-wide/16 v4, 0x1f4

    invoke-virtual {v1, v3, v4, v5}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 995
    return-void
.end method
