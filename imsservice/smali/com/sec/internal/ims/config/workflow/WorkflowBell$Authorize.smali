.class Lcom/sec/internal/ims/config/workflow/WorkflowBell$Authorize;
.super Ljava/lang/Object;
.source "WorkflowBell.java"

# interfaces
.implements Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/workflow/WorkflowBell;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Authorize"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBell;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowBell;)V
    .locals 0

    .line 242
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBell$Authorize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBell;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowBell;Lcom/sec/internal/ims/config/workflow/WorkflowBell$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowBell;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/workflow/WorkflowBell$1;

    .line 242
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBell$Authorize;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowBell;)V

    return-void
.end method


# virtual methods
.method public run()Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 245
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowBell;->LOG_TAG:Ljava/lang/String;

    const-string v1, "get OTP & save it to shared info"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 246
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBell$Authorize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBell;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBell;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/PowerController;->release()V

    .line 248
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBell$Authorize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBell;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBell;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getOtp()Ljava/lang/String;

    move-result-object v0

    .line 249
    .local v0, "otp":Ljava/lang/String;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 250
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBell$Authorize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBell;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowBell;->setValidityTimer(I)V

    .line 251
    new-instance v2, Lcom/sec/internal/ims/config/workflow/WorkflowBell$Finish;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBell$Authorize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBell;

    invoke-direct {v2, v3, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowBell$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowBell;Lcom/sec/internal/ims/config/workflow/WorkflowBell$1;)V

    return-object v2

    .line 253
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBell$Authorize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBell;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowBell;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/config/SharedInfo;->setOtp(Ljava/lang/String;)V

    .line 254
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBell$Authorize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBell;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowBell;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/PowerController;->lock()V

    .line 255
    new-instance v2, Lcom/sec/internal/ims/config/workflow/WorkflowBell$FetchOtp;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBell$Authorize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBell;

    invoke-direct {v2, v3, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowBell$FetchOtp;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowBell;Lcom/sec/internal/ims/config/workflow/WorkflowBell$1;)V

    return-object v2
.end method
