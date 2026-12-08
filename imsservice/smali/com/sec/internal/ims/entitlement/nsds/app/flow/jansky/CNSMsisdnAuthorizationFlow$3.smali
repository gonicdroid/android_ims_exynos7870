.class Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$3;
.super Ljava/lang/Object;
.source "CNSMsisdnAuthorizationFlow.java"

# interfaces
.implements Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/MSISDNAuthorizationListener;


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

    .line 113
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$3;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMsisdnAuthRequested(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseUseMsisdnAuth;Ljava/lang/String;)V
    .locals 13
    .param p1, "responseUseMsisdnAuth"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseUseMsisdnAuth;
    .param p2, "msisdn"    # Ljava/lang/String;

    .line 117
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$3;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;

    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->access$200(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$3;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;

    invoke-static {v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->access$500(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getActiveAccountId(Ljava/lang/String;)J

    move-result-wide v0

    .line 118
    .local v0, "accountId":J
    const/4 v8, 0x0

    const/4 v9, -0x1

    if-eqz p1, :cond_0

    iget-object v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseUseMsisdnAuth;->statusCode:Ljava/lang/String;

    .line 119
    const-string/jumbo v3, "success"

    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 120
    iget-object v10, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseUseMsisdnAuth;->statusCode:Ljava/lang/String;

    .line 121
    .local v10, "statusCode":Ljava/lang/String;
    iget-object v11, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseUseMsisdnAuth;->statusMessage:Ljava/lang/String;

    .line 122
    .local v11, "statusMessage":Ljava/lang/String;
    iget-object v12, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseUseMsisdnAuth;->transactionId:Ljava/lang/String;

    .line 124
    .local v12, "transactionId":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->access$000()Ljava/lang/String;

    move-result-object v2

    const-string v3, "onMsisdnAuthRequested: MSISDN authorization requested"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 125
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->access$000()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onMsisdnAuthRequested: statusCode: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 126
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->access$000()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onMsisdnAuthRequested: statusMessage: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->access$000()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onMsisdnAuthRequested: transactionId: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$3;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;

    invoke-static {v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->access$200(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    move-result-object v2

    move-wide v3, v0

    move-object v5, p2

    move-object v6, v12

    move-object v7, v11

    invoke-virtual/range {v2 .. v7}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->syncPendingLine(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 130
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$3;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;

    const/4 v3, 0x1

    invoke-virtual {v2, v3, v8, v9, v9}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 131
    return-void

    .line 133
    .end local v10    # "statusCode":Ljava/lang/String;
    .end local v11    # "statusMessage":Ljava/lang/String;
    .end local v12    # "transactionId":Ljava/lang/String;
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$3;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;

    invoke-static {v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->access$200(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$3;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;

    invoke-static {v3}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->access$600(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v1, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->isDummyAccount(JLjava/lang/String;)Z

    move-result v2

    const/16 v3, 0x899

    if-eqz v2, :cond_1

    .line 135
    new-instance v2, Landroid/content/Intent;

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$3;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;

    invoke-static {v4}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->access$700(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;)Landroid/content/Context;

    move-result-object v4

    const-class v5, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;

    invoke-direct {v2, v4, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 136
    .local v2, "intent":Landroid/content/Intent;
    const-string v4, "com.samsung.nsds.action.ACTION_REQUEST_LOGOUT"

    invoke-virtual {v2, v4}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 137
    const-string v4, "logout_reason_code"

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 138
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$3;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;

    invoke-static {v3}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->access$800(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;)Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 139
    .end local v2    # "intent":Landroid/content/Intent;
    goto :goto_0

    .line 140
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$3;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v8, v9, v3}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 142
    :goto_0
    return-void
.end method
