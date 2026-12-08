.class Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$4;
.super Ljava/lang/Object;
.source "CNSMsisdnAuthorizationFlow.java"

# interfaces
.implements Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/ObtainDummyTmoAccountListener;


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

    .line 145
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$4;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDummyTmoAccountReceived(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetDummyTmoId;)V
    .locals 4
    .param p1, "responseGetDummyTmoId"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetDummyTmoId;

    .line 149
    if-eqz p1, :cond_0

    .line 150
    iget-object v0, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetDummyTmoId;->statusCode:Ljava/lang/String;

    const-string/jumbo v1, "success"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 151
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onDummyTmoAccountReceived: authorization success"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDummyTmoAccountReceived: statusCode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetDummyTmoId;->statusCode:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDummyTmoAccountReceived: TmoId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetDummyTmoId;->tmoId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDummyTmoAccountReceived: emailId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetDummyTmoId;->emailId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 155
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDummyTmoAccountReceived: atn1: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetDummyTmoId;->atn1:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 157
    iget-object v0, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetDummyTmoId;->atn1:Ljava/lang/String;

    .line 159
    .local v0, "authCode":Ljava/lang/String;
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.sec.internal.vsim.action.OAUTH_RESULT"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 160
    .local v1, "intent":Landroid/content/Intent;
    const-string v2, "com.sec.internal.vsim.OAUTH_AUTHORIZATION_CODE"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 161
    const/4 v2, 0x1

    const-string v3, "com.sec.internal.vsim.OAUTH_MSISDN_LOGIN_REQUESTED"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 162
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$4;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;

    invoke-static {v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->access$900(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;)Landroid/content/Context;

    move-result-object v2

    sget-object v3, Lcom/sec/ims/extensions/ContextExt;->CURRENT_OR_SELF:Landroid/os/UserHandle;

    invoke-static {v2, v1, v3}, Lcom/sec/internal/ims/config/ImsUtil;->sendBroadcast(Landroid/content/Context;Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 163
    return-void

    .line 166
    .end local v0    # "authCode":Ljava/lang/String;
    .end local v1    # "intent":Landroid/content/Intent;
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$4;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;

    const/16 v1, 0x89a

    invoke-static {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->access$1000(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;I)V

    .line 167
    return-void
.end method
