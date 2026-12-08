.class Lcom/sec/internal/ims/config/workflow/WorkflowTce$Initialize;
.super Ljava/lang/Object;
.source "WorkflowTce.java"

# interfaces
.implements Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/workflow/WorkflowTce;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Initialize"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowTce;)V
    .locals 0

    .line 648
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowTce;Lcom/sec/internal/ims/config/workflow/WorkflowTce$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowTce;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/workflow/WorkflowTce$1;

    .line 648
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Initialize;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowTce;)V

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

    .line 651
    const/4 v0, 0x0

    .line 653
    .local v0, "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->initUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/config/SharedInfo;->setUrl(Ljava/lang/String;)V

    .line 654
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->clearCookie()V

    .line 655
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-boolean v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mStartForce:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v1, v2, :cond_0

    .line 656
    new-instance v1, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttp;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttp;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowTce;Lcom/sec/internal/ims/config/workflow/WorkflowTce$1;)V

    move-object v0, v1

    goto :goto_0

    .line 658
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowTce$1;->$SwitchMap$com$sec$internal$ims$config$workflow$WorkflowBase$OpMode:[I

    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->getOpMode()Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->ordinal()I

    move-result v4

    aget v1, v1, v4

    if-eq v1, v2, :cond_2

    const/4 v2, 0x2

    if-eq v1, v2, :cond_2

    const/4 v2, 0x3

    if-eq v1, v2, :cond_1

    const/4 v2, 0x4

    if-eq v1, v2, :cond_1

    const/4 v2, 0x5

    if-eq v1, v2, :cond_2

    goto :goto_0

    .line 667
    :cond_1
    new-instance v1, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Finish;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowTce;Lcom/sec/internal/ims/config/workflow/WorkflowTce$1;)V

    move-object v0, v1

    goto :goto_0

    .line 662
    :cond_2
    new-instance v1, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttp;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttp;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowTce;Lcom/sec/internal/ims/config/workflow/WorkflowTce$1;)V

    move-object v0, v1

    .line 663
    nop

    .line 671
    :goto_0
    instance-of v1, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttp;

    if-eqz v1, :cond_3

    .line 672
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-boolean v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mMobileNetwork:Z

    if-nez v1, :cond_3

    .line 673
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->LOG_TAG:Ljava/lang/String;

    const-string v2, "mMobileNetwork: false, try FetchHttps step"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 674
    new-instance v1, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Initialize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchHttps;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowTce;Lcom/sec/internal/ims/config/workflow/WorkflowTce$1;)V

    move-object v0, v1

    .line 677
    :cond_3
    return-object v0
.end method
