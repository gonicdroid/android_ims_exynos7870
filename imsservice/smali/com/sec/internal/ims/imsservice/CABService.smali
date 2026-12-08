.class public Lcom/sec/internal/ims/imsservice/CABService;
.super Landroid/app/Service;
.source "CABService.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private mBinder:Landroid/os/IBinder;

.field private mThread:Landroid/os/HandlerThread;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 14
    const-class v0, Lcom/sec/internal/ims/imsservice/CABService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/imsservice/CABService;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 13
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 18
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "CABServiceModule"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/CABService;->mThread:Landroid/os/HandlerThread;

    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 2
    .param p1, "intent"    # Landroid/content/Intent;

    .line 40
    sget-object v0, Lcom/sec/internal/ims/imsservice/CABService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onBind"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 42
    invoke-static {}, Lcom/sec/ims/extensions/Extensions$UserHandle;->myUserId()I

    move-result v0

    invoke-static {}, Lcom/sec/ims/extensions/Extensions$ActivityManager;->getCurrentUser()I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 43
    sget-object v0, Lcom/sec/internal/ims/imsservice/CABService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Do not allow bind on background user"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 44
    const/4 v0, 0x0

    return-object v0

    .line 46
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/CABService;->mBinder:Landroid/os/IBinder;

    return-object v0
.end method

.method public onCreate()V
    .locals 2

    .line 22
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 24
    invoke-static {}, Lcom/sec/ims/extensions/Extensions$UserHandle;->myUserId()I

    move-result v0

    invoke-static {}, Lcom/sec/ims/extensions/Extensions$ActivityManager;->getCurrentUser()I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 25
    sget-object v0, Lcom/sec/internal/ims/imsservice/CABService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Do not initialize on background user"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 26
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/CABService;->stopSelf()V

    .line 27
    return-void

    .line 30
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/imsservice/CABService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onCreate()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 32
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/CABService;->mThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 34
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/CABService;->mThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lcom/sec/internal/ims/scab/CABServiceModule;-><init>(Landroid/os/Looper;Landroid/content/Context;)V

    .line 35
    .local v0, "module":Lcom/sec/internal/ims/scab/CABServiceModule;
    new-instance v1, Lcom/sec/internal/ims/scab/CABServiceStub;

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/scab/CABServiceStub;-><init>(Lcom/sec/internal/ims/scab/CABServiceModule;)V

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/CABService;->mBinder:Landroid/os/IBinder;

    .line 36
    return-void
.end method
