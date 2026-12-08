.class Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr$1;
.super Landroid/content/BroadcastReceiver;
.source "RegistrationGovernorSpr.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;

    .line 165
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr$1;->this$0:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 168
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "intent = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnSpr"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 172
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v2, "com.sec.sprint.wfc.HRADRESET_SUCCESS"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 173
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr$1;->this$0:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;

    iput-boolean v2, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mIsPermanentStopped:Z

    .line 174
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->resetRetry()V

    .line 175
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr$1;->this$0:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->stopRetryTimer()V

    .line 176
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr$1;->this$0:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;

    iget-object v0, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr$1;->this$0:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;

    iget-object v1, v1, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    goto :goto_0

    .line 177
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v3, "com.sec.android.app.secsetupwizard.SETUPWIZARD_COMPLETE"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 181
    :cond_1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v3, "com.samsung.android.messaging.action.REQUEST_RCS_REGISTRATION"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 182
    const-string v0, "Try register when user trigger rcs registration on MSG app"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getConfigModule()Lcom/sec/internal/ims/config/ConfigModule;

    move-result-object v0

    .line 184
    .local v0, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr$1;->this$0:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;

    iget-object v1, v1, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->setAcsCompleteStatus(Z)V

    .line 185
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr$1;->this$0:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;

    iget-object v1, v1, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr$1;->this$0:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;

    iget-object v2, v2, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSpr;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 187
    .end local v0    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    :cond_2
    :goto_0
    return-void
.end method
