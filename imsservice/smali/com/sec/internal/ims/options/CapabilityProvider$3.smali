.class Lcom/sec/internal/ims/options/CapabilityProvider$3;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "CapabilityProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/options/CapabilityProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/options/CapabilityProvider;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/options/CapabilityProvider;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/options/CapabilityProvider;

    .line 1096
    iput-object p1, p0, Lcom/sec/internal/ims/options/CapabilityProvider$3;->this$0:Lcom/sec/internal/ims/options/CapabilityProvider;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAvailable(Landroid/net/Network;)V
    .locals 2
    .param p1, "network"    # Landroid/net/Network;

    .line 1099
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityProvider$3;->this$0:Lcom/sec/internal/ims/options/CapabilityProvider;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/options/CapabilityProvider;->access$1002(Lcom/sec/internal/ims/options/CapabilityProvider;Z)Z

    .line 1100
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mWifiStateListener.onAvailable(): mIsWifiConnected ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityProvider$3;->this$0:Lcom/sec/internal/ims/options/CapabilityProvider;

    .line 1101
    invoke-static {v1}, Lcom/sec/internal/ims/options/CapabilityProvider;->access$1000(Lcom/sec/internal/ims/options/CapabilityProvider;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1100
    const-string v1, "CapabilityProvider"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1102
    return-void
.end method

.method public onLost(Landroid/net/Network;)V
    .locals 2
    .param p1, "network"    # Landroid/net/Network;

    .line 1106
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityProvider$3;->this$0:Lcom/sec/internal/ims/options/CapabilityProvider;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sec/internal/ims/options/CapabilityProvider;->access$1002(Lcom/sec/internal/ims/options/CapabilityProvider;Z)Z

    .line 1107
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mWifiStateListener.onAvailable(): mIsWifiConnected ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityProvider$3;->this$0:Lcom/sec/internal/ims/options/CapabilityProvider;

    .line 1108
    invoke-static {v1}, Lcom/sec/internal/ims/options/CapabilityProvider;->access$1000(Lcom/sec/internal/ims/options/CapabilityProvider;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1107
    const-string v1, "CapabilityProvider"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1109
    return-void
.end method
