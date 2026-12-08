.class Lcom/sec/internal/ims/imsservice/ImsServiceStub$9;
.super Ljava/lang/Object;
.source "ImsServiceStub.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/imsservice/ImsServiceStub;->registerPhoneBinder(Landroid/os/IBinder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/ImsServiceStub;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/imsservice/ImsServiceStub;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    .line 2078
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/ImsServiceStub$9;->this$0:Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .locals 4

    .line 2081
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsServiceStub$9;->this$0:Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->access$1300(Lcom/sec/internal/ims/imsservice/ImsServiceStub;)Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v0

    const-string v1, "Phone Crashed. Cleanup IMS"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 2082
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsServiceStub$9;->this$0:Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->access$1400(Lcom/sec/internal/ims/imsservice/ImsServiceStub;)Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, p0, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 2083
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsServiceStub$9;->this$0:Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->access$1500(Lcom/sec/internal/ims/imsservice/ImsServiceStub;)Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    const/4 v2, 0x6

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->sendDeregister(I)V

    .line 2084
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsServiceStub$9;->this$0:Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModuleManager()Lcom/sec/internal/ims/imsservice/ServiceModuleManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->cleanUpModules()V

    .line 2085
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsServiceStub$9;->this$0:Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->access$1300(Lcom/sec/internal/ims/imsservice/ImsServiceStub;)Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v0

    const-string v2, "Restart service"

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 2086
    const v0, -0xfffffff

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;Z)V

    .line 2087
    invoke-static {v1}, Ljava/lang/System;->exit(I)V

    .line 2088
    return-void
.end method
