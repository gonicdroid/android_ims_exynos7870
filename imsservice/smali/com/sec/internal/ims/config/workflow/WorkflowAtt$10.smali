.class Lcom/sec/internal/ims/config/workflow/WorkflowAtt$10;
.super Lcom/sec/internal/ims/config/workflow/WorkflowBase$Finish;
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

    .line 480
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$10;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowAtt;

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowBase;)V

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

    .line 483
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$10;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowAtt;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->getVersion()I

    move-result v0

    .line 484
    .local v0, "currentVersion":I
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Finish: currentVersion="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 486
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$10;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowAtt;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 487
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$10;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowAtt;

    iget-object v2, v1, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getStatusCode()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->setLastErrorCode(I)V

    .line 489
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$10;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowAtt;

    new-instance v9, Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v3, v1, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$10;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowAtt;

    iget-object v4, v2, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mRcsProfile:Ljava/lang/String;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$10;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowAtt;

    iget-object v5, v2, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mRcsVersion:Ljava/lang/String;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$10;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowAtt;

    iget-object v6, v2, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mClientVersion:Ljava/lang/String;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$10;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowAtt;

    iget-object v7, v2, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mRcsProvisioningVersion:Ljava/lang/String;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$10;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowAtt;

    iget-object v8, v2, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mRcsAppList:Ljava/util/List;

    move-object v2, v9

    invoke-direct/range {v2 .. v8}, Lcom/sec/internal/ims/config/SharedInfo;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    iput-object v9, v1, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    .line 492
    if-gtz v0, :cond_1

    .line 493
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$10;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowAtt;

    invoke-static {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->access$600(Lcom/sec/internal/ims/config/workflow/WorkflowAtt;)V

    .line 496
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$10;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowAtt;

    sget-object v2, Lcom/sec/internal/ims/config/ConfigContract$BUILD;->TERMINAL_SW_VERSION:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->setLastSwVersion(Ljava/lang/String;)V

    .line 498
    const/4 v1, 0x0

    return-object v1
.end method
