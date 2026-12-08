.class public Lcom/sec/internal/ims/options/CapabilityConfig$Builder;
.super Ljava/lang/Object;
.source "CapabilityConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/options/CapabilityConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field capCacheExpiry:I

.field capInfoExpiry:I

.field defaultDisc:I

.field isAvailable:Z

.field isLastseenAvailable:Z

.field pollingPeriod:I

.field pollingRate:I

.field pollingRatePeriod:J


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 458
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 459
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig$Builder;->capInfoExpiry:I

    .line 460
    iput v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig$Builder;->capCacheExpiry:I

    .line 461
    const/16 v1, 0x78

    iput v1, p0, Lcom/sec/internal/ims/options/CapabilityConfig$Builder;->pollingPeriod:I

    .line 462
    const/16 v1, 0xa

    iput v1, p0, Lcom/sec/internal/ims/options/CapabilityConfig$Builder;->pollingRate:I

    .line 463
    const-wide/16 v1, 0xa

    iput-wide v1, p0, Lcom/sec/internal/ims/options/CapabilityConfig$Builder;->pollingRatePeriod:J

    .line 464
    iput v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig$Builder;->defaultDisc:I

    .line 467
    iput-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig$Builder;->isAvailable:Z

    .line 468
    iput-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig$Builder;->isLastseenAvailable:Z

    return-void
.end method


# virtual methods
.method public setLastSeen(Z)Lcom/sec/internal/ims/options/CapabilityConfig$Builder;
    .locals 0
    .param p1, "isLastSeenActive"    # Z

    .line 522
    iput-boolean p1, p0, Lcom/sec/internal/ims/options/CapabilityConfig$Builder;->isLastseenAvailable:Z

    .line 523
    return-object p0
.end method
