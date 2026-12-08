.class Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState$1;
.super Ljava/lang/Object;
.source "ImageShare.java"

# interfaces
.implements Lcom/sec/internal/ims/csh/ICshSuccessCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->processMessage(Landroid/os/Message;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;

    .line 338
    iput-object p1, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState$1;->this$1:Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure()V
    .locals 2

    .line 351
    sget-object v0, Lcom/sec/internal/ims/csh/ImageShare;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "stopIshSession Failure"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 352
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState$1;->this$1:Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;

    iget-object v0, v0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    iget-object v0, v0, Lcom/sec/internal/ims/csh/ImageShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    sget-object v1, Lcom/gsma/services/rcs/sharing/image/ImageSharing$ReasonCode;->REJECTED_BY_USER:Lcom/gsma/services/rcs/sharing/image/ImageSharing$ReasonCode;

    .line 354
    invoke-virtual {v1}, Lcom/gsma/services/rcs/sharing/image/ImageSharing$ReasonCode;->toString()Ljava/lang/String;

    move-result-object v1

    .line 353
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    .line 352
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, v0, Lcom/sec/internal/ims/csh/CshInfo;->reasonCode:I

    .line 356
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState$1;->this$1:Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;

    iget-object v0, v0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/ImageShare;->sessionFailed()V

    .line 357
    return-void
.end method

.method public onSuccess()V
    .locals 2

    .line 342
    sget-object v0, Lcom/sec/internal/ims/csh/ImageShare;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "stopIshSession success"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 343
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState$1;->this$1:Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;

    iget-object v0, v0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    iget-object v0, v0, Lcom/sec/internal/ims/csh/ImageShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    sget-object v1, Lcom/gsma/services/rcs/sharing/image/ImageSharing$ReasonCode;->REJECTED_BY_USER:Lcom/gsma/services/rcs/sharing/image/ImageSharing$ReasonCode;

    .line 345
    invoke-virtual {v1}, Lcom/gsma/services/rcs/sharing/image/ImageSharing$ReasonCode;->toString()Ljava/lang/String;

    move-result-object v1

    .line 344
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    .line 343
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, v0, Lcom/sec/internal/ims/csh/CshInfo;->reasonCode:I

    .line 346
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState$1;->this$1:Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;

    iget-object v0, v0, Lcom/sec/internal/ims/csh/ImageShare$IncomingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/ImageShare;->sessionFailed()V

    .line 347
    return-void
.end method
