.class public final Lcom/sec/internal/ims/aec/AECPsDataRoamingExempt;
.super Landroid/telephony/PhoneStateListener;
.source "AECPsDataRoamingExempt.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/aec/AECPsDataRoamingExempt$DataRoamingStateListener;
    }
.end annotation


# instance fields
.field private final mDataRoamingStateListeners:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/sec/internal/ims/aec/AECPsDataRoamingExempt$DataRoamingStateListener;",
            ">;"
        }
    .end annotation
.end field

.field private mPsDataRoaming:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 13
    invoke-direct {p0}, Landroid/telephony/PhoneStateListener;-><init>()V

    .line 15
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECPsDataRoamingExempt;->mPsDataRoaming:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 16
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECPsDataRoamingExempt;->mDataRoamingStateListeners:Ljava/util/Set;

    return-void
.end method

.method private getDataRoaming(Landroid/telephony/ServiceState;)Z
    .locals 4
    .param p1, "state"    # Landroid/telephony/ServiceState;

    .line 41
    const/4 v0, 0x0

    :try_start_0
    const-class v1, Landroid/telephony/ServiceState;

    const-string v2, "getDataRoaming"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 42
    .local v1, "method":Ljava/lang/reflect/Method;
    new-array v2, v0, [Ljava/lang/Object;

    invoke-static {v1, p1, v2}, Lcom/sec/ims/extensions/ReflectionUtils;->invoke2(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 43
    .end local v1    # "method":Ljava/lang/reflect/Method;
    :catch_0
    move-exception v1

    .line 44
    .local v1, "e":Ljava/lang/NoSuchMethodException;
    invoke-virtual {v1}, Ljava/lang/NoSuchMethodException;->printStackTrace()V

    .line 46
    .end local v1    # "e":Ljava/lang/NoSuchMethodException;
    return v0
.end method


# virtual methods
.method public onServiceStateChanged(Landroid/telephony/ServiceState;)V
    .locals 4
    .param p1, "state"    # Landroid/telephony/ServiceState;

    .line 28
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECPsDataRoamingExempt;->mPsDataRoaming:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/aec/AECPsDataRoamingExempt;->getDataRoaming(Landroid/telephony/ServiceState;)Z

    move-result v1

    if-eq v0, v1, :cond_1

    .line 29
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/aec/AECPsDataRoamingExempt;->getDataRoaming(Landroid/telephony/ServiceState;)Z

    move-result v0

    .line 30
    .local v0, "dataRoamingState":Z
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECPsDataRoamingExempt;->mPsDataRoaming:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 31
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECPsDataRoamingExempt;->mDataRoamingStateListeners:Ljava/util/Set;

    monitor-enter v1

    .line 32
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/aec/AECPsDataRoamingExempt;->mDataRoamingStateListeners:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/aec/AECPsDataRoamingExempt$DataRoamingStateListener;

    .line 33
    .local v3, "listener":Lcom/sec/internal/ims/aec/AECPsDataRoamingExempt$DataRoamingStateListener;
    invoke-interface {v3, v0}, Lcom/sec/internal/ims/aec/AECPsDataRoamingExempt$DataRoamingStateListener;->onDataRoamingStateChanged(Z)V

    .line 34
    .end local v3    # "listener":Lcom/sec/internal/ims/aec/AECPsDataRoamingExempt$DataRoamingStateListener;
    goto :goto_0

    .line 35
    :cond_0
    monitor-exit v1

    goto :goto_1

    :catchall_0
    move-exception v2

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v2

    .line 37
    .end local v0    # "dataRoamingState":Z
    :cond_1
    :goto_1
    return-void
.end method

.method public registerForDataRoamingStateListener(Lcom/sec/internal/ims/aec/AECPsDataRoamingExempt$DataRoamingStateListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/sec/internal/ims/aec/AECPsDataRoamingExempt$DataRoamingStateListener;

    .line 23
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECPsDataRoamingExempt;->mDataRoamingStateListeners:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 24
    return-void
.end method
