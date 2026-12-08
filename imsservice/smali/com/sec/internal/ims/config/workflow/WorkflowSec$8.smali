.class Lcom/sec/internal/ims/config/workflow/WorkflowSec$8;
.super Lcom/sec/internal/ims/config/workflow/WorkflowBase$Store;
.source "WorkflowSec.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowSec;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    .line 644
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$8;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$Store;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowBase;)V

    return-void
.end method


# virtual methods
.method public run()Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 647
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Store:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 649
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$8;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v0

    .line 650
    .local v0, "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$8;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getVersion(Ljava/util/Map;)I

    move-result v1

    .line 651
    .local v1, "newVersion":I
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$8;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getVersion()I

    move-result v2

    if-eq v2, v1, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 652
    .local v2, "versionChange":Z
    :goto_0
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "versionChange: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 653
    if-nez v1, :cond_1

    .line 654
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$8;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget v4, v3, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mPhoneId:I

    sget-object v5, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->VERSION_ZERO:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    invoke-virtual {v3, v4, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->setAcsTryReason(ILcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;)V

    .line 657
    :cond_1
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$8;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getRcsDisabledState(Ljava/util/Map;)I

    move-result v3

    .line 658
    .local v3, "rcsDisabledState":I
    sget-object v4, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_PERMANENTLY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v4

    const/16 v5, 0x8

    if-eq v3, v4, :cond_4

    sget-object v4, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    .line 659
    invoke-virtual {v4}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v4

    if-eq v3, v4, :cond_4

    sget-object v4, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DORMANT:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    .line 660
    invoke-virtual {v4}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v4

    if-ne v3, v4, :cond_2

    goto :goto_1

    .line 665
    :cond_2
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$8;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v6, v4, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v6}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v6

    invoke-virtual {v4, v6}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getOpMode(Ljava/util/Map;)Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v6

    invoke-virtual {v4, v6, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    .line 666
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$8;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getOpMode()Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v4

    sget-object v6, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->ACTIVE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    if-ne v4, v6, :cond_3

    .line 667
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$8;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getValidity()I

    move-result v6

    invoke-virtual {v4, v6}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->setValidityTimer(I)V

    .line 669
    :cond_3
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$8;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v4

    return-object v4

    .line 661
    :cond_4
    :goto_1
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$8;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    invoke-virtual {v4, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getRcsDisabledStateWithOpMode(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v6

    invoke-virtual {v4, v6, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    .line 662
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$8;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v4

    return-object v4
.end method
