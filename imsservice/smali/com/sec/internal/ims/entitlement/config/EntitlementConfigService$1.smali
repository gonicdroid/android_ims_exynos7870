.class Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService$1;
.super Landroid/content/BroadcastReceiver;
.source "EntitlementConfigService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;

    .line 72
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService$1;->this$0:Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 75
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService$1;->this$0:Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;

    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->access$000(Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 76
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService$1;->this$0:Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;

    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->access$100(Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;)V

    .line 78
    :cond_0
    return-void
.end method
