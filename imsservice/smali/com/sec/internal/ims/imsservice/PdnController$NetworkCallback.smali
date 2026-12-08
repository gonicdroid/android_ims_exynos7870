.class Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "PdnController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/PdnController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "NetworkCallback"
.end annotation


# static fields
.field private static final LOCAL_IP_CHANGED:I = 0x1

.field private static final LOCAL_STACKED_IP_CHANGED:I = 0x2


# instance fields
.field private mDisconnectRequested:Z

.field private mLinkProperties:Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

.field private final mListener:Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

.field private mNetwork:Landroid/net/Network;

.field private final mNetworkType:I

.field private mPhoneId:I

.field private mSuspended:Z

.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/PdnController;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/imsservice/PdnController;ILcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;I)V
    .locals 0
    .param p2, "networkType"    # I
    .param p3, "listener"    # Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;
    .param p4, "phoneId"    # I

    .line 858
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    .line 852
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mNetwork:Landroid/net/Network;

    .line 853
    new-instance p1, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    invoke-direct {p1}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;-><init>()V

    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mLinkProperties:Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    .line 854
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mSuspended:Z

    .line 855
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mDisconnectRequested:Z

    .line 856
    iput p1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mPhoneId:I

    .line 859
    iput-object p3, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mListener:Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    .line 860
    iput p2, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mNetworkType:I

    .line 861
    iput p4, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mPhoneId:I

    .line 862
    return-void
.end method

.method static synthetic access$1500(Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;

    .line 846
    iget v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mNetworkType:I

    return v0
.end method

.method static synthetic access$1600(Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;)Landroid/net/Network;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;

    .line 846
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mNetwork:Landroid/net/Network;

    return-object v0
.end method

.method static synthetic access$1602(Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;Landroid/net/Network;)Landroid/net/Network;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;
    .param p1, "x1"    # Landroid/net/Network;

    .line 846
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mNetwork:Landroid/net/Network;

    return-object p1
.end method

.method static synthetic access$1700(Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;)Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;

    .line 846
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mLinkProperties:Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    return-object v0
.end method

.method static synthetic access$1702(Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;)Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    .line 846
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mLinkProperties:Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    return-object p1
.end method

.method static synthetic access$1800(Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;

    .line 846
    iget v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mPhoneId:I

    return v0
.end method

.method private isDummyLinkProperty(Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;)Z
    .locals 1
    .param p1, "linkProperties"    # Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    .line 1104
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->getInterfaceName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1105
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->getAddresses()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1106
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->getAddresses()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 1104
    :goto_1
    return v0
.end method

.method private isLocalIpChanged(Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;)I
    .locals 5
    .param p1, "linkProperties"    # Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    .line 1060
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mLinkProperties:Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->getAddresses()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/PdnController;->filterAddresses(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    .line 1061
    .local v0, "oldAddresses":Ljava/util/List;, "Ljava/util/List<Ljava/net/InetAddress;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {p1}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->getAddresses()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/PdnController;->filterAddresses(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    .line 1063
    .local v1, "newAddresses":Ljava/util/List;, "Ljava/util/List<Ljava/net/InetAddress;>;"
    const/4 v2, 0x0

    if-eqz v0, :cond_5

    if-eqz v1, :cond_5

    .line 1064
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-nez v3, :cond_0

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-nez v3, :cond_0

    goto :goto_2

    .line 1068
    :cond_0
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mLinkProperties:Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    invoke-virtual {v3, p1}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->isIdenticalInterfaceName(Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 1069
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-ne v3, v4, :cond_4

    .line 1070
    invoke-interface {v0, v1}, Ljava/util/List;->containsAll(Ljava/util/Collection;)Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_1

    .line 1073
    :cond_1
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mLinkProperties:Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->getAllAddresses()Ljava/util/List;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/PdnController;->filterAddresses(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    .line 1074
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {p1}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->getAllAddresses()Ljava/util/List;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/PdnController;->filterAddresses(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    .line 1076
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-ne v3, v4, :cond_3

    .line 1077
    invoke-interface {v0, v1}, Ljava/util/List;->containsAll(Ljava/util/Collection;)Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_0

    .line 1082
    :cond_2
    return v2

    .line 1078
    :cond_3
    :goto_0
    const/4 v2, 0x2

    return v2

    .line 1071
    :cond_4
    :goto_1
    const/4 v2, 0x1

    return v2

    .line 1065
    :cond_5
    :goto_2
    return v2
.end method

.method private isPcscfAddressChanged(Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;)Z
    .locals 5
    .param p1, "linkProperties"    # Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    .line 1086
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mLinkProperties:Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->getPcscfServers()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/PdnController;->filterAddresses(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    .line 1087
    .local v0, "oldPcscfAddresses":Ljava/util/List;, "Ljava/util/List<Ljava/net/InetAddress;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {p1}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->getPcscfServers()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/PdnController;->filterAddresses(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    .line 1089
    .local v1, "newPcscfAddresses":Ljava/util/List;, "Ljava/util/List<Ljava/net/InetAddress;>;"
    const/4 v2, 0x0

    if-eqz v0, :cond_4

    if-eqz v1, :cond_4

    .line 1090
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-nez v3, :cond_0

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-nez v3, :cond_0

    goto :goto_0

    .line 1094
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-nez v3, :cond_1

    .line 1095
    return v2

    .line 1098
    :cond_1
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mLinkProperties:Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    invoke-virtual {v3, p1}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->isIdenticalInterfaceName(Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1099
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-ne v3, v4, :cond_2

    .line 1100
    invoke-interface {v0, v1}, Ljava/util/List;->containsAll(Ljava/util/Collection;)Z

    move-result v3

    if-nez v3, :cond_3

    :cond_2
    const/4 v2, 0x1

    .line 1098
    :cond_3
    return v2

    .line 1091
    :cond_4
    :goto_0
    return v2
.end method


# virtual methods
.method public isDisconnectRequested()Z
    .locals 1

    .line 869
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mDisconnectRequested:Z

    return v0
.end method

.method public onAvailable(Landroid/net/Network;)V
    .locals 13
    .param p1, "network"    # Landroid/net/Network;

    .line 874
    iget v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 875
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isRjil()Z

    move-result v1

    const/16 v2, 0xf

    if-eqz v1, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mNetworkType:I

    if-ne v1, v2, :cond_0

    .line 876
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/PdnController;->access$900(Lcom/sec/internal/ims/imsservice/PdnController;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mListener:Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/imsservice/PdnController;->isNetworkRequested(Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 877
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PdnController;->access$000()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mPhoneId:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ignore onAvailable: network "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 878
    return-void

    .line 881
    :cond_0
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mNetwork:Landroid/net/Network;

    .line 883
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/PdnController;->access$1000(Lcom/sec/internal/ims/imsservice/PdnController;)Landroid/net/ConnectivityManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/net/ConnectivityManager;->getNetworkInfo(Landroid/net/Network;)Landroid/net/NetworkInfo;

    move-result-object v1

    .line 884
    .local v1, "ni":Landroid/net/NetworkInfo;
    if-eqz v1, :cond_1

    .line 885
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PdnController;->access$000()Ljava/lang/String;

    move-result-object v3

    iget v4, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mPhoneId:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onAvailable: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/net/NetworkInfo;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 886
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/imsservice/PdnController;->isSuspended(Landroid/net/NetworkInfo;)Z

    move-result v3

    iput-boolean v3, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mSuspended:Z

    .line 887
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PdnController;->access$000()Ljava/lang/String;

    move-result-object v3

    iget v4, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mPhoneId:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onAvailable: udpate mSuspended "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v6, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mSuspended:Z

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 891
    :cond_1
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/PdnController;->access$1000(Lcom/sec/internal/ims/imsservice/PdnController;)Landroid/net/ConnectivityManager;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v3

    .line 893
    .local v3, "lp":Landroid/net/LinkProperties;
    if-eqz v3, :cond_d

    invoke-virtual {v3}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_2

    goto/16 :goto_4

    .line 900
    :cond_2
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/PdnController;->access$1100(Lcom/sec/internal/ims/imsservice/PdnController;)Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v4

    iget v5, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mPhoneId:I

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "onAvailable"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, ", "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 901
    invoke-virtual {v3}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ", "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 900
    invoke-virtual {v4, v5, v6}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 902
    new-instance v4, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    invoke-direct {v4, v3}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;-><init>(Landroid/net/LinkProperties;)V

    .line 904
    .local v4, "linkProperties":Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PdnController;->access$000()Ljava/lang/String;

    move-result-object v5

    iget v6, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mPhoneId:I

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "onAvailable: link properties "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v6, v7}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 913
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    iget v6, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mPhoneId:I

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v5

    .line 914
    .local v5, "ns":Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;
    iget v6, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mNetworkType:I

    const/16 v7, 0xb

    const/4 v8, 0x1

    if-ne v6, v7, :cond_4

    .line 915
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getLastRequestedNetworkType()I

    move-result v6

    const/16 v9, 0x12

    if-ne v6, v9, :cond_4

    .line 916
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getDataNetworkType()I

    move-result v6

    if-ne v6, v9, :cond_4

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mLinkProperties:Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    .line 917
    invoke-virtual {v6}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->getInterfaceName()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_4

    .line 918
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isEpdgConnected()Z

    move-result v2

    if-nez v2, :cond_6

    .line 919
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PdnController;->access$000()Ljava/lang/String;

    move-result-object v2

    iget v6, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mPhoneId:I

    const-string v9, "onAvailable epdg network for ims pdn"

    invoke-static {v2, v6, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 920
    invoke-virtual {v5, v8}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setEpdgConnected(Z)V

    .line 921
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/PdnController;->access$800(Lcom/sec/internal/ims/imsservice/PdnController;)Ljava/util/Set;

    move-result-object v2

    monitor-enter v2

    .line 922
    :try_start_0
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/PdnController;->access$800(Lcom/sec/internal/ims/imsservice/PdnController;)Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;

    .line 923
    .local v9, "listener":Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getDataNetworkType()I

    move-result v10

    iget v11, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mPhoneId:I

    invoke-interface {v9, v10, v8, v11}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;->onDataConnectionStateChanged(IZI)V

    .line 925
    iget v10, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mPhoneId:I

    invoke-interface {v9, v10}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;->onEpdgConnected(I)V

    .line 926
    .end local v9    # "listener":Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;
    goto :goto_0

    .line 927
    :cond_3
    monitor-exit v2

    goto :goto_1

    :catchall_0
    move-exception v6

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v6

    .line 929
    :cond_4
    iget v6, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mNetworkType:I

    if-ne v6, v2, :cond_6

    .line 930
    const-string/jumbo v2, "ril.subtype"

    const-string v6, ""

    invoke-static {v2, v6}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 931
    .local v2, "eccPath":Ljava/lang/String;
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/PdnController;->access$1100(Lcom/sec/internal/ims/imsservice/PdnController;)Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v6

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "eccPath : "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 932
    const-string v6, "IWLAN"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 933
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PdnController;->access$000()Ljava/lang/String;

    move-result-object v6

    iget v9, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mPhoneId:I

    const-string v10, "onAvailable epdg network for emergency pdn"

    invoke-static {v6, v9, v10}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 935
    invoke-virtual {v5, v8}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setEmergencyEpdgConnected(Z)V

    .line 937
    :cond_5
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/PdnController;->access$1200(Lcom/sec/internal/ims/imsservice/PdnController;)[Ljava/lang/String;

    move-result-object v6

    iget v9, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mPhoneId:I

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->getInterfaceName()Ljava/lang/String;

    move-result-object v10

    aput-object v10, v6, v9

    .line 938
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PdnController;->access$000()Ljava/lang/String;

    move-result-object v6

    iget v9, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mPhoneId:I

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "mEPDNintfName : "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/PdnController;->access$1200(Lcom/sec/internal/ims/imsservice/PdnController;)[Ljava/lang/String;

    move-result-object v11

    iget v12, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mPhoneId:I

    aget-object v11, v11, v12

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v6, v9, v10}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 941
    .end local v2    # "eccPath":Ljava/lang/String;
    :cond_6
    :goto_1
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isEur()Z

    move-result v2

    if-eqz v2, :cond_7

    iget v2, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mNetworkType:I

    if-ne v2, v7, :cond_7

    .line 942
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isEpdgConnected()Z

    move-result v2

    if-nez v2, :cond_7

    .line 944
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getDataNetworkType()I

    move-result v6

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getDataRegState()I

    move-result v7

    iget v9, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mPhoneId:I

    invoke-static {v2, v6, v7, v8, v9}, Lcom/sec/internal/ims/imsservice/PdnController;->access$600(Lcom/sec/internal/ims/imsservice/PdnController;IIZI)V

    .line 948
    :cond_7
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/PdnController;->access$1300(Lcom/sec/internal/ims/imsservice/PdnController;)Ljava/util/Set;

    move-result-object v2

    monitor-enter v2

    .line 949
    :try_start_1
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/PdnController;->access$1300(Lcom/sec/internal/ims/imsservice/PdnController;)Ljava/util/Set;

    move-result-object v6

    iget v7, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mNetworkType:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 951
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    iget v9, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mNetworkType:I

    const/4 v10, -0x1

    iget-object v11, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mListener:Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    const/16 v12, 0x67

    invoke-virtual {v7, v12, v9, v10, v11}, Lcom/sec/internal/ims/imsservice/PdnController;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v7

    invoke-virtual {v6, v12, v7}, Lcom/sec/internal/ims/imsservice/PdnController;->removeMessages(ILjava/lang/Object;)V

    .line 953
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/PdnController;->access$1300(Lcom/sec/internal/ims/imsservice/PdnController;)Ljava/util/Set;

    move-result-object v6

    iget v7, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mNetworkType:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 955
    :cond_8
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 957
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mLinkProperties:Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->getInterfaceName()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_c

    .line 958
    invoke-direct {p0, v4}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->isLocalIpChanged(Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;)I

    move-result v2

    .line 959
    .local v2, "type":I
    if-lt v2, v8, :cond_a

    .line 960
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mListener:Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    iget v7, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mNetworkType:I

    const/4 v9, 0x2

    if-ne v2, v9, :cond_9

    goto :goto_2

    :cond_9
    const/4 v8, 0x0

    :goto_2
    invoke-interface {v6, v7, v8}, Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;->onLocalIpChanged(IZ)V

    .line 962
    :cond_a
    invoke-direct {p0, v4}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->isPcscfAddressChanged(Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;)Z

    move-result v6

    if-eqz v6, :cond_b

    .line 963
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mListener:Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    iget v7, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mNetworkType:I

    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    .line 964
    invoke-virtual {v8, v4}, Lcom/sec/internal/ims/imsservice/PdnController;->readPcscfFromLinkProperties(Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;)Ljava/util/List;

    move-result-object v8

    .line 963
    invoke-interface {v6, v7, v8}, Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;->onPcscfAddressChanged(ILjava/util/List;)V

    .line 966
    :cond_b
    iput-object v4, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mLinkProperties:Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    .line 967
    .end local v2    # "type":I
    goto :goto_3

    .line 969
    :cond_c
    iput-object v4, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mLinkProperties:Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    .line 970
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mListener:Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    iget v6, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mNetworkType:I

    invoke-interface {v2, v6, p1}, Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;->onConnected(ILandroid/net/Network;)V

    .line 972
    :goto_3
    return-void

    .line 955
    :catchall_1
    move-exception v6

    :try_start_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v6

    .line 894
    .end local v4    # "linkProperties":Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;
    .end local v5    # "ns":Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;
    :cond_d
    :goto_4
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PdnController;->access$000()Ljava/lang/String;

    move-result-object v2

    iget v4, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mPhoneId:I

    const-string v5, "onAvailable: linkProperties or interface name is null, wait for next onAvailable()"

    invoke-static {v2, v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 897
    return-void
.end method

.method public onLinkPropertiesChanged(Landroid/net/Network;Landroid/net/LinkProperties;)V
    .locals 8
    .param p1, "network"    # Landroid/net/Network;
    .param p2, "linkProperties"    # Landroid/net/LinkProperties;

    .line 1009
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PdnController;->access$000()Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onLinkPropertiesChanged: network "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " lp "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " old "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mLinkProperties:Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 1011
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1012
    const/4 v0, 0x0

    .line 1014
    .local v0, "callback":Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/PdnController;->access$1400(Lcom/sec/internal/ims/imsservice/PdnController;)Ljava/util/Map;

    move-result-object v1

    monitor-enter v1

    .line 1015
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/PdnController;->access$1400(Lcom/sec/internal/ims/imsservice/PdnController;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1016
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PdnController;->access$000()Ljava/lang/String;

    move-result-object v2

    const-string v3, "onLinkPropertiesChanged: No callback exists"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1017
    monitor-exit v1

    return-void

    .line 1019
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/PdnController;->access$1400(Lcom/sec/internal/ims/imsservice/PdnController;)Ljava/util/Map;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mListener:Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;

    move-object v0, v2

    .line 1020
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1022
    if-eqz v0, :cond_1

    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mNetwork:Landroid/net/Network;

    if-nez v1, :cond_2

    .line 1023
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PdnController;->access$000()Ljava/lang/String;

    move-result-object v1

    const-string v2, "onLinkPropertiesChanged: null callback"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1024
    return-void

    .line 1020
    :catchall_0
    move-exception v2

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v2

    .line 1027
    .end local v0    # "callback":Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;
    :cond_2
    new-instance v0, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    invoke-direct {v0, p2}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;-><init>(Landroid/net/LinkProperties;)V

    .line 1029
    .local v0, "lp":Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->isLocalIpChanged(Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;)I

    move-result v1

    .line 1030
    .local v1, "type":I
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->isPcscfAddressChanged(Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;)Z

    move-result v2

    .line 1031
    .local v2, "pcscfAddressChanged":Z
    const/4 v3, 0x1

    if-ge v1, v3, :cond_3

    if-eqz v2, :cond_6

    .line 1032
    :cond_3
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mLinkProperties:Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    .line 1033
    .local v4, "mOldLink":Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;
    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mLinkProperties:Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    .line 1034
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PdnController;->access$000()Ljava/lang/String;

    move-result-object v5

    const-string v6, "onLinkPropertiesChanged: LinkProperties changed"

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1036
    if-lt v1, v3, :cond_5

    .line 1037
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mListener:Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    iget v6, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mNetworkType:I

    const/4 v7, 0x2

    if-ne v1, v7, :cond_4

    goto :goto_0

    :cond_4
    const/4 v3, 0x0

    :goto_0
    invoke-interface {v5, v6, v3}, Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;->onLocalIpChanged(IZ)V

    .line 1039
    :cond_5
    if-eqz v2, :cond_6

    .line 1040
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mListener:Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    iget v5, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mNetworkType:I

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {v6, v0}, Lcom/sec/internal/ims/imsservice/PdnController;->readPcscfFromLinkProperties(Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;)Ljava/util/List;

    move-result-object v6

    invoke-interface {v3, v5, v6}, Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;->onPcscfAddressChanged(ILjava/util/List;)V

    .line 1043
    .end local v4    # "mOldLink":Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;
    :cond_6
    return-void
.end method

.method public onLosing(Landroid/net/Network;I)V
    .locals 4
    .param p1, "network"    # Landroid/net/Network;
    .param p2, "maxMsToLive"    # I

    .line 1003
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PdnController;->access$000()Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onLosing: network "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " maxMsToLive "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 1005
    return-void
.end method

.method public onLost(Landroid/net/Network;)V
    .locals 7
    .param p1, "network"    # Landroid/net/Network;

    .line 976
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/PdnController;->access$1100(Lcom/sec/internal/ims/imsservice/PdnController;)Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onLost"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 977
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/PdnController;->access$1000(Lcom/sec/internal/ims/imsservice/PdnController;)Landroid/net/ConnectivityManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/ConnectivityManager;->getNetworkInfo(Landroid/net/Network;)Landroid/net/NetworkInfo;

    move-result-object v0

    .line 978
    .local v0, "ni":Landroid/net/NetworkInfo;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mPhoneId:I

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v1

    .line 979
    .local v1, "ns":Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;
    if-eqz v0, :cond_0

    .line 980
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PdnController;->access$000()Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mPhoneId:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onLost: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/net/NetworkInfo;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 983
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mListener:Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mNetworkType:I

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;->onResumed(I)V

    .line 985
    iget v2, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mNetworkType:I

    const/16 v3, 0xb

    const/4 v4, 0x0

    if-ne v2, v3, :cond_1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isEpdgConnected()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 986
    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setEpdgConnected(Z)V

    .line 988
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mPhoneId:I

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getDataNetworkType()I

    move-result v3

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    iget v5, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mPhoneId:I

    .line 989
    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getDataRegState()I

    move-result v4

    const/4 v5, 0x1

    iget v6, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mPhoneId:I

    .line 988
    invoke-static {v2, v3, v4, v5, v6}, Lcom/sec/internal/ims/imsservice/PdnController;->access$600(Lcom/sec/internal/ims/imsservice/PdnController;IIZI)V

    goto :goto_0

    .line 990
    :cond_1
    iget v2, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mNetworkType:I

    const/16 v3, 0xf

    if-ne v2, v3, :cond_2

    .line 991
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isEmergencyEpdgConnected()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 992
    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setEmergencyEpdgConnected(Z)V

    .line 994
    :cond_2
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/PdnController;->access$1300(Lcom/sec/internal/ims/imsservice/PdnController;)Ljava/util/Set;

    move-result-object v2

    monitor-enter v2

    .line 995
    :try_start_0
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/PdnController;->access$1300(Lcom/sec/internal/ims/imsservice/PdnController;)Ljava/util/Set;

    move-result-object v3

    iget v4, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mNetworkType:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 996
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 997
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    const/16 v3, 0x67

    iget v4, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mNetworkType:I

    const/4 v5, -0x1

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mListener:Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    invoke-virtual {v2, v3, v4, v5, v6}, Lcom/sec/internal/ims/imsservice/PdnController;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    const-wide/16 v4, 0x0

    invoke-virtual {v2, v3, v4, v5}, Lcom/sec/internal/ims/imsservice/PdnController;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 999
    return-void

    .line 996
    :catchall_0
    move-exception v3

    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v3
.end method

.method public onNetworkResumed(Landroid/net/Network;)V
    .locals 3
    .param p1, "network"    # Landroid/net/Network;

    .line 1054
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PdnController;->access$000()Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mPhoneId:I

    const-string/jumbo v2, "resume!"

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1055
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mSuspended:Z

    .line 1056
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mListener:Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mNetworkType:I

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;->onResumed(I)V

    .line 1057
    return-void
.end method

.method public onNetworkSuspended(Landroid/net/Network;)V
    .locals 3
    .param p1, "network"    # Landroid/net/Network;

    .line 1047
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PdnController;->access$000()Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mPhoneId:I

    const-string/jumbo v2, "suspend!"

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1048
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mSuspended:Z

    .line 1049
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mListener:Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mNetworkType:I

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;->onSuspended(I)V

    .line 1050
    return-void
.end method

.method public setDisconnectRequested()V
    .locals 1

    .line 865
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->mDisconnectRequested:Z

    .line 866
    return-void
.end method
