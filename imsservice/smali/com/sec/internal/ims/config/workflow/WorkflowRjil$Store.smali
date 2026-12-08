.class Lcom/sec/internal/ims/config/workflow/WorkflowRjil$Store;
.super Ljava/lang/Object;
.source "WorkflowRjil.java"

# interfaces
.implements Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/workflow/WorkflowRjil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Store"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowRjil;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowRjil;)V
    .locals 0

    .line 360
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowRjil;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowRjil;Lcom/sec/internal/ims/config/workflow/WorkflowRjil$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowRjil;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/workflow/WorkflowRjil$1;

    .line 360
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$Store;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowRjil;)V

    return-void
.end method


# virtual methods
.method public run()Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 363
    const/4 v0, 0x1

    .line 364
    .local v0, "userAccept":Z
    const/4 v1, -0x1

    .line 365
    .local v1, "tcpopupinput":I
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowRjil;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/workflow/WorkflowRjil;->getVersion()I

    move-result v2

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowRjil;

    iget-object v4, v3, Lcom/sec/internal/ims/config/workflow/WorkflowRjil;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowRjil;->getVersion(Ljava/util/Map;)I

    move-result v3

    if-eq v2, v3, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 367
    .local v2, "versionChange":Z
    :goto_0
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowRjil;

    iget-object v4, v3, Lcom/sec/internal/ims/config/workflow/WorkflowRjil;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowRjil;->getUserMessage(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v3

    .line 368
    .local v3, "msg":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v4

    const/4 v5, 0x4

    if-ne v4, v5, :cond_2

    .line 369
    if-nez v2, :cond_1

    .line 370
    sget-object v4, Lcom/sec/internal/ims/config/workflow/WorkflowRjil;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v5, "version is same. no dialog"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 372
    :cond_1
    const-string/jumbo v4, "root/msg/title"

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 373
    .local v4, "title":Ljava/lang/String;
    const-string/jumbo v5, "root/msg/message"

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 374
    .local v5, "message":Ljava/lang/String;
    const-string/jumbo v6, "root/msg/accept_btn"

    invoke-interface {v3, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 375
    .local v6, "accept":Ljava/lang/String;
    const-string/jumbo v7, "root/msg/reject_btn"

    invoke-interface {v3, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 376
    .local v7, "reject":Ljava/lang/String;
    iget-object v8, p0, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowRjil;

    iget-object v8, v8, Lcom/sec/internal/ims/config/workflow/WorkflowRjil;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v8}, Lcom/sec/internal/ims/config/PowerController;->release()V

    .line 377
    iget-object v8, p0, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowRjil;

    iget-object v8, v8, Lcom/sec/internal/ims/config/workflow/WorkflowRjil;->mDialog:Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;

    invoke-interface {v8, v4, v5, v6, v7}, Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;->getAcceptReject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 378
    iget-object v8, p0, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowRjil;

    iget-object v8, v8, Lcom/sec/internal/ims/config/workflow/WorkflowRjil;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v8}, Lcom/sec/internal/ims/config/PowerController;->lock()V

    .line 382
    .end local v4    # "title":Ljava/lang/String;
    .end local v5    # "message":Ljava/lang/String;
    .end local v6    # "accept":Ljava/lang/String;
    .end local v7    # "reject":Ljava/lang/String;
    :cond_2
    :goto_1
    const/4 v4, 0x0

    if-nez v0, :cond_3

    .line 383
    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowRjil;

    sget-object v6, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v5, v6, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowRjil;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    .line 384
    const/4 v1, 0x0

    goto :goto_2

    .line 386
    :cond_3
    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowRjil;

    iget-object v6, v5, Lcom/sec/internal/ims/config/workflow/WorkflowRjil;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v6}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/config/workflow/WorkflowRjil;->getOpMode(Ljava/util/Map;)Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v6

    iget-object v7, p0, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowRjil;

    iget-object v7, v7, Lcom/sec/internal/ims/config/workflow/WorkflowRjil;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v7}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lcom/sec/internal/ims/config/workflow/WorkflowRjil;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    .line 387
    const/4 v1, 0x1

    .line 390
    :goto_2
    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowRjil;

    invoke-virtual {v5}, Lcom/sec/internal/ims/config/workflow/WorkflowRjil;->getOpMode()Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v5

    sget-object v6, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->ACTIVE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    if-ne v5, v6, :cond_4

    .line 391
    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowRjil;

    invoke-virtual {v5}, Lcom/sec/internal/ims/config/workflow/WorkflowRjil;->getValidity()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/config/workflow/WorkflowRjil;->setValidityTimer(I)V

    .line 393
    :cond_4
    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowRjil;

    invoke-virtual {v5, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowRjil;->setTcUserAccept(I)V

    .line 394
    new-instance v5, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$Finish;

    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowRjil;

    invoke-direct {v5, v6, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowRjil;Lcom/sec/internal/ims/config/workflow/WorkflowRjil$1;)V

    return-object v5
.end method
