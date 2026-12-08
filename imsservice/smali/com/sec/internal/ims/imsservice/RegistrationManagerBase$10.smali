.class Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$10;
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

    .line 8475
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$10;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 12
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 8478
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 8480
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

    .line 8481
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    const-string v3, "com.sec.android.internal.ims.FLIGHT_MODE"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 8482
    const/4 v1, -0x1

    const-string/jumbo v3, "powerofftriggered"

    invoke-virtual {p2, v3, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    .line 8484
    .local v3, "powerOff":I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "powerOff :"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8485
    const/4 v4, 0x1

    if-eq v3, v1, :cond_0

    .line 8486
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$10;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->setDeviceShutdown(Z)V

    .line 8494
    :cond_0
    const/4 v1, 0x0

    .local v1, "phoneId":I
    :goto_0
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$10;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    iget-object v5, v5, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->mSimManagers:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v1, v5, :cond_5

    .line 8495
    const/4 v5, 0x0

    .line 8496
    .local v5, "deregisterRequires":Z
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$10;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-virtual {v6, v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getPendingRegistration(I)Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 8497
    .local v7, "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v8

    .line 8498
    .local v8, "prof":Lcom/sec/ims/settings/ImsProfile;
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v10, "profile : "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Lcom/sec/ims/settings/ImsProfile;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v2, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8500
    const/4 v9, 0x2

    new-array v9, v9, [Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    const/4 v10, 0x0

    sget-object v11, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    aput-object v11, v9, v10

    sget-object v10, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    aput-object v10, v9, v4

    invoke-virtual {v7, v9}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isOneOf([Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)Z

    move-result v9

    if-eqz v9, :cond_1

    .line 8501
    const/16 v9, 0x17

    invoke-virtual {v7, v9}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 8502
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "onReceive: FLIGHT_MODE is changed - reason : "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v10, v7, Lcom/sec/internal/ims/imsservice/RegisterTask;->mDeregiReason:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v2, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8504
    const/4 v5, 0x1

    .line 8506
    :cond_1
    iget-object v9, v7, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v9}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v9

    if-eqz v9, :cond_2

    .line 8507
    const/4 v5, 0x0

    .line 8509
    .end local v7    # "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    .end local v8    # "prof":Lcom/sec/ims/settings/ImsProfile;
    :cond_2
    goto :goto_1

    .line 8510
    :cond_3
    if-eqz v5, :cond_4

    .line 8511
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$10;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    const/16 v7, 0xc

    invoke-virtual {v6, v7, v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->sendDeregister(II)V

    .line 8494
    .end local v5    # "deregisterRequires":Z
    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 8515
    .end local v1    # "phoneId":I
    .end local v3    # "powerOff":I
    :cond_5
    return-void
.end method
