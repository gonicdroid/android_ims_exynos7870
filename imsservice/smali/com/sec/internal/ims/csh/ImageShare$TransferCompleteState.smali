.class Lcom/sec/internal/ims/csh/ImageShare$TransferCompleteState;
.super Lcom/sec/internal/ims/util/State;
.source "ImageShare.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/csh/ImageShare;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TransferCompleteState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/csh/ImageShare;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/csh/ImageShare;)V
    .locals 0

    .line 433
    iput-object p1, p0, Lcom/sec/internal/ims/csh/ImageShare$TransferCompleteState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/csh/ImageShare$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/csh/ImageShare;
    .param p2, "x1"    # Lcom/sec/internal/ims/csh/ImageShare$1;

    .line 433
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/csh/ImageShare$TransferCompleteState;-><init>(Lcom/sec/internal/ims/csh/ImageShare;)V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 2

    .line 436
    sget-object v0, Lcom/sec/internal/ims/csh/ImageShare;->LOG_TAG:Ljava/lang/String;

    const-string v1, "TransferCompleteState: enter"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 437
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare$TransferCompleteState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    iget-object v0, v0, Lcom/sec/internal/ims/csh/ImageShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    const/16 v1, 0xd

    iput v1, v0, Lcom/sec/internal/ims/csh/CshInfo;->shareState:I

    .line 438
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare$TransferCompleteState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-static {v0}, Lcom/sec/internal/ims/csh/ImageShare;->access$100(Lcom/sec/internal/ims/csh/ImageShare;)Lcom/sec/internal/ims/csh/ImageShareModule;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShare$TransferCompleteState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/csh/ImageShareModule;->notifyContentChange(Lcom/sec/internal/ims/csh/IContentShare;)V

    .line 439
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 443
    const/4 v0, 0x1

    .line 444
    .local v0, "retVal":Z
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x7

    if-eq v1, v2, :cond_0

    .line 450
    const/4 v0, 0x0

    goto :goto_0

    .line 446
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShare$TransferCompleteState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/ImageShare;->access$3000(Lcom/sec/internal/ims/csh/ImageShare;)Lcom/sec/internal/ims/util/State;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/csh/ImageShare;->access$3100(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/util/IState;)V

    .line 447
    nop

    .line 453
    :goto_0
    return v0
.end method
