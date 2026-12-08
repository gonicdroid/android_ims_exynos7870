.class public Lcom/sec/internal/ims/options/CapabilitiesCache;
.super Ljava/lang/Object;
.source "CapabilitiesCache.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "CapabilitiesCache"

.field private static final PERSIST_MAX_SIZE:I = 0x64

.field private static final PERSIST_TIMEOUT:I = 0xbb8


# instance fields
.field private final mCapabilitiesList:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/sec/ims/util/ImsUri;",
            "Lcom/sec/ims/options/Capabilities;",
            ">;"
        }
    .end annotation
.end field

.field private mCapabilityStorage:Lcom/sec/internal/ims/options/CapabilityStorage;

.field private mCapabilityStorageHandler:Landroid/os/Handler;

.field private mContext:Landroid/content/Context;

.field private mIsPersistPosted:Z

.field private mPersistTimeout:Z

.field private mPhoneId:I

.field private mThread:Landroid/os/HandlerThread;

.field private mUriListToDelete:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;"
        }
    .end annotation
.end field

.field private mUriListToUpdate:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneId"    # I

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mCapabilitiesList:Ljava/util/Map;

    .line 49
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mUriListToUpdate:Ljava/util/ArrayList;

    .line 50
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mUriListToDelete:Ljava/util/ArrayList;

    .line 52
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mCapabilityStorage:Lcom/sec/internal/ims/options/CapabilityStorage;

    .line 55
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "CapabilityStorage"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mThread:Landroid/os/HandlerThread;

    .line 60
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mIsPersistPosted:Z

    .line 61
    iput-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mPersistTimeout:Z

    .line 64
    iput v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mPhoneId:I

    .line 67
    iput-object p1, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mContext:Landroid/content/Context;

    .line 68
    iput p2, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mPhoneId:I

    .line 69
    invoke-direct {p0}, Lcom/sec/internal/ims/options/CapabilitiesCache;->initCapabilityStorage()V

    .line 70
    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/options/CapabilitiesCache;)Lcom/sec/internal/ims/options/CapabilityStorage;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilitiesCache;

    .line 43
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mCapabilityStorage:Lcom/sec/internal/ims/options/CapabilityStorage;

    return-object v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/options/CapabilitiesCache;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilitiesCache;

    .line 43
    iget-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mPersistTimeout:Z

    return v0
.end method

.method static synthetic access$102(Lcom/sec/internal/ims/options/CapabilitiesCache;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilitiesCache;
    .param p1, "x1"    # Z

    .line 43
    iput-boolean p1, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mPersistTimeout:Z

    return p1
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/options/CapabilitiesCache;)Ljava/util/ArrayList;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilitiesCache;

    .line 43
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mUriListToUpdate:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/options/CapabilitiesCache;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilitiesCache;

    .line 43
    iget-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mIsPersistPosted:Z

    return v0
.end method

.method static synthetic access$302(Lcom/sec/internal/ims/options/CapabilitiesCache;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilitiesCache;
    .param p1, "x1"    # Z

    .line 43
    iput-boolean p1, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mIsPersistPosted:Z

    return p1
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/options/CapabilitiesCache;Z)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilitiesCache;
    .param p1, "x1"    # Z

    .line 43
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/options/CapabilitiesCache;->tryPersist(Z)V

    return-void
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/options/CapabilitiesCache;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilitiesCache;

    .line 43
    invoke-direct {p0}, Lcom/sec/internal/ims/options/CapabilitiesCache;->getAmountCapabilities()I

    move-result v0

    return v0
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/options/CapabilitiesCache;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilitiesCache;

    .line 43
    invoke-direct {p0}, Lcom/sec/internal/ims/options/CapabilitiesCache;->getAmountRcsCapabilities()I

    move-result v0

    return v0
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/options/CapabilitiesCache;)Landroid/content/Context;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilitiesCache;

    .line 43
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$800(Lcom/sec/internal/ims/options/CapabilitiesCache;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilitiesCache;

    .line 43
    iget v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mPhoneId:I

    return v0
.end method

.method private getAmountCapabilities()I
    .locals 1

    .line 166
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mCapabilityStorage:Lcom/sec/internal/ims/options/CapabilityStorage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/CapabilityStorage;->getAmountCapabilities()I

    move-result v0

    return v0
.end method

.method private getAmountRcsCapabilities()I
    .locals 1

    .line 170
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mCapabilityStorage:Lcom/sec/internal/ims/options/CapabilityStorage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/CapabilityStorage;->getAmountRcsCapabilities()I

    move-result v0

    return v0
.end method

.method private initCapabilityStorage()V
    .locals 3

    .line 73
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 74
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mCapabilityStorageHandler:Landroid/os/Handler;

    .line 75
    new-instance v0, Lcom/sec/internal/ims/options/CapabilityStorage;

    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mContext:Landroid/content/Context;

    iget v2, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mPhoneId:I

    invoke-direct {v0, v1, p0, v2}, Lcom/sec/internal/ims/options/CapabilityStorage;-><init>(Landroid/content/Context;Lcom/sec/internal/ims/options/CapabilitiesCache;I)V

    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mCapabilityStorage:Lcom/sec/internal/ims/options/CapabilityStorage;

    .line 76
    return-void
.end method

.method private persistToContactDB(Lcom/sec/ims/options/Capabilities;Z)V
    .locals 2
    .param p1, "capex"    # Lcom/sec/ims/options/Capabilities;
    .param p2, "isNotifyUpdated"    # Z

    .line 130
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mCapabilityStorageHandler:Landroid/os/Handler;

    new-instance v1, Lcom/sec/internal/ims/options/CapabilitiesCache$4;

    invoke-direct {v1, p0, p1, p2}, Lcom/sec/internal/ims/options/CapabilitiesCache$4;-><init>(Lcom/sec/internal/ims/options/CapabilitiesCache;Lcom/sec/ims/options/Capabilities;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 137
    return-void
.end method

.method private resetCapabilityStorage()V
    .locals 2

    .line 90
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mCapabilityStorageHandler:Landroid/os/Handler;

    new-instance v1, Lcom/sec/internal/ims/options/CapabilitiesCache$2;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/options/CapabilitiesCache$2;-><init>(Lcom/sec/internal/ims/options/CapabilitiesCache;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 97
    return-void
.end method

.method private tryPersist(Z)V
    .locals 2
    .param p1, "force"    # Z

    .line 100
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mCapabilityStorageHandler:Landroid/os/Handler;

    new-instance v1, Lcom/sec/internal/ims/options/CapabilitiesCache$3;

    invoke-direct {v1, p0, p1}, Lcom/sec/internal/ims/options/CapabilitiesCache$3;-><init>(Lcom/sec/internal/ims/options/CapabilitiesCache;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 127
    return-void
.end method


# virtual methods
.method public add(Lcom/sec/ims/options/Capabilities;)V
    .locals 4
    .param p1, "capex"    # Lcom/sec/ims/options/Capabilities;

    .line 186
    const-string v0, "CapabilitiesCache"

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 191
    :cond_0
    invoke-virtual {p1}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    .line 193
    .local v1, "uri":Lcom/sec/ims/util/ImsUri;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "add: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 195
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mCapabilitiesList:Ljava/util/Map;

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 196
    return-void

    .line 187
    .end local v1    # "uri":Lcom/sec/ims/util/ImsUri;
    :cond_1
    :goto_0
    const-string v1, "add: null CapexInfo."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    return-void
.end method

.method public clear()V
    .locals 1

    .line 391
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mCapabilitiesList:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 392
    invoke-direct {p0}, Lcom/sec/internal/ims/options/CapabilitiesCache;->resetCapabilityStorage()V

    .line 393
    return-void
.end method

.method public deleteNonRcsDataFromContactDB()V
    .locals 2

    .line 141
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mCapabilityStorageHandler:Landroid/os/Handler;

    new-instance v1, Lcom/sec/internal/ims/options/CapabilitiesCache$5;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/options/CapabilitiesCache$5;-><init>(Lcom/sec/internal/ims/options/CapabilitiesCache;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 148
    return-void
.end method

.method public dump()V
    .locals 4

    .line 413
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Dump of "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CapabilitiesCache"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 414
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->increaseIndent(Ljava/lang/String;)V

    .line 415
    sget-boolean v0, Lcom/sec/ims/extensions/Extensions$Build;->IS_DEBUGGABLE:Z

    if-eqz v0, :cond_0

    .line 416
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mCapabilitiesList:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/options/Capabilities;

    .line 417
    .local v2, "cap":Lcom/sec/ims/options/Capabilities;
    invoke-virtual {v2}, Lcom/sec/ims/options/Capabilities;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 418
    .end local v2    # "cap":Lcom/sec/ims/options/Capabilities;
    goto :goto_0

    .line 420
    :cond_0
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->decreaseIndent(Ljava/lang/String;)V

    .line 421
    return-void
.end method

.method public get(I)Lcom/sec/ims/options/Capabilities;
    .locals 6
    .param p1, "id"    # I

    .line 319
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mCapabilitiesList:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/ims/options/Capabilities;

    .line 320
    .local v1, "capex":Lcom/sec/ims/options/Capabilities;
    invoke-virtual {v1}, Lcom/sec/ims/options/Capabilities;->getId()J

    move-result-wide v2

    int-to-long v4, p1

    cmp-long v2, v2, v4

    if-nez v2, :cond_0

    .line 321
    return-object v1

    .line 323
    .end local v1    # "capex":Lcom/sec/ims/options/Capabilities;
    :cond_0
    goto :goto_0

    .line 324
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "get: not found. Id "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CapabilitiesCache"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 325
    const/4 v0, 0x0

    return-object v0
.end method

.method public get(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/options/Capabilities;
    .locals 1
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;

    .line 329
    if-nez p1, :cond_0

    .line 330
    const/4 v0, 0x0

    return-object v0

    .line 333
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mCapabilitiesList:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/ims/options/Capabilities;

    return-object v0
.end method

.method public getCapabilities()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lcom/sec/ims/options/Capabilities;",
            ">;"
        }
    .end annotation

    .line 151
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mCapabilitiesList:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableCollection(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public getRcsUserCapabilities()Ljava/util/Collection;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lcom/sec/ims/options/Capabilities;",
            ">;"
        }
    .end annotation

    .line 155
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 157
    .local v0, "rcsUsers":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/options/Capabilities;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mCapabilitiesList:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/options/Capabilities;

    .line 158
    .local v2, "capex":Lcom/sec/ims/options/Capabilities;
    invoke-virtual {v2}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-lez v3, :cond_0

    .line 159
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 161
    .end local v2    # "capex":Lcom/sec/ims/options/Capabilities;
    :cond_0
    goto :goto_0

    .line 162
    :cond_1
    return-object v0
.end method

.method public getTrashedUriList()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;"
        }
    .end annotation

    .line 402
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mUriListToDelete:Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 403
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mUriListToDelete:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 404
    return-object v0
.end method

.method public getUpdatedUriList()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;"
        }
    .end annotation

    .line 396
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mUriListToUpdate:Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 397
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mUriListToUpdate:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 398
    return-object v0
.end method

.method public hasCapabilities(Lcom/sec/ims/util/ImsUri;)Z
    .locals 1
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;

    .line 358
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mCapabilitiesList:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isAvailable(J)Z
    .locals 2
    .param p1, "features"    # J

    .line 313
    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_OFFLINE_RCS_USER:I

    int-to-long v0, v0

    cmp-long v0, p1, v0

    if-eqz v0, :cond_0

    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_NON_RCS_USER:I

    int-to-long v0, v0

    cmp-long v0, p1, v0

    if-eqz v0, :cond_0

    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_NOT_UPDATED:I

    int-to-long v0, v0

    cmp-long v0, p1, v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public loadCapabilityStorage()V
    .locals 2

    .line 79
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mCapabilitiesList:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 80
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mCapabilityStorageHandler:Landroid/os/Handler;

    new-instance v1, Lcom/sec/internal/ims/options/CapabilitiesCache$1;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/options/CapabilitiesCache$1;-><init>(Lcom/sec/internal/ims/options/CapabilitiesCache;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 87
    return-void
.end method

.method public persistCachedUri(Lcom/sec/ims/util/ImsUri;)V
    .locals 2
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;

    .line 305
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/options/CapabilitiesCache;->hasCapabilities(Lcom/sec/ims/util/ImsUri;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 306
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "persistCachedUri: uri = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CapabilitiesCache"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 307
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mUriListToUpdate:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 308
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/options/CapabilitiesCache;->tryPersist(Z)V

    .line 310
    :cond_0
    return-void
.end method

.method public remove(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)V"
        }
    .end annotation

    .line 199
    .local p1, "uris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    if-nez p1, :cond_0

    .line 200
    return-void

    .line 202
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "remove: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CapabilitiesCache"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 203
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_2

    .line 204
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/ims/util/ImsUri;

    .line 205
    .local v1, "uri":Lcom/sec/ims/util/ImsUri;
    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mCapabilitiesList:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 206
    .end local v1    # "uri":Lcom/sec/ims/util/ImsUri;
    goto :goto_0

    .line 207
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mUriListToDelete:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 208
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/options/CapabilitiesCache;->tryPersist(Z)V

    .line 210
    :cond_2
    return-void
.end method

.method public sendRCSCInfoToHQM()V
    .locals 2

    .line 174
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mCapabilityStorageHandler:Landroid/os/Handler;

    new-instance v1, Lcom/sec/internal/ims/options/CapabilitiesCache$6;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/options/CapabilitiesCache$6;-><init>(Lcom/sec/internal/ims/options/CapabilitiesCache;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 183
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 409
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CapabilitiesCache: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mCapabilitiesList:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public update(Lcom/sec/ims/util/ImsUri;JJZLjava/lang/String;JLjava/util/Date;Ljava/util/List;ZLjava/lang/String;I)Z
    .locals 18
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "features"    # J
    .param p4, "availFeatures"    # J
    .param p6, "isPolling"    # Z
    .param p7, "pidf"    # Ljava/lang/String;
    .param p8, "lastSeen"    # J
    .param p10, "timestamp"    # Ljava/util/Date;
    .param p12, "isTokenUsed"    # Z
    .param p13, "extFeature"    # Ljava/lang/String;
    .param p14, "expCapInfoExpiry"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/ims/util/ImsUri;",
            "JJZ",
            "Ljava/lang/String;",
            "J",
            "Ljava/util/Date;",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;Z",
            "Ljava/lang/String;",
            "I)Z"
        }
    .end annotation

    .line 217
    .local p11, "pAssertedIds":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    move-object/from16 v0, p0

    move-object/from16 v8, p1

    move-wide/from16 v9, p2

    move-wide/from16 v11, p8

    move-object/from16 v13, p11

    move-object/from16 v14, p13

    const/4 v15, 0x0

    if-nez v8, :cond_0

    .line 218
    return v15

    .line 221
    :cond_0
    invoke-virtual/range {p0 .. p1}, Lcom/sec/internal/ims/options/CapabilitiesCache;->hasCapabilities(Lcom/sec/ims/util/ImsUri;)Z

    move-result v1

    const-string v7, "CapabilitiesCache"

    if-eqz v1, :cond_1

    .line 222
    iget v1, v0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "update: Known Uri = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 223
    iget-object v1, v0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mCapabilitiesList:Ljava/util/Map;

    invoke-interface {v1, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/ims/options/Capabilities;

    move-object v15, v7

    .local v1, "capex":Lcom/sec/ims/options/Capabilities;
    goto :goto_0

    .line 226
    .end local v1    # "capex":Lcom/sec/ims/options/Capabilities;
    :cond_1
    iget v1, v0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "update: Add new capabilities from Unknown Uri = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 227
    new-instance v16, Lcom/sec/ims/options/Capabilities;

    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/util/UriUtil;->getMsisdnNumber(Lcom/sec/ims/util/ImsUri;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const-wide/16 v5, -0x1

    const/16 v17, 0x0

    move-object/from16 v1, v16

    move-object/from16 v2, p1

    move-object v15, v7

    move-object/from16 v7, v17

    invoke-direct/range {v1 .. v7}, Lcom/sec/ims/options/Capabilities;-><init>(Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V

    .line 228
    .restart local v1    # "capex":Lcom/sec/ims/options/Capabilities;
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/options/CapabilitiesCache;->add(Lcom/sec/ims/options/Capabilities;)V

    .line 231
    :goto_0
    if-nez v1, :cond_2

    .line 232
    iget v2, v0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mPhoneId:I

    const-string/jumbo v3, "update: capex is null"

    invoke-static {v15, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 233
    const/4 v2, 0x0

    return v2

    .line 236
    :cond_2
    iget v2, v0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mPhoneId:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "update: feature changed "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " to "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v15, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 237
    invoke-virtual {v0, v9, v10}, Lcom/sec/internal/ims/options/CapabilitiesCache;->isAvailable(J)Z

    move-result v2

    invoke-virtual {v1}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/options/CapabilitiesCache;->isAvailable(J)Z

    move-result v3

    if-ne v2, v3, :cond_4

    .line 238
    invoke-virtual {v0, v9, v10}, Lcom/sec/internal/ims/options/CapabilitiesCache;->isAvailable(J)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {v1}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v2

    cmp-long v2, v9, v2

    if-eqz v2, :cond_3

    goto :goto_1

    :cond_3
    const/4 v2, 0x0

    goto :goto_2

    :cond_4
    :goto_1
    const/4 v2, 0x1

    .line 240
    .local v2, "hasCapChanged":Z
    :goto_2
    if-eqz p6, :cond_5

    sget-object v3, Lcom/sec/ims/options/Capabilities$FetchType;->FETCH_TYPE_POLL:Lcom/sec/ims/options/Capabilities$FetchType;

    goto :goto_3

    .line 241
    :cond_5
    sget-object v3, Lcom/sec/ims/options/Capabilities$FetchType;->FETCH_TYPE_OTHER:Lcom/sec/ims/options/Capabilities$FetchType;

    :goto_3
    nop

    .line 242
    .local v3, "type":Lcom/sec/ims/options/Capabilities$FetchType;
    invoke-virtual {v1, v3}, Lcom/sec/ims/options/Capabilities;->setFetchType(Lcom/sec/ims/options/Capabilities$FetchType;)V

    .line 243
    move-object/from16 v4, p10

    invoke-virtual {v1, v4}, Lcom/sec/ims/options/Capabilities;->setTimestamp(Ljava/util/Date;)V

    .line 244
    invoke-virtual {v1, v8}, Lcom/sec/ims/options/Capabilities;->setUri(Lcom/sec/ims/util/ImsUri;)V

    .line 245
    invoke-virtual {v1, v9, v10}, Lcom/sec/ims/options/Capabilities;->setFeatures(J)V

    .line 246
    move-wide/from16 v5, p4

    invoke-virtual {v1, v5, v6}, Lcom/sec/ims/options/Capabilities;->setAvailableFeatures(J)V

    .line 247
    invoke-virtual {v0, v9, v10}, Lcom/sec/internal/ims/options/CapabilitiesCache;->isAvailable(J)Z

    move-result v7

    invoke-virtual {v1, v7}, Lcom/sec/ims/options/Capabilities;->setAvailiable(Z)V

    .line 248
    move-object/from16 v7, p7

    invoke-virtual {v1, v7}, Lcom/sec/ims/options/Capabilities;->setPidf(Ljava/lang/String;)V

    .line 249
    move-object/from16 v16, v3

    .end local v3    # "type":Lcom/sec/ims/options/Capabilities$FetchType;
    .local v16, "type":Lcom/sec/ims/options/Capabilities$FetchType;
    iget v3, v0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mPhoneId:I

    invoke-virtual {v1, v3}, Lcom/sec/ims/options/Capabilities;->setPhoneId(I)V

    .line 251
    if-eqz v14, :cond_6

    .line 252
    new-instance v3, Ljava/util/ArrayList;

    const-string v4, ","

    invoke-virtual {v14, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 253
    .local v3, "extFeatures":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {v1, v3}, Lcom/sec/ims/options/Capabilities;->setExtFeature(Ljava/util/List;)V

    .line 256
    .end local v3    # "extFeatures":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_6
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "update: setting last seen in capabilities "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v15, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 257
    invoke-virtual {v1, v11, v12}, Lcom/sec/ims/options/Capabilities;->setLastSeen(J)V

    .line 258
    move/from16 v3, p12

    invoke-virtual {v1, v3}, Lcom/sec/ims/options/Capabilities;->setIsTokenUsed(Z)V

    .line 259
    move/from16 v4, p14

    invoke-virtual {v1, v4}, Lcom/sec/ims/options/Capabilities;->setExpCapInfoExpiry(I)V

    .line 260
    if-eqz v13, :cond_7

    .line 261
    invoke-virtual {v1, v13}, Lcom/sec/ims/options/Capabilities;->setPAssertedId(Ljava/util/List;)V

    .line 264
    :cond_7
    invoke-virtual {v1}, Lcom/sec/ims/options/Capabilities;->getLegacyLatching()Z

    move-result v17

    if-eqz v17, :cond_9

    .line 265
    sget v3, Lcom/sec/ims/options/Capabilities;->FEATURE_CHAT_CPM:I

    invoke-virtual {v1, v3}, Lcom/sec/ims/options/Capabilities;->isFeatureAvailable(I)Z

    move-result v3

    if-nez v3, :cond_8

    sget v3, Lcom/sec/ims/options/Capabilities;->FEATURE_CHAT_SIMPLE_IM:I

    .line 266
    invoke-virtual {v1, v3}, Lcom/sec/ims/options/Capabilities;->isFeatureAvailable(I)Z

    move-result v3

    if-nez v3, :cond_8

    sget v3, Lcom/sec/ims/options/Capabilities;->FEATURE_FT:I

    .line 267
    invoke-virtual {v1, v3}, Lcom/sec/ims/options/Capabilities;->isFeatureAvailable(I)Z

    move-result v3

    if-nez v3, :cond_8

    sget v3, Lcom/sec/ims/options/Capabilities;->FEATURE_FT_HTTP:I

    .line 268
    invoke-virtual {v1, v3}, Lcom/sec/ims/options/Capabilities;->isFeatureAvailable(I)Z

    move-result v3

    if-nez v3, :cond_8

    sget v3, Lcom/sec/ims/options/Capabilities;->FEATURE_FT_STORE:I

    .line 269
    invoke-virtual {v1, v3}, Lcom/sec/ims/options/Capabilities;->isFeatureAvailable(I)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 270
    :cond_8
    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Lcom/sec/ims/options/Capabilities;->setLegacyLatching(Z)V

    .line 271
    iget v3, v0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mPhoneId:I

    const-string/jumbo v4, "update: Legacy Latching clear !!"

    invoke-static {v15, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 275
    :cond_9
    iget-object v3, v0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mUriListToUpdate:Ljava/util/ArrayList;

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 276
    const/4 v3, 0x0

    invoke-direct {v0, v3}, Lcom/sec/internal/ims/options/CapabilitiesCache;->tryPersist(Z)V

    .line 278
    invoke-direct {v0, v1, v2}, Lcom/sec/internal/ims/options/CapabilitiesCache;->persistToContactDB(Lcom/sec/ims/options/Capabilities;Z)V

    .line 279
    return v2
.end method

.method public updateContactInfo(Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 11
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "number"    # Ljava/lang/String;
    .param p3, "id"    # Ljava/lang/String;
    .param p4, "name"    # Ljava/lang/String;

    .line 284
    const/4 v0, 0x0

    .line 286
    .local v0, "isNotifyUpdated":Z
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/options/CapabilitiesCache;->hasCapabilities(Lcom/sec/ims/util/ImsUri;)Z

    move-result v1

    const-string v2, "CapabilitiesCache"

    if-eqz v1, :cond_0

    .line 287
    iget v1, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mPhoneId:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "updateContactInfo: update "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 288
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mCapabilitiesList:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/ims/options/Capabilities;

    .line 290
    .local v1, "capex":Lcom/sec/ims/options/Capabilities;
    invoke-virtual {v1, p2, p3, p4}, Lcom/sec/ims/options/Capabilities;->updateCapabilities(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 292
    .end local v1    # "capex":Lcom/sec/ims/options/Capabilities;
    :cond_0
    iget v1, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mPhoneId:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "updateContactInfo: new capabilities update for uri "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 293
    new-instance v1, Lcom/sec/ims/options/Capabilities;

    const-wide/16 v8, -0x1

    move-object v4, v1

    move-object v5, p1

    move-object v6, p2

    move-object v7, p3

    move-object v10, p4

    invoke-direct/range {v4 .. v10}, Lcom/sec/ims/options/Capabilities;-><init>(Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V

    .line 294
    .restart local v1    # "capex":Lcom/sec/ims/options/Capabilities;
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/options/CapabilitiesCache;->add(Lcom/sec/ims/options/Capabilities;)V

    .line 297
    :goto_0
    sget-object v2, Lcom/sec/ims/options/Capabilities$FetchType;->FETCH_TYPE_OTHER:Lcom/sec/ims/options/Capabilities$FetchType;

    invoke-virtual {v1, v2}, Lcom/sec/ims/options/Capabilities;->setFetchType(Lcom/sec/ims/options/Capabilities$FetchType;)V

    .line 298
    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v2}, Lcom/sec/ims/options/Capabilities;->setTimestamp(Ljava/util/Date;)V

    .line 299
    iget v2, p0, Lcom/sec/internal/ims/options/CapabilitiesCache;->mPhoneId:I

    invoke-virtual {v1, v2}, Lcom/sec/ims/options/Capabilities;->setPhoneId(I)V

    .line 301
    invoke-direct {p0, v1, v0}, Lcom/sec/internal/ims/options/CapabilitiesCache;->persistToContactDB(Lcom/sec/ims/options/Capabilities;Z)V

    .line 302
    return-void
.end method
