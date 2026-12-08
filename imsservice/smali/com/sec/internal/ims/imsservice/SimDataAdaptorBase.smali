.class Lcom/sec/internal/ims/imsservice/SimDataAdaptorBase;
.super Ljava/lang/Object;
.source "SimManager.java"

# interfaces
.implements Lcom/sec/internal/ims/imsservice/ISimDataAdaptor;


# static fields
.field protected static final LOG_TAG:Ljava/lang/String;


# instance fields
.field protected mContext:Landroid/content/Context;

.field protected mLastOperator:Ljava/lang/String;

.field protected mPreferredImpuIndex:I

.field protected mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

.field protected mSimpleEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 2323
    const-class v0, Lcom/sec/internal/ims/imsservice/SimDataAdaptorBase;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/imsservice/SimDataAdaptorBase;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/sec/internal/ims/imsservice/SimManager;)V
    .locals 1
    .param p1, "simManager"    # Lcom/sec/internal/ims/imsservice/SimManager;

    .line 2330
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2324
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SimDataAdaptorBase;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    .line 2325
    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SimDataAdaptorBase;->mSimpleEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    .line 2326
    const/4 v0, 0x1

    iput v0, p0, Lcom/sec/internal/ims/imsservice/SimDataAdaptorBase;->mPreferredImpuIndex:I

    .line 2327
    const-string v0, ""

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SimDataAdaptorBase;->mLastOperator:Ljava/lang/String;

    .line 2331
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/SimDataAdaptorBase;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    .line 2332
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimDataAdaptorBase;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimpleEventLog()Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SimDataAdaptorBase;->mSimpleEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    .line 2333
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimDataAdaptorBase;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SimDataAdaptorBase;->mContext:Landroid/content/Context;

    .line 2334
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimDataAdaptorBase;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimOperator()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SimDataAdaptorBase;->mLastOperator:Ljava/lang/String;

    .line 2335
    return-void
.end method


# virtual methods
.method public getEmergencyImpu(Ljava/util/List;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 2339
    .local p1, "impus":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    sget-object v0, Lcom/sec/internal/ims/imsservice/SimDataAdaptorBase;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getEmergencyImpu:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2340
    const/4 v0, 0x0

    if-eqz p1, :cond_2

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 2347
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_1

    const/4 v1, 0x0

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 2348
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0

    .line 2350
    :cond_1
    return-object v0

    .line 2341
    :cond_2
    :goto_0
    return-object v0
.end method

.method public getImpuFromList(Ljava/util/List;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 2355
    .local p1, "impus":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    sget-object v0, Lcom/sec/internal/ims/imsservice/SimDataAdaptorBase;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getImpuFromList:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2356
    if-eqz p1, :cond_2

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 2360
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_1

    iget v0, p0, Lcom/sec/internal/ims/imsservice/SimDataAdaptorBase;->mPreferredImpuIndex:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget v0, p0, Lcom/sec/internal/ims/imsservice/SimDataAdaptorBase;->mPreferredImpuIndex:I

    .line 2361
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->isValidImpu(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2362
    iget v0, p0, Lcom/sec/internal/ims/imsservice/SimDataAdaptorBase;->mPreferredImpuIndex:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0

    .line 2364
    :cond_1
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/SimDataAdaptorBase;->getValidImpu(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 2357
    :cond_2
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method protected getValidImpu(Ljava/util/List;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 2368
    .local p1, "impus":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 2369
    .local v1, "impu":Ljava/lang/String;
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->isValidImpu(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 2370
    return-object v1

    .line 2372
    .end local v1    # "impu":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 2374
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public hasValidMsisdn()Z
    .locals 1

    .line 2379
    const/4 v0, 0x1

    return v0
.end method

.method public needHandleLoadedAgain(Ljava/lang/String;)Z
    .locals 3
    .param p1, "operator"    # Ljava/lang/String;

    .line 2384
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimDataAdaptorBase;->mLastOperator:Ljava/lang/String;

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 2385
    sget-object v0, Lcom/sec/internal/ims/imsservice/SimDataAdaptorBase;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Different operator. Last:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/SimDataAdaptorBase;->mLastOperator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", new:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2386
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/SimDataAdaptorBase;->mLastOperator:Ljava/lang/String;

    .line 2387
    const/4 v0, 0x1

    return v0

    .line 2389
    :cond_0
    const/4 v0, 0x0

    return v0
.end method
