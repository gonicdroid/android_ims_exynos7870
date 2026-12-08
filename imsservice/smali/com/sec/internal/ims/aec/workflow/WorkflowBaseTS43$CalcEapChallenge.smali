.class Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$CalcEapChallenge;
.super Ljava/lang/Object;
.source "WorkflowBaseTS43.java"

# interfaces
.implements Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$Workflow;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CalcEapChallenge"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;)V
    .locals 0

    .line 170
    iput-object p1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$CalcEapChallenge;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;
    .param p2, "x1"    # Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$1;

    .line 170
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$CalcEapChallenge;-><init>(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;)V

    return-void
.end method


# virtual methods
.method public run()Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$Workflow;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 173
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$CalcEapChallenge;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    invoke-static {v0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->access$300(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$CalcEapChallenge;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    iget v2, v2, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mTryCnt:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "] move to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$CalcEapChallenge;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    iget v2, v2, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mPhoneId:I

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 175
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$CalcEapChallenge;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    invoke-virtual {v0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    .line 176
    .local v0, "replyTo":Landroid/os/Message;
    const/16 v1, 0x3ed

    iput v1, v0, Landroid/os/Message;->what:I

    .line 177
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$CalcEapChallenge;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    iget-object v1, v1, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mCalcEapAka:Lcom/sec/internal/ims/aec/util/CalcEapAka;

    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$CalcEapChallenge;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    iget-object v2, v2, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    invoke-virtual {v2}, Lcom/sec/internal/ims/aec/AECSharedInfo;->getEapChallenge()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/sec/internal/ims/aec/util/CalcEapAka;->requestEapChallengeResp(Landroid/os/Message;Ljava/lang/String;)V

    .line 179
    new-instance v1, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$WaitingEapChallengeResp;

    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$CalcEapChallenge;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$WaitingEapChallengeResp;-><init>(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$1;)V

    return-object v1
.end method
