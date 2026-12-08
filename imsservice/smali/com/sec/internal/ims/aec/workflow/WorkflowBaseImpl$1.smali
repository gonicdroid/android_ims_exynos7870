.class Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$1;
.super Ljava/lang/Object;
.source "WorkflowBaseImpl.java"

# interfaces
.implements Lcom/sec/internal/ims/aec/AECPsDataOffExempt$PdnStateListener;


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

    .line 193
    iput-object p1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$1;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnected(ILandroid/net/Network;)V
    .locals 3
    .param p1, "networkType"    # I
    .param p2, "network"    # Landroid/net/Network;

    .line 196
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$1;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;

    iget-object v0, v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onConnected: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$1;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;

    iget v2, v2, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 197
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$1;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;

    iput-object p2, v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mNetwork:Landroid/net/Network;

    .line 198
    iget-object v0, v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mIsPsDataOffExempt:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 199
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$1;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->performEntitlement(Landroid/os/Bundle;)V

    .line 200
    return-void
.end method

.method public onDisconnected(I)V
    .locals 3
    .param p1, "networkType"    # I

    .line 204
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$1;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;

    iget-object v0, v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDisconnected: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$1;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;

    iget v2, v2, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 205
    return-void
.end method

.method public onUnregisterNetworkCallback(I)V
    .locals 3
    .param p1, "networkType"    # I

    .line 209
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$1;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;

    iget-object v0, v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onUnregisterNetworkCallback: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$1;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;

    iget v2, v2, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 210
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$1;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mNetwork:Landroid/net/Network;

    .line 211
    iget-object v0, v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mIsPsDataOffExempt:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 212
    return-void
.end method
