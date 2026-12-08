.class Lcom/sec/internal/ims/csh/VideoShare$InProgressState;
.super Lcom/sec/internal/ims/util/State;
.source "VideoShare.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/csh/VideoShare;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "InProgressState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/csh/VideoShare;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/csh/VideoShare;)V
    .locals 0

    .line 509
    iput-object p1, p0, Lcom/sec/internal/ims/csh/VideoShare$InProgressState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/csh/VideoShare$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;
    .param p2, "x1"    # Lcom/sec/internal/ims/csh/VideoShare$1;

    .line 509
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/csh/VideoShare$InProgressState;-><init>(Lcom/sec/internal/ims/csh/VideoShare;)V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 2

    .line 512
    invoke-static {}, Lcom/sec/internal/ims/csh/VideoShare;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "InProgressState: enter"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 513
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare$InProgressState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v0}, Lcom/sec/internal/ims/csh/VideoShare;->access$200(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v0

    const/4 v1, 0x3

    iput v1, v0, Lcom/sec/internal/ims/csh/CshInfo;->shareState:I

    .line 514
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare$InProgressState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v0}, Lcom/sec/internal/ims/csh/VideoShare;->access$900(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/VideoShareModule;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$InProgressState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/csh/VideoShareModule;->notifyContentChange(Lcom/sec/internal/ims/csh/IContentShare;)V

    .line 515
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare$InProgressState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v0}, Lcom/sec/internal/ims/csh/VideoShare;->access$3100(Lcom/sec/internal/ims/csh/VideoShare;)V

    .line 516
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 520
    const/4 v0, 0x1

    .line 521
    .local v0, "retVal":Z
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x3

    if-eq v1, v2, :cond_1

    const/4 v2, 0x7

    if-eq v1, v2, :cond_0

    packed-switch v1, :pswitch_data_0

    .line 550
    const/4 v0, 0x0

    goto :goto_0

    .line 546
    :pswitch_0
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$InProgressState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/VideoShare;->access$500(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/util/State;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/csh/VideoShare;->access$3800(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V

    .line 547
    goto :goto_0

    .line 540
    :pswitch_1
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$InProgressState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/VideoShare;->access$900(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/VideoShareModule;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShare$InProgressState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v2}, Lcom/sec/internal/ims/csh/VideoShare;->access$200(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v2

    iget-wide v2, v2, Lcom/sec/internal/ims/csh/CshInfo;->shareId:J

    const/16 v4, 0x1e

    invoke-virtual {v1, v2, v3, v4}, Lcom/sec/internal/ims/csh/VideoShareModule;->notifyApprochingVsMaxDuration(JI)V

    .line 542
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$InProgressState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/VideoShare;->access$3600(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/util/State;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/csh/VideoShare;->access$3700(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V

    .line 543
    goto :goto_0

    .line 528
    :pswitch_2
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$InProgressState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/VideoShare;->access$3200(Lcom/sec/internal/ims/csh/VideoShare;)V

    .line 529
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$InProgressState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/VideoShare;->access$200(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v1

    sget-object v2, Lcom/gsma/services/rcs/sharing/video/VideoSharing$ReasonCode;->REJECTED_BY_REMOTE:Lcom/gsma/services/rcs/sharing/video/VideoSharing$ReasonCode;

    invoke-virtual {v2}, Lcom/gsma/services/rcs/sharing/video/VideoSharing$ReasonCode;->toInt()I

    move-result v2

    iput v2, v1, Lcom/sec/internal/ims/csh/CshInfo;->reasonCode:I

    .line 530
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$InProgressState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/VideoShare;->access$3300(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/util/State;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/csh/VideoShare;->access$3400(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V

    .line 531
    goto :goto_0

    .line 534
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$InProgressState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/VideoShare;->access$2700(Lcom/sec/internal/ims/csh/VideoShare;)V

    .line 535
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$InProgressState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/VideoShare;->access$200(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v1

    sget-object v2, Lcom/gsma/services/rcs/sharing/video/VideoSharing$ReasonCode;->ABORTED_BY_USER:Lcom/gsma/services/rcs/sharing/video/VideoSharing$ReasonCode;

    invoke-virtual {v2}, Lcom/gsma/services/rcs/sharing/video/VideoSharing$ReasonCode;->toInt()I

    move-result v2

    iput v2, v1, Lcom/sec/internal/ims/csh/CshInfo;->reasonCode:I

    .line 536
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$InProgressState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/VideoShare;->access$1700(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/util/State;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/csh/VideoShare;->access$3500(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V

    .line 537
    goto :goto_0

    .line 523
    :cond_1
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/csh/VshOrientation;

    .line 524
    .local v1, "orientation":Lcom/sec/internal/ims/csh/VshOrientation;
    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShare$InProgressState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v2}, Lcom/sec/internal/ims/csh/VideoShare;->access$300(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/IvshServiceInterface;

    move-result-object v2

    invoke-interface {v2, v1}, Lcom/sec/internal/ims/csh/IvshServiceInterface;->setVshPhoneOrientation(Lcom/sec/internal/ims/csh/VshOrientation;)V

    .line 525
    nop

    .line 553
    .end local v1    # "orientation":Lcom/sec/internal/ims/csh/VshOrientation;
    :goto_0
    return v0

    :pswitch_data_0
    .packed-switch 0x9
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
