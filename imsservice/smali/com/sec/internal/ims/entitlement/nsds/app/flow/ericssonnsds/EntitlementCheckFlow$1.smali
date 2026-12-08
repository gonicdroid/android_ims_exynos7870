.class Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/EntitlementCheckFlow$1;
.super Ljava/lang/Object;
.source "EntitlementCheckFlow.java"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/EntitlementCheckFlow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/EntitlementCheckFlow;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/EntitlementCheckFlow;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/EntitlementCheckFlow;

    .line 315
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/EntitlementCheckFlow$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/EntitlementCheckFlow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 4
    .param p1, "sharedPreferences"    # Landroid/content/SharedPreferences;
    .param p2, "key"    # Ljava/lang/String;

    .line 318
    const-string/jumbo v0, "sent_token_to_server"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 319
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/EntitlementCheckFlow$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/EntitlementCheckFlow;

    iget-object v0, v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/EntitlementCheckFlow;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/EntitlementCheckFlow$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/EntitlementCheckFlow;

    iget-object v1, v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/EntitlementCheckFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    .line 320
    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    .line 319
    invoke-static {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->isGcmTokenSentToServer(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    .line 321
    .local v0, "isTokenSent":Z
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/EntitlementCheckFlow;->access$000()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "PREF_SENT_TOKEN_TO_SERVER: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 322
    if-eqz v0, :cond_0

    .line 323
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/EntitlementCheckFlow$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/EntitlementCheckFlow;

    invoke-static {v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/EntitlementCheckFlow;->access$100(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/EntitlementCheckFlow;)V

    .line 326
    .end local v0    # "isTokenSent":Z
    :cond_0
    return-void
.end method
