.class Lcom/sec/internal/ims/config/workflow/WorkflowTce$Authorize;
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
    name = "Authorize"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowTce;)V
    .locals 0

    .line 817
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Authorize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowTce;Lcom/sec/internal/ims/config/workflow/WorkflowTce$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowTce;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/workflow/WorkflowTce$1;

    .line 817
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Authorize;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowTce;)V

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

    .line 820
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Authorize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/PowerController;->release()V

    .line 821
    const/4 v0, 0x0

    .line 822
    .local v0, "otp":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Authorize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v1}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getExistingOtp()Ljava/lang/String;

    move-result-object v0

    .line 823
    if-nez v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Authorize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mAuthTryCount:I

    const/4 v2, 0x1

    if-ge v1, v2, :cond_0

    .line 824
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Authorize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget v3, v1, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mAuthTryCount:I

    add-int/2addr v3, v2

    iput v3, v1, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mAuthTryCount:I

    .line 825
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Authorize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v1}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getOtp()Ljava/lang/String;

    move-result-object v0

    .line 828
    :cond_0
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 829
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "otp: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 830
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Authorize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/config/SharedInfo;->setOtp(Ljava/lang/String;)V

    .line 831
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Authorize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/PowerController;->lock()V

    .line 832
    new-instance v2, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchOtp;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Authorize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-direct {v2, v3, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowTce$FetchOtp;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowTce;Lcom/sec/internal/ims/config/workflow/WorkflowTce$1;)V

    return-object v2

    .line 834
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowTce;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "otp: null, go to finish state"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 835
    new-instance v2, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Finish;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Authorize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    invoke-direct {v2, v3, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowTce$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowTce;Lcom/sec/internal/ims/config/workflow/WorkflowTce$1;)V

    return-object v2
.end method
