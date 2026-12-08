.class Lcom/sec/internal/ims/imsservice/SimDataAdaptorKddi;
.super Lcom/sec/internal/ims/imsservice/SimDataAdaptorBase;
.source "SimManager.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 2394
    const-class v0, Lcom/sec/internal/ims/imsservice/SimDataAdaptorKddi;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/imsservice/SimDataAdaptorKddi;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/sec/internal/ims/imsservice/SimManager;)V
    .locals 1
    .param p1, "simManager"    # Lcom/sec/internal/ims/imsservice/SimManager;

    .line 2397
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/SimDataAdaptorBase;-><init>(Lcom/sec/internal/ims/imsservice/SimManager;)V

    .line 2398
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/SimDataAdaptorKddi;->mPreferredImpuIndex:I

    .line 2399
    return-void
.end method


# virtual methods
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

    .line 2403
    .local p1, "impus":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    sget-object v0, Lcom/sec/internal/ims/imsservice/SimDataAdaptorKddi;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getImpuFromList"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2404
    if-eqz p1, :cond_2

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 2408
    :cond_0
    iget v0, p0, Lcom/sec/internal/ims/imsservice/SimDataAdaptorKddi;->mPreferredImpuIndex:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget v0, p0, Lcom/sec/internal/ims/imsservice/SimDataAdaptorKddi;->mPreferredImpuIndex:I

    .line 2409
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->isValidImpu(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2410
    iget v0, p0, Lcom/sec/internal/ims/imsservice/SimDataAdaptorKddi;->mPreferredImpuIndex:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0

    .line 2412
    :cond_1
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/SimDataAdaptorKddi;->getValidImpu(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 2405
    :cond_2
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method
