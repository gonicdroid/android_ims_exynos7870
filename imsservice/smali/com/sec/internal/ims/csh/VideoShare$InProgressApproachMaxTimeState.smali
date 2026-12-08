.class Lcom/sec/internal/ims/csh/VideoShare$InProgressApproachMaxTimeState;
.super Lcom/sec/internal/ims/util/State;
.source "VideoShare.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/csh/VideoShare;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "InProgressApproachMaxTimeState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/csh/VideoShare;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/csh/VideoShare;)V
    .locals 0

    .line 566
    iput-object p1, p0, Lcom/sec/internal/ims/csh/VideoShare$InProgressApproachMaxTimeState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/csh/VideoShare$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;
    .param p2, "x1"    # Lcom/sec/internal/ims/csh/VideoShare$1;

    .line 566
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/csh/VideoShare$InProgressApproachMaxTimeState;-><init>(Lcom/sec/internal/ims/csh/VideoShare;)V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 2

    .line 569
    invoke-static {}, Lcom/sec/internal/ims/csh/VideoShare;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "InProgressApproachMaxTimeState: enter"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 570
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 574
    const/4 v0, 0x1

    .line 575
    .local v0, "retVal":Z
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x3

    if-eq v1, v2, :cond_2

    const/4 v2, 0x7

    if-eq v1, v2, :cond_1

    const/16 v2, 0x9

    if-eq v1, v2, :cond_0

    const/16 v2, 0xa

    if-eq v1, v2, :cond_1

    .line 596
    const/4 v0, 0x0

    goto :goto_0

    .line 582
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$InProgressApproachMaxTimeState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/VideoShare;->access$3200(Lcom/sec/internal/ims/csh/VideoShare;)V

    .line 583
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$InProgressApproachMaxTimeState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/VideoShare;->access$200(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v1

    sget-object v2, Lcom/gsma/services/rcs/sharing/video/VideoSharing$ReasonCode;->REJECTED_BY_REMOTE:Lcom/gsma/services/rcs/sharing/video/VideoSharing$ReasonCode;

    invoke-virtual {v2}, Lcom/gsma/services/rcs/sharing/video/VideoSharing$ReasonCode;->toInt()I

    move-result v2

    iput v2, v1, Lcom/sec/internal/ims/csh/CshInfo;->reasonCode:I

    .line 584
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$InProgressApproachMaxTimeState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/VideoShare;->access$3300(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/util/State;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/csh/VideoShare;->access$4000(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V

    .line 585
    goto :goto_0

    .line 590
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$InProgressApproachMaxTimeState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/VideoShare;->access$2700(Lcom/sec/internal/ims/csh/VideoShare;)V

    .line 591
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$InProgressApproachMaxTimeState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/VideoShare;->access$200(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v1

    sget-object v2, Lcom/gsma/services/rcs/sharing/video/VideoSharing$ReasonCode;->ABORTED_BY_USER:Lcom/gsma/services/rcs/sharing/video/VideoSharing$ReasonCode;

    invoke-virtual {v2}, Lcom/gsma/services/rcs/sharing/video/VideoSharing$ReasonCode;->toInt()I

    move-result v2

    iput v2, v1, Lcom/sec/internal/ims/csh/CshInfo;->reasonCode:I

    .line 592
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$InProgressApproachMaxTimeState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/VideoShare;->access$1700(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/util/State;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/csh/VideoShare;->access$4100(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V

    .line 593
    goto :goto_0

    .line 577
    :cond_2
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/csh/VshOrientation;

    .line 578
    .local v1, "orientation":Lcom/sec/internal/ims/csh/VshOrientation;
    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShare$InProgressApproachMaxTimeState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v2}, Lcom/sec/internal/ims/csh/VideoShare;->access$300(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/IvshServiceInterface;

    move-result-object v2

    invoke-interface {v2, v1}, Lcom/sec/internal/ims/csh/IvshServiceInterface;->setVshPhoneOrientation(Lcom/sec/internal/ims/csh/VshOrientation;)V

    .line 579
    nop

    .line 599
    .end local v1    # "orientation":Lcom/sec/internal/ims/csh/VshOrientation;
    :goto_0
    return v0
.end method
