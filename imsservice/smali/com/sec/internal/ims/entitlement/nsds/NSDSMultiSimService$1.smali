.class Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService$1;
.super Landroid/content/BroadcastReceiver;
.source "NSDSMultiSimService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;

    .line 93
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 96
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;

    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->access$000(Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 97
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->access$100(Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;Z)V

    .line 99
    :cond_0
    return-void
.end method
