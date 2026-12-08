.class public Lcom/sec/internal/ims/euc/persistence/UserConsentPersistenceNotifier;
.super Ljava/lang/Object;
.source "UserConsentPersistenceNotifier.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/euc/persistence/UserConsentPersistenceNotifier$UserConsentPersistenceNotifierHolder;
    }
.end annotation


# instance fields
.field private mListener:Lcom/sec/internal/tapi/service/provider/IUserConsentListener;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/euc/persistence/UserConsentPersistenceNotifier;->mListener:Lcom/sec/internal/tapi/service/provider/IUserConsentListener;

    .line 33
    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/euc/persistence/UserConsentPersistenceNotifier$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/euc/persistence/UserConsentPersistenceNotifier$1;

    .line 25
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/persistence/UserConsentPersistenceNotifier;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/sec/internal/ims/euc/persistence/UserConsentPersistenceNotifier;
    .locals 1

    .line 45
    invoke-static {}, Lcom/sec/internal/ims/euc/persistence/UserConsentPersistenceNotifier$UserConsentPersistenceNotifierHolder;->access$100()Lcom/sec/internal/ims/euc/persistence/UserConsentPersistenceNotifier;

    move-result-object v0

    .line 44
    return-object v0
.end method


# virtual methods
.method public notifyListener(I)V
    .locals 1
    .param p1, "phoneId"    # I

    .line 63
    iget-object v0, p0, Lcom/sec/internal/ims/euc/persistence/UserConsentPersistenceNotifier;->mListener:Lcom/sec/internal/tapi/service/provider/IUserConsentListener;

    if-eqz v0, :cond_0

    .line 64
    invoke-interface {v0, p1}, Lcom/sec/internal/tapi/service/provider/IUserConsentListener;->notifyChanged(I)V

    .line 66
    :cond_0
    return-void
.end method

.method public notifyListener(Ljava/lang/String;)V
    .locals 4
    .param p1, "ownIdentity"    # Ljava/lang/String;

    .line 74
    iget-object v0, p0, Lcom/sec/internal/ims/euc/persistence/UserConsentPersistenceNotifier;->mListener:Lcom/sec/internal/tapi/service/provider/IUserConsentListener;

    if-eqz v0, :cond_1

    .line 75
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getAllSimManagers()Ljava/util/List;

    move-result-object v0

    .line 76
    .local v0, "simManagers":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/SimManager;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/SimManager;

    .line 77
    .local v2, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 78
    iget-object v1, p0, Lcom/sec/internal/ims/euc/persistence/UserConsentPersistenceNotifier;->mListener:Lcom/sec/internal/tapi/service/provider/IUserConsentListener;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v3

    invoke-interface {v1, v3}, Lcom/sec/internal/tapi/service/provider/IUserConsentListener;->notifyChanged(I)V

    .line 79
    goto :goto_1

    .line 81
    .end local v2    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    :cond_0
    goto :goto_0

    .line 83
    .end local v0    # "simManagers":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/SimManager;>;"
    :cond_1
    :goto_1
    return-void
.end method

.method public setListener(Lcom/sec/internal/tapi/service/provider/IUserConsentListener;)V
    .locals 0
    .param p1, "listener"    # Lcom/sec/internal/tapi/service/provider/IUserConsentListener;

    .line 54
    iput-object p1, p0, Lcom/sec/internal/ims/euc/persistence/UserConsentPersistenceNotifier;->mListener:Lcom/sec/internal/tapi/service/provider/IUserConsentListener;

    .line 55
    return-void
.end method
