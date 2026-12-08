.class Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$2;
.super Ljava/lang/Object;
.source "CNSMsisdnAuthorizationFlow.java"

# interfaces
.implements Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/CancelMsisdnAuthListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;

    .line 83
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$2;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMsisdnAuthCanceled(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseCancelMsisdnAuth;Ljava/lang/String;)V
    .locals 8
    .param p1, "responseCancelMsisdnAuth"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseCancelMsisdnAuth;
    .param p2, "msisdn"    # Ljava/lang/String;

    .line 87
    const/4 v0, 0x0

    const/4 v1, -0x1

    if-eqz p1, :cond_1

    iget-object v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseCancelMsisdnAuth;->statusCode:Ljava/lang/String;

    .line 88
    const-string/jumbo v3, "success"

    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 89
    iget-object v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseCancelMsisdnAuth;->statusCode:Ljava/lang/String;

    .line 90
    .local v2, "statusCode":Ljava/lang/String;
    iget-object v3, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseCancelMsisdnAuth;->statusMessage:Ljava/lang/String;

    .line 91
    .local v3, "statusMessage":Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$2;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;

    invoke-static {v4}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->access$200(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    move-result-object v4

    invoke-virtual {v4, p2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getPendingLineDetail(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;

    move-result-object v4

    .line 93
    .local v4, "detail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->access$000()Ljava/lang/String;

    move-result-object v5

    const-string v6, "onMsisdnAuthCanceled: MSISDN auth cancellation requested"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->access$000()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "onMsisdnAuthCanceled: statusCode: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->access$000()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "onMsisdnAuthCanceled: statusMessage: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    if-eqz v4, :cond_0

    .line 98
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->access$000()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "onMsisdnAuthCanceled: MSISDN: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;->msisdn:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->access$000()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "onMsisdnAuthCanceled: TID: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;->tid:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$2;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;

    invoke-static {v5}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->access$200(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    move-result-object v5

    iget-object v6, v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;->msisdn:Ljava/lang/String;

    iget-object v7, v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;->tid:Ljava/lang/String;

    invoke-virtual {v5, v6, v7}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->deletePendingLine(Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$2;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;

    const/4 v6, 0x1

    invoke-virtual {v5, v6, v0, v1, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 103
    return-void

    .line 105
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->access$000()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "onMsisdnAuthCanceled: pending line not found for: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    .end local v2    # "statusCode":Ljava/lang/String;
    .end local v3    # "statusMessage":Ljava/lang/String;
    .end local v4    # "detail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineDetail;
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$2;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;

    const/4 v3, 0x0

    const/16 v4, 0x898

    invoke-virtual {v2, v3, v0, v1, v4}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 110
    return-void
.end method
