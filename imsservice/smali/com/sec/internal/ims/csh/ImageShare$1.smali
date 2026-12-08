.class Lcom/sec/internal/ims/csh/ImageShare$1;
.super Ljava/lang/Object;
.source "ImageShare.java"

# interfaces
.implements Lcom/sec/internal/ims/csh/ICshSuccessCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/csh/ImageShare;->doRejectIncomingSession()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/csh/ImageShare;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/csh/ImageShare;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/csh/ImageShare;

    .line 539
    iput-object p1, p0, Lcom/sec/internal/ims/csh/ImageShare$1;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure()V
    .locals 2

    .line 547
    sget-object v0, Lcom/sec/internal/ims/csh/ImageShare;->LOG_TAG:Ljava/lang/String;

    const-string v1, "ICshSuccessCallback::onFailure Enter"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 548
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare$1;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    iget-object v0, v0, Lcom/sec/internal/ims/csh/ImageShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    sget-object v1, Lcom/gsma/services/rcs/sharing/image/ImageSharing$ReasonCode;->REJECTED_BY_USER:Lcom/gsma/services/rcs/sharing/image/ImageSharing$ReasonCode;

    .line 549
    invoke-virtual {v1}, Lcom/gsma/services/rcs/sharing/image/ImageSharing$ReasonCode;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    .line 548
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, v0, Lcom/sec/internal/ims/csh/CshInfo;->reasonCode:I

    .line 551
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare$1;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/ImageShare;->sessionFailed()V

    .line 552
    return-void
.end method

.method public onSuccess()V
    .locals 2

    .line 542
    sget-object v0, Lcom/sec/internal/ims/csh/ImageShare;->LOG_TAG:Ljava/lang/String;

    const-string v1, "ICshSuccessCallback::onSuccess Enter"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 543
    return-void
.end method
