.class Lcom/sec/internal/ims/scab/CABServiceModule$2;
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

    .line 208
    iput-object p1, p0, Lcom/sec/internal/ims/scab/CABServiceModule$2;->this$0:Lcom/sec/internal/ims/scab/CABServiceModule;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 211
    invoke-static {}, Lcom/sec/internal/ims/scab/CABServiceModule;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CABonReceive "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.samsung.nsds.action.ACCOUNT_LOGIN_COMPLETED"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "jansky_setup"

    const-string/jumbo v2, "request_status"

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    .line 213
    invoke-virtual {p2, v2, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    .line 214
    .local v0, "success":Z
    if-eqz v0, :cond_1

    .line 215
    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule$2;->this$0:Lcom/sec/internal/ims/scab/CABServiceModule;

    const/4 v3, 0x1

    invoke-static {v2, v3}, Lcom/sec/internal/ims/scab/CABServiceModule;->access$202(Lcom/sec/internal/ims/scab/CABServiceModule;Z)Z

    .line 216
    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule$2;->this$0:Lcom/sec/internal/ims/scab/CABServiceModule;

    invoke-static {v2}, Lcom/sec/internal/ims/scab/CABServiceModule;->access$200(Lcom/sec/internal/ims/scab/CABServiceModule;)Z

    move-result v3

    invoke-static {v2, v3, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->access$300(Lcom/sec/internal/ims/scab/CABServiceModule;ZLjava/lang/String;)V

    .line 217
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule$2;->this$0:Lcom/sec/internal/ims/scab/CABServiceModule;

    invoke-static {v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->access$400(Lcom/sec/internal/ims/scab/CABServiceModule;)V

    goto :goto_0

    .line 219
    .end local v0    # "success":Z
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v4, "com.samsung.nsds.action.ACCOUNT_LOGOUT_COMPLETED"

    invoke-static {v0, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 221
    invoke-virtual {p2, v2, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    .line 222
    .restart local v0    # "success":Z
    if-eqz v0, :cond_2

    .line 223
    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule$2;->this$0:Lcom/sec/internal/ims/scab/CABServiceModule;

    invoke-static {v2, v3}, Lcom/sec/internal/ims/scab/CABServiceModule;->access$202(Lcom/sec/internal/ims/scab/CABServiceModule;Z)Z

    .line 224
    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule$2;->this$0:Lcom/sec/internal/ims/scab/CABServiceModule;

    invoke-static {v2}, Lcom/sec/internal/ims/scab/CABServiceModule;->access$200(Lcom/sec/internal/ims/scab/CABServiceModule;)Z

    move-result v3

    invoke-static {v2, v3, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->access$300(Lcom/sec/internal/ims/scab/CABServiceModule;ZLjava/lang/String;)V

    .line 225
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule$2;->this$0:Lcom/sec/internal/ims/scab/CABServiceModule;

    invoke-static {v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->access$500(Lcom/sec/internal/ims/scab/CABServiceModule;)V

    .line 227
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule$2;->this$0:Lcom/sec/internal/ims/scab/CABServiceModule;

    invoke-static {v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->access$600(Lcom/sec/internal/ims/scab/CABServiceModule;)Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->cleanAllBufferDB()V

    .line 228
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule$2;->this$0:Lcom/sec/internal/ims/scab/CABServiceModule;

    invoke-static {v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->access$700(Lcom/sec/internal/ims/scab/CABServiceModule;)V

    goto :goto_1

    .line 219
    .end local v0    # "success":Z
    :cond_1
    :goto_0
    nop

    .line 231
    :cond_2
    :goto_1
    return-void
.end method
