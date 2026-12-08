.class Lcom/sec/internal/ims/csh/ImageShare$InProgressState$1;
.super Ljava/lang/Object;
.source "ImageShare.java"

# interfaces
.implements Lcom/sec/internal/ims/csh/ICshSuccessCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/csh/ImageShare$InProgressState;->processMessage(Landroid/os/Message;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/csh/ImageShare$InProgressState;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/csh/ImageShare$InProgressState;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/csh/ImageShare$InProgressState;

    .line 392
    iput-object p1, p0, Lcom/sec/internal/ims/csh/ImageShare$InProgressState$1;->this$1:Lcom/sec/internal/ims/csh/ImageShare$InProgressState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure()V
    .locals 2

    .line 405
    sget-object v0, Lcom/sec/internal/ims/csh/ImageShare;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "stopIshSession Failure"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 406
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare$InProgressState$1;->this$1:Lcom/sec/internal/ims/csh/ImageShare$InProgressState;

    iget-object v0, v0, Lcom/sec/internal/ims/csh/ImageShare$InProgressState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    iget-object v0, v0, Lcom/sec/internal/ims/csh/ImageShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    sget-object v1, Lcom/gsma/services/rcs/sharing/image/ImageSharing$ReasonCode;->REJECTED_BY_USER:Lcom/gsma/services/rcs/sharing/image/ImageSharing$ReasonCode;

    .line 408
    invoke-virtual {v1}, Lcom/gsma/services/rcs/sharing/image/ImageSharing$ReasonCode;->toString()Ljava/lang/String;

    move-result-object v1

    .line 407
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    .line 406
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, v0, Lcom/sec/internal/ims/csh/CshInfo;->reasonCode:I

    .line 411
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare$InProgressState$1;->this$1:Lcom/sec/internal/ims/csh/ImageShare$InProgressState;

    iget-object v0, v0, Lcom/sec/internal/ims/csh/ImageShare$InProgressState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-static {v0}, Lcom/sec/internal/ims/csh/ImageShare;->access$100(Lcom/sec/internal/ims/csh/ImageShare;)Lcom/sec/internal/ims/csh/ImageShareModule;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShare$InProgressState$1;->this$1:Lcom/sec/internal/ims/csh/ImageShare$InProgressState;

    iget-object v1, v1, Lcom/sec/internal/ims/csh/ImageShare$InProgressState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    iget v1, v1, Lcom/sec/internal/ims/csh/ImageShare;->mSessionId:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/csh/ImageShareModule;->ishCancelFailed(I)V

    .line 412
    return-void
.end method

.method public onSuccess()V
    .locals 2

    .line 396
    sget-object v0, Lcom/sec/internal/ims/csh/ImageShare;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "stopIshSession success"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 397
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare$InProgressState$1;->this$1:Lcom/sec/internal/ims/csh/ImageShare$InProgressState;

    iget-object v0, v0, Lcom/sec/internal/ims/csh/ImageShare$InProgressState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    iget-object v0, v0, Lcom/sec/internal/ims/csh/ImageShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    sget-object v1, Lcom/gsma/services/rcs/sharing/image/ImageSharing$ReasonCode;->REJECTED_BY_USER:Lcom/gsma/services/rcs/sharing/image/ImageSharing$ReasonCode;

    .line 399
    invoke-virtual {v1}, Lcom/gsma/services/rcs/sharing/image/ImageSharing$ReasonCode;->toString()Ljava/lang/String;

    move-result-object v1

    .line 398
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    .line 397
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, v0, Lcom/sec/internal/ims/csh/CshInfo;->reasonCode:I

    .line 400
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare$InProgressState$1;->this$1:Lcom/sec/internal/ims/csh/ImageShare$InProgressState;

    iget-object v0, v0, Lcom/sec/internal/ims/csh/ImageShare$InProgressState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/ImageShare;->sessionFailed()V

    .line 401
    return-void
.end method
