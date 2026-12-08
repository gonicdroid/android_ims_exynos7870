.class Lcom/sec/internal/ims/config/workflow/WorkflowBase$1;
.super Landroid/content/BroadcastReceiver;
.source "WorkflowBase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/workflow/WorkflowBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBase;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowBase;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/config/workflow/WorkflowBase;

    .line 205
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$1;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBase;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 208
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$1;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBase;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->checkRcsSwitchEur()Z

    move-result v0

    if-nez v0, :cond_0

    .line 209
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onReceive: validity period expired. but RCS is switch off. it should perform when switch on."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 210
    return-void

    .line 212
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.sec.internal.ims.config.workflow.validity_timeout"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 213
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$1;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBase;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->access$102(Lcom/sec/internal/ims/config/workflow/WorkflowBase;Landroid/app/PendingIntent;)Landroid/app/PendingIntent;

    .line 214
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$1;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBase;

    iget v2, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    sget-object v3, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->EXPIRE_VALIDITY:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    invoke-virtual {v0, v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->setAcsTryReason(ILcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;)V

    .line 215
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$1;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBase;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->isNetworkAvailable()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 216
    const/4 v0, 0x0

    const-string/jumbo v2, "phone"

    invoke-virtual {p2, v2, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 217
    .local v2, "phoneId":I
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->access$000()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "mPhoneId: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$1;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBase;

    iget v5, v5, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", phoneId: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$1;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBase;

    iget v3, v3, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    if-ne v3, v2, :cond_1

    .line 219
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->access$200()Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$1;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBase;

    iget v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    const-string v5, "onReceive: Same phoneId with this intent"

    invoke-virtual {v3, v4, v5}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 220
    const v3, 0x1302000c

    const-string v4, "onReceive: Same phoneId"

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 221
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$1;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBase;

    iget-object v3, v3, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mModuleHandler:Landroid/os/Handler;

    check-cast v3, Lcom/sec/internal/ims/config/ConfigModule;

    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$1;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBase;

    iget v4, v4, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    invoke-virtual {v3, v0, v1, v4}, Lcom/sec/internal/ims/config/ConfigModule;->startAutoConfig(ZLandroid/os/Message;I)V

    .line 223
    .end local v2    # "phoneId":I
    :cond_1
    goto :goto_0

    .line 225
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$1;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBase;

    iget-object v0, v0, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mModuleHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$1;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBase;

    const/16 v2, 0x12

    iget v3, v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mPhoneId:I

    .line 226
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 225
    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 228
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onReceive: validity period expired. start config, mMobileNetwork = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowBase$1;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowBase;

    iget-boolean v2, v2, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->mMobileNetwork:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    :cond_3
    return-void
.end method
