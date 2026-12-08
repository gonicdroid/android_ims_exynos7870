.class Lcom/sec/internal/ims/openapi/OpenApiServiceModule$3;
.super Ljava/lang/Object;
.source "OpenApiServiceModule.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->connectImsService()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/openapi/OpenApiServiceModule;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    .line 323
    iput-object p1, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule$3;->this$0:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 4
    .param p1, "name"    # Landroid/content/ComponentName;
    .param p2, "service"    # Landroid/os/IBinder;

    .line 327
    const-string v0, "OpenApiServiceModule"

    const-string v1, "Connected to ImsService."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 328
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule$3;->this$0:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    invoke-static {p2}, Lcom/sec/ims/IImsService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/sec/ims/IImsService;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->access$302(Lcom/sec/internal/ims/openapi/OpenApiServiceModule;Lcom/sec/ims/IImsService;)Lcom/sec/ims/IImsService;

    .line 330
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule$3;->this$0:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    invoke-static {v0}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->access$400(Lcom/sec/internal/ims/openapi/OpenApiServiceModule;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 331
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule$3;->this$0:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    invoke-static {v0}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->access$400(Lcom/sec/internal/ims/openapi/OpenApiServiceModule;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/ims/IDialogEventListener;

    .line 332
    .local v1, "temp":Lcom/sec/ims/IDialogEventListener;
    iget-object v2, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule$3;->this$0:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    invoke-static {v2}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->access$300(Lcom/sec/internal/ims/openapi/OpenApiServiceModule;)Lcom/sec/ims/IImsService;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule$3;->this$0:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    invoke-static {v3}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->access$500(Lcom/sec/internal/ims/openapi/OpenApiServiceModule;)I

    move-result v3

    invoke-interface {v2, v3, v1}, Lcom/sec/ims/IImsService;->registerDialogEventListener(ILcom/sec/ims/IDialogEventListener;)V

    .line 333
    iget-object v2, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule$3;->this$0:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    invoke-static {v2}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->access$400(Lcom/sec/internal/ims/openapi/OpenApiServiceModule;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 334
    nop

    .end local v1    # "temp":Lcom/sec/ims/IDialogEventListener;
    goto :goto_0

    .line 337
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule$3;->this$0:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    invoke-static {v0}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->access$600(Lcom/sec/internal/ims/openapi/OpenApiServiceModule;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 338
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule$3;->this$0:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    invoke-static {v0}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->access$600(Lcom/sec/internal/ims/openapi/OpenApiServiceModule;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/ims/IImsRegistrationListener;

    .line 339
    .local v1, "temp":Lcom/sec/ims/IImsRegistrationListener;
    iget-object v2, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule$3;->this$0:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    invoke-static {v2}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->access$300(Lcom/sec/internal/ims/openapi/OpenApiServiceModule;)Lcom/sec/ims/IImsService;

    move-result-object v2

    invoke-interface {v2, v1}, Lcom/sec/ims/IImsService;->registerImsRegistrationListener(Lcom/sec/ims/IImsRegistrationListener;)V

    .line 340
    iget-object v2, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule$3;->this$0:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    invoke-static {v2}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->access$600(Lcom/sec/internal/ims/openapi/OpenApiServiceModule;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 341
    nop

    .end local v1    # "temp":Lcom/sec/ims/IImsRegistrationListener;
    goto :goto_1

    .line 345
    :cond_1
    goto :goto_2

    .line 343
    :catch_0
    move-exception v0

    .line 344
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 346
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_2
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 2
    .param p1, "name"    # Landroid/content/ComponentName;

    .line 350
    const-string v0, "OpenApiServiceModule"

    const-string v1, "Disconnected from ImsService."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 351
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule$3;->this$0:Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->access$302(Lcom/sec/internal/ims/openapi/OpenApiServiceModule;Lcom/sec/ims/IImsService;)Lcom/sec/ims/IImsService;

    .line 352
    return-void
.end method
