.class public Lcom/sec/internal/ims/util/RetryTimerUtil;
.super Ljava/lang/Object;
.source "RetryTimerUtil.java"


# static fields
.field public static delay:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getRetryAfter(Ljava/lang/String;)I
    .locals 6
    .param p0, "retryAfter"    # Ljava/lang/String;

    .line 11
    if-eqz p0, :cond_0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 12
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/sec/internal/ims/util/RetryTimerUtil;->delay:I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 14
    :catch_0
    move-exception v0

    .line 15
    .local v0, "e":Ljava/lang/NumberFormatException;
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p0}, Ljava/util/Date;-><init>(Ljava/lang/String;)V

    .line 16
    .local v1, "retryAfter_date":Ljava/util/Date;
    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    new-instance v4, Ljava/util/Date;

    invoke-direct {v4}, Ljava/util/Date;-><init>()V

    invoke-virtual {v4}, Ljava/util/Date;->getTime()J

    move-result-wide v4

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    long-to-int v2, v2

    sput v2, Lcom/sec/internal/ims/util/RetryTimerUtil;->delay:I

    goto :goto_1

    .line 17
    .end local v0    # "e":Ljava/lang/NumberFormatException;
    .end local v1    # "retryAfter_date":Ljava/util/Date;
    :cond_0
    :goto_0
    nop

    .line 19
    :goto_1
    sget v0, Lcom/sec/internal/ims/util/RetryTimerUtil;->delay:I

    return v0
.end method
