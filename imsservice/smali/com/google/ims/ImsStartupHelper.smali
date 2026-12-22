.class public final Lcom/google/ims/ImsStartupHelper;
.super Ljava/lang/Object;
.source "ImsStartupHelper.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ImsStartupHelper"

.field private static volatile sApp:Landroid/content/Context;

.field private static final sStarted:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 14
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/google/ims/ImsStartupHelper;->sStarted:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static deferImsFrameworkInit(Landroid/content/Context;)V
    .registers 2

    .line 19
    if-nez p0, :cond_3

    return-void

    .line 20
    :cond_3
    sput-object p0, Lcom/google/ims/ImsStartupHelper;->sApp:Landroid/content/Context;

    .line 21
    new-instance p0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Lcom/google/ims/ImsStartupHelper$1;

    invoke-direct {v0}, Lcom/google/ims/ImsStartupHelper$1;-><init>()V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 27
    return-void
.end method

.method public static ensureInitialized()V
    .registers 8

    .line 30
    const-string v0, "ImsStartupHelper"

    sget-object v1, Lcom/google/ims/ImsStartupHelper;->sApp:Landroid/content/Context;

    .line 31
    if-nez v1, :cond_7

    return-void

    .line 32
    :cond_7
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    if-eq v2, v3, :cond_12

    return-void

    .line 33
    :cond_12
    sget-object v2, Lcom/google/ims/ImsStartupHelper;->sStarted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v2

    if-nez v2, :cond_1d

    return-void

    .line 35
    :cond_1d
    :try_start_1d
    const-string v2, "ensureInitialized: starting ImsServiceStub"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 36
    const-string v2, "com.sec.internal.ims.imsservice.ImsServiceStub"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 37
    const-string v5, "makeImsService"

    new-array v6, v3, [Ljava/lang/Class;

    const-class v7, Landroid/content/Context;

    aput-object v7, v6, v4

    invoke-virtual {v2, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v5, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v1, v3, v4

    invoke-virtual {v2, v5, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    const-string v2, "com.sec.internal.ims.imsservice.ImsService"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 39
    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, v3}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_4a
    .catchall {:try_start_1d .. :try_end_4a} :catchall_4b

    .line 42
    goto :goto_51

    .line 40
    :catchall_4b
    move-exception v1

    .line 41
    const-string v2, "ensureInitialized failed"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 43
    :goto_51
    return-void
.end method
