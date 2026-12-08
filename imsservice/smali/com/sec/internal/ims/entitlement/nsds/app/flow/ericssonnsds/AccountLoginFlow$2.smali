.class Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow$2;
.super Landroid/content/BroadcastReceiver;
.source "AccountLoginFlow.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->registerReceivers()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;

    .line 156
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow$2;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "result"    # Landroid/content/Intent;

    .line 159
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.sec.internal.vsim.action.OAUTH_RESULT"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, -0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_2

    .line 160
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v4, "onReceive: authorization code received"

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    const-string v0, "com.sec.internal.vsim.OAUTH_MSISDN_LOGIN_REQUESTED"

    invoke-virtual {p2, v0, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    .line 162
    .local v0, "isMsisdnLogin":Z
    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow$2;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;

    invoke-static {v4}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->access$100(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 164
    const-string v4, "com.sec.internal.vsim.OAUTH_AUTHORIZATION_CODE"

    invoke-virtual {p2, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 165
    .local v4, "authCode":Ljava/lang/String;
    const-string v5, "com.sec.internal.vsim.OAUTH_SESSION_COOKIE"

    invoke-virtual {p2, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 167
    .local v5, "sessionId":Ljava/lang/String;
    if-eqz v4, :cond_1

    if-nez v5, :cond_0

    if-eqz v0, :cond_1

    .line 168
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow$2;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;

    iget-object v2, v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mUserAgent:Ljava/lang/String;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow$2;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;

    iget-object v3, v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mImeiForUA:Ljava/lang/String;

    invoke-static {v1, v4, v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->access$500(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow$2;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;

    iget-object v1, v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow$2;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;

    iget-object v2, v2, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v2

    const-string v3, "oauth_session_cookie"

    invoke-static {v1, v2, v3, v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->save(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 172
    :cond_1
    iget-object v6, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow$2;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;

    invoke-virtual {v6, v3, v1, v2, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    goto :goto_0

    .line 174
    .end local v0    # "isMsisdnLogin":Z
    .end local v4    # "authCode":Ljava/lang/String;
    .end local v5    # "sessionId":Ljava/lang/String;
    :cond_2
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v4, "com.sec.internal.vsim.action.OAUTH_CANCEL"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 175
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v4, "onReceive: authorization is canceled"

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 176
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow$2;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;

    const/16 v4, 0x834

    invoke-virtual {v0, v3, v1, v2, v4}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    goto :goto_1

    .line 174
    :cond_3
    :goto_0
    nop

    .line 178
    :goto_1
    return-void
.end method
