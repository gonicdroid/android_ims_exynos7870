.class Lcom/sec/internal/ims/config/workflow/WorkflowBell$Store;
.super Ljava/lang/Object;
.source "WorkflowBell.java"

# interfaces
.implements Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/workflow/WorkflowBell;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Store"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBell;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowBell;)V
    .locals 0

    .line 287
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBell$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBell;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowBell;Lcom/sec/internal/ims/config/workflow/WorkflowBell$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowBell;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/workflow/WorkflowBell$1;

    .line 287
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBell$Store;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowBell;)V

    return-void
.end method


# virtual methods
.method public run()Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 290
    const/4 v0, 0x1

    .line 292
    .local v0, "userAccept":Z
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBell$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBell;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowBell;->getVersion()I

    move-result v1

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBell$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBell;

    iget-object v3, v2, Lcom/sec/internal/ims/config/workflow/WorkflowBell;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowBell;->getVersion(Ljava/util/Map;)I

    move-result v2

    if-eq v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 294
    .local v1, "versionChange":Z
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBell$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBell;

    iget-object v3, v2, Lcom/sec/internal/ims/config/workflow/WorkflowBell;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowBell;->getUserMessage(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v2

    .line 295
    .local v2, "msg":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v3

    const/4 v4, 0x4

    if-ne v3, v4, :cond_2

    .line 296
    if-nez v1, :cond_1

    .line 297
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowBell;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "version is same. no dialog"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 299
    :cond_1
    const-string/jumbo v3, "root/msg/title"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 300
    .local v3, "title":Ljava/lang/String;
    const-string/jumbo v4, "root/msg/message"

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 301
    .local v4, "message":Ljava/lang/String;
    const-string/jumbo v5, "root/msg/accept_btn"

    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 302
    .local v5, "accept":Ljava/lang/String;
    const-string/jumbo v6, "root/msg/reject_btn"

    invoke-interface {v2, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 303
    .local v6, "reject":Ljava/lang/String;
    iget-object v7, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBell$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBell;

    iget-object v7, v7, Lcom/sec/internal/ims/config/workflow/WorkflowBell;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v7}, Lcom/sec/internal/ims/config/PowerController;->release()V

    .line 304
    iget-object v7, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBell$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBell;

    iget-object v7, v7, Lcom/sec/internal/ims/config/workflow/WorkflowBell;->mDialog:Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;

    invoke-interface {v7, v3, v4, v5, v6}, Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;->getAcceptReject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 305
    iget-object v7, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBell$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBell;

    iget-object v7, v7, Lcom/sec/internal/ims/config/workflow/WorkflowBell;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v7}, Lcom/sec/internal/ims/config/PowerController;->lock()V

    .line 309
    .end local v3    # "title":Ljava/lang/String;
    .end local v4    # "message":Ljava/lang/String;
    .end local v5    # "accept":Ljava/lang/String;
    .end local v6    # "reject":Ljava/lang/String;
    :cond_2
    :goto_1
    const/4 v3, 0x0

    if-nez v0, :cond_3

    .line 310
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBell$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBell;

    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v4, v5, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowBell;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    goto :goto_2

    .line 312
    :cond_3
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBell$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBell;

    iget-object v5, v4, Lcom/sec/internal/ims/config/workflow/WorkflowBell;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v5}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowBell;->getOpMode(Ljava/util/Map;)Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v5

    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBell$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBell;

    iget-object v6, v6, Lcom/sec/internal/ims/config/workflow/WorkflowBell;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v6}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lcom/sec/internal/ims/config/workflow/WorkflowBell;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    .line 315
    :goto_2
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBell$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBell;

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/workflow/WorkflowBell;->getOpMode()Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->ACTIVE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    if-ne v4, v5, :cond_4

    .line 316
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBell$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBell;

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/workflow/WorkflowBell;->getValidity()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowBell;->setValidityTimer(I)V

    .line 318
    :cond_4
    new-instance v4, Lcom/sec/internal/ims/config/workflow/WorkflowBell$Finish;

    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBell$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBell;

    invoke-direct {v4, v5, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowBell$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowBell;Lcom/sec/internal/ims/config/workflow/WorkflowBell$1;)V

    return-object v4
.end method
