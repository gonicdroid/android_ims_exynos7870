.class Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$12;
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

    .line 8529
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$12;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 10
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 8532
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 8533
    .local v0, "action":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Received Intent : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "RegiMgrBase"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8535
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    const-string v3, "android.intent.action.retryTimeExpired"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x2

    const/16 v4, 0xb

    const/4 v5, 0x0

    if-eqz v1, :cond_4

    .line 8536
    const-string v1, "EXTRA_PHONE_ID"

    invoke-virtual {p2, v1, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 8537
    .local v1, "phoneId":I
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$12;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-virtual {v5, v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getPendingRegistration(I)Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;

    move-result-object v5

    .line 8538
    .local v5, "rtl":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    if-nez v5, :cond_0

    .line 8539
    return-void

    .line 8541
    :cond_0
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 8542
    .local v7, "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v8

    invoke-virtual {v8}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v8

    if-eq v8, v4, :cond_1

    .line 8543
    goto :goto_0

    .line 8546
    :cond_1
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$12;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->access$400(Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;)Landroid/app/PendingIntent;

    move-result-object v8

    if-eqz v8, :cond_2

    .line 8547
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$12;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    iget-object v8, v8, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->mContext:Landroid/content/Context;

    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$12;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-static {v9}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->access$400(Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;)Landroid/app/PendingIntent;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/sec/internal/ims/util/AlarmTimer;->stop(Landroid/content/Context;Landroid/app/PendingIntent;)V

    .line 8548
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$12;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    const/4 v9, 0x0

    invoke-static {v8, v9}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->access$402(Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;Landroid/app/PendingIntent;)Landroid/app/PendingIntent;

    .line 8551
    :cond_2
    const-string v8, "RetrySetupEventReceiver: release throttle pdn fail"

    invoke-static {v2, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8552
    iget-object v8, v7, Lcom/sec/internal/ims/imsservice/RegisterTask;->mGovernor:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    const/4 v9, 0x4

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->releaseThrottle(I)V

    .line 8553
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$12;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v8, v3, v9}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->sendMessage(Landroid/os/Message;)Z

    .line 8554
    .end local v7    # "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    goto :goto_0

    .line 8541
    .end local v1    # "phoneId":I
    .end local v5    # "rtl":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    :cond_3
    goto :goto_2

    .line 8555
    :cond_4
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    const-string v6, "android.intent.action.retrySetupData"

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 8556
    const-string/jumbo v1, "phone"

    invoke-virtual {p2, v1, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 8557
    .restart local v1    # "phoneId":I
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$12;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-virtual {v5, v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getPendingRegistration(I)Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;

    move-result-object v5

    .line 8558
    .restart local v5    # "rtl":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    if-nez v5, :cond_5

    .line 8559
    return-void

    .line 8561
    :cond_5
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$12;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->access$400(Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;)Landroid/app/PendingIntent;

    move-result-object v6

    if-eqz v6, :cond_6

    .line 8562
    const-string v3, "Operator default timer is running, No need update T3396 timer"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8563
    return-void

    .line 8566
    :cond_6
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_a

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 8567
    .restart local v7    # "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v8

    invoke-virtual {v8}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v8

    if-eq v8, v4, :cond_7

    .line 8568
    goto :goto_1

    .line 8570
    :cond_7
    iget-object v8, v7, Lcom/sec/internal/ims/imsservice/RegisterTask;->mGovernor:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    iget-boolean v8, v8, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->mNonVoLTESimByPdnFail:Z

    if-eqz v8, :cond_8

    .line 8571
    const-string v8, "ignore T3396 expired, it is Non Volte sim"

    invoke-static {v2, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8572
    goto :goto_1

    .line 8574
    :cond_8
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$12;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v8, v3, v9}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->sendMessage(Landroid/os/Message;)Z

    .line 8575
    .end local v7    # "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    goto :goto_1

    .line 8555
    .end local v1    # "phoneId":I
    .end local v5    # "rtl":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    :cond_9
    :goto_2
    nop

    .line 8577
    :cond_a
    return-void
.end method
