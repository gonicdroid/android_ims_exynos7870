.class Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$5;
.super Ljava/lang/Object;
.source "CNSMsisdnAuthorizationFlow.java"

# interfaces
.implements Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/GetPendingLineStatusListener;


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

    .line 170
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$5;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPendingLineStatusReceived(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetMsisdnAuthStatus;)V
    .locals 5
    .param p1, "responseGetMsisdnAuthStatus"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetMsisdnAuthStatus;

    .line 174
    const/4 v0, 0x0

    const/4 v1, -0x1

    if-eqz p1, :cond_0

    .line 175
    iget-object v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetMsisdnAuthStatus;->statusCode:Ljava/lang/String;

    const-string/jumbo v3, "success"

    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 176
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->access$000()Ljava/lang/String;

    move-result-object v2

    const-string v3, "onPendingLineStatusReceived: authorization success"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 177
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->access$000()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onPendingLineStatusReceived: statusCode: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetMsisdnAuthStatus;->statusCode:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 178
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->access$000()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onPendingLineStatusReceived: isRealTMOID: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetMsisdnAuthStatus;->isRealTMOID:Ljava/lang/Boolean;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    iget-object v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetMsisdnAuthStatus;->msisdns:Ljava/util/ArrayList;

    if-eqz v2, :cond_0

    .line 181
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$5;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;

    invoke-static {v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->access$200(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->syncPendingLines(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetMsisdnAuthStatus;)V

    .line 182
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$5;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;

    const/4 v3, 0x1

    invoke-virtual {v2, v3, v0, v1, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 183
    return-void

    .line 187
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow$5;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v0, v1, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/CNSMsisdnAuthorizationFlow;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 188
    return-void
.end method
