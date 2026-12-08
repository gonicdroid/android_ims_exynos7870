.class Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard$Store;
.super Ljava/lang/Object;
.source "WorkflowLocalFilefromSDcard.java"

# interfaces
.implements Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Store"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;)V
    .locals 0

    .line 206
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard$1;

    .line 206
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard$Store;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;)V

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

    .line 209
    const/4 v0, 0x1

    .line 210
    .local v0, "userAccept":Z
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;->getVersion()I

    move-result v1

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;

    iget-object v3, v2, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;->getVersion(Ljava/util/Map;)I

    move-result v2

    const/4 v3, 0x1

    if-eq v1, v2, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 212
    .local v1, "versionChange":Z
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;

    iget-object v4, v2, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;->getUserMessage(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v2

    .line 213
    .local v2, "msg":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v4

    const/4 v5, 0x4

    if-ne v4, v5, :cond_2

    .line 214
    if-nez v1, :cond_1

    .line 215
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;->access$100()Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v5, "version is same. no dialog"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 217
    :cond_1
    const-string/jumbo v4, "root/msg/title"

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 218
    .local v4, "title":Ljava/lang/String;
    const-string/jumbo v5, "root/msg/message"

    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 219
    .local v5, "message":Ljava/lang/String;
    const-string/jumbo v6, "root/msg/accept_btn"

    invoke-interface {v2, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 220
    .local v6, "accept":Ljava/lang/String;
    const-string/jumbo v7, "root/msg/reject_btn"

    invoke-interface {v2, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 221
    .local v7, "reject":Ljava/lang/String;
    iget-object v8, p0, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;

    iget-object v8, v8, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v8}, Lcom/sec/internal/ims/config/PowerController;->release()V

    .line 222
    iget-object v8, p0, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;

    iget-object v8, v8, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;->mDialog:Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;

    invoke-interface {v8, v4, v5, v6, v7}, Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;->getAcceptReject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 223
    iget-object v8, p0, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;

    iget-object v8, v8, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v8}, Lcom/sec/internal/ims/config/PowerController;->lock()V

    .line 227
    .end local v4    # "title":Ljava/lang/String;
    .end local v5    # "message":Ljava/lang/String;
    .end local v6    # "accept":Ljava/lang/String;
    .end local v7    # "reject":Ljava/lang/String;
    :cond_2
    :goto_1
    const/4 v4, 0x0

    if-nez v0, :cond_3

    .line 228
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;

    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DISABLE:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v3, v5, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    goto :goto_2

    .line 230
    :cond_3
    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;

    iput-boolean v3, v5, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;->mStartForce:Z

    .line 231
    iget-object v3, v5, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v3

    invoke-virtual {v5, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;->getOpMode(Ljava/util/Map;)Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v3

    iget-object v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;

    iget-object v6, v6, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v6}, Lcom/sec/internal/ims/config/SharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    .line 234
    :goto_2
    new-instance v3, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard$Finish;

    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard$Store;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;

    invoke-direct {v3, v5, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard$1;)V

    return-object v3
.end method
