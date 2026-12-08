.class Lcom/sec/internal/ims/config/workflow/WorkflowSin$Authorize;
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
    name = "Authorize"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;)V
    .locals 0

    .line 247
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Authorize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowSin;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;

    .line 247
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Authorize;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;)V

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

    .line 250
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->access$300()Ljava/lang/String;

    move-result-object v0

    const-string v1, "get OTP & save it to shared info"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 251
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Authorize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/PowerController;->release()V

    .line 253
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Authorize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getOtp()Ljava/lang/String;

    move-result-object v0

    .line 254
    .local v0, "otp":Ljava/lang/String;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 255
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Authorize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->setValidityTimer(I)V

    .line 256
    new-instance v2, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Finish;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Authorize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-direct {v2, v3, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;)V

    return-object v2

    .line 258
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Authorize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/config/SharedInfo;->setOtp(Ljava/lang/String;)V

    .line 259
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Authorize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    iget-object v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/PowerController;->lock()V

    .line 260
    new-instance v2, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchOtp;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Authorize;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-direct {v2, v3, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchOtp;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;)V

    return-object v2
.end method
