.class public Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
.super Ljava/util/concurrent/CopyOnWriteArrayList;
.source "RegistrationManagerBase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RegisterTaskList"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/concurrent/CopyOnWriteArrayList<",
        "Lcom/sec/internal/ims/imsservice/RegisterTask;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 2177
    invoke-direct {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 3

    .line 2187
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 2188
    .local v1, "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    iget-object v2, v1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mGovernor:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->unRegisterIntentReceiver()V

    .line 2189
    .end local v1    # "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    goto :goto_0

    .line 2191
    :cond_0
    invoke-super {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    .line 2192
    return-void
.end method

.method public remove(Ljava/lang/Object;)Z
    .locals 1
    .param p1, "o"    # Ljava/lang/Object;

    .line 2180
    move-object v0, p1

    check-cast v0, Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-object v0, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mGovernor:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->unRegisterIntentReceiver()V

    .line 2182
    invoke-super {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public removeAll(Ljava/util/Collection;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    .line 2196
    .local p1, "c":Ljava/util/Collection;, "Ljava/util/Collection<*>;"
    move-object v0, p1

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 2197
    .local v1, "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    iget-object v2, v1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mGovernor:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->unRegisterIntentReceiver()V

    .line 2198
    .end local v1    # "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    goto :goto_0

    .line 2199
    :cond_0
    invoke-super {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->removeAll(Ljava/util/Collection;)Z

    move-result v0

    return v0
.end method
