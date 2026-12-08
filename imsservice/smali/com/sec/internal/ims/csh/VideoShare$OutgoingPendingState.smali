.class Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState;
.super Lcom/sec/internal/ims/util/State;
.source "VideoShare.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/csh/VideoShare;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OutgoingPendingState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/csh/VideoShare;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/csh/VideoShare;)V
    .locals 0

    .line 354
    iput-object p1, p0, Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/csh/VideoShare$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;
    .param p2, "x1"    # Lcom/sec/internal/ims/csh/VideoShare$1;

    .line 354
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState;-><init>(Lcom/sec/internal/ims/csh/VideoShare;)V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 2

    .line 357
    invoke-static {}, Lcom/sec/internal/ims/csh/VideoShare;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OutgoingPendingState: enter"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 358
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v0}, Lcom/sec/internal/ims/csh/VideoShare;->access$200(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v0

    const/4 v1, 0x2

    iput v1, v0, Lcom/sec/internal/ims/csh/CshInfo;->shareState:I

    .line 359
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v0}, Lcom/sec/internal/ims/csh/VideoShare;->access$900(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/VideoShareModule;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/csh/VideoShareModule;->putSession(Lcom/sec/internal/ims/csh/IContentShare;)V

    .line 360
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v0}, Lcom/sec/internal/ims/csh/VideoShare;->access$900(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/VideoShareModule;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/csh/VideoShareModule;->notifyContentChange(Lcom/sec/internal/ims/csh/IContentShare;)V

    .line 361
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 365
    const/4 v0, 0x1

    .line 366
    .local v0, "retVal":Z
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x7

    if-eq v1, v2, :cond_3

    const/16 v2, 0x8

    if-eq v1, v2, :cond_2

    const/16 v2, 0x9

    if-eq v1, v2, :cond_1

    const/16 v2, 0xb

    if-eq v1, v2, :cond_0

    .line 401
    const/4 v0, 0x0

    goto :goto_0

    .line 397
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/VideoShare;->access$500(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/util/State;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/csh/VideoShare;->access$1900(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V

    .line 398
    goto :goto_0

    .line 372
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/VideoShare;->access$200(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v1

    sget-object v2, Lcom/gsma/services/rcs/sharing/video/VideoSharing$ReasonCode;->ABORTED_BY_SYSTEM:Lcom/gsma/services/rcs/sharing/video/VideoSharing$ReasonCode;

    invoke-virtual {v2}, Lcom/gsma/services/rcs/sharing/video/VideoSharing$ReasonCode;->toInt()I

    move-result v2

    iput v2, v1, Lcom/sec/internal/ims/csh/CshInfo;->reasonCode:I

    .line 373
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/VideoShare;->access$500(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/util/State;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/csh/VideoShare;->access$1500(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V

    .line 374
    goto :goto_0

    .line 368
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/VideoShare;->access$1300(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/util/State;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/csh/VideoShare;->access$1400(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V

    .line 369
    goto :goto_0

    .line 377
    :cond_3
    new-instance v1, Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;

    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v2}, Lcom/sec/internal/ims/csh/VideoShare;->access$400(Lcom/sec/internal/ims/csh/VideoShare;)I

    move-result v2

    new-instance v3, Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState$1;

    invoke-direct {v3, p0}, Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState$1;-><init>(Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState;)V

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;-><init>(ILcom/sec/internal/ims/csh/ICshSuccessCallback;)V

    .line 391
    .local v1, "cancelParams":Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;
    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v2}, Lcom/sec/internal/ims/csh/VideoShare;->access$300(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/IvshServiceInterface;

    move-result-object v2

    invoke-interface {v2, v1}, Lcom/sec/internal/ims/csh/IvshServiceInterface;->cancelVshSession(Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;)V

    .line 392
    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v2}, Lcom/sec/internal/ims/csh/VideoShare;->access$200(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v2

    sget-object v3, Lcom/gsma/services/rcs/sharing/video/VideoSharing$ReasonCode;->ABORTED_BY_USER:Lcom/gsma/services/rcs/sharing/video/VideoSharing$ReasonCode;

    invoke-virtual {v3}, Lcom/gsma/services/rcs/sharing/video/VideoSharing$ReasonCode;->toInt()I

    move-result v3

    iput v3, v2, Lcom/sec/internal/ims/csh/CshInfo;->reasonCode:I

    .line 393
    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShare$OutgoingPendingState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v2}, Lcom/sec/internal/ims/csh/VideoShare;->access$1700(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/util/State;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/csh/VideoShare;->access$1800(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V

    .line 394
    nop

    .line 404
    .end local v1    # "cancelParams":Lcom/sec/internal/ims/csh/event/CshCancelSessionParams;
    :goto_0
    return v0
.end method
