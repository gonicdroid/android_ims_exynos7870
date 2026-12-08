.class Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;
.super Landroid/os/Handler;
.source "ImsCallSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/ImsCallSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "NetworkStatsOnPortHandler"
.end annotation


# static fields
.field public static final START:I = 0x1

.field public static final STOP:I = 0x2


# instance fields
.field private mLocalVideoRtcp:I

.field private mLocalVideoRtp:I

.field private mRemoteVideoRtcp:I

.field private mRemoteVideoRtp:I

.field final synthetic this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/volte2/ImsCallSession;Landroid/os/Looper;)V
    .locals 1
    .param p1, "this$0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p2, "looper"    # Landroid/os/Looper;

    .line 8048
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 8049
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 8043
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->mLocalVideoRtp:I

    .line 8044
    iput v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->mRemoteVideoRtp:I

    .line 8045
    iput v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->mLocalVideoRtcp:I

    .line 8046
    iput v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->mRemoteVideoRtcp:I

    .line 8050
    return-void
.end method

.method private start()V
    .locals 6

    .line 8053
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "NetworkStatsOnPort Start"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8055
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ROGERS:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_5

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->DOCOMO:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_5

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 8056
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isChn()Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isHkMo()Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 8061
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getPdnController()Lcom/sec/internal/ims/imsservice/PdnController;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget v1, v1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mPhoneId:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/PdnController;->isEpdgConnected(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 8062
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "startNetworkStatsOnPorts: EPDG connected, ignore"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8063
    return-void

    .line 8066
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$15200(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    .line 8067
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "startNetworkStatsOnPorts: already triggered, ignore"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8068
    return-void

    .line 8072
    :cond_2
    :try_start_0
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->mLocalVideoRtp:I
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, 0x0

    const-string v3, ")"

    if-eqz v0, :cond_3

    :try_start_1
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->mRemoteVideoRtp:I

    if-eqz v0, :cond_3

    .line 8073
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "startNetworkStatsOnPorts: LocalVideoRtpPort("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->mLocalVideoRtp:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ") RemoteVideoRtpPort("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->mRemoteVideoRtp:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8076
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->mLocalVideoRtp:I

    iget v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->mRemoteVideoRtp:I

    invoke-direct {p0, v2, v0, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->startNetworkStatsOnPorts(Ljava/lang/String;II)V

    .line 8079
    :cond_3
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->mLocalVideoRtcp:I

    if-eqz v0, :cond_4

    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->mRemoteVideoRtcp:I

    if-eqz v0, :cond_4

    .line 8080
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "startNetworkStatsOnPorts: LocalVideoRtcpPort("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->mLocalVideoRtcp:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ") RemoteVideoRtcpPort("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->mRemoteVideoRtcp:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8083
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->mLocalVideoRtcp:I

    iget v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->mRemoteVideoRtcp:I

    invoke-direct {p0, v2, v0, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->startNetworkStatsOnPorts(Ljava/lang/String;II)V

    .line 8086
    :cond_4
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$15202(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_0

    .line 8089
    goto :goto_0

    .line 8087
    :catch_0
    move-exception v0

    .line 8088
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    .line 8090
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    :goto_0
    return-void

    .line 8057
    :cond_5
    :goto_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "skip startNetworkStatsOnPorts. (vendor req)"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8058
    return-void
.end method

.method private startNetworkStatsOnPorts(Ljava/lang/String;II)V
    .locals 2
    .param p1, "iface"    # Ljava/lang/String;
    .param p2, "sPort"    # I
    .param p3, "dPort"    # I

    .line 8093
    nop

    .line 8094
    const-string v0, "netstats"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 8093
    invoke-static {v0}, Landroid/net/INetworkStatsService$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/INetworkStatsService;

    move-result-object v0

    .line 8097
    .local v0, "sStatsService":Landroid/net/INetworkStatsService;
    :try_start_0
    invoke-interface {v0, p1, p2, p3}, Landroid/net/INetworkStatsService;->startNetworkStatsOnPorts(Ljava/lang/String;II)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 8100
    goto :goto_0

    .line 8098
    :catch_0
    move-exception v1

    .line 8099
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->printStackTrace()V

    .line 8101
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method

.method private stop()V
    .locals 5

    .line 8115
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "NetworkStatsOnPort Stop"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8117
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ROGERS:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_4

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VTR:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_0

    goto/16 :goto_1

    .line 8122
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$15200(Lcom/sec/internal/ims/volte2/ImsCallSession;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 8123
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "stopNetworkStatsOnPorts - startNetworkStatsOnPorts not called, ignore"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8125
    return-void

    .line 8129
    :cond_1
    :try_start_0
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->mLocalVideoRtp:I
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v1, 0x0

    const-string v2, ")"

    if-eqz v0, :cond_2

    :try_start_1
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->mRemoteVideoRtp:I

    if-eqz v0, :cond_2

    .line 8130
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "stopNetworkStatsOnPorts: LocalVideoRtpPort("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->mLocalVideoRtp:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ") RemoteVideoRtpPort("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->mRemoteVideoRtp:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8132
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->mLocalVideoRtp:I

    iget v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->mRemoteVideoRtp:I

    invoke-direct {p0, v1, v0, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->stopNetworkStatsOnPorts(Ljava/lang/String;II)V

    .line 8135
    :cond_2
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->mLocalVideoRtcp:I

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->mRemoteVideoRtcp:I

    if-eqz v0, :cond_3

    .line 8136
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "stopNetworkStatsOnPorts: LocalVideoRtcpPort("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->mLocalVideoRtcp:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ") RemoteVideoRtcpPort("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->mRemoteVideoRtcp:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8139
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->mLocalVideoRtcp:I

    iget v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->mRemoteVideoRtcp:I

    invoke-direct {p0, v1, v0, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->stopNetworkStatsOnPorts(Ljava/lang/String;II)V

    .line 8142
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$15202(Lcom/sec/internal/ims/volte2/ImsCallSession;Z)Z

    .line 8143
    invoke-virtual {p0, v1, v1, v1, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->setVideoPort(IIII)V
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_0

    .line 8146
    goto :goto_0

    .line 8144
    :catch_0
    move-exception v0

    .line 8145
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    .line 8147
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    :goto_0
    return-void

    .line 8118
    :cond_4
    :goto_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "skip stopNetworkStatsOnPorts. (vendor req)"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8119
    return-void
.end method

.method private stopNetworkStatsOnPorts(Ljava/lang/String;II)V
    .locals 2
    .param p1, "iface"    # Ljava/lang/String;
    .param p2, "sPort"    # I
    .param p3, "dPort"    # I

    .line 8104
    nop

    .line 8105
    const-string v0, "netstats"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 8104
    invoke-static {v0}, Landroid/net/INetworkStatsService$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/INetworkStatsService;

    move-result-object v0

    .line 8108
    .local v0, "sStatsService":Landroid/net/INetworkStatsService;
    :try_start_0
    invoke-interface {v0, p1, p2, p3}, Landroid/net/INetworkStatsService;->stopNetworkStatsOnPorts(Ljava/lang/String;II)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 8111
    goto :goto_0

    .line 8109
    :catch_0
    move-exception v1

    .line 8110
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->printStackTrace()V

    .line 8112
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 8151
    if-nez p1, :cond_0

    .line 8152
    return-void

    .line 8155
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleMessage "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8156
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    .line 8164
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Ignore Network Stat Event "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 8161
    :cond_1
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->stop()V

    .line 8162
    goto :goto_0

    .line 8158
    :cond_2
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->start()V

    .line 8159
    nop

    .line 8167
    :goto_0
    return-void
.end method

.method public declared-synchronized setVideoPort(IIII)V
    .locals 0
    .param p1, "localRtp"    # I
    .param p2, "remoteRtp"    # I
    .param p3, "localRtcp"    # I
    .param p4, "remoteRtcp"    # I

    monitor-enter p0

    .line 8170
    :try_start_0
    iput p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->mLocalVideoRtp:I

    .line 8171
    iput p2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->mRemoteVideoRtp:I

    .line 8172
    iput p3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->mLocalVideoRtcp:I

    .line 8173
    iput p4, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;->mRemoteVideoRtcp:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 8174
    monitor-exit p0

    return-void

    .line 8169
    .end local p0    # "this":Lcom/sec/internal/ims/volte2/ImsCallSession$NetworkStatsOnPortHandler;
    .end local p1    # "localRtp":I
    .end local p2    # "remoteRtp":I
    .end local p3    # "localRtcp":I
    .end local p4    # "remoteRtcp":I
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
