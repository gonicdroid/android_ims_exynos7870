.class Lcom/sec/internal/ims/scab/CABServiceModule$4;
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

    .line 274
    iput-object p1, p0, Lcom/sec/internal/ims/scab/CABServiceModule$4;->this$0:Lcom/sec/internal/ims/scab/CABServiceModule;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 277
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

    .line 278
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.samsung.jansksy.cab.action.CONSUMER_CONTACTS_DELETE_ALL"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 280
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule$4;->this$0:Lcom/sec/internal/ims/scab/CABServiceModule;

    invoke-static {v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->access$800(Lcom/sec/internal/ims/scab/CABServiceModule;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 281
    invoke-static {}, Lcom/sec/internal/ims/scab/CABServiceModule;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAB service is not available."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 282
    return-void

    .line 284
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule$4;->this$0:Lcom/sec/internal/ims/scab/CABServiceModule;

    const/16 v1, 0x12

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->sendMessage(Landroid/os/Message;)Z

    .line 286
    :cond_1
    return-void
.end method
