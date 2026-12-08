.class Lcom/sec/internal/ims/scab/CABServiceModule$3;
.super Landroid/content/BroadcastReceiver;
.source "CABServiceModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/scab/CABServiceModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/scab/CABServiceModule;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/scab/CABServiceModule;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/scab/CABServiceModule;

    .line 234
    iput-object p1, p0, Lcom/sec/internal/ims/scab/CABServiceModule$3;->this$0:Lcom/sec/internal/ims/scab/CABServiceModule;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 237
    invoke-static {}, Lcom/sec/internal/ims/scab/CABServiceModule;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onReceive "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 238
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.samsung.nsds.action.RECIEVED_PUSH_NOTIFICATION"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 240
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule$3;->this$0:Lcom/sec/internal/ims/scab/CABServiceModule;

    invoke-static {v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->access$800(Lcom/sec/internal/ims/scab/CABServiceModule;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 241
    invoke-static {}, Lcom/sec/internal/ims/scab/CABServiceModule;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAB service is not available."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 242
    return-void

    .line 244
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 245
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "msisdn_list"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    .line 247
    .local v1, "msdnList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string/jumbo v2, "orig_push_message"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 248
    .local v2, "pushMessage":Ljava/lang/String;
    const-string/jumbo v3, "pns_type"

    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 249
    .local v3, "pnsType":Ljava/lang/String;
    const-string/jumbo v4, "pns_subtype"

    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 250
    .local v4, "pnsSubType":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/scab/CABServiceModule;->access$000()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "onReceivePushNotification: pnsType:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ", pnsSubType"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ", msisdnList: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, ", message:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 255
    invoke-static {v3, v4}, Lcom/sec/internal/ims/scab/XDMPushNotification;->isXDMPushNotification(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 256
    new-instance v5, Lcom/sec/internal/ims/scab/XDMPushNotification;

    invoke-direct {v5, v3, v4, v1, v2}, Lcom/sec/internal/ims/scab/XDMPushNotification;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V

    .line 258
    .local v5, "xdmNotification":Lcom/sec/internal/ims/scab/XDMPushNotification;
    iget-object v6, p0, Lcom/sec/internal/ims/scab/CABServiceModule$3;->this$0:Lcom/sec/internal/ims/scab/CABServiceModule;

    const/16 v7, 0x14

    invoke-virtual {v6, v7, v5}, Lcom/sec/internal/ims/scab/CABServiceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/scab/CABServiceModule;->sendMessage(Landroid/os/Message;)Z

    .line 261
    .end local v0    # "extras":Landroid/os/Bundle;
    .end local v1    # "msdnList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v2    # "pushMessage":Ljava/lang/String;
    .end local v3    # "pnsType":Ljava/lang/String;
    .end local v4    # "pnsSubType":Ljava/lang/String;
    .end local v5    # "xdmNotification":Lcom/sec/internal/ims/scab/XDMPushNotification;
    :cond_1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.samsung.nsds.action.SIT_REFRESHED"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 262
    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 263
    .restart local v0    # "extras":Landroid/os/Bundle;
    const-string/jumbo v1, "request_status"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    .line 264
    .local v1, "status":Z
    const-string v2, "line_msisdn"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 265
    .local v2, "msisdn":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/scab/CABServiceModule;->access$000()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "status : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 266
    invoke-static {}, Lcom/sec/internal/ims/scab/CABServiceModule;->access$000()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "msisdn : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 267
    if-eqz v1, :cond_2

    .line 268
    iget-object v3, p0, Lcom/sec/internal/ims/scab/CABServiceModule$3;->this$0:Lcom/sec/internal/ims/scab/CABServiceModule;

    invoke-static {v3, v2}, Lcom/sec/internal/ims/scab/CABServiceModule;->access$900(Lcom/sec/internal/ims/scab/CABServiceModule;Ljava/lang/String;)V

    .line 271
    .end local v0    # "extras":Landroid/os/Bundle;
    .end local v1    # "status":Z
    .end local v2    # "msisdn":Ljava/lang/String;
    :cond_2
    return-void
.end method
