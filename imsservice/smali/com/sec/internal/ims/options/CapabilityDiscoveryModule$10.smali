.class Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$10;
.super Ljava/lang/Object;
.source "CapabilityDiscoveryModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->notifyCapabilitiesChanged(Ljava/util/List;Lcom/sec/ims/options/Capabilities;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

.field final synthetic val$capex:Lcom/sec/ims/options/Capabilities;

.field final synthetic val$phoneId:I

.field final synthetic val$uris:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;ILjava/util/List;Lcom/sec/ims/options/Capabilities;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 3058
    iput-object p1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$10;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iput p2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$10;->val$phoneId:I

    iput-object p3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$10;->val$uris:Ljava/util/List;

    iput-object p4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$10;->val$capex:Lcom/sec/ims/options/Capabilities;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 3061
    const/4 v0, 0x0

    .line 3062
    .local v0, "listener":Lcom/sec/ims/options/ICapabilityServiceEventListener;
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$10;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v1, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mListenersList:Ljava/util/Map;

    iget v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$10;->val$phoneId:I

    .line 3063
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/RemoteCallbackList;

    .line 3065
    .local v1, "eventListener":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/options/ICapabilityServiceEventListener;>;"
    :try_start_0
    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v2

    .line 3066
    .local v2, "length":I
    const/4 v3, 0x0

    .local v3, "index":I
    :goto_0
    if-ge v3, v2, :cond_0

    .line 3067
    invoke-virtual {v1, v3}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v4

    check-cast v4, Lcom/sec/ims/options/ICapabilityServiceEventListener;

    move-object v0, v4

    .line 3069
    iget-object v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$10;->val$uris:Ljava/util/List;

    iget-object v5, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$10;->val$capex:Lcom/sec/ims/options/Capabilities;

    invoke-interface {v0, v4, v5}, Lcom/sec/ims/options/ICapabilityServiceEventListener;->onCapabilitiesChanged(Ljava/util/List;Lcom/sec/ims/options/Capabilities;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 3066
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .end local v2    # "length":I
    .end local v3    # "index":I
    :cond_0
    goto :goto_1

    .line 3075
    :catch_0
    move-exception v2

    .line 3076
    .local v2, "e":Ljava/lang/IllegalStateException;
    invoke-virtual {v2}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_2

    .line 3073
    .end local v2    # "e":Ljava/lang/IllegalStateException;
    :catch_1
    move-exception v2

    .line 3074
    .local v2, "e":Ljava/lang/NullPointerException;
    invoke-virtual {v2}, Ljava/lang/NullPointerException;->printStackTrace()V

    .end local v2    # "e":Ljava/lang/NullPointerException;
    goto :goto_1

    .line 3071
    :catch_2
    move-exception v2

    .line 3072
    .local v2, "e":Landroid/os/RemoteException;
    invoke-virtual {v2}, Landroid/os/RemoteException;->printStackTrace()V

    .line 3077
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1
    nop

    .line 3080
    :goto_2
    :try_start_1
    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_3

    .line 3085
    :goto_3
    goto :goto_4

    .line 3083
    :catch_3
    move-exception v2

    .line 3084
    .local v2, "e":Ljava/lang/IllegalStateException;
    invoke-virtual {v2}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_4

    .line 3081
    .end local v2    # "e":Ljava/lang/IllegalStateException;
    :catch_4
    move-exception v2

    .line 3082
    .local v2, "e":Ljava/lang/NullPointerException;
    invoke-virtual {v2}, Ljava/lang/NullPointerException;->printStackTrace()V

    .end local v2    # "e":Ljava/lang/NullPointerException;
    goto :goto_3

    .line 3087
    :goto_4
    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$10;->val$uris:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/util/ImsUri;

    .line 3088
    .local v3, "uri":Lcom/sec/ims/util/ImsUri;
    iget-object v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$10;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v4}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$2600(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/ims/util/ImsUri;

    move-result-object v4

    if-eqz v4, :cond_2

    .line 3089
    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$10;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 3090
    invoke-static {v5}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$2600(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/ims/util/ImsUri;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v5

    .line 3089
    invoke-static {v4, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 3092
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getAllServiceModules()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_6
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/ServiceModuleBase;

    .line 3093
    .local v5, "module":Lcom/sec/internal/ims/ServiceModuleBase;
    instance-of v6, v5, Lcom/sec/internal/ims/csh/CshModuleBase;

    if-eqz v6, :cond_1

    .line 3094
    move-object v6, v5

    check-cast v6, Lcom/sec/internal/ims/csh/CshModuleBase;

    iget-object v7, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$10;->val$capex:Lcom/sec/ims/options/Capabilities;

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/csh/CshModuleBase;->onRemoteCapabilitiesChanged(Lcom/sec/ims/options/Capabilities;)V

    .line 3096
    .end local v5    # "module":Lcom/sec/internal/ims/ServiceModuleBase;
    :cond_1
    goto :goto_6

    .line 3098
    .end local v3    # "uri":Lcom/sec/ims/util/ImsUri;
    :cond_2
    goto :goto_5

    .line 3099
    :cond_3
    return-void
.end method
