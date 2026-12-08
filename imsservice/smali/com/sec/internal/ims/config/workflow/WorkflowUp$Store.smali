.class Lcom/sec/internal/ims/config/workflow/WorkflowUp$Store;
.super Ljava/lang/Object;
.source "WorkflowUp.java"

# interfaces
.implements Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/workflow/WorkflowUp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Store"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowUp;)V
    .locals 0

    .line 986
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowUp;Lcom/sec/internal/ims/config/workflow/WorkflowUp$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowUp;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/workflow/WorkflowUp$1;

    .line 986
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Store;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowUp;)V

    return-void
.end method


# virtual methods
.method public run()Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .locals 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 989
    move-object/from16 v0, p0

    const/4 v1, 0x1

    .line 990
    .local v1, "userAccept":Z
    const/4 v2, -0x1

    .line 991
    .local v2, "tcpopupinput":I
    iget-object v3, v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v4, v3, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getRcsDisabledStateWithOpMode(Ljava/util/Map;)Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v3

    .line 992
    .local v3, "rcsDisabledState":Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;
    iget-object v4, v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/SharedInfo;->getRcsState()Ljava/lang/String;

    move-result-object v4

    .line 993
    .local v4, "rcsState":Ljava/lang/String;
    iget-object v5, v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget v5, v5, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mPhoneId:I

    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v5

    .line 994
    .local v5, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v6, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_RCS_BY_USER:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v6}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_0

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->TELEFONICA_GERMANY:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v6, :cond_0

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->TELEFONICA_SPAIN:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v6, :cond_0

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->TELEFONICA_UK:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v6, :cond_0

    .line 996
    new-instance v6, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Finish;

    iget-object v8, v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    invoke-direct {v6, v8, v7}, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowUp;Lcom/sec/internal/ims/config/workflow/WorkflowUp$1;)V

    return-object v6

    .line 999
    :cond_0
    iget-object v6, v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v8, v6, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v8}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v8

    invoke-virtual {v6, v8}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getUserMessage(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v6

    .line 1000
    .local v6, "msg":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v8, v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    invoke-virtual {v8}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getVersion()I

    move-result v8

    .line 1001
    .local v8, "oldVersion":I
    iget-object v9, v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v10, v9, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v10}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getVersion(Ljava/util/Map;)I

    move-result v9

    .line 1002
    .local v9, "newVersion":I
    iget-object v10, v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v10, v10, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    .line 1003
    invoke-virtual {v10}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v10

    .line 1002
    invoke-static {v8, v9, v10}, Lcom/sec/internal/ims/config/util/WorkflowHelper;->showTermsAndConditionsDialogUp(IILjava/util/Map;)Z

    move-result v10

    .line 1004
    .local v10, "showMsgDialog":Z
    if-nez v10, :cond_1

    .line 1005
    sget-object v11, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    const-string v12, "Conditions to display User Message dialog were not met."

    invoke-static {v11, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 1006
    :cond_1
    invoke-static {v6}, Lcom/sec/internal/ims/config/util/WorkflowHelper;->isFullMsgCharacteristic(Ljava/util/Map;)Z

    move-result v11

    if-eqz v11, :cond_2

    .line 1007
    const-string/jumbo v11, "root/msg/title"

    invoke-interface {v6, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 1008
    .local v11, "title":Ljava/lang/String;
    const-string/jumbo v12, "root/msg/message"

    invoke-interface {v6, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    move-object/from16 v18, v12

    check-cast v18, Ljava/lang/String;

    .line 1009
    .local v18, "message":Ljava/lang/String;
    const-string/jumbo v12, "root/msg/accept_btn"

    invoke-interface {v6, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    move-object/from16 v19, v12

    check-cast v19, Ljava/lang/String;

    .line 1010
    .local v19, "accept":Ljava/lang/String;
    const-string/jumbo v12, "root/msg/reject_btn"

    invoke-interface {v6, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    move-object/from16 v20, v12

    check-cast v20, Ljava/lang/String;

    .line 1011
    .local v20, "reject":Ljava/lang/String;
    iget-object v12, v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v12, v12, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v12}, Lcom/sec/internal/ims/config/PowerController;->release()V

    .line 1012
    iget-object v12, v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v12, v12, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mDialog:Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;

    iget-object v13, v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget v15, v13, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mPhoneId:I

    move-object v13, v11

    move-object/from16 v14, v18

    move/from16 v17, v15

    move-object/from16 v15, v19

    move-object/from16 v16, v20

    invoke-interface/range {v12 .. v17}, Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;->getAcceptReject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v1

    .line 1013
    iget-object v12, v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v12, v12, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v12}, Lcom/sec/internal/ims/config/PowerController;->lock()V

    .line 1014
    .end local v11    # "title":Ljava/lang/String;
    .end local v18    # "message":Ljava/lang/String;
    .end local v19    # "accept":Ljava/lang/String;
    .end local v20    # "reject":Ljava/lang/String;
    goto :goto_0

    .line 1015
    :cond_2
    sget-object v11, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->LOG_TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "MSG characteristic is missing required parameters. msg.size()="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v6}, Ljava/util/Map;->size()I

    move-result v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1021
    :goto_0
    const/4 v11, 0x0

    if-nez v1, :cond_3

    .line 1022
    iget-object v12, v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    sget-object v13, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v12, v13, v7}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    .line 1023
    const/4 v2, 0x0

    goto :goto_4

    .line 1026
    :cond_3
    sget-object v12, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->NONE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    if-eq v3, v12, :cond_4

    move-object v12, v3

    goto :goto_1

    :cond_4
    iget-object v12, v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v13, v12, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v13}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v13

    invoke-virtual {v12, v13}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getOpMode(Ljava/util/Map;)Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v12

    .line 1028
    .local v12, "opMode":Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;
    :goto_1
    const/4 v13, 0x2

    new-array v13, v13, [Lcom/sec/internal/ims/util/Mno;

    sget-object v14, Lcom/sec/internal/ims/util/Mno;->SWISSCOM:Lcom/sec/internal/ims/util/Mno;

    aput-object v14, v13, v11

    const/4 v14, 0x1

    sget-object v15, Lcom/sec/internal/ims/util/Mno;->MTS_RUSSIA:Lcom/sec/internal/ims/util/Mno;

    aput-object v15, v13, v14

    invoke-virtual {v5, v13}, Lcom/sec/internal/ims/util/Mno;->isOneOf([Lcom/sec/internal/ims/util/Mno;)Z

    move-result v13

    .line 1029
    .local v13, "isMnoRequirement":Z
    if-eqz v13, :cond_6

    .line 1030
    iget-object v14, v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v15, v14, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v15}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v15

    invoke-static {v15}, Lcom/sec/internal/ims/config/util/WorkflowHelper;->isFullUpConfig(Ljava/util/Map;)Z

    move-result v15

    if-eqz v15, :cond_5

    .line 1031
    iget-object v15, v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v15, v15, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v15}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v15

    goto :goto_2

    :cond_5
    move-object v15, v7

    .line 1030
    :goto_2
    invoke-virtual {v14, v12, v15}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    goto :goto_3

    .line 1033
    :cond_6
    iget-object v14, v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v15, v14, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v15}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v15

    invoke-virtual {v14, v15}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getOpMode(Ljava/util/Map;)Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v15

    iget-object v7, v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    iget-object v7, v7, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v7}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v7

    invoke-virtual {v14, v15, v7}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    .line 1035
    :goto_3
    const/4 v2, 0x1

    .line 1038
    .end local v12    # "opMode":Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;
    .end local v13    # "isMnoRequirement":Z
    :goto_4
    iget-object v7, v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    invoke-virtual {v7}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getOpMode()Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v7

    sget-object v12, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->ACTIVE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    if-ne v7, v12, :cond_7

    .line 1039
    iget-object v7, v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    invoke-virtual {v7}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->getValidity()I

    move-result v12

    invoke-virtual {v7, v12}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setValidityTimer(I)V

    .line 1041
    :cond_7
    iget-object v7, v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    invoke-virtual {v7, v11}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setMsisdnSkipCount(I)V

    .line 1042
    iget-object v7, v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    invoke-virtual {v7, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;->setTcUserAccept(I)V

    .line 1043
    new-instance v7, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Finish;

    iget-object v11, v0, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    const/4 v12, 0x0

    invoke-direct {v7, v11, v12}, Lcom/sec/internal/ims/config/workflow/WorkflowUp$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowUp;Lcom/sec/internal/ims/config/workflow/WorkflowUp$1;)V

    return-object v7
.end method
