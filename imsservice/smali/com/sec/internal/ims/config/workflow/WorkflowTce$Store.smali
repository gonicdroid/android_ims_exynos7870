.class Lcom/sec/internal/ims/config/workflow/WorkflowTce$Store;
.super Ljava/lang/Object;
.source "WorkflowTce.java"

# interfaces
.implements Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/workflow/WorkflowTce;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Store"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowTce;)V
    .locals 0

    .line 869
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowTce;Lcom/sec/internal/ims/config/workflow/WorkflowTce$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowTce;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/workflow/WorkflowTce$1;

    .line 869
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Store;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowTce;)V

    return-void
.end method


# virtual methods
.method public run()Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 872
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/SharedInfo;->getUserMsisdn()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 873
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v2, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->getVersion(Ljava/util/Map;)I

    move-result v0

    if-nez v0, :cond_0

    .line 874
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "version is 0, need to retry"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 875
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    const/16 v2, 0x12c

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->setValidityTimer(I)V

    .line 876
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Finish;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowTce;Lcom/sec/internal/ims/config/workflow/WorkflowTce$1;)V

    return-object v0

    .line 879
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v2, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->getRcsDisabledStateWithOpMode(Ljava/util/Map;)I

    move-result v0

    .line 880
    .local v0, "rcsDisabledState":I
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_PERMANENTLY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v2

    if-eq v0, v2, :cond_4

    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    .line 881
    invoke-virtual {v2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v2

    if-eq v0, v2, :cond_4

    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DORMANT:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    .line 882
    invoke-virtual {v2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v2

    if-ne v0, v2, :cond_1

    goto :goto_1

    .line 891
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->getVersion()I

    move-result v2

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v4, v3, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->getVersion(Ljava/util/Map;)I

    move-result v3

    if-eq v2, v3, :cond_2

    const/4 v2, 0x1

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    .line 892
    .local v2, "versionChange":Z
    :goto_0
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "versionChange: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 894
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v4, v3, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->getOpMode(Ljava/util/Map;)Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v4

    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v5, v5, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v5}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    .line 895
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->getOpMode()Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->ACTIVE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    if-ne v3, v4, :cond_3

    .line 896
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->getValidity()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->setValidityTimer(I)V

    .line 898
    :cond_3
    new-instance v3, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Finish;

    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-direct {v3, v4, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowTce;Lcom/sec/internal/ims/config/workflow/WorkflowTce$1;)V

    return-object v3

    .line 883
    .end local v2    # "versionChange":Z
    :cond_4
    :goto_1
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v3, v2, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->getVersion(Ljava/util/Map;)I

    move-result v2

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->getVersion()I

    move-result v3

    if-le v2, v3, :cond_5

    .line 884
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v3, v2, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->setOpModeWithRcsDisabledState(ILjava/util/Map;)Z

    goto :goto_2

    .line 886
    :cond_5
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-virtual {v2, v0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->setOpModeWithRcsDisabledState(ILjava/util/Map;)Z

    .line 888
    :goto_2
    new-instance v2, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Finish;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-direct {v2, v3, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowTce;Lcom/sec/internal/ims/config/workflow/WorkflowTce$1;)V

    return-object v2
.end method
