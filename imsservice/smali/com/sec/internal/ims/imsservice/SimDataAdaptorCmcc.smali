.class Lcom/sec/internal/ims/imsservice/SimDataAdaptorCmcc;
.super Lcom/sec/internal/ims/imsservice/SimDataAdaptorBase;
.source "SimManager.java"


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/imsservice/SimManager;)V
    .locals 1
    .param p1, "simManager"    # Lcom/sec/internal/ims/imsservice/SimManager;

    .line 2418
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/SimDataAdaptorBase;-><init>(Lcom/sec/internal/ims/imsservice/SimManager;)V

    .line 2419
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/SimDataAdaptorCmcc;->mPreferredImpuIndex:I

    .line 2420
    return-void
.end method
