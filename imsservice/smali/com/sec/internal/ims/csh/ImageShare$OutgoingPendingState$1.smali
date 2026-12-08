.class Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState$1;
.super Ljava/lang/Object;
.source "ImageShare.java"

# interfaces
.implements Lcom/sec/internal/ims/csh/ICshSuccessCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState;->processMessage(Landroid/os/Message;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState;

    .line 238
    iput-object p1, p0, Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState$1;->this$1:Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure()V
    .locals 2

    .line 251
    sget-object v0, Lcom/sec/internal/ims/csh/ImageShare;->LOG_TAG:Ljava/lang/String;

    const-string v1, "cancelIshSession Failure"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 252
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState$1;->this$1:Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState;

    iget-object v0, v0, Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    iget-object v0, v0, Lcom/sec/internal/ims/csh/ImageShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    sget-object v1, Lcom/gsma/services/rcs/sharing/image/ImageSharing$ReasonCode;->REJECTED_BY_USER:Lcom/gsma/services/rcs/sharing/image/ImageSharing$ReasonCode;

    .line 254
    invoke-virtual {v1}, Lcom/gsma/services/rcs/sharing/image/ImageSharing$ReasonCode;->toString()Ljava/lang/String;

    move-result-object v1

    .line 253
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    .line 252
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, v0, Lcom/sec/internal/ims/csh/CshInfo;->reasonCode:I

    .line 255
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState$1;->this$1:Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState;

    iget-object v0, v0, Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/ImageShare;->sessionFailed()V

    .line 256
    return-void
.end method

.method public onSuccess()V
    .locals 2

    .line 242
    sget-object v0, Lcom/sec/internal/ims/csh/ImageShare;->LOG_TAG:Ljava/lang/String;

    const-string v1, "cancelIshSession success"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 243
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState$1;->this$1:Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState;

    iget-object v0, v0, Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    iget-object v0, v0, Lcom/sec/internal/ims/csh/ImageShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    sget-object v1, Lcom/gsma/services/rcs/sharing/image/ImageSharing$ReasonCode;->REJECTED_BY_USER:Lcom/gsma/services/rcs/sharing/image/ImageSharing$ReasonCode;

    .line 245
    invoke-virtual {v1}, Lcom/gsma/services/rcs/sharing/image/ImageSharing$ReasonCode;->toString()Ljava/lang/String;

    move-result-object v1

    .line 244
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    .line 243
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, v0, Lcom/sec/internal/ims/csh/CshInfo;->reasonCode:I

    .line 246
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState$1;->this$1:Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState;

    iget-object v0, v0, Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/ImageShare;->sessionFailed()V

    .line 247
    return-void
.end method
