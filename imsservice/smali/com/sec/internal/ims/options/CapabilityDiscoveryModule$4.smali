.class Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$4;
.super Ljava/lang/Object;
.source "CapabilityDiscoveryModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->processStop()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 897
    iput-object p1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$4;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 900
    const-string v0, "CapabilityDiscModule"

    const-string/jumbo v1, "processStop"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 902
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$4;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$1100(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)V

    .line 904
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$4;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$1200(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 906
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$4;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    const-wide/16 v1, 0x0

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$1300(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;J)V

    .line 907
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$4;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$1400(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$1500(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;J)V

    .line 910
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$4;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$1600(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 912
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$4;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$700(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 913
    .local v1, "phoneId":Ljava/lang/Integer;
    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$4;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$700(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/options/Capabilities;

    .line 914
    .local v2, "ownCap":Lcom/sec/ims/options/Capabilities;
    invoke-virtual {v2}, Lcom/sec/ims/options/Capabilities;->isAvailable()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 915
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/sec/ims/options/Capabilities;->setAvailiable(Z)V

    .line 916
    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$4;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$700(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 917
    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$4;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->notifyOwnCapabilitiesChanged(I)V

    .line 919
    .end local v1    # "phoneId":Ljava/lang/Integer;
    .end local v2    # "ownCap":Lcom/sec/ims/options/Capabilities;
    :cond_1
    goto :goto_0

    .line 921
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$4;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v0, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContactList:Lcom/sec/internal/ims/options/ContactCache;

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/ContactCache;->stop()V

    .line 922
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$4;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v0, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContactList:Lcom/sec/internal/ims/options/ContactCache;

    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$4;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$1700(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/internal/ims/options/ContactCache$ContactEventListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/options/ContactCache;->unregisterListener(Lcom/sec/internal/ims/options/ContactCache$ContactEventListener;)V

    .line 924
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$4;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$1800(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)V

    .line 925
    return-void
.end method
