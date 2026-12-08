.class Lcom/sec/internal/ims/csh/VideoShare$TerminatedState;
.super Lcom/sec/internal/ims/util/State;
.source "VideoShare.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/csh/VideoShare;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TerminatedState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/csh/VideoShare;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/csh/VideoShare;)V
    .locals 0

    .line 669
    iput-object p1, p0, Lcom/sec/internal/ims/csh/VideoShare$TerminatedState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/csh/VideoShare$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;
    .param p2, "x1"    # Lcom/sec/internal/ims/csh/VideoShare$1;

    .line 669
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/csh/VideoShare$TerminatedState;-><init>(Lcom/sec/internal/ims/csh/VideoShare;)V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 2

    .line 672
    invoke-static {}, Lcom/sec/internal/ims/csh/VideoShare;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TerminatedState: enter"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 673
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare$TerminatedState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v0}, Lcom/sec/internal/ims/csh/VideoShare;->access$200(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v0

    const/16 v1, 0xe

    iput v1, v0, Lcom/sec/internal/ims/csh/CshInfo;->shareState:I

    .line 674
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare$TerminatedState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v0}, Lcom/sec/internal/ims/csh/VideoShare;->access$900(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/VideoShareModule;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$TerminatedState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/csh/VideoShareModule;->notifyContentChange(Lcom/sec/internal/ims/csh/IContentShare;)V

    .line 675
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare$TerminatedState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v0}, Lcom/sec/internal/ims/csh/VideoShare;->access$900(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/VideoShareModule;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$TerminatedState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/VideoShare;->access$400(Lcom/sec/internal/ims/csh/VideoShare;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/csh/VideoShareModule;->deleteSession(I)V

    .line 676
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 2
    .param p1, "msg"    # Landroid/os/Message;

    .line 680
    const/4 v0, 0x1

    .line 681
    .local v0, "retVal":Z
    iget v1, p1, Landroid/os/Message;->what:I

    .line 684
    const/4 v0, 0x0

    .line 687
    return v0
.end method
