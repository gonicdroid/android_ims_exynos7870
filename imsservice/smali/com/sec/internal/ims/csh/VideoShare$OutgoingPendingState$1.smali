.class Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState$1;
.super Ljava/lang/Object;
.source "VideoShare.java"

# interfaces
.implements Lcom/sec/internal/ims/csh/ICshSuccessCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState;->processMessage(Landroid/os/Message;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState;

    .line 378
    iput-object p1, p0, Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState$1;->this$1:Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure()V
    .locals 2

    .line 387
    invoke-static {}, Lcom/sec/internal/ims/csh/VideoShare;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "cancelVshSession onFailure"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 388
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState$1;->this$1:Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState;

    iget-object v0, v0, Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState$1;->this$1:Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState;

    iget-object v1, v1, Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/VideoShare;->access$500(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/util/State;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/csh/VideoShare;->access$1600(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V

    .line 389
    return-void
.end method

.method public onSuccess()V
    .locals 2

    .line 381
    invoke-static {}, Lcom/sec/internal/ims/csh/VideoShare;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "cancelVshSession  onSuccess"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 382
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState$1;->this$1:Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState;

    iget-object v0, v0, Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/VideoShare;->sessionTerminatedByStack()V

    .line 383
    return-void
.end method
