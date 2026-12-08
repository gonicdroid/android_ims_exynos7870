.class Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "AECPsDataOffExempt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/aec/AECPsDataOffExempt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "NetworkCallback"
.end annotation


# instance fields
.field private mNetwork:Landroid/net/Network;

.field private mNetworkType:I

.field private mPhoneId:I

.field final synthetic this$0:Lcom/sec/internal/ims/aec/AECPsDataOffExempt;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/aec/AECPsDataOffExempt;II)V
    .locals 0
    .param p2, "networkType"    # I
    .param p3, "phoneId"    # I

    .line 120
    iput-object p1, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;->this$0:Lcom/sec/internal/ims/aec/AECPsDataOffExempt;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    .line 121
    iput p2, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;->mNetworkType:I

    .line 122
    iput p3, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;->mPhoneId:I

    .line 123
    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;)Landroid/net/Network;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;

    .line 115
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;->mNetwork:Landroid/net/Network;

    return-object v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;

    .line 115
    iget v0, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;->mNetworkType:I

    return v0
.end method


# virtual methods
.method public onAvailable(Landroid/net/Network;)V
    .locals 6
    .param p1, "network"    # Landroid/net/Network;

    .line 127
    invoke-static {}, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->access$200()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onAvailable: network "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;->mPhoneId:I

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 128
    iput-object p1, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;->mNetwork:Landroid/net/Network;

    .line 130
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;->this$0:Lcom/sec/internal/ims/aec/AECPsDataOffExempt;

    invoke-static {v0}, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->access$300(Lcom/sec/internal/ims/aec/AECPsDataOffExempt;)Landroid/net/ConnectivityManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/ConnectivityManager;->getNetworkInfo(Landroid/net/Network;)Landroid/net/NetworkInfo;

    move-result-object v0

    .line 131
    .local v0, "ni":Landroid/net/NetworkInfo;
    if-eqz v0, :cond_0

    .line 132
    invoke-static {}, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->access$200()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onAvailable: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/net/NetworkInfo;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;->mPhoneId:I

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 135
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;->this$0:Lcom/sec/internal/ims/aec/AECPsDataOffExempt;

    invoke-static {v1}, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->access$300(Lcom/sec/internal/ims/aec/AECPsDataOffExempt;)Landroid/net/ConnectivityManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v1

    .line 136
    .local v1, "lp":Landroid/net/LinkProperties;
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_1

    .line 139
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->access$200()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onAvailable link properties InterfaceName: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 140
    invoke-virtual {v1}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", LinkAddresses: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 141
    invoke-virtual {v1}, Landroid/net/LinkProperties;->getLinkAddresses()Ljava/util/List;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", DnsAddresses: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 142
    invoke-virtual {v1}, Landroid/net/LinkProperties;->getDnsServers()Ljava/util/List;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget v4, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;->mPhoneId:I

    .line 139
    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 144
    iget-object v2, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;->this$0:Lcom/sec/internal/ims/aec/AECPsDataOffExempt;

    invoke-static {v2}, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->access$400(Lcom/sec/internal/ims/aec/AECPsDataOffExempt;)Ljava/util/Set;

    move-result-object v2

    monitor-enter v2

    .line 145
    :try_start_0
    iget-object v3, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;->this$0:Lcom/sec/internal/ims/aec/AECPsDataOffExempt;

    invoke-static {v3}, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->access$400(Lcom/sec/internal/ims/aec/AECPsDataOffExempt;)Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/aec/AECPsDataOffExempt$PdnStateListener;

    .line 146
    .local v4, "listener":Lcom/sec/internal/ims/aec/AECPsDataOffExempt$PdnStateListener;
    iget v5, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;->mNetworkType:I

    invoke-interface {v4, v5, p1}, Lcom/sec/internal/ims/aec/AECPsDataOffExempt$PdnStateListener;->onConnected(ILandroid/net/Network;)V

    .line 147
    .end local v4    # "listener":Lcom/sec/internal/ims/aec/AECPsDataOffExempt$PdnStateListener;
    goto :goto_0

    .line 148
    :cond_2
    monitor-exit v2

    goto :goto_2

    :catchall_0
    move-exception v3

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v3

    .line 137
    :cond_3
    :goto_1
    invoke-static {}, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->access$200()Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;->mPhoneId:I

    const-string v4, "onAvailable: no link properties"

    invoke-static {v2, v4, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 150
    :goto_2
    return-void
.end method

.method public onLost(Landroid/net/Network;)V
    .locals 5
    .param p1, "network"    # Landroid/net/Network;

    .line 154
    invoke-static {}, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->access$200()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onLost: network "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;->mPhoneId:I

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 156
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;->this$0:Lcom/sec/internal/ims/aec/AECPsDataOffExempt;

    invoke-static {v0}, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->access$300(Lcom/sec/internal/ims/aec/AECPsDataOffExempt;)Landroid/net/ConnectivityManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/ConnectivityManager;->getNetworkInfo(Landroid/net/Network;)Landroid/net/NetworkInfo;

    move-result-object v0

    .line 157
    .local v0, "ni":Landroid/net/NetworkInfo;
    if-eqz v0, :cond_0

    .line 158
    invoke-static {}, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->access$200()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onLost: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/net/NetworkInfo;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;->mPhoneId:I

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 161
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;->this$0:Lcom/sec/internal/ims/aec/AECPsDataOffExempt;

    invoke-static {v1}, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->access$400(Lcom/sec/internal/ims/aec/AECPsDataOffExempt;)Ljava/util/Set;

    move-result-object v1

    monitor-enter v1

    .line 162
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;->this$0:Lcom/sec/internal/ims/aec/AECPsDataOffExempt;

    invoke-static {v2}, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->access$400(Lcom/sec/internal/ims/aec/AECPsDataOffExempt;)Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/aec/AECPsDataOffExempt$PdnStateListener;

    .line 163
    .local v3, "listener":Lcom/sec/internal/ims/aec/AECPsDataOffExempt$PdnStateListener;
    iget v4, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;->mNetworkType:I

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/aec/AECPsDataOffExempt$PdnStateListener;->onDisconnected(I)V

    .line 164
    .end local v3    # "listener":Lcom/sec/internal/ims/aec/AECPsDataOffExempt$PdnStateListener;
    goto :goto_0

    .line 165
    :cond_1
    monitor-exit v1

    .line 166
    return-void

    .line 165
    :catchall_0
    move-exception v2

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v2
.end method
