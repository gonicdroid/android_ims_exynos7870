.class Lcom/sec/internal/ims/config/workflow/WorkflowSec$6;
.super Lcom/sec/internal/ims/config/workflow/WorkflowBase$Authorize;
.source "WorkflowSec.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowSec;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    .line 591
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$6;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$Authorize;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowBase;)V

    return-void
.end method


# virtual methods
.method protected getOtp()Ljava/lang/String;
    .locals 5

    .line 600
    const/4 v0, 0x0

    .line 601
    .local v0, "otp":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$6;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->getSmsType()Ljava/lang/String;

    move-result-object v1

    .line 603
    .local v1, "otpSmsType":Ljava/lang/String;
    const-string/jumbo v2, "text"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 604
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$6;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    invoke-static {v2}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->access$300(Lcom/sec/internal/ims/config/workflow/WorkflowSec;)I

    move-result v2

    const/4 v3, 0x1

    if-ge v2, v3, :cond_1

    .line 605
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$6;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    invoke-static {v2}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->access$308(Lcom/sec/internal/ims/config/workflow/WorkflowSec;)I

    .line 606
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$6;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v2}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getOtp()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 608
    :cond_0
    const-string v2, "binary"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 609
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$6;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    invoke-static {v2}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->access$400(Lcom/sec/internal/ims/config/workflow/WorkflowSec;)I

    move-result v2

    const/4 v3, 0x3

    if-ge v2, v3, :cond_1

    .line 610
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$6;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    invoke-static {v2}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->access$408(Lcom/sec/internal/ims/config/workflow/WorkflowSec;)I

    .line 611
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSec$6;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v2}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getPortOtp()Ljava/lang/String;

    move-result-object v0

    .line 615
    :cond_1
    :goto_0
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "otp: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 616
    return-object v0
.end method

.method public run()Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 594
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowSec;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Authorize:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 595
    invoke-super {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$Authorize;->run()Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v0

    return-object v0
.end method
