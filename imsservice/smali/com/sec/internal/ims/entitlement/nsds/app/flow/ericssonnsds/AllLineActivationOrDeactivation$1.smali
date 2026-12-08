.class Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation$1;
.super Ljava/lang/Object;
.source "AllLineActivationOrDeactivation.java"

# interfaces
.implements Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/LineActivationChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation;

    .line 40
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public lineStatusChanged(JLjava/lang/String;IZ)V
    .locals 5
    .param p1, "lineId"    # J
    .param p3, "msisdn"    # Ljava/lang/String;
    .param p4, "lineStatus"    # I
    .param p5, "success"    # Z

    .line 43
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "lineStatusChanged: lineStatus "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " success "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 44
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "lineStatusChanged: msisdn "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation;

    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation;->access$100(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 47
    const/4 v0, 0x1

    if-nez p5, :cond_0

    .line 49
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation;

    invoke-static {v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation;->access$200(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    .line 51
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation;

    invoke-static {v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation;->access$300(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 52
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation;

    invoke-static {v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation;->access$300(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 53
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation;

    invoke-static {v1, p4}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation;->access$402(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation;I)I

    .line 54
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation;

    invoke-static {v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation;->access$200(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, -0x1

    invoke-virtual {v1, v2, v3, v4, v4}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 56
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation;

    invoke-static {v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation;->access$200(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AllLineActivationOrDeactivation;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 58
    :cond_1
    return-void
.end method
