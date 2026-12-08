.class Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE$1;
.super Landroid/content/BroadcastReceiver;
.source "RegistrationGovernorSprPreVoLTE.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;

    .line 127
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE$1;->this$0:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 130
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "intent = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnSprPreVoLTE"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v2, "com.sec.sprint.wfc.HRADRESET_SUCCESS"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 135
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE$1;->this$0:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;

    iput-boolean v2, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mIsPermanentStopped:Z

    .line 136
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->resetRetry()V

    .line 137
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE$1;->this$0:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->stopRetryTimer()V

    .line 138
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE$1;->this$0:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;

    iget-object v0, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE$1;->this$0:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;

    iget-object v1, v1, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    goto :goto_0

    .line 139
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v3, "com.sec.android.app.secsetupwizard.SETUPWIZARD_COMPLETE"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 143
    :cond_1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v3, "com.samsung.android.messaging.action.REQUEST_RCS_REGISTRATION"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 144
    const-string v0, "Try register when user trigger rcs registration on MSG app"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 145
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getConfigModule()Lcom/sec/internal/ims/config/ConfigModule;

    move-result-object v0

    .line 146
    .local v0, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE$1;->this$0:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;

    iget-object v1, v1, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->setAcsCompleteStatus(Z)V

    .line 147
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE$1;->this$0:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;

    iget-object v1, v1, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE$1;->this$0:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;

    iget-object v2, v2, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 149
    .end local v0    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    :cond_2
    :goto_0
    return-void
.end method
