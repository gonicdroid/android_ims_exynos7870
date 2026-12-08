.class Lcom/sec/internal/ims/presence/PresenceModule$2;
.super Landroid/content/BroadcastReceiver;
.source "PresenceModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/presence/PresenceModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/presence/PresenceModule;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/presence/PresenceModule;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/presence/PresenceModule;

    .line 286
    iput-object p1, p0, Lcom/sec/internal/ims/presence/PresenceModule$2;->this$0:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 289
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onReceive: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PresenceModule"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 290
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.sec.internal.ims.presence.retry_subscribe"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 291
    const-string v0, "KEY_SUBSCRIPTION_ID"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 292
    .local v0, "subscriptionId":Ljava/lang/String;
    const/4 v1, 0x0

    const-string v2, "KEY_PHONE_ID"

    invoke-virtual {p2, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 293
    .local v1, "phoneId":I
    if-eqz v0, :cond_0

    .line 294
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule$2;->this$0:Lcom/sec/internal/ims/presence/PresenceModule;

    const/16 v3, 0x20

    .line 295
    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->access$000(Lcom/sec/internal/ims/presence/PresenceModule;Ljava/lang/String;I)Lcom/sec/internal/ims/presence/PresenceModule$Subscription;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    .line 294
    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/presence/PresenceModule;->sendMessage(Landroid/os/Message;)Z

    .line 298
    .end local v0    # "subscriptionId":Ljava/lang/String;
    .end local v1    # "phoneId":I
    :cond_0
    return-void
.end method
