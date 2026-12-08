.class Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/EntitlementCheckFlow$2;
.super Ljava/lang/Object;
.source "EntitlementCheckFlow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/EntitlementCheckFlow;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/EntitlementCheckFlow;

.field final synthetic val$intent:Landroid/content/Intent;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/EntitlementCheckFlow;Landroid/content/Intent;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/EntitlementCheckFlow;

    .line 519
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/EntitlementCheckFlow$2;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/EntitlementCheckFlow;

    iput-object p2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/EntitlementCheckFlow$2;->val$intent:Landroid/content/Intent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 522
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/EntitlementCheckFlow$2;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/EntitlementCheckFlow;

    iget-object v0, v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/EntitlementCheckFlow;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/EntitlementCheckFlow$2;->val$intent:Landroid/content/Intent;

    sget-object v2, Lcom/sec/ims/extensions/ContextExt;->CURRENT_OR_SELF:Landroid/os/UserHandle;

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/config/ImsUtil;->sendBroadcast(Landroid/content/Context;Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 523
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/EntitlementCheckFlow;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "notifyNSDSFlowResponse: sent now"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 524
    return-void
.end method
