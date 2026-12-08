.class Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow$1;
.super Ljava/lang/Object;
.source "AccountLoginFlow.java"

# interfaces
.implements Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/AccountLoginListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;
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

    .line 60
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAccountLoggedIn(Ljava/lang/String;)V
    .locals 6
    .param p1, "account"    # Ljava/lang/String;

    .line 63
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onAccountLoggedIn: account:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 68
    const/4 v0, 0x0

    const/4 v1, -0x1

    if-nez p1, :cond_0

    .line 69
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v0, v1, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 70
    return-void

    .line 73
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;

    invoke-static {v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->access$100(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    invoke-static {v2, p1, v3}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->access$200(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;Ljava/lang/String;Z)V

    .line 76
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;

    invoke-static {v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->access$100(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 77
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->access$000()Ljava/lang/String;

    move-result-object v2

    const-string v3, "onAccountLoggedIn: MSISDN login"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;

    iget-object v2, v2, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;

    iget-object v3, v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v3

    const-string v4, "oauth_mode_activation"

    const-string v5, "oauth"

    invoke-static {v2, v3, v4, v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->save(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;

    iget-object v2, v2, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;

    invoke-static {v3}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->access$300(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;)J

    move-result-wide v3

    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;

    iget-object v5, v5, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v3, v4, v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->enableAccount(JLjava/lang/String;)V

    .line 82
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;

    const/4 v3, 0x1

    invoke-virtual {v2, v3, v0, v1, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    goto :goto_0

    .line 84
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onAccountLoggedIn: performing change activation"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;

    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->access$400(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;)V

    .line 87
    :goto_0
    return-void
.end method
