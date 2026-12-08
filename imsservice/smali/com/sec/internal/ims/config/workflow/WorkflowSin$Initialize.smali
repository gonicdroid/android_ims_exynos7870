.class Lcom/sec/internal/ims/config/workflow/WorkflowSin$Initialize;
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
    name = "Initialize"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;)V
    .locals 0

    .line 88
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowSin;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;

    .line 88
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Initialize;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;)V

    return-void
.end method


# virtual methods
.method public run()Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 91
    const/4 v0, 0x0

    .line 92
    .local v0, "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->initUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/config/SharedInfo;->setUrl(Ljava/lang/String;)V

    .line 93
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->clearCookie()V

    .line 95
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-boolean v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mStartForce:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v1, v2, :cond_0

    .line 96
    new-instance v1, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttp;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttp;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;)V

    move-object v0, v1

    goto :goto_0

    .line 98
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;->$SwitchMap$com$sec$internal$ims$config$workflow$WorkflowBase$OpMode:[I

    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->getOpMode()Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->ordinal()I

    move-result v4

    aget v1, v1, v4

    if-eq v1, v2, :cond_2

    const/4 v2, 0x2

    if-eq v1, v2, :cond_2

    const/4 v2, 0x3

    if-eq v1, v2, :cond_2

    const/4 v2, 0x4

    if-eq v1, v2, :cond_1

    const/4 v2, 0x5

    if-eq v1, v2, :cond_1

    goto :goto_0

    .line 107
    :cond_1
    new-instance v1, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Finish;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;)V

    move-object v0, v1

    goto :goto_0

    .line 102
    :cond_2
    new-instance v1, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttp;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttp;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;)V

    move-object v0, v1

    .line 103
    nop

    .line 112
    :goto_0
    instance-of v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttp;

    if-eqz v1, :cond_3

    .line 113
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-boolean v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mMobileNetwork:Z

    if-nez v1, :cond_3

    .line 114
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->access$300()Ljava/lang/String;

    move-result-object v1

    const-string v2, "now use wifi. try non-ps step directly."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 115
    new-instance v1, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;)V

    move-object v0, v1

    .line 119
    :cond_3
    return-object v0
.end method
