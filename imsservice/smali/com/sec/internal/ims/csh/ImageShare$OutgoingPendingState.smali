.class Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState;
.super Lcom/sec/internal/ims/util/State;
.source "ImageShare.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/csh/ImageShare;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OutgoingPendingState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/csh/ImageShare;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/csh/ImageShare;)V
    .locals 0

    .line 219
    iput-object p1, p0, Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/csh/ImageShare$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/csh/ImageShare;
    .param p2, "x1"    # Lcom/sec/internal/ims/csh/ImageShare$1;

    .line 219
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState;-><init>(Lcom/sec/internal/ims/csh/ImageShare;)V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 2

    .line 222
    sget-object v0, Lcom/sec/internal/ims/csh/ImageShare;->LOG_TAG:Ljava/lang/String;

    const-string v1, "OutgoingPendingState: enter"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 223
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    iget-object v0, v0, Lcom/sec/internal/ims/csh/ImageShare;->mContent:Lcom/sec/internal/ims/csh/CshInfo;

    const/4 v1, 0x2

    iput v1, v0, Lcom/sec/internal/ims/csh/CshInfo;->shareState:I

    .line 224
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-static {v0}, Lcom/sec/internal/ims/csh/ImageShare;->access$100(Lcom/sec/internal/ims/csh/ImageShare;)Lcom/sec/internal/ims/csh/ImageShareModule;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/csh/ImageShareModule;->putSession(Lcom/sec/internal/ims/csh/IContentShare;)V

    .line 225
    iget-object v0, p0, Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-static {v0}, Lcom/sec/internal/ims/csh/ImageShare;->access$100(Lcom/sec/internal/ims/csh/ImageShare;)Lcom/sec/internal/ims/csh/ImageShareModule;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/csh/ImageShareModule;->notifyContentChange(Lcom/sec/internal/ims/csh/IContentShare;)V

    .line 226
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 230
    const/4 v0, 0x1

    .line 231
    .local v0, "retVal":Z
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x7

    if-eq v1, v2, :cond_2

    const/16 v2, 0x8

    if-eq v1, v2, :cond_1

    const/16 v2, 0x9

    if-eq v1, v2, :cond_0

    .line 267
    const/4 v0, 0x0

    goto :goto_0

    .line 263
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/ImageShare;->access$300(Lcom/sec/internal/ims/csh/ImageShare;)Lcom/sec/internal/ims/util/State;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/csh/ImageShare;->access$1600(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/util/IState;)V

    .line 264
    goto :goto_0

    .line 233
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/ImageShare;->access$1400(Lcom/sec/internal/ims/csh/ImageShare;)Lcom/sec/internal/ims/util/State;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/csh/ImageShare;->access$1500(Lcom/sec/internal/ims/csh/ImageShare;Lcom/sec/internal/ims/util/IState;)V

    .line 234
    goto :goto_0

    .line 237
    :cond_2
    new-instance v1, Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;

    iget-object v2, p0, Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    iget v2, v2, Lcom/sec/internal/ims/csh/ImageShare;->mSessionId:I

    new-instance v3, Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState$1;

    invoke-direct {v3, p0}, Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState$1;-><init>(Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState;)V

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;-><init>(ILcom/sec/internal/ims/csh/ICshSuccessCallback;)V

    .line 259
    .local v1, "params":Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;
    iget-object v2, p0, Lcom/sec/internal/ims/csh/ImageShare$OutgoingPendingState;->this$0:Lcom/sec/internal/ims/csh/ImageShare;

    invoke-static {v2}, Lcom/sec/internal/ims/csh/ImageShare;->access$200(Lcom/sec/internal/ims/csh/ImageShare;)Lcom/sec/internal/ims/csh/IIshServiceInterface;

    move-result-object v2

    invoke-interface {v2, v1}, Lcom/sec/internal/ims/csh/IIshServiceInterface;->cancelIshSession(Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;)V

    .line 260
    nop

    .line 270
    .end local v1    # "params":Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;
    :goto_0
    return v0
.end method
