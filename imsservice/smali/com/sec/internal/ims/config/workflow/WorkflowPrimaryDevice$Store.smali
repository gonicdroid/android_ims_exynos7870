.class Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Store;
.super Ljava/lang/Object;
.source "WorkflowPrimaryDevice.java"

# interfaces
.implements Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Store"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;)V
    .locals 0

    .line 408
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$1;

    .line 408
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Store;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;)V

    return-void
.end method


# virtual methods
.method public run()Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 411
    move-object/from16 v0, p0

    const/4 v1, 0x1

    .line 412
    .local v1, "userAccept":Z
    const/4 v2, -0x1

    .line 413
    .local v2, "tcpopupinput":I
    iget-object v3, v0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;

    iget-object v4, v3, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->getUserMessage(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v3

    .line 414
    .local v3, "msg":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v4

    const/4 v5, 0x4

    if-ne v4, v5, :cond_5

    .line 422
    const/4 v4, 0x0

    .line 423
    .local v4, "workingConfigurationAvailable":Z
    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$2;->$SwitchMap$com$sec$internal$ims$config$workflow$WorkflowBase$OpMode:[I

    iget-object v6, v0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;

    invoke-virtual {v6}, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->getOpMode()Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->ordinal()I

    move-result v6

    aget v5, v5, v6

    const/4 v6, 0x1

    if-eq v5, v6, :cond_0

    const/4 v7, 0x3

    if-eq v5, v7, :cond_0

    const/4 v7, 0x6

    if-eq v5, v7, :cond_0

    const/4 v7, 0x7

    if-eq v5, v7, :cond_0

    goto :goto_0

    .line 428
    :cond_0
    const/4 v4, 0x1

    .line 429
    nop

    .line 434
    :goto_0
    iget-object v5, v0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;

    invoke-virtual {v5}, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->getVersion()I

    move-result v5

    iget-object v7, v0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;

    iget-object v8, v7, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v8}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->getVersion(Ljava/util/Map;)I

    move-result v7

    const/4 v8, 0x0

    if-eq v5, v7, :cond_1

    move v5, v6

    goto :goto_1

    :cond_1
    move v5, v8

    .line 435
    .local v5, "versionChange":Z
    :goto_1
    iget-object v7, v0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;

    iget-object v9, v7, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v9}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v9

    invoke-virtual {v7, v9}, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->getVersion(Ljava/util/Map;)I

    move-result v7

    if-ge v7, v6, :cond_2

    goto :goto_2

    :cond_2
    move v6, v8

    .line 436
    .local v6, "isDisablingConfigResponse":Z
    :goto_2
    if-eqz v5, :cond_3

    if-eqz v4, :cond_4

    :cond_3
    if-nez v6, :cond_4

    .line 437
    iget-object v7, v0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;

    invoke-static {v7}, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->access$000(Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "Previously working configuration available for this IMSI. Don\'t display T&C."

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 440
    :cond_4
    const-string/jumbo v7, "root/msg/title"

    invoke-interface {v3, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 441
    .local v7, "title":Ljava/lang/String;
    const-string/jumbo v8, "root/msg/message"

    invoke-interface {v3, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    move-object v14, v8

    check-cast v14, Ljava/lang/String;

    .line 442
    .local v14, "message":Ljava/lang/String;
    const-string/jumbo v8, "root/msg/accept_btn"

    invoke-interface {v3, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    move-object v15, v8

    check-cast v15, Ljava/lang/String;

    .line 443
    .local v15, "accept":Ljava/lang/String;
    const-string/jumbo v8, "root/msg/reject_btn"

    invoke-interface {v3, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    move-object/from16 v16, v8

    check-cast v16, Ljava/lang/String;

    .line 444
    .local v16, "reject":Ljava/lang/String;
    iget-object v8, v0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;

    iget-object v8, v8, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v8}, Lcom/sec/internal/ims/config/PowerController;->release()V

    .line 445
    iget-object v8, v0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;

    iget-object v8, v8, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->mDialog:Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;

    iget-object v9, v0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;

    iget v13, v9, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->mPhoneId:I

    move-object v9, v7

    move-object v10, v14

    move-object v11, v15

    move-object/from16 v12, v16

    invoke-interface/range {v8 .. v13}, Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;->getAcceptReject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v1

    .line 446
    iget-object v8, v0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;

    iget-object v8, v8, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v8}, Lcom/sec/internal/ims/config/PowerController;->lock()V

    .line 450
    .end local v4    # "workingConfigurationAvailable":Z
    .end local v5    # "versionChange":Z
    .end local v6    # "isDisablingConfigResponse":Z
    .end local v7    # "title":Ljava/lang/String;
    .end local v14    # "message":Ljava/lang/String;
    .end local v15    # "accept":Ljava/lang/String;
    .end local v16    # "reject":Ljava/lang/String;
    :cond_5
    :goto_3
    const/4 v4, 0x0

    if-nez v1, :cond_6

    .line 451
    iget-object v5, v0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;

    sget-object v6, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v5, v6, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    .line 452
    const/4 v2, 0x0

    goto :goto_4

    .line 454
    :cond_6
    iget-object v5, v0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;

    iget-object v6, v5, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v6}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->getOpMode(Ljava/util/Map;)Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v6

    iget-object v7, v0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;

    iget-object v7, v7, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v7}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    .line 455
    const/4 v2, 0x1

    .line 458
    :goto_4
    iget-object v5, v0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;

    invoke-virtual {v5}, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->getOpMode()Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v5

    sget-object v6, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->ACTIVE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    if-ne v5, v6, :cond_7

    .line 459
    iget-object v5, v0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;

    invoke-virtual {v5}, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->getValidity()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->setValidityTimer(I)V

    .line 461
    :cond_7
    iget-object v5, v0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;

    invoke-virtual {v5, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;->setTcUserAccept(I)V

    .line 462
    new-instance v5, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Finish;

    iget-object v6, v0, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;

    invoke-direct {v5, v6, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice$1;)V

    return-object v5
.end method
