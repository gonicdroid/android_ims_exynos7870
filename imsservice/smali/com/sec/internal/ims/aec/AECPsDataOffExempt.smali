.class public Lcom/sec/internal/ims/aec/AECPsDataOffExempt;
.super Ljava/lang/Object;
.source "AECPsDataOffExempt.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;,
        Lcom/sec/internal/ims/aec/AECPsDataOffExempt$PdnStateListener;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field public final TYPE_MOBILE_XCAP:I

.field private final mConnectivityManager:Landroid/net/ConnectivityManager;

.field private mNetworkCallback:Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;

.field private final mPdnStateListeners:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/sec/internal/ims/aec/AECPsDataOffExempt$PdnStateListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 18
    const-class v0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->mPdnStateListeners:Ljava/util/Set;

    .line 25
    const/16 v0, 0x1b

    iput v0, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->TYPE_MOBILE_XCAP:I

    .line 28
    const-string v0, "connectivity"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->mConnectivityManager:Landroid/net/ConnectivityManager;

    .line 30
    return-void
.end method

.method static synthetic access$200()Ljava/lang/String;
    .locals 1

    .line 17
    sget-object v0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/aec/AECPsDataOffExempt;)Landroid/net/ConnectivityManager;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/aec/AECPsDataOffExempt;

    .line 17
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->mConnectivityManager:Landroid/net/ConnectivityManager;

    return-object v0
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/aec/AECPsDataOffExempt;)Ljava/util/Set;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/aec/AECPsDataOffExempt;

    .line 17
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->mPdnStateListeners:Ljava/util/Set;

    return-object v0
.end method

.method private isConnected()Z
    .locals 5

    .line 45
    const/4 v0, 0x0

    .line 46
    .local v0, "connected":Z
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->mNetworkCallback:Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;

    if-eqz v1, :cond_3

    .line 47
    iget-object v2, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->mConnectivityManager:Landroid/net/ConnectivityManager;

    .line 48
    invoke-static {v1}, Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;->access$000(Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;)Landroid/net/Network;

    move-result-object v1

    .line 47
    invoke-virtual {v2, v1}, Landroid/net/ConnectivityManager;->getNetworkInfo(Landroid/net/Network;)Landroid/net/NetworkInfo;

    move-result-object v1

    .line 49
    .local v1, "networkInfo":Landroid/net/NetworkInfo;
    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 50
    sget-object v3, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->LOG_TAG:Ljava/lang/String;

    const-string v4, "isConnected: no NetworkInfo"

    invoke-static {v3, v4}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 51
    return v2

    .line 54
    :cond_0
    invoke-virtual {v1}, Landroid/net/NetworkInfo;->getState()Landroid/net/NetworkInfo$State;

    move-result-object v3

    sget-object v4, Landroid/net/NetworkInfo$State;->CONNECTED:Landroid/net/NetworkInfo$State;

    if-eq v3, v4, :cond_1

    .line 55
    invoke-virtual {v1}, Landroid/net/NetworkInfo;->getState()Landroid/net/NetworkInfo$State;

    move-result-object v3

    sget-object v4, Landroid/net/NetworkInfo$State;->SUSPENDED:Landroid/net/NetworkInfo$State;

    if-ne v3, v4, :cond_2

    :cond_1
    const/4 v2, 0x1

    :cond_2
    move v0, v2

    .line 56
    sget-object v2, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isConnected: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 57
    .end local v1    # "networkInfo":Landroid/net/NetworkInfo;
    goto :goto_0

    .line 58
    :cond_3
    sget-object v1, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->LOG_TAG:Ljava/lang/String;

    const-string v2, "isConnected: no network callback"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    :goto_0
    return v0
.end method


# virtual methods
.method public registerForPdnStateListener(Lcom/sec/internal/ims/aec/AECPsDataOffExempt$PdnStateListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/sec/internal/ims/aec/AECPsDataOffExempt$PdnStateListener;

    .line 41
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->mPdnStateListeners:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 42
    return-void
.end method

.method public requestStartPdn(II)V
    .locals 6
    .param p1, "networkType"    # I
    .param p2, "phoneId"    # I

    .line 64
    sget-object v0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "requestStartPdn: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p2}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 66
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->mNetworkCallback:Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;

    if-eqz v0, :cond_1

    .line 67
    sget-object v0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->LOG_TAG:Ljava/lang/String;

    const-string v1, "exist network callback"

    invoke-static {v0, v1, p2}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 69
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 70
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->mPdnStateListeners:Ljava/util/Set;

    monitor-enter v0

    .line 71
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->mPdnStateListeners:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/aec/AECPsDataOffExempt$PdnStateListener;

    .line 72
    .local v2, "listener":Lcom/sec/internal/ims/aec/AECPsDataOffExempt$PdnStateListener;
    iget-object v3, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->mNetworkCallback:Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;

    invoke-static {v3}, Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;->access$000(Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;)Landroid/net/Network;

    move-result-object v3

    invoke-interface {v2, p1, v3}, Lcom/sec/internal/ims/aec/AECPsDataOffExempt$PdnStateListener;->onConnected(ILandroid/net/Network;)V

    .line 73
    .end local v2    # "listener":Lcom/sec/internal/ims/aec/AECPsDataOffExempt$PdnStateListener;
    goto :goto_0

    .line 74
    :cond_0
    monitor-exit v0

    goto :goto_2

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 77
    :cond_1
    const/4 v0, 0x1

    if-ne p1, v0, :cond_2

    .line 78
    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    .line 79
    .local v0, "transport":I
    :goto_1
    const/16 v1, 0x9

    .line 80
    .local v1, "netCapability":I
    invoke-static {p2}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v2

    .line 82
    .local v2, "subId":I
    sget-object v3, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "requestStartPdn: networkType "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " transport "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " capability "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " subId "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, p2}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 86
    new-instance v3, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v3}, Landroid/net/NetworkRequest$Builder;-><init>()V

    .line 87
    invoke-virtual {v3, v0}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v3

    .line 88
    invoke-virtual {v3, v1}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v3

    .line 89
    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/net/NetworkRequest$Builder;->setNetworkSpecifier(Ljava/lang/String;)Landroid/net/NetworkRequest$Builder;

    move-result-object v3

    .line 90
    invoke-virtual {v3}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object v3

    .line 92
    .local v3, "request":Landroid/net/NetworkRequest;
    new-instance v4, Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;

    invoke-direct {v4, p0, p1, p2}, Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;-><init>(Lcom/sec/internal/ims/aec/AECPsDataOffExempt;II)V

    iput-object v4, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->mNetworkCallback:Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;

    .line 93
    iget-object v4, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->mConnectivityManager:Landroid/net/ConnectivityManager;

    iget-object v5, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->mNetworkCallback:Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;

    invoke-virtual {v4, v3, v5}, Landroid/net/ConnectivityManager;->requestNetwork(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V

    .line 95
    .end local v0    # "transport":I
    .end local v1    # "netCapability":I
    .end local v2    # "subId":I
    .end local v3    # "request":Landroid/net/NetworkRequest;
    :cond_3
    :goto_2
    return-void
.end method

.method public requestStopPdn(II)V
    .locals 4
    .param p1, "networkType"    # I
    .param p2, "phoneId"    # I

    .line 98
    sget-object v0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "requestStopPdn: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p2}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 100
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->mNetworkCallback:Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;

    if-eqz v0, :cond_1

    .line 102
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v1, v0}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    .line 103
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->mPdnStateListeners:Ljava/util/Set;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 104
    :try_start_1
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->mPdnStateListeners:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/aec/AECPsDataOffExempt$PdnStateListener;

    .line 105
    .local v2, "listener":Lcom/sec/internal/ims/aec/AECPsDataOffExempt$PdnStateListener;
    iget-object v3, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->mNetworkCallback:Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;

    invoke-static {v3}, Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;->access$100(Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;)I

    move-result v3

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/aec/AECPsDataOffExempt$PdnStateListener;->onUnregisterNetworkCallback(I)V

    .line 106
    .end local v2    # "listener":Lcom/sec/internal/ims/aec/AECPsDataOffExempt$PdnStateListener;
    goto :goto_0

    .line 107
    :cond_0
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 108
    const/4 v0, 0x0

    :try_start_2
    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->mNetworkCallback:Lcom/sec/internal/ims/aec/AECPsDataOffExempt$NetworkCallback;
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_0

    .line 111
    goto :goto_1

    .line 107
    :catchall_0
    move-exception v1

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .end local p0    # "this":Lcom/sec/internal/ims/aec/AECPsDataOffExempt;
    .end local p1    # "networkType":I
    .end local p2    # "phoneId":I
    :try_start_4
    throw v1
    :try_end_4
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_4} :catch_0

    .line 109
    .restart local p0    # "this":Lcom/sec/internal/ims/aec/AECPsDataOffExempt;
    .restart local p1    # "networkType":I
    .restart local p2    # "phoneId":I
    :catch_0
    move-exception v0

    .line 110
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    sget-object v1, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "IllegalArgumentException"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, p2}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 113
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    :cond_1
    :goto_1
    return-void
.end method
