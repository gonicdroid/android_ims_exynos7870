.class Lcom/sec/internal/ims/csh/VideoShare$PreTerminatedRemoteState;
.super Lcom/sec/internal/ims/util/State;
.source "VideoShare.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/csh/VideoShare;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PreTerminatedRemoteState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/csh/VideoShare;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/csh/VideoShare;)V
    .locals 0

    .line 609
    iput-object p1, p0, Lcom/sec/internal/ims/csh/VideoShare$PreTerminatedRemoteState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/csh/VideoShare$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;
    .param p2, "x1"    # Lcom/sec/internal/ims/csh/VideoShare$1;

    .line 609
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/csh/VideoShare$PreTerminatedRemoteState;-><init>(Lcom/sec/internal/ims/csh/VideoShare;)V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 2

    .line 612
    invoke-static {}, Lcom/sec/internal/ims/csh/VideoShare;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PreTerminatedRemoteState: enter"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 613
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare$PreTerminatedRemoteState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v0}, Lcom/sec/internal/ims/csh/VideoShare;->access$200(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v0

    const/16 v1, 0x10

    iput v1, v0, Lcom/sec/internal/ims/csh/CshInfo;->shareState:I

    .line 614
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare$PreTerminatedRemoteState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v0}, Lcom/sec/internal/ims/csh/VideoShare;->access$900(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/VideoShareModule;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$PreTerminatedRemoteState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/csh/VideoShareModule;->notifyContentChange(Lcom/sec/internal/ims/csh/IContentShare;)V

    .line 615
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 619
    const/4 v0, 0x1

    .line 620
    .local v0, "retVal":Z
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x7

    if-eq v1, v2, :cond_0

    .line 627
    const/4 v0, 0x0

    goto :goto_0

    .line 622
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$PreTerminatedRemoteState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/VideoShare;->access$200(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v1

    sget-object v2, Lcom/gsma/services/rcs/sharing/video/VideoSharing$ReasonCode;->REJECTED_BY_USER:Lcom/gsma/services/rcs/sharing/video/VideoSharing$ReasonCode;

    invoke-virtual {v2}, Lcom/gsma/services/rcs/sharing/video/VideoSharing$ReasonCode;->toInt()I

    move-result v2

    iput v2, v1, Lcom/sec/internal/ims/csh/CshInfo;->reasonCode:I

    .line 623
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$PreTerminatedRemoteState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/VideoShare;->access$500(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/util/State;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/csh/VideoShare;->access$4300(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V

    .line 624
    nop

    .line 630
    :goto_0
    return v0
.end method
