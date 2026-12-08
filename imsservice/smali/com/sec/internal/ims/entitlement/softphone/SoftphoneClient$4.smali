.class Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$4;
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

    .line 662
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$4;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 665
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 666
    .local v0, "action":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$4;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget-object v1, v1, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Receive Alarm Intent, action: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 668
    const-string/jumbo v1, "refresh_token"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 669
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$4;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    const/16 v3, 0xf

    invoke-static {}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$900()[J

    move-result-object v4

    aget-wide v4, v4, v2

    long-to-int v4, v4

    const/4 v5, 0x0

    invoke-virtual {v1, v3, v2, v4, v5}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 670
    .local v1, "msg":Landroid/os/Message;
    const/4 v2, 0x3

    const-string v3, "attempt"

    invoke-virtual {p2, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 671
    .local v2, "attempt":I
    new-instance v4, Landroid/os/Bundle;

    invoke-direct {v4}, Landroid/os/Bundle;-><init>()V

    .line 672
    .local v4, "data":Landroid/os/Bundle;
    invoke-virtual {v4, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 673
    invoke-virtual {v1, v4}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 674
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$4;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->sendMessage(Landroid/os/Message;)V

    .line 675
    .end local v1    # "msg":Landroid/os/Message;
    .end local v2    # "attempt":I
    .end local v4    # "data":Landroid/os/Bundle;
    goto :goto_0

    :cond_0
    const-string/jumbo v1, "resend_sms"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 677
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$4;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    const/16 v3, 0x3fc

    invoke-static {v1, v3}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$1000(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;I)V

    .line 678
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$4;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    const/16 v3, 0x10

    invoke-virtual {v1, v3, v2}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->sendMessage(II)V

    .line 679
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$4;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v1}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$1100(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)V

    goto :goto_0

    .line 680
    :cond_1
    const-string/jumbo v1, "refresh_identity"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 681
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$4;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    const/16 v3, 0x404

    invoke-virtual {v1, v3, v2, v2}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->sendMessage(III)V

    goto :goto_0

    .line 683
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$4;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget-object v1, v1, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Unknown Alarm Intent Action!"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 685
    :goto_0
    return-void
.end method
