.class Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$2;
.super Ljava/lang/Object;
.source "WorkflowBaseImpl.java"

# interfaces
.implements Lcom/sec/internal/ims/aec/AECPsDataRoamingExempt$DataRoamingStateListener;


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

    .line 216
    iput-object p1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$2;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDataRoamingStateChanged(Z)V
    .locals 3
    .param p1, "dataRoaming"    # Z

    .line 219
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$2;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;

    iget-object v0, v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDataRoamingStateChanged: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$2;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;

    iget v2, v2, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 220
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$2;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;

    iget-object v0, v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mIsPsDataRoaming:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 221
    return-void
.end method
