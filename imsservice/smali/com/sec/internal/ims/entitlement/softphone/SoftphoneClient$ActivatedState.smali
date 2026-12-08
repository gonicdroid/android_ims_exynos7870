.class Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ActivatedState;
.super Lcom/sec/internal/ims/util/State;
.source "SoftphoneClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ActivatedState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)V
    .locals 0

    .line 2839
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ActivatedState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;
    .param p2, "x1"    # Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$1;

    .line 2839
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ActivatedState;-><init>(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)V

    return-void
.end method


# virtual methods
.method public processMessage(Landroid/os/Message;)Z
    .locals 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 2842
    const/4 v0, 0x1

    .line 2843
    .local v0, "retVal":Z
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ActivatedState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget-object v1, v1, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "state: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ActivatedState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v3}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$7100(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)Lcom/sec/internal/ims/util/IState;

    move-result-object v3

    invoke-interface {v3}, Lcom/sec/internal/ims/util/IState;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", msg: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 2844
    iget v1, p1, Landroid/os/Message;->what:I

    const/16 v2, 0xe

    if-eq v1, v2, :cond_8

    const/16 v2, 0x3f6

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eq v1, v2, :cond_7

    const/16 v2, 0x10

    if-eq v1, v2, :cond_6

    const/16 v2, 0x11

    if-eq v1, v2, :cond_5

    const/16 v2, 0x3f8

    if-eq v1, v2, :cond_4

    const/16 v2, 0x3f9

    if-eq v1, v2, :cond_3

    const/16 v2, 0x404

    if-eq v1, v2, :cond_1

    const/16 v2, 0x405

    if-eq v1, v2, :cond_0

    .line 2887
    const/4 v0, 0x0

    goto/16 :goto_1

    .line 2882
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ActivatedState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget-object v1, v1, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string v2, "defer release for relogin request"

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 2883
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ActivatedState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v1, p1}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$7900(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Landroid/os/Message;)V

    .line 2884
    goto :goto_1

    .line 2877
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ActivatedState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget-object v1, v1, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string v2, "handle relogin request"

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 2878
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ActivatedState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget v2, p1, Landroid/os/Message;->arg1:I

    iget v5, p1, Landroid/os/Message;->arg2:I

    if-ne v5, v3, :cond_2

    goto :goto_0

    :cond_2
    move v3, v4

    :goto_0
    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$7800(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;IZ)V

    .line 2879
    goto :goto_1

    .line 2871
    :cond_3
    iget v1, p1, Landroid/os/Message;->arg1:I

    const/16 v2, 0x580

    if-eq v1, v2, :cond_9

    .line 2872
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ActivatedState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    const/4 v2, 0x0

    invoke-static {v1, v4, v2}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$7700(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;ZLjava/lang/String;)V

    goto :goto_1

    .line 2858
    :cond_4
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ActivatedState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$7400(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Ljava/lang/String;)V

    .line 2859
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ActivatedState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v1}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$7500(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)Lcom/sec/internal/ims/util/State;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$7600(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Lcom/sec/internal/ims/util/IState;)V

    .line 2860
    goto :goto_1

    .line 2850
    :cond_5
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ActivatedState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v1}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$7200(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)V

    .line 2851
    goto :goto_1

    .line 2854
    :cond_6
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ActivatedState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget v2, p1, Landroid/os/Message;->arg1:I

    invoke-static {v1, v2}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$7300(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;I)V

    .line 2855
    goto :goto_1

    .line 2863
    :cond_7
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ActivatedState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    const-string v2, "AKA failed."

    invoke-static {v1, v4, v2}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$7700(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;ZLjava/lang/String;)V

    .line 2864
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ActivatedState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v1}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$1800(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v1

    invoke-virtual {v1, v4, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    .line 2865
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ActivatedState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v1}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$7200(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)V

    .line 2866
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ActivatedState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    const/16 v2, 0x3fa

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->sendMessage(I)V

    .line 2867
    goto :goto_1

    .line 2846
    :cond_8
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ActivatedState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v1}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$300(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)V

    .line 2847
    nop

    .line 2891
    :cond_9
    :goto_1
    return v0
.end method
