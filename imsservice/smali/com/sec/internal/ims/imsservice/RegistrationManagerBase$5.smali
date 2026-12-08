.class Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$5;
.super Ljava/lang/Object;
.source "RegistrationManagerBase.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->sendReRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

.field final synthetic val$task:Lcom/sec/internal/ims/imsservice/RegisterTask;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;Lcom/sec/internal/ims/imsservice/RegisterTask;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    .line 1367
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$5;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    iput-object p2, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$5;->val$task:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 1370
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$5;->val$task:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v1, :cond_2

    .line 1371
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$5;->val$task:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mIsUpdateRegistering:Z

    .line 1372
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsEur(I)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$5;->val$task:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-object v0, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mProfile:Lcom/sec/ims/settings/ImsProfile;

    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsOnly(Lcom/sec/ims/settings/ImsProfile;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    move v0, v1

    .line 1373
    .local v0, "isRcsForEur":Z
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$5;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$5;->val$task:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-object v3, v3, Lcom/sec/internal/ims/imsservice/RegisterTask;->mProfile:Lcom/sec/ims/settings/ImsProfile;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$5;->val$task:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1374
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v4

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$5;->val$task:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    .line 1373
    invoke-virtual {v1, v3, v4, v0, v5}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getServiceForNetwork(Lcom/sec/ims/settings/ImsProfile;IZI)Ljava/util/Set;

    move-result-object v1

    .line 1375
    .local v1, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-static {v1}, Lcom/sec/internal/ims/config/ImsUtil;->isNullOrEmpty(Ljava/util/Collection;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1376
    const-string v3, "RegiMgrBase"

    const-string/jumbo v4, "sendReRegister : deregister task due to empty services"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1377
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$5;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$5;->val$task:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3, v4, v2, v2}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->deregisterInternal(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZ)V

    goto :goto_1

    .line 1379
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$5;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$5;->val$task:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-object v4, v3, Lcom/sec/internal/ims/imsservice/RegisterTask;->mGovernor:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->getCurrentPcscfIp()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4, v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->registerInternal(Lcom/sec/internal/ims/imsservice/RegisterTask;Ljava/lang/String;Ljava/util/Set;)V

    .line 1382
    .end local v0    # "isRcsForEur":Z
    .end local v1    # "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_2
    :goto_1
    return-void
.end method
