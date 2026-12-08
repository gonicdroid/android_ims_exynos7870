.class Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$Initialize;
.super Ljava/lang/Object;
.source "WorkflowCmcc.java"

# interfaces
.implements Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Initialize"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;)V
    .locals 0

    .line 104
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$1;

    .line 104
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$Initialize;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;)V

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

    .line 107
    const/4 v0, 0x0

    .line 108
    .local v0, "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget-boolean v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mHttpRedirect:Z

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    .line 109
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/SharedInfo;->getUrl()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    .line 110
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->initUrl()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/config/SharedInfo;->setUrl(Ljava/lang/String;)V

    .line 112
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    const/4 v3, 0x0

    iput-boolean v3, v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mHttpRedirect:Z

    goto :goto_0

    .line 114
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->initUrl()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/config/SharedInfo;->setUrl(Ljava/lang/String;)V

    .line 116
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->clearCookie()V

    .line 118
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget-boolean v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mStartForce:Z

    const/4 v3, 0x0

    if-ne v1, v2, :cond_2

    .line 119
    new-instance v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttp;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttp;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$1;)V

    move-object v0, v1

    goto :goto_1

    .line 121
    :cond_2
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$1;->$SwitchMap$com$sec$internal$ims$config$workflow$WorkflowBase$OpMode:[I

    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->getOpMode()Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->ordinal()I

    move-result v4

    aget v1, v1, v4

    if-eq v1, v2, :cond_4

    const/4 v2, 0x2

    if-eq v1, v2, :cond_4

    const/4 v2, 0x3

    if-eq v1, v2, :cond_4

    const/4 v2, 0x4

    if-eq v1, v2, :cond_3

    const/4 v2, 0x5

    if-eq v1, v2, :cond_3

    goto :goto_1

    .line 130
    :cond_3
    new-instance v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$Finish;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$1;)V

    move-object v0, v1

    goto :goto_1

    .line 125
    :cond_4
    new-instance v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttp;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttp;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$1;)V

    move-object v0, v1

    .line 126
    nop

    .line 135
    :goto_1
    instance-of v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttp;

    if-eqz v1, :cond_5

    .line 136
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    iget-boolean v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->mMobileNetwork:Z

    if-nez v1, :cond_5

    .line 137
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;->access$300()Ljava/lang/String;

    move-result-object v1

    const-string v2, "now use wifi. try non-ps step directly."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    new-instance v1, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$FetchHttps;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;Lcom/sec/internal/ims/config/workflow/WorkflowCmcc$1;)V

    move-object v0, v1

    .line 142
    :cond_5
    return-object v0
.end method
