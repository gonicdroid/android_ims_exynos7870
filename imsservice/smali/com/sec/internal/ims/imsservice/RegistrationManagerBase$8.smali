.class Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$8;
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

    .line 8393
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$8;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 8396
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.ims.hvolte.MODE_SWITCH"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 8397
    const/4 v0, 0x0

    .line 8398
    .local v0, "hasVolteCall":Z
    const/4 v1, 0x0

    .line 8399
    .local v1, "needReregi":Z
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/volte2/VolteServiceModule;->NAME:Ljava/lang/String;

    .line 8400
    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 8401
    .local v2, "service":Lcom/sec/internal/ims/volte2/VolteServiceModule;
    if-eqz v2, :cond_0

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getSessionCount()I

    move-result v3

    if-lez v3, :cond_0

    .line 8402
    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getDefaultPhoneId()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->hasEmergencyCall(I)Z

    move-result v3

    if-nez v3, :cond_0

    .line 8403
    const/4 v0, 0x1

    .line 8405
    :cond_0
    if-nez v0, :cond_3

    .line 8406
    const/4 v3, 0x1

    const-string v4, "modeType"

    invoke-virtual {p2, v4, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    .line 8407
    .local v4, "dsacMode":I
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "DsacEventReceiver, dsac Mode : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "RegiMgrBase"

    invoke-static {v6, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8409
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$8;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->access$300(Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;)Z

    move-result v5

    if-eqz v5, :cond_1

    if-ne v4, v3, :cond_1

    .line 8410
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$8;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    const/4 v5, 0x0

    invoke-static {v3, v5}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->access$302(Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;Z)Z

    .line 8411
    const/4 v1, 0x1

    goto :goto_0

    .line 8412
    :cond_1
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$8;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->access$300(Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;)Z

    move-result v5

    if-nez v5, :cond_2

    const/4 v5, 0x2

    if-ne v4, v5, :cond_2

    .line 8413
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$8;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-static {v5, v3}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->access$302(Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;Z)Z

    .line 8414
    const/4 v1, 0x1

    .line 8417
    :cond_2
    :goto_0
    if-eqz v1, :cond_3

    .line 8418
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$8;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    const/16 v5, 0x92

    invoke-virtual {v3, v5}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->obtainMessage(I)Landroid/os/Message;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->sendMessage(Landroid/os/Message;)Z

    .line 8423
    .end local v0    # "hasVolteCall":Z
    .end local v1    # "needReregi":Z
    .end local v2    # "service":Lcom/sec/internal/ims/volte2/VolteServiceModule;
    .end local v4    # "dsacMode":I
    :cond_3
    return-void
.end method
