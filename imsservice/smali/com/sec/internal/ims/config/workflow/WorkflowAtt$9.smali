.class Lcom/sec/internal/ims/config/workflow/WorkflowAtt$9;
.super Lcom/sec/internal/ims/config/workflow/WorkflowBase$Store;
.source "WorkflowAtt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowAtt;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowAtt;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/config/workflow/WorkflowAtt;

    .line 440
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$9;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowAtt;

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$Store;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowBase;)V

    return-void
.end method


# virtual methods
.method public run()Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 443
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Store:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 444
    const/4 v0, 0x1

    .line 445
    .local v0, "userAccept":Z
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$9;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowAtt;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v1

    .line 446
    .local v1, "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$9;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowAtt;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->getVersion()I

    move-result v2

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$9;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowAtt;

    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->getVersion(Ljava/util/Map;)I

    move-result v3

    const/4 v4, 0x1

    if-eq v2, v3, :cond_0

    move v2, v4

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 448
    .local v2, "versionChange":Z
    :goto_0
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$9;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowAtt;

    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->getUserMessage(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v3

    .line 449
    .local v3, "msg":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v5

    const/4 v6, 0x4

    if-ne v5, v6, :cond_2

    .line 450
    if-nez v2, :cond_1

    .line 451
    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v6, "version is same. no dialog"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 453
    :cond_1
    const-string/jumbo v5, "root/msg/title"

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 454
    .local v5, "title":Ljava/lang/String;
    const-string/jumbo v6, "root/msg/message"

    invoke-interface {v3, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 455
    .local v6, "message":Ljava/lang/String;
    const-string/jumbo v7, "root/msg/accept_btn"

    invoke-interface {v3, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 456
    .local v7, "accept":Ljava/lang/String;
    const-string/jumbo v8, "root/msg/reject_btn"

    invoke-interface {v3, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 457
    .local v8, "reject":Ljava/lang/String;
    iget-object v9, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$9;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowAtt;

    iget-object v9, v9, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v9}, Lcom/sec/internal/ims/config/PowerController;->release()V

    .line 458
    iget-object v9, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$9;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowAtt;

    iget-object v9, v9, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mDialog:Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;

    invoke-interface {v9, v5, v6, v7, v8}, Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;->getAcceptReject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 459
    iget-object v9, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$9;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowAtt;

    iget-object v9, v9, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v9}, Lcom/sec/internal/ims/config/PowerController;->lock()V

    .line 463
    .end local v5    # "title":Ljava/lang/String;
    .end local v6    # "message":Ljava/lang/String;
    .end local v7    # "accept":Ljava/lang/String;
    .end local v8    # "reject":Ljava/lang/String;
    :cond_2
    :goto_1
    if-nez v0, :cond_3

    .line 464
    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$9;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowAtt;

    sget-object v6, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    const/4 v7, 0x0

    invoke-virtual {v5, v6, v7}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    goto :goto_2

    .line 466
    :cond_3
    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$9;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowAtt;

    invoke-virtual {v5, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->getOpMode(Ljava/util/Map;)Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v6

    invoke-virtual {v5, v6, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    .line 469
    :goto_2
    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$9;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowAtt;

    invoke-virtual {v5}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->getOpMode()Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v5

    sget-object v6, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->ACTIVE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    if-ne v5, v6, :cond_4

    .line 470
    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$9;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowAtt;

    invoke-virtual {v5}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->getValidity()I

    move-result v6

    int-to-double v6, v6

    const-wide v8, 0x3fe999999999999aL    # 0.8

    mul-double/2addr v6, v8

    double-to-int v6, v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->setValidityTimer(I)V

    .line 472
    :cond_4
    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$9;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowAtt;

    invoke-virtual {v5}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->getVersion()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->setVersionFromServer(I)V

    .line 473
    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$9;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowAtt;

    invoke-static {v5, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->access$502(Lcom/sec/internal/ims/config/workflow/WorkflowAtt;Z)Z

    .line 475
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$9;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowAtt;

    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v4

    return-object v4
.end method
