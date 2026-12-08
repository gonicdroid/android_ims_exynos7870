.class Lcom/sec/internal/ims/config/workflow/WorkflowSin$Store;
.super Ljava/lang/Object;
.source "WorkflowSin.java"

# interfaces
.implements Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/workflow/WorkflowSin;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Store"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;)V
    .locals 0

    .line 292
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowSin;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;

    .line 292
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Store;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;)V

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

    .line 295
    const/4 v0, 0x1

    .line 296
    .local v0, "userAccept":Z
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/SharedInfo;->getUserMsisdn()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 297
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v3, v1, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->getVersion(Ljava/util/Map;)I

    move-result v1

    if-nez v1, :cond_0

    .line 298
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->access$300()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v3, "version is 0. need to be retry"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 299
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    const/16 v3, 0x12c

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->setValidityTimer(I)V

    .line 300
    new-instance v1, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Finish;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-direct {v1, v3, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;)V

    return-object v1

    .line 303
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->getVersion()I

    move-result v1

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v4, v3, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->getVersion(Ljava/util/Map;)I

    move-result v3

    const/4 v4, 0x0

    if-eq v1, v3, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    move v1, v4

    .line 305
    .local v1, "versionChange":Z
    :goto_0
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v5, v3, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v5}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->getUserMessage(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v3

    .line 306
    .local v3, "msg":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v5

    const/4 v6, 0x4

    if-ne v5, v6, :cond_3

    .line 307
    if-nez v1, :cond_2

    .line 308
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->access$300()Ljava/lang/String;

    move-result-object v5

    const-string/jumbo v6, "version is same. no dialog"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 310
    :cond_2
    const-string/jumbo v5, "root/msg/title"

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 311
    .local v5, "title":Ljava/lang/String;
    const-string/jumbo v6, "root/msg/message"

    invoke-interface {v3, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 312
    .local v6, "message":Ljava/lang/String;
    const-string/jumbo v7, "root/msg/accept_btn"

    invoke-interface {v3, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 313
    .local v7, "accept":Ljava/lang/String;
    const-string/jumbo v8, "root/msg/reject_btn"

    invoke-interface {v3, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 314
    .local v8, "reject":Ljava/lang/String;
    iget-object v9, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v9, v9, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v9}, Lcom/sec/internal/ims/config/PowerController;->release()V

    .line 315
    iget-object v9, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v9, v9, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mDialog:Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;

    invoke-interface {v9, v5, v6, v7, v8}, Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;->getAcceptReject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 316
    iget-object v9, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v9, v9, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v9}, Lcom/sec/internal/ims/config/PowerController;->lock()V

    .line 320
    .end local v5    # "title":Ljava/lang/String;
    .end local v6    # "message":Ljava/lang/String;
    .end local v7    # "accept":Ljava/lang/String;
    .end local v8    # "reject":Ljava/lang/String;
    :cond_3
    :goto_1
    if-nez v0, :cond_4

    .line 321
    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    sget-object v6, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE_TEMPORARY:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v5, v6, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    .line 322
    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->enableRcs(Z)V

    goto :goto_2

    .line 324
    :cond_4
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v5, v4, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v5}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->getOpMode(Ljava/util/Map;)Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v5

    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v6, v6, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v6}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    .line 327
    :goto_2
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->getOpMode()Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->ACTIVE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    if-ne v4, v5, :cond_5

    .line 328
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->getValidity()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->setValidityTimer(I)V

    .line 330
    :cond_5
    new-instance v4, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Finish;

    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-direct {v4, v5, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;)V

    return-object v4
.end method
