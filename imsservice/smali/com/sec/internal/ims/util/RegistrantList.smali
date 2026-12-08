.class public Lcom/sec/internal/ims/util/RegistrantList;
.super Ljava/lang/Object;
.source "RegistrantList.java"


# instance fields
.field registrants:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/util/RegistrantList;->registrants:Ljava/util/ArrayList;

    return-void
.end method

.method private declared-synchronized internalNotifyRegistrants(Ljava/lang/Object;Ljava/lang/Throwable;)V
    .locals 3
    .param p1, "result"    # Ljava/lang/Object;
    .param p2, "exception"    # Ljava/lang/Throwable;

    monitor-enter p0

    .line 63
    const/4 v0, 0x0

    .local v0, "i":I
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/util/RegistrantList;->registrants:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    .local v1, "s":I
    :goto_0
    if-ge v0, v1, :cond_0

    .line 64
    iget-object v2, p0, Lcom/sec/internal/ims/util/RegistrantList;->registrants:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/util/Registrant;

    .line 65
    .local v2, "r":Lcom/sec/internal/ims/util/Registrant;
    invoke-virtual {v2, p1, p2}, Lcom/sec/internal/ims/util/Registrant;->internalNotifyRegistrant(Ljava/lang/Object;Ljava/lang/Throwable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 63
    .end local v2    # "r":Lcom/sec/internal/ims/util/Registrant;
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 67
    .end local v0    # "i":I
    .end local v1    # "s":I
    .end local p0    # "this":Lcom/sec/internal/ims/util/RegistrantList;
    :cond_0
    monitor-exit p0

    return-void

    .line 62
    .end local p1    # "result":Ljava/lang/Object;
    .end local p2    # "exception":Ljava/lang/Throwable;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method


# virtual methods
.method public declared-synchronized add(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    monitor-enter p0

    .line 29
    :try_start_0
    new-instance v0, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 30
    monitor-exit p0

    return-void

    .line 28
    .end local p0    # "this":Lcom/sec/internal/ims/util/RegistrantList;
    .end local p1    # "h":Landroid/os/Handler;
    .end local p2    # "what":I
    .end local p3    # "obj":Ljava/lang/Object;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized add(Lcom/sec/internal/ims/util/Registrant;)V
    .locals 1
    .param p1, "r"    # Lcom/sec/internal/ims/util/Registrant;

    monitor-enter p0

    .line 41
    :try_start_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/RegistrantList;->removeCleared()V

    .line 42
    iget-object v0, p0, Lcom/sec/internal/ims/util/RegistrantList;->registrants:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 43
    monitor-exit p0

    return-void

    .line 40
    .end local p0    # "this":Lcom/sec/internal/ims/util/RegistrantList;
    .end local p1    # "r":Lcom/sec/internal/ims/util/Registrant;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized addUnique(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    monitor-enter p0

    .line 35
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 36
    new-instance v0, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 37
    monitor-exit p0

    return-void

    .line 34
    .end local p0    # "this":Lcom/sec/internal/ims/util/RegistrantList;
    .end local p1    # "h":Landroid/os/Handler;
    .end local p2    # "what":I
    .end local p3    # "obj":Ljava/lang/Object;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public notifyRegistrants()V
    .locals 1

    .line 71
    const/4 v0, 0x0

    invoke-direct {p0, v0, v0}, Lcom/sec/internal/ims/util/RegistrantList;->internalNotifyRegistrants(Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 72
    return-void
.end method

.method public notifyRegistrants(Lcom/sec/internal/ims/util/AsyncResult;)V
    .locals 2
    .param p1, "ar"    # Lcom/sec/internal/ims/util/AsyncResult;

    .line 82
    iget-object v0, p1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    iget-object v1, p1, Lcom/sec/internal/ims/util/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->internalNotifyRegistrants(Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 83
    return-void
.end method

.method public notifyResult(Ljava/lang/Object;)V
    .locals 1
    .param p1, "result"    # Ljava/lang/Object;

    .line 76
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/util/RegistrantList;->internalNotifyRegistrants(Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 77
    return-void
.end method

.method public declared-synchronized remove(Landroid/os/Handler;)V
    .locals 4
    .param p1, "h"    # Landroid/os/Handler;

    monitor-enter p0

    .line 87
    const/4 v0, 0x0

    .local v0, "i":I
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/util/RegistrantList;->registrants:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    .local v1, "s":I
    :goto_0
    if-ge v0, v1, :cond_2

    .line 88
    iget-object v2, p0, Lcom/sec/internal/ims/util/RegistrantList;->registrants:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/util/Registrant;

    .line 91
    .local v2, "r":Lcom/sec/internal/ims/util/Registrant;
    invoke-virtual {v2}, Lcom/sec/internal/ims/util/Registrant;->getHandler()Landroid/os/Handler;

    move-result-object v3

    .line 96
    .local v3, "rh":Landroid/os/Handler;
    if-eqz v3, :cond_0

    if-ne v3, p1, :cond_1

    .line 97
    :cond_0
    invoke-virtual {v2}, Lcom/sec/internal/ims/util/Registrant;->clear()V

    .line 87
    .end local v2    # "r":Lcom/sec/internal/ims/util/Registrant;
    .end local v3    # "rh":Landroid/os/Handler;
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 101
    .end local v0    # "i":I
    .end local v1    # "s":I
    .end local p0    # "this":Lcom/sec/internal/ims/util/RegistrantList;
    :cond_2
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/RegistrantList;->removeCleared()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 102
    monitor-exit p0

    return-void

    .line 86
    .end local p1    # "h":Landroid/os/Handler;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized removeCleared()V
    .locals 3

    monitor-enter p0

    .line 47
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/util/RegistrantList;->registrants:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_0
    if-ltz v0, :cond_1

    .line 48
    iget-object v1, p0, Lcom/sec/internal/ims/util/RegistrantList;->registrants:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/util/Registrant;

    .line 50
    .local v1, "r":Lcom/sec/internal/ims/util/Registrant;
    iget-object v2, v1, Lcom/sec/internal/ims/util/Registrant;->refH:Ljava/lang/ref/WeakReference;

    if-nez v2, :cond_0

    .line 51
    iget-object v2, p0, Lcom/sec/internal/ims/util/RegistrantList;->registrants:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 47
    .end local v1    # "r":Lcom/sec/internal/ims/util/Registrant;
    .end local p0    # "this":Lcom/sec/internal/ims/util/RegistrantList;
    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 54
    .end local v0    # "i":I
    :cond_1
    monitor-exit p0

    return-void

    .line 46
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized size()I
    .locals 1

    monitor-enter p0

    .line 58
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/util/RegistrantList;->registrants:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    .end local p0    # "this":Lcom/sec/internal/ims/util/RegistrantList;
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
