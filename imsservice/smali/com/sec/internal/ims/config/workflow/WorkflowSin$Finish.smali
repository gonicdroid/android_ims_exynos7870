.class Lcom/sec/internal/ims/config/workflow/WorkflowSin$Finish;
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
    name = "Finish"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;)V
    .locals 0

    .line 334
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Finish;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowSin;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;

    .line 334
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;)V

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

    .line 337
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Finish;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 338
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Finish;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getStatusCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->setLastErrorCode(I)V

    .line 340
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->access$300()Ljava/lang/String;

    move-result-object v0

    const-string v1, "all workflow finished"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 341
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Finish;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    new-instance v8, Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v2, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Finish;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v3, v1, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mRcsProfile:Ljava/lang/String;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Finish;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v4, v1, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mRcsVersion:Ljava/lang/String;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Finish;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v5, v1, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mClientVersion:Ljava/lang/String;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Finish;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v6, v1, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mRcsProvisioningVersion:Ljava/lang/String;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Finish;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v7, v1, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mRcsAppList:Ljava/util/List;

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Lcom/sec/internal/ims/config/SharedInfo;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    iput-object v8, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    .line 343
    const/4 v0, 0x0

    return-object v0
.end method
