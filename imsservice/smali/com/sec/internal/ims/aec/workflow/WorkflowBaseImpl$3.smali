.class Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$3;
.super Landroid/content/BroadcastReceiver;
.source "WorkflowBaseImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;

    .line 1097
    iput-object p1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$3;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 1100
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.sec.imsservice.aec.action.VERSION_VALIDITY_TIMEOUT"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1101
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$3;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;

    iget-object v0, v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$3;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;

    iget v1, v1, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    const-string/jumbo v2, "version validity timer is expired"

    invoke-static {v0, v2, v1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1102
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$3;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;

    invoke-static {v0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->access$000(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;)V

    .line 1103
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$3;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->setValidEntitlement(Z)V

    .line 1104
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$3;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->performEntitlement(Landroid/os/Bundle;)V

    goto :goto_0

    .line 1105
    :cond_0
    nop

    .line 1106
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 1105
    const-string v1, "com.sec.imsservice.aec.action.TOKEN_VALIDITY_TIMEOUT"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1107
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$3;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;

    iget-object v0, v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$3;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;

    iget v1, v1, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    const-string/jumbo v2, "token validity timer is expired"

    invoke-static {v0, v2, v1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1108
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$3;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;

    invoke-virtual {v0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->clearAkaToken()V

    .line 1109
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$3;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;

    invoke-static {v0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->access$100(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;)V

    .line 1111
    :cond_1
    :goto_0
    return-void
.end method
