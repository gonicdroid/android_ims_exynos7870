.class Lcom/sec/internal/ims/imsservice/SimDataAdaptorTmoUs;
.super Lcom/sec/internal/ims/imsservice/SimDataAdaptorBase;
.source "SimManager.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 2424
    const-class v0, Lcom/sec/internal/ims/imsservice/SimDataAdaptorTmoUs;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/imsservice/SimDataAdaptorTmoUs;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/sec/internal/ims/imsservice/SimManager;)V
    .locals 0
    .param p1, "simManager"    # Lcom/sec/internal/ims/imsservice/SimManager;

    .line 2427
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/SimDataAdaptorBase;-><init>(Lcom/sec/internal/ims/imsservice/SimManager;)V

    .line 2428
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

    .line 2432
    .local p1, "impus":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    sget-object v0, Lcom/sec/internal/ims/imsservice/SimDataAdaptorTmoUs;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getImpuFromList:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2433
    if-eqz p1, :cond_1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 2437
    :cond_0
    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0

    .line 2434
    :cond_1
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method
