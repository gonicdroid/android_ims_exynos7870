.class Lcom/sec/internal/ims/csh/ImageShare$FinishedState;
.super Lcom/sec/internal/ims/util/State;
.source "ImageShare.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/csh/ImageShare;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FinishedState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/csh/ImageShare;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/csh/ImageShare;)V
    .locals 0

    .line 459
    iput-object p1, p0, Lcom/sec/internal/ims/csh/ImageShare$FinishedState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/csh/ImageShare$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/csh/ImageShare;
    .param p2, "x1"    # Lcom/sec/internal/ims/csh/ImageShare$1;

    .line 459
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/csh/ImageShare$FinishedState;-><init>(Lcom/sec/internal/ims/csh/ImageShare;)V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 2

    .line 462
    sget-object v0, Lcom/sec/internal/ims/csh/ImageShare;->LOG_TAG:Ljava/lang/String;

    const-string v1, "FinishedState: enter"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 463
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare$FinishedState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    iget-object v0, v0, Lcom/sec/internal/ims/csh/ImageShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    const/16 v1, 0xd

    iput v1, v0, Lcom/sec/internal/ims/csh/CshInfo;->shareState:I

    .line 464
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare$FinishedState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-static {v0}, Lcom/sec/internal/ims/csh/ImageShare;->access$100(Lcom/sec/internal/ims/csh/ImageShare;)Lcom/sec/internal/ims/csh/ImageShareModule;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShare$FinishedState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/csh/ImageShareModule;->notifyContentChange(Lcom/sec/internal/ims/csh/IContentShare;)V

    .line 465
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare$FinishedState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-static {v0}, Lcom/sec/internal/ims/csh/ImageShare;->access$100(Lcom/sec/internal/ims/csh/ImageShare;)Lcom/sec/internal/ims/csh/ImageShareModule;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShare$FinishedState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    iget v1, v1, Lcom/sec/internal/ims/csh/ImageShare;->mSessionId:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/csh/ImageShareModule;->deleteSession(I)V

    .line 466
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 2
    .param p1, "msg"    # Landroid/os/Message;

    .line 470
    const/4 v0, 0x1

    .line 471
    .local v0, "retVal":Z
    iget v1, p1, Landroid/os/Message;->what:I

    .line 474
    const/4 v0, 0x0

    .line 477
    return v0
.end method
