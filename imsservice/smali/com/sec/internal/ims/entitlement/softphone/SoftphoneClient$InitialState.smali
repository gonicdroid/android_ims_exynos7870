.class Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$InitialState;
.super Lcom/sec/internal/ims/util/State;
.source "SoftphoneClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "InitialState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)V
    .locals 0

    .line 2438
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$InitialState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;
    .param p2, "x1"    # Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$1;

    .line 2438
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$InitialState;-><init>(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 7

    .line 2441
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$InitialState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget-object v0, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$InitialState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v2}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$1700(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)Lcom/sec/internal/ims/util/IState;

    move-result-object v2

    invoke-interface {v2}, Lcom/sec/internal/ims/util/IState;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " enter."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 2456
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$InitialState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$1800(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2457
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$InitialState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v1}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$1900(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)Ljava/lang/String;

    move-result-object v2

    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$InitialState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    .line 2458
    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$400(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$InitialState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    .line 2459
    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$2000(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)Ljava/lang/String;

    move-result-object v5

    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$InitialState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$2100(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)I

    move-result v6

    .line 2457
    invoke-virtual/range {v1 .. v6}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->exchangeForAccessToken(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;I)V

    .line 2461
    :cond_0
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 8
    .param p1, "msg"    # Landroid/os/Message;

    .line 2465
    const/4 v0, 0x1

    .line 2466
    .local v0, "retVal":Z
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$InitialState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget-object v1, v1, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "state: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$InitialState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v3}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$2200(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)Lcom/sec/internal/ims/util/IState;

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

    .line 2467
    iget v1, p1, Landroid/os/Message;->what:I

    if-eqz v1, :cond_1

    const/16 v2, 0xf

    if-eq v1, v2, :cond_0

    .line 2492
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$InitialState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget-object v1, v1, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unexpected event "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", current state is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$InitialState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    .line 2493
    invoke-static {v3}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$2800(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)Lcom/sec/internal/ims/util/IState;

    move-result-object v3

    invoke-interface {v3}, Lcom/sec/internal/ims/util/IState;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", current status is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$InitialState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    .line 2494
    invoke-static {v3}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$2900(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2492
    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2495
    const/4 v0, 0x0

    goto :goto_0

    .line 2484
    :cond_0
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    .line 2485
    .local v1, "data":Landroid/os/Bundle;
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$InitialState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget v3, p1, Landroid/os/Message;->arg1:I

    iget v4, p1, Landroid/os/Message;->arg2:I

    int-to-long v4, v4

    const/4 v6, 0x3

    .line 2486
    const-string v7, "attempt"

    invoke-virtual {v1, v7, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v6

    .line 2485
    invoke-static {v2, v3, v4, v5, v6}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$2500(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;IJI)V

    .line 2487
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$InitialState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v2}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$2600(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)Lcom/sec/internal/ims/util/State;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$2700(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Lcom/sec/internal/ims/util/IState;)V

    .line 2488
    goto :goto_0

    .line 2469
    .end local v1    # "data":Landroid/os/Bundle;
    :cond_1
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;

    .line 2470
    .local v1, "txn":Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$InitialState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    const/16 v3, 0x64

    iget v4, p1, Landroid/os/Message;->arg1:I

    iget v5, p1, Landroid/os/Message;->arg2:I

    invoke-virtual {v2, v3, v4, v5}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->obtainMessage(III)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;->commit(Landroid/os/Message;)V

    .line 2478
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$InitialState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v2}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$2300(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)Lcom/sec/internal/ims/util/State;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$2400(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Lcom/sec/internal/ims/util/IState;)V

    .line 2479
    nop

    .line 2499
    .end local v1    # "txn":Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;
    :goto_0
    return v0
.end method
