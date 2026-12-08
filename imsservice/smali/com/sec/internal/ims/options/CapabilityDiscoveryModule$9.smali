.class Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$9;
.super Ljava/lang/Object;
.source "CapabilityDiscoveryModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->notifyOwnCapabilitiesChanged(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

.field final synthetic val$phoneId:I


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;I)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 3023
    iput-object p1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$9;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iput p2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$9;->val$phoneId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 3026
    const-string v0, "CapabilityDiscModule"

    const/4 v1, 0x0

    .line 3027
    .local v1, "listener":Lcom/sec/ims/options/ICapabilityServiceEventListener;
    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$9;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v2, v2, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mListenersList:Ljava/util/Map;

    iget v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$9;->val$phoneId:I

    .line 3028
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/RemoteCallbackList;

    .line 3030
    .local v2, "eventListener":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/options/ICapabilityServiceEventListener;>;"
    :try_start_0
    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v3

    .line 3031
    .local v3, "length":I
    iget v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$9;->val$phoneId:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "notifyOwnCapabilitiesChanged: eventListener length: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 3032
    const/4 v4, 0x0

    .local v4, "index":I
    :goto_0
    if-ge v4, v3, :cond_0

    .line 3033
    invoke-virtual {v2, v4}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v5

    check-cast v5, Lcom/sec/ims/options/ICapabilityServiceEventListener;

    move-object v1, v5

    .line 3034
    iget v5, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$9;->val$phoneId:I

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "No. "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " notifyOwnCapabilitiesChanged: listener: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 3035
    invoke-interface {v1}, Lcom/sec/ims/options/ICapabilityServiceEventListener;->onOwnCapabilitiesChanged()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 3032
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .end local v3    # "length":I
    .end local v4    # "index":I
    :cond_0
    goto :goto_1

    .line 3041
    :catch_0
    move-exception v3

    .line 3042
    .local v3, "e":Ljava/lang/IllegalStateException;
    invoke-virtual {v3}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_2

    .line 3039
    .end local v3    # "e":Ljava/lang/IllegalStateException;
    :catch_1
    move-exception v3

    .line 3040
    .local v3, "e":Ljava/lang/NullPointerException;
    invoke-virtual {v3}, Ljava/lang/NullPointerException;->printStackTrace()V

    .end local v3    # "e":Ljava/lang/NullPointerException;
    goto :goto_1

    .line 3037
    :catch_2
    move-exception v3

    .line 3038
    .local v3, "e":Landroid/os/RemoteException;
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 3043
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    nop

    .line 3046
    :goto_2
    :try_start_1
    iget v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$9;->val$phoneId:I

    const-string v4, "notifyOwnCapabilitiesChanged: finishBroadcast()"

    invoke-static {v0, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 3047
    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_3

    goto :goto_5

    .line 3050
    :catch_3
    move-exception v0

    goto :goto_3

    .line 3048
    :catch_4
    move-exception v0

    goto :goto_4

    .line 3051
    .local v0, "e":Ljava/lang/IllegalStateException;
    :goto_3
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_6

    .line 3049
    .local v0, "e":Ljava/lang/NullPointerException;
    :goto_4
    invoke-virtual {v0}, Ljava/lang/NullPointerException;->printStackTrace()V

    .line 3052
    .end local v0    # "e":Ljava/lang/NullPointerException;
    :goto_5
    nop

    .line 3053
    :goto_6
    return-void
.end method
