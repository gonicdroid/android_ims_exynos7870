.class Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$2;
.super Landroid/content/BroadcastReceiver;
.source "RegistrationManagerBase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    .line 399
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$2;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 402
    sget-object v0, Lcom/sec/ims/extensions/Extensions$Intent;->ACTION_USER_SWITCHED:Ljava/lang/String;

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 403
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$2;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->access$100(Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;)I

    move-result v0

    invoke-static {}, Lcom/sec/ims/extensions/Extensions$ActivityManager;->getCurrentUser()I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 404
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "User Switch "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$2;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->access$100(Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 405
    invoke-static {}, Lcom/sec/ims/extensions/Extensions$ActivityManager;->getCurrentUser()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 404
    const-string v1, "RegiMgrBase"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 406
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$2;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-static {}, Lcom/sec/ims/extensions/Extensions$ActivityManager;->getCurrentUser()I

    move-result v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->access$102(Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;I)I

    .line 408
    invoke-static {}, Lcom/sec/ims/extensions/Extensions$Environment;->initForCurrentUser()V

    .line 409
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$2;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    const/16 v1, 0x3e8

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->removeMessages(I)V

    .line 410
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$2;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->sendEmptyMessage(I)Z

    .line 413
    :cond_0
    return-void
.end method
