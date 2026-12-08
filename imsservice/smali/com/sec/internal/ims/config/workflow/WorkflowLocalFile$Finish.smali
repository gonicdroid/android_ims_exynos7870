.class Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile$Finish;
.super Ljava/lang/Object;
.source "WorkflowLocalFile.java"

# interfaces
.implements Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Finish"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;)V
    .locals 0

    .line 232
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile$Finish;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile$1;

    .line 232
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;)V

    return-void
.end method


# virtual methods
.method public run()Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 235
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile$Finish;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;

    iget v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;->mLastErrorCodeNonRemote:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;->setLastErrorCode(I)V

    .line 236
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "all workflow finished"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 237
    const/4 v0, 0x0

    return-object v0
.end method
