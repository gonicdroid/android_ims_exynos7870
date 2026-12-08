.class public Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;
.super Ljava/lang/Object;
.source "WorkflowFactory.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mWorkflowMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;>;"
        }
    .end annotation
.end field

.field private mWorkflowThreads:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/os/HandlerThread;",
            ">;"
        }
    .end annotation
.end field

.field private mWorkflows:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 16
    const-class v0, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->mContext:Landroid/content/Context;

    .line 26
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->mWorkflowMap:Ljava/util/Map;

    .line 27
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->mWorkflows:Landroid/util/SparseArray;

    .line 28
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->mWorkflowThreads:Landroid/util/SparseArray;

    .line 29
    return-void
.end method

.method private createWorkflow(Landroid/os/HandlerThread;ILjava/lang/String;Landroid/os/Handler;)Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;
    .locals 9
    .param p1, "handlerThread"    # Landroid/os/HandlerThread;
    .param p2, "phoneId"    # I
    .param p3, "mno"    # Ljava/lang/String;
    .param p4, "handler"    # Landroid/os/Handler;

    .line 46
    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->getWorkflowMap()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, p3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 47
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->getWorkflowMap()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Class;

    .line 48
    .local v1, "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    if-eqz v1, :cond_0

    .line 50
    const/4 v2, 0x4

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Landroid/os/Looper;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-class v4, Landroid/content/Context;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    const-class v4, Landroid/os/Handler;

    const/4 v7, 0x2

    aput-object v4, v3, v7

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x3

    aput-object v4, v3, v8

    .line 49
    invoke-virtual {v1, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    .line 50
    invoke-virtual {p1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v4

    aput-object v4, v2, v5

    iget-object v4, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->mContext:Landroid/content/Context;

    aput-object v4, v2, v6

    aput-object p4, v2, v7

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v8

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, v0

    :goto_0
    check-cast v2, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;

    .line 48
    return-object v2

    .line 52
    .end local v1    # "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->LOG_TAG:Ljava/lang/String;

    const-string v2, "no class in WorkflowMap"

    invoke-static {v1, v2, p2}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 53
    return-object v0

    .line 55
    :catch_0
    move-exception v1

    .line 56
    .local v1, "e":Ljava/lang/Exception;
    sget-object v2, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Exception: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, p2}, Lcom/sec/internal/ims/aec/util/AECLog;->e(Ljava/lang/String;Ljava/lang/String;I)V

    .line 57
    return-object v0
.end method

.method private declared-synchronized getWorkflowMap()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;>;"
        }
    .end annotation

    monitor-enter p0

    .line 32
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->mWorkflowMap:Ljava/util/Map;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .end local p0    # "this":Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized setWorkflowMap(Ljava/lang/String;)V
    .locals 2
    .param p1, "mno"    # Ljava/lang/String;

    monitor-enter p0

    .line 36
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->ORANGE:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 37
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->mWorkflowMap:Ljava/util/Map;

    const-class v1, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 38
    .end local p0    # "this":Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->GENERIC_IR92:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 39
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->mWorkflowMap:Ljava/util/Map;

    const-class v1, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 41
    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    .line 35
    .end local p1    # "mno":Ljava/lang/String;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method


# virtual methods
.method public declared-synchronized clearWorkflow(I)V
    .locals 4
    .param p1, "phoneId"    # I

    monitor-enter p0

    .line 62
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->mWorkflows:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 63
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->mWorkflowThreads:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/HandlerThread;

    .line 64
    .local v0, "handlerThread":Landroid/os/HandlerThread;
    if-eqz v0, :cond_0

    .line 65
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->mWorkflowThreads:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->quit()Z

    .line 66
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->mWorkflowThreads:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 67
    sget-object v1, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "clearWorkflow: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, p1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 69
    .end local p0    # "this":Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;
    :cond_0
    monitor-exit p0

    return-void

    .line 61
    .end local v0    # "handlerThread":Landroid/os/HandlerThread;
    .end local p1    # "phoneId":I
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized getAllWorkflow()Landroid/util/SparseArray;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/SparseArray<",
            "Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 76
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->mWorkflows:Landroid/util/SparseArray;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .end local p0    # "this":Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getWorkflow(I)Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;
    .locals 1
    .param p1, "phoneId"    # I

    monitor-enter p0

    .line 72
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->mWorkflows:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .end local p0    # "this":Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;
    .end local p1    # "phoneId":I
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setWorkflow(ILjava/lang/String;Landroid/os/Handler;)V
    .locals 5
    .param p1, "phoneId"    # I
    .param p2, "mno"    # Ljava/lang/String;
    .param p3, "handler"    # Landroid/os/Handler;

    monitor-enter p0

    .line 80
    :try_start_0
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->getWorkflowMap()Ljava/util/Map;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, p2, v1}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    .line 81
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->setWorkflowMap(Ljava/lang/String;)V

    .line 84
    .end local p0    # "this":Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->mWorkflows:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_3

    .line 85
    new-instance v0, Landroid/os/HandlerThread;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Workflow"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 86
    .local v0, "handlerThread":Landroid/os/HandlerThread;
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 88
    nop

    .line 89
    invoke-direct {p0, v0, p1, p2, p3}, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->createWorkflow(Landroid/os/HandlerThread;ILjava/lang/String;Landroid/os/Handler;)Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;

    move-result-object v1

    .line 91
    .local v1, "workflow":Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;
    if-eqz v1, :cond_2

    .line 92
    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->mWorkflows:Landroid/util/SparseArray;

    invoke-virtual {v2, p1, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 93
    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->mWorkflowThreads:Landroid/util/SparseArray;

    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 94
    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->mWorkflowThreads:Landroid/util/SparseArray;

    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/HandlerThread;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->quit()Z

    .line 96
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->mWorkflowThreads:Landroid/util/SparseArray;

    invoke-virtual {v2, p1, v0}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 97
    sget-object v2, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "setWorkflow: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, p1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_0

    .line 99
    :cond_2
    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 102
    .end local v0    # "handlerThread":Landroid/os/HandlerThread;
    .end local v1    # "workflow":Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;
    :cond_3
    :goto_0
    monitor-exit p0

    return-void

    .line 79
    .end local p1    # "phoneId":I
    .end local p2    # "mno":Ljava/lang/String;
    .end local p3    # "handler":Landroid/os/Handler;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
