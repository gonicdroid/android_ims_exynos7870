.class Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow$1;
.super Ljava/lang/Object;
.source "DeactivateLinesIfActiveInSESButNotLocallyFlow.java"

# interfaces
.implements Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/LineActivationChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->deactivateLine(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;

    .line 125
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public lineStatusChanged(JLjava/lang/String;IZ)V
    .locals 3
    .param p1, "lineId"    # J
    .param p3, "msisdn"    # Ljava/lang/String;
    .param p4, "lineStatus"    # I
    .param p5, "success"    # Z

    .line 128
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Reset service instance detail after de-activation"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "deactivateLine: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 130
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;

    iget-object v0, v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;

    iget-object v1, v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/sec/internal/ims/entitlement/util/DeviceIdHelper;->getDeviceId(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->deactivateLine(Ljava/lang/String;J)V

    .line 131
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;

    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->access$100(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 132
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;

    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->access$100(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 133
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;

    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->access$200(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;)Landroid/os/Message;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 134
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;

    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->access$200(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 137
    :cond_0
    return-void
.end method
