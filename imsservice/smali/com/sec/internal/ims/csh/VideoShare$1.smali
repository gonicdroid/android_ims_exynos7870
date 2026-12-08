.class Lcom/sec/internal/ims/csh/VideoShare$1;
.super Ljava/lang/Object;
.source "VideoShare.java"

# interfaces
.implements Lcom/sec/internal/ims/csh/ICshSuccessCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/csh/VideoShare;->doStopSession()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/csh/VideoShare;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/csh/VideoShare;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/csh/VideoShare;

    .line 699
    iput-object p1, p0, Lcom/sec/internal/ims/csh/VideoShare$1;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure()V
    .locals 2

    .line 708
    invoke-static {}, Lcom/sec/internal/ims/csh/VideoShare;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "stopVshSession onFailure"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 709
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare$1;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v0}, Lcom/sec/internal/ims/csh/VideoShare;->access$500(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/util/State;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/csh/VideoShare;->access$4800(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V

    .line 710
    return-void
.end method

.method public onSuccess()V
    .locals 2

    .line 702
    invoke-static {}, Lcom/sec/internal/ims/csh/VideoShare;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "stopVshSession  onSuccess"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 703
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare$1;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/VideoShare;->sessionTerminatedByStack()V

    .line 704
    return-void
.end method
