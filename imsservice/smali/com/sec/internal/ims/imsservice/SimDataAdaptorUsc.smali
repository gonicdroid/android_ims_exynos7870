.class Lcom/sec/internal/ims/imsservice/SimDataAdaptorUsc;
.super Lcom/sec/internal/ims/imsservice/SimDataAdaptorBase;
.source "SimManager.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 2646
    const-class v0, Lcom/sec/internal/ims/imsservice/SimDataAdaptorUsc;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/imsservice/SimDataAdaptorUsc;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/sec/internal/ims/imsservice/SimManager;)V
    .locals 1
    .param p1, "simManager"    # Lcom/sec/internal/ims/imsservice/SimManager;

    .line 2649
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/SimDataAdaptorBase;-><init>(Lcom/sec/internal/ims/imsservice/SimManager;)V

    .line 2652
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/SimDataAdaptorUsc;->mPreferredImpuIndex:I

    .line 2653
    return-void
.end method
