.class public Lcom/sec/internal/ims/rcs/util/RcsUtils;
.super Ljava/lang/Object;
.source "RcsUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/rcs/util/RcsUtils$UiUtils;,
        Lcom/sec/internal/ims/rcs/util/RcsUtils$DualRcs;
    }
.end annotation


# static fields
.field private static LOG_TAG:Ljava/lang/String;

.field private static TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 53
    const-class v0, Lcom/sec/internal/ims/rcs/util/RcsUtils$UiUtils;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/rcs/util/RcsUtils;->LOG_TAG:Ljava/lang/String;

    .line 115
    const-class v0, Lcom/sec/internal/ims/rcs/util/RcsUtils;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/rcs/util/RcsUtils;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 51
    sget-object v0, Lcom/sec/internal/ims/rcs/util/RcsUtils;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method public static calListSubscribeExponentialBackOffRetryTime(II)J
    .locals 5
    .param p0, "phoneId"    # I
    .param p1, "retryCount"    # I

    .line 390
    const/4 v0, 0x5

    .line 391
    .local v0, "LIST_SUBSCRIBE_EXPONENTIAL_BACKOFF_MAX_RETRY":I
    const/4 v1, 0x5

    new-array v1, v1, [J

    fill-array-data v1, :array_0

    .line 394
    .local v1, "ExpBackOffRetrySlots_30Mins":[J
    if-gt p1, v0, :cond_1

    if-gtz p1, :cond_0

    goto :goto_0

    .line 399
    :cond_0
    add-int/lit8 v2, p1, -0x1

    aget-wide v2, v1, v2

    return-wide v2

    .line 395
    :cond_1
    :goto_0
    sget-object v2, Lcom/sec/internal/ims/rcs/util/RcsUtils;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "calListSubscribeExponentialBackOffRetryTime: invaild retryCount: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, p0, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 397
    const-wide/16 v2, 0x0

    return-wide v2

    :array_0
    .array-data 8
        0x708
        0xe10
        0x1c20
        0x3840
        0x7080
    .end array-data
.end method

.method public static calPublishExponentialBackOffRetryTime(II)J
    .locals 5
    .param p0, "phoneId"    # I
    .param p1, "retryCount"    # I

    .line 364
    const/4 v0, 0x4

    .line 365
    .local v0, "PUBLISH_EXPONENTIAL_BACKOFF_MAX_RETRY":I
    const/4 v1, 0x4

    new-array v1, v1, [J

    fill-array-data v1, :array_0

    .line 368
    .local v1, "ExpBackOffRetrySlots_1Min":[J
    if-gt p1, v0, :cond_1

    if-gtz p1, :cond_0

    goto :goto_0

    .line 373
    :cond_0
    add-int/lit8 v2, p1, -0x1

    aget-wide v2, v1, v2

    return-wide v2

    .line 369
    :cond_1
    :goto_0
    sget-object v2, Lcom/sec/internal/ims/rcs/util/RcsUtils;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "calPublishExponentialBackOffRetryTime: invaild retryCount: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, p0, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 371
    const-wide/16 v2, 0x0

    return-wide v2

    :array_0
    .array-data 8
        0x3c
        0x78
        0xf0
        0x1e0
    .end array-data
.end method

.method public static calSubscribeExponentialBackOffRetryTime(II)J
    .locals 5
    .param p0, "phoneId"    # I
    .param p1, "retryCount"    # I

    .line 377
    const/4 v0, 0x4

    .line 378
    .local v0, "SUBSCRIBE_EXPONENTIAL_BACKOFF_MAX_RETRY":I
    const/4 v1, 0x4

    new-array v1, v1, [J

    fill-array-data v1, :array_0

    .line 381
    .local v1, "ExpBackOffRetrySlots_1Min":[J
    if-gt p1, v0, :cond_1

    if-gtz p1, :cond_0

    goto :goto_0

    .line 386
    :cond_0
    add-int/lit8 v2, p1, -0x1

    aget-wide v2, v1, v2

    return-wide v2

    .line 382
    :cond_1
    :goto_0
    sget-object v2, Lcom/sec/internal/ims/rcs/util/RcsUtils;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "calSubscribeExponentialBackOffRetryTime: invaild retryCount: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, p0, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 384
    const-wide/16 v2, 0x0

    return-wide v2

    :array_0
    .array-data 8
        0x3c
        0x78
        0xf0
        0x1e0
    .end array-data
.end method

.method public static final getMsgAppPkgName(Landroid/content/Context;)Ljava/lang/String;
    .locals 4
    .param p0, "context"    # Landroid/content/Context;

    .line 435
    const-string v0, "com.android.mms"

    .line 436
    .local v0, "originalPackageName":Ljava/lang/String;
    invoke-static {}, Lcom/samsung/android/feature/SemFloatingFeature;->getInstance()Lcom/samsung/android/feature/SemFloatingFeature;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SecFloatingFeatures;->CONFIG_PACKAGE_NAME:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Lcom/samsung/android/feature/SemFloatingFeature;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 438
    .local v1, "packageName":Ljava/lang/String;
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 439
    return-object v0

    .line 446
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 447
    .local v2, "packageManager":Landroid/content/pm/PackageManager;
    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 450
    nop

    .end local v2    # "packageManager":Landroid/content/pm/PackageManager;
    goto :goto_0

    .line 448
    :catch_0
    move-exception v2

    .line 449
    .local v2, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    move-object v1, v0

    .line 451
    .end local v2    # "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    :goto_0
    return-object v1
.end method

.method public static getRandomizedDelayForPeriodicPolling(IJ)J
    .locals 6
    .param p0, "phoneId"    # I
    .param p1, "delay"    # J

    .line 428
    sget-object v0, Lcom/sec/internal/ims/rcs/util/RcsUtils;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getRandomizedDelayForPeriodicPolling: delay: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v2, 0x3e8

    mul-long/2addr v2, p1

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 429
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    .line 430
    .local v0, "r":D
    const-wide v2, 0x3fc999999999999aL    # 0.2

    mul-double/2addr v2, v0

    const-wide v4, 0x3feccccccccccccdL    # 0.9

    add-double/2addr v2, v4

    long-to-double v4, p1

    mul-double/2addr v2, v4

    double-to-long v2, v2

    return-wide v2
.end method

.method public static isExtendedPublishTimerCond(ILjava/util/List;)Z
    .locals 6
    .param p0, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lcom/sec/ims/presence/ServiceTuple;",
            ">;)Z"
        }
    .end annotation

    .line 407
    .local p1, "serviceTuples":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/presence/ServiceTuple;>;"
    invoke-static {p1}, Lcom/sec/ims/presence/ServiceTuple;->getFeatures(Ljava/util/List;)J

    move-result-wide v0

    .line 408
    .local v0, "featureSet":J
    sget-object v2, Lcom/sec/internal/ims/rcs/util/RcsUtils;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isExtendedPublishTimerCond: services: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, p0, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 410
    sget v2, Lcom/sec/ims/options/Capabilities;->FEATURE_MMTEL_VIDEO:I

    int-to-long v2, v2

    and-long/2addr v2, v0

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_0

    sget v2, Lcom/sec/ims/options/Capabilities;->FEATURE_CHAT:I

    int-to-long v2, v2

    and-long/2addr v2, v0

    cmp-long v2, v2, v4

    if-nez v2, :cond_0

    sget v2, Lcom/sec/ims/options/Capabilities;->FEATURE_FT:I

    int-to-long v2, v2

    and-long/2addr v2, v0

    cmp-long v2, v2, v4

    if-nez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    return v2
.end method
