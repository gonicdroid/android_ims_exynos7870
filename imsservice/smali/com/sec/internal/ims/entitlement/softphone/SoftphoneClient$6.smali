.class Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$6;
.super Landroid/content/BroadcastReceiver;
.source "SoftphoneClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    .line 699
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$6;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 702
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$6;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget-object v0, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string v1, "Receive Shutdown Intent"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 703
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$6;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    const/16 v1, 0x400

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->sendMessage(I)V

    .line 704
    return-void
.end method
