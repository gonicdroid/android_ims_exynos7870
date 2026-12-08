.class Lcom/sec/internal/ims/config/workflow/WorkflowRjil$Initialize;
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
    name = "Initialize"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowRjil;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowRjil;)V
    .locals 0

    .line 131
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowRjil;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowRjil;Lcom/sec/internal/ims/config/workflow/WorkflowRjil$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowRjil;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/workflow/WorkflowRjil$1;

    .line 131
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$Initialize;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowRjil;)V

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

    .line 134
    const/4 v0, 0x0

    .line 135
    .local v0, "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowRjil;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowRjil;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowRjil;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/workflow/WorkflowRjil;->initUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/config/SharedInfo;->setUrl(Ljava/lang/String;)V

    .line 136
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowRjil;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowRjil;->clearCookie()V

    .line 138
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowRjil;

    iget-boolean v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowRjil;->mStartForce:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v1, v2, :cond_0

    .line 139
    new-instance v1, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$FetchHttp;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowRjil;

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$FetchHttp;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowRjil;Lcom/sec/internal/ims/config/workflow/WorkflowRjil$1;)V

    move-object v0, v1

    goto :goto_0

    .line 141
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$1;->$SwitchMap$com$sec$internal$ims$config$workflow$WorkflowBase$OpMode:[I

    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowRjil;

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/workflow/WorkflowRjil;->getOpMode()Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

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

    .line 150
    :cond_1
    new-instance v1, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$Finish;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowRjil;

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowRjil;Lcom/sec/internal/ims/config/workflow/WorkflowRjil$1;)V

    move-object v0, v1

    goto :goto_0

    .line 145
    :cond_2
    new-instance v1, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$FetchHttp;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowRjil;

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$FetchHttp;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowRjil;Lcom/sec/internal/ims/config/workflow/WorkflowRjil$1;)V

    move-object v0, v1

    .line 146
    nop

    .line 155
    :goto_0
    instance-of v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$FetchHttp;

    if-eqz v1, :cond_3

    .line 156
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowRjil;

    iget-boolean v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowRjil;->mMobileNetwork:Z

    if-nez v1, :cond_3

    .line 157
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowRjil;->LOG_TAG:Ljava/lang/String;

    const-string v2, "now use wifi. try non-ps step directly."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 158
    new-instance v1, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$FetchHttps;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowRjil;

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowRjil$FetchHttps;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowRjil;Lcom/sec/internal/ims/config/workflow/WorkflowRjil$1;)V

    move-object v0, v1

    .line 162
    :cond_3
    return-object v0
.end method
