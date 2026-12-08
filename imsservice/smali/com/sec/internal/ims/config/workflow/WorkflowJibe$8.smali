.class Lcom/sec/internal/ims/config/workflow/WorkflowJibe$8;
.super Lcom/sec/internal/ims/config/workflow/WorkflowBase$Store;
.source "WorkflowJibe.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowJibe;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    .line 777
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$8;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$Store;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowBase;)V

    return-void
.end method


# virtual methods
.method public run()Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 780
    move-object/from16 v0, p0

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Store:"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 782
    iget-object v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$8;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v1

    .line 783
    .local v1, "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v2, v0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$8;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->getVersion()I

    move-result v2

    .line 784
    .local v2, "oldVersion":I
    iget-object v3, v0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$8;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->getVersion(Ljava/util/Map;)I

    move-result v3

    .line 785
    .local v3, "newVersion":I
    iget-object v4, v0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$8;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    invoke-virtual {v4, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->getRcsDisabledState(Ljava/util/Map;)I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->getRcsDisabledStateWithOpMode(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v4

    .line 786
    .local v4, "rcsDisabledState":Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;
    iget-object v5, v0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$8;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    invoke-virtual {v5, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->getOpMode(Ljava/util/Map;)Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v6

    invoke-virtual {v5, v6, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    .line 788
    const/4 v5, 0x1

    .line 789
    .local v5, "userAccept":Z
    const/4 v6, -0x1

    .line 790
    .local v6, "tcpopupinput":I
    iget-object v7, v0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$8;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    invoke-virtual {v7, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->getUserMessage(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v7

    .line 791
    .local v7, "msg":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v8, v0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$8;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v8, v8, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v8}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v8

    invoke-static {v2, v3, v8}, Lcom/sec/internal/ims/config/util/WorkflowHelper;->showTermsAndConditionsDialogUp(IILjava/util/Map;)Z

    move-result v8

    .line 793
    .local v8, "showMsgDialog":Z
    if-nez v8, :cond_0

    .line 794
    sget-object v9, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->LOG_TAG:Ljava/lang/String;

    const-string v10, "Conditions to display User Message dialog were not met."

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 795
    :cond_0
    invoke-static {v7}, Lcom/sec/internal/ims/config/util/WorkflowHelper;->isFullMsgCharacteristic(Ljava/util/Map;)Z

    move-result v9

    if-eqz v9, :cond_1

    .line 796
    const-string/jumbo v9, "root/msg/title"

    invoke-interface {v7, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 797
    .local v9, "title":Ljava/lang/String;
    const-string/jumbo v10, "root/msg/message"

    invoke-interface {v7, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    move-object/from16 v16, v10

    check-cast v16, Ljava/lang/String;

    .line 798
    .local v16, "message":Ljava/lang/String;
    const-string/jumbo v10, "root/msg/accept_btn"

    invoke-interface {v7, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    move-object/from16 v17, v10

    check-cast v17, Ljava/lang/String;

    .line 799
    .local v17, "accept":Ljava/lang/String;
    const-string/jumbo v10, "root/msg/reject_btn"

    invoke-interface {v7, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    move-object/from16 v18, v10

    check-cast v18, Ljava/lang/String;

    .line 800
    .local v18, "reject":Ljava/lang/String;
    iget-object v10, v0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$8;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v10, v10, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v10}, Lcom/sec/internal/ims/config/PowerController;->release()V

    .line 801
    iget-object v10, v0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$8;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v10, v10, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mDialog:Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;

    iget-object v11, v0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$8;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget v15, v11, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mPhoneId:I

    move-object v11, v9

    move-object/from16 v12, v16

    move-object/from16 v13, v17

    move-object/from16 v14, v18

    invoke-interface/range {v10 .. v15}, Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;->getAcceptReject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v5

    .line 802
    iget-object v10, v0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$8;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    iget-object v10, v10, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v10}, Lcom/sec/internal/ims/config/PowerController;->lock()V

    .line 803
    .end local v9    # "title":Ljava/lang/String;
    .end local v16    # "message":Ljava/lang/String;
    .end local v17    # "accept":Ljava/lang/String;
    .end local v18    # "reject":Ljava/lang/String;
    goto :goto_0

    .line 804
    :cond_1
    sget-object v9, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "MSG characteristic is missing mandatory parameters. msg.size()="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v7}, Ljava/util/Map;->size()I

    move-result v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 812
    :goto_0
    const/4 v9, 0x0

    if-nez v5, :cond_2

    .line 813
    iget-object v10, v0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$8;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    sget-object v11, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v10, v11, v9}, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    .line 814
    const/4 v6, 0x0

    goto :goto_2

    .line 818
    :cond_2
    sget-object v10, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->NONE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    if-eq v4, v10, :cond_3

    move-object v10, v4

    goto :goto_1

    :cond_3
    iget-object v10, v0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$8;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    invoke-virtual {v10, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->getOpMode(Ljava/util/Map;)Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v10

    .line 820
    .local v10, "opMode":Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;
    :goto_1
    iget-object v11, v0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$8;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    invoke-static {v1}, Lcom/sec/internal/ims/config/util/WorkflowHelper;->isFullUpConfig(Ljava/util/Map;)Z

    move-result v12

    if-eqz v12, :cond_4

    move-object v9, v1

    :cond_4
    invoke-virtual {v11, v10, v9}, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    .line 821
    const/4 v6, 0x1

    .line 824
    .end local v10    # "opMode":Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;
    :goto_2
    iget-object v9, v0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$8;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    const/4 v10, 0x0

    invoke-virtual {v9, v10}, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->setMsisdnSkipCount(I)V

    .line 825
    iget-object v9, v0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$8;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    invoke-virtual {v9, v6}, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->setTcUserAccept(I)V

    .line 827
    iget-object v9, v0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$8;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    invoke-virtual {v9}, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->getOpMode()Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v9

    sget-object v10, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->ACTIVE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    if-ne v9, v10, :cond_5

    .line 828
    iget-object v9, v0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$8;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    invoke-virtual {v9}, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->getValidity()I

    move-result v10

    invoke-virtual {v9, v10}, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->setValidityTimer(I)V

    .line 831
    :cond_5
    iget-object v9, v0, Lcom/sec/internal/ims/config/workflow/WorkflowJibe$8;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    const/16 v10, 0x8

    invoke-virtual {v9, v10}, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v9

    return-object v9
.end method
