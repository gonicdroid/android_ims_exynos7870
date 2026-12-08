.class Lcom/sec/internal/ims/config/workflow/WorkflowBase$IdleState;
.super Ljava/lang/Object;
.source "WorkflowBase.java"

# interfaces
.implements Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/workflow/WorkflowBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "IdleState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBase;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowBase;)V
    .locals 0

    .line 815
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$IdleState;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBase;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowBase;Lcom/sec/internal/ims/config/workflow/WorkflowBase$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowBase;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/workflow/WorkflowBase$1;

    .line 815
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$IdleState;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowBase;)V

    return-void
.end method


# virtual methods
.method public IsConfigOngoing()Z
    .locals 1

    .line 924
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$IdleState;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBase;

    iget-boolean v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->sIsConfigOngoing:Z

    return v0
.end method

.method public changeOpMode(Z)V
    .locals 2
    .param p1, "isRcsEnabled"    # Z

    .line 934
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "this method can\'t run in idle state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 935
    return-void
.end method

.method public checkNetworkConnectivity()Z
    .locals 2

    .line 877
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "this method can\'t run in idle state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 878
    const/4 v0, 0x0

    return v0
.end method

.method public cleanup()V
    .locals 0

    .line 841
    return-void
.end method

.method public clearAutoConfigStorage()V
    .locals 2

    .line 845
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "clearAutoConfigStorage"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 846
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$IdleState;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBase;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->removeMessages(I)V

    .line 847
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$IdleState;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBase;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->sendEmptyMessage(I)Z

    .line 848
    return-void
.end method

.method public clearToken()V
    .locals 0

    .line 852
    return-void
.end method

.method public closeStorage()V
    .locals 2

    .line 949
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 950
    return-void
.end method

.method public forceAutoConfig(Z)V
    .locals 2
    .param p1, "mobile"    # Z

    .line 866
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "this method can\'t run in idle state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 867
    return-void
.end method

.method public forceAutoConfigNeedResetConfig(Z)V
    .locals 2
    .param p1, "mobile"    # Z

    .line 889
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "this method can\'t run in idle state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 890
    return-void
.end method

.method public getLastErrorCode()I
    .locals 3

    .line 883
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mLastErrorCode "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$IdleState;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBase;

    iget v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mLastErrorCode:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 884
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$IdleState;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBase;

    iget v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mLastErrorCode:I

    return v0
.end method

.method public handleMSISDNDialog()V
    .locals 2

    .line 939
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 940
    return-void
.end method

.method public init()V
    .locals 6

    .line 818
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "init workflow"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 819
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$IdleState;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBase;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->initStorage()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 820
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$IdleState;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBase;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getLastSwVersion()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->handleSwVersionChange(Ljava/lang/String;)V

    .line 821
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$IdleState;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBase;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->getLastRcsProfile()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->handleRcsProfileChange(Ljava/lang/String;)V

    .line 822
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$IdleState;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBase;

    invoke-static {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->access$600(Lcom/sec/internal/ims/config/workflow/WorkflowBase;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 823
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$IdleState;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBase;

    new-instance v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase$ReadyState;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$IdleState;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBase;

    const/4 v4, 0x0

    invoke-direct {v2, v3, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$ReadyState;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowBase;Lcom/sec/internal/ims/config/workflow/WorkflowBase$1;)V

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->access$702(Lcom/sec/internal/ims/config/workflow/WorkflowBase;Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;)Lcom/sec/internal/ims/config/workflow/WorkflowBase$State;

    .line 824
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 826
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "init fail"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 827
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$IdleState;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBase;

    iget v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 828
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isRjil()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 829
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$IdleState;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBase;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->setCompleted(Z)V

    .line 830
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$IdleState;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBase;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mModuleHandler:Landroid/os/Handler;

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 831
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$IdleState;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBase;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mModuleHandler:Landroid/os/Handler;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$IdleState;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBase;

    iget v4, v3, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    .line 833
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 831
    const/4 v5, 0x0

    invoke-virtual {v3, v2, v5, v5, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 836
    .end local v0    # "mno":Lcom/sec/internal/ims/util/Mno;
    :cond_1
    :goto_0
    return-void
.end method

.method public loadCurConfig(Z)V
    .locals 2
    .param p1, "isAcsCompleted"    # Z

    .line 919
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "this method can\'t run in state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 920
    return-void
.end method

.method public onBootCompleted()V
    .locals 2

    .line 944
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "this method can\'t run in idle state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 945
    return-void
.end method

.method public onDefaultSmsPackageChanged()V
    .locals 2

    .line 954
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 955
    return-void
.end method

.method public reInitIfNeeded()V
    .locals 0

    .line 960
    return-void
.end method

.method public read(Ljava/lang/String;)Ljava/util/Map;
    .locals 2
    .param p1, "path"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 871
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "this method can\'t run in idle state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 872
    const/4 v0, 0x0

    return-object v0
.end method

.method public registerAutoConfigurationListener(Lcom/sec/ims/IAutoConfigurationListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/sec/ims/IAutoConfigurationListener;

    .line 894
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "this method can\'t run in idle state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 895
    return-void
.end method

.method public sendMsisdnNumber(Ljava/lang/String;)V
    .locals 2
    .param p1, "value"    # Ljava/lang/String;

    .line 909
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "this method can\'t run in idle state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 910
    return-void
.end method

.method public sendVerificationCode(Ljava/lang/String;)V
    .locals 2
    .param p1, "value"    # Ljava/lang/String;

    .line 904
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "this method can\'t run in idle state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 905
    return-void
.end method

.method public setNetwork(Landroid/net/Network;I)V
    .locals 2
    .param p1, "network"    # Landroid/net/Network;
    .param p2, "networkType"    # I

    .line 914
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "this method can\'t run in state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 915
    return-void
.end method

.method public startAutoConfig(Z)V
    .locals 2
    .param p1, "mobile"    # Z

    .line 856
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "this method can\'t run in idle state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 857
    return-void
.end method

.method public startAutoConfigDualsim(Z)V
    .locals 2
    .param p1, "mobile"    # Z

    .line 861
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "this method can\'t run in idle state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 862
    return-void
.end method

.method public stopWorkFlow()V
    .locals 2

    .line 929
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$IdleState;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBase;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mNeedToStopWork:Z

    .line 930
    return-void
.end method

.method public unregisterAutoConfigurationListener(Lcom/sec/ims/IAutoConfigurationListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/sec/ims/IAutoConfigurationListener;

    .line 899
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "this method can\'t run in idle state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 900
    return-void
.end method
