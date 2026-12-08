.class Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState$2;
.super Ljava/lang/Object;
.source "FtHttpIncomingMessage.java"

# interfaces
.implements Lcom/sec/internal/ims/im/DownloadFileTask$DownloadTaskCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->downloadThumbnail(Ljava/lang/String;Ljava/lang/String;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;

.field final synthetic val$size:J


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;J)V
    .locals 0
    .param p1, "this$2"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;

    .line 481
    iput-object p1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState$2;->this$2:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;

    iput-wide p2, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState$2;->val$size:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCanceled(Lcom/sec/internal/ims/im/CancelReason;II)V
    .locals 3
    .param p1, "reason"    # Lcom/sec/internal/ims/im/CancelReason;
    .param p2, "retryTime"    # I
    .param p3, "errorCode"    # I

    .line 503
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState$2;->this$2:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState$2;->this$2:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    const/16 v2, 0x69

    invoke-virtual {v1, v2, p2, p3, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->sendMessage(Landroid/os/Message;)V

    .line 506
    return-void
.end method

.method public onCompleted(J)V
    .locals 4
    .param p1, "transferred"    # J

    .line 491
    iget-wide v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState$2;->val$size:J

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState$2;->this$2:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-wide v2, v2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->FT_SIZE_MARGIN:J

    sub-long/2addr v0, v2

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    iget-wide v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState$2;->val$size:J

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState$2;->this$2:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-wide v2, v2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->FT_SIZE_MARGIN:J

    add-long/2addr v0, v2

    cmp-long v0, p1, v0

    if-gtz v0, :cond_0

    .line 493
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState$2;->this$2:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->renameThumbnail()Z

    .line 494
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState$2;->this$2:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    const/16 v1, 0x68

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->sendMessage(ILjava/lang/Object;)V

    goto :goto_0

    .line 496
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState$2;->this$2:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState$2;->this$2:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    const/16 v2, 0x6a

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->sendMessage(Landroid/os/Message;)V

    .line 498
    :goto_0
    return-void
.end method

.method public onProgressUpdate(J)V
    .locals 4
    .param p1, "transferred"    # J

    .line 484
    iget-wide v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState$2;->val$size:J

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState$2;->this$2:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    iget-wide v2, v2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->FT_SIZE_MARGIN:J

    add-long/2addr v0, v2

    cmp-long v0, p1, v0

    if-lez v0, :cond_0

    .line 485
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState$2;->this$2:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState$2;->this$2:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine$InitialState;->this$1:Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    const/16 v2, 0x6a

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;->sendMessage(Landroid/os/Message;)V

    .line 487
    :cond_0
    return-void
.end method
