.class Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow$1;
.super Ljava/lang/Object;
.source "TmoSimSwapFlow.java"

# interfaces
.implements Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/AccountLogoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;

    .line 56
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAccountLoggedOut(Z)V
    .locals 8
    .param p1, "success"    # Z

    .line 59
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onAccountLoggedOut: success "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;

    const-string v3, "com.samsung.nsds.action.ACCOUNT_LOGOUT_COMPLETED"

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, -0x1

    const/4 v7, -0x1

    invoke-static/range {v2 .. v7}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->access$100(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;Ljava/lang/String;ZLjava/lang/String;II)V

    .line 62
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;

    const/4 v1, -0x1

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v1, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 63
    return-void
.end method
