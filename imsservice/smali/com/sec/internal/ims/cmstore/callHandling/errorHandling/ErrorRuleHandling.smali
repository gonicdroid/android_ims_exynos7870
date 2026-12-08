.class public Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRuleHandling;
.super Ljava/lang/Object;
.source "ErrorRuleHandling.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 19
    const-class v0, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRuleHandling;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRuleHandling;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static findErrorConfig(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;)Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;
    .locals 5
    .param p0, "api"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .param p1, "errorCode"    # Ljava/lang/String;

    .line 145
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v0

    .line 146
    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getFailedCallFlowTranslator()Ljava/util/Map;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 147
    return-object v1

    .line 149
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v0

    .line 150
    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getFailedCallFlowTranslator()Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 151
    .local v0, "errors":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;>;"
    if-eqz v0, :cond_2

    .line 152
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    .line 153
    .local v3, "error":Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;
    iget-object v4, v3, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;->mErrorCode:Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 154
    return-object v3

    .line 156
    .end local v3    # "error":Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;
    :cond_1
    goto :goto_0

    .line 158
    :cond_2
    return-object v1
.end method

.method public static handleError(Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;I)V
    .locals 8
    .param p0, "controller"    # Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;
    .param p1, "request"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .param p2, "error"    # Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;
    .param p3, "retryAfter"    # I

    .line 71
    if-nez p1, :cond_0

    .line 72
    sget-object v0, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->TAG:Ljava/lang/String;

    const-string v1, "Request is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    return-void

    .line 75
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->getInstance()Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->checkRequestRetried(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;)Z

    move-result v0

    .line 76
    .local v0, "retrybefore":Z
    sget-object v1, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRuleHandling;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed API name: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    sget-object v1, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRuleHandling;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "error code: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getTotalRetryCounter()I

    move-result v1

    .line 82
    .local v1, "totalCounter":I
    iget-object v2, p2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;->mRetryAttr:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    sget-object v3, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;->RETRY_FORBIDDEN:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    if-ne v2, v3, :cond_1

    .line 83
    sget-object v2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRuleHandling;->TAG:Ljava/lang/String;

    const-string/jumbo v3, "retry forbidden"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    iget v2, p2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;->mFailEvent:I

    invoke-interface {p0, v2}, Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;->update(I)Z

    goto/16 :goto_1

    .line 85
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->getInstance()Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->isRetryTimesFinished()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 86
    sget-object v2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRuleHandling;->TAG:Ljava/lang/String;

    const-string/jumbo v3, "retry time finished"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    iget v2, p2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;->mFailEvent:I

    sget-object v3, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->SYNC_ERR:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v3

    const-string/jumbo v4, "total counter: "

    if-eq v2, v3, :cond_2

    iget v2, p2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;->mFailEvent:I

    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->ACCESS_ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 88
    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v3

    if-eq v2, v3, :cond_2

    .line 89
    sget-object v2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRuleHandling;->TAG:Ljava/lang/String;

    const-string v3, "clear retry stack and counter"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    invoke-static {}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->getInstance()Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->clearRetryHistory()V

    .line 91
    sget-object v2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRuleHandling;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getTotalRetryCounter()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 91
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 94
    :cond_2
    sget-object v2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRuleHandling;->TAG:Ljava/lang/String;

    const-string/jumbo v3, "steady state error screen should be displayed. saving retry instance"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    invoke-static {}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->getInstance()Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->searchAndPush(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;)Z

    .line 97
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v2

    const-string/jumbo v3, "retry_total_counter"

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->removeKey(Ljava/lang/String;)V

    .line 99
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v2

    const-string v3, "last retry time"

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->removeKey(Ljava/lang/String;)V

    .line 101
    sget-object v2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRuleHandling;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getTotalRetryCounter()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 101
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    :goto_0
    iget v2, p2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;->mFailEvent:I

    invoke-interface {p0, v2}, Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;->update(I)Z

    goto/16 :goto_1

    .line 107
    :cond_3
    sget-object v2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRuleHandling;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "RETRY LOGIC::total retry counter="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 108
    const-wide/16 v2, 0x0

    .line 110
    .local v2, "delay":J
    if-eqz v0, :cond_4

    .line 111
    sget-object v4, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRuleHandling;->TAG:Ljava/lang/String;

    const-string/jumbo v5, "retrybefore is true"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    invoke-static {}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRuleHandling;->increaseTotalRetryCounter()V

    .line 113
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getTotalRetryCounter()I

    move-result v1

    .line 114
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v4

    invoke-interface {v4, v1}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getAdaptedRetrySchedule(I)I

    move-result v4

    int-to-long v2, v4

    .line 116
    invoke-static {}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->getInstance()Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;

    move-result-object v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->saveRetryLastFailedTime(J)V

    .line 119
    :cond_4
    sget-object v4, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRuleHandling;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "RETRY LOGIC::delay from the schedule: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    sget-object v4, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRuleHandling;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "RETRY LOGIC::next retry Counter="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    sget-object v4, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRuleHandling;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "RETRY LOGIC::retry event is "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;->mRetryAttr:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    invoke-static {}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->getInstance()Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;

    move-result-object v4

    invoke-virtual {v4, p1}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->searchAndPush(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;)Z

    .line 126
    iget-object v4, p2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;->mRetryAttr:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    sget-object v5, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;->RETRY_USE_HEADER_VALUE:Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule$RetryAttribute;

    if-ne v4, v5, :cond_5

    .line 127
    if-lez p3, :cond_5

    .line 128
    int-to-long v4, p3

    const-wide/16 v6, 0x3e8

    mul-long/2addr v4, v6

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    .line 131
    :cond_5
    sget-object v4, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRuleHandling;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "RETRY LOGIC::next retry will start after: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    iget v4, p2, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;->mRetryEvent:I

    invoke-interface {p0, v4, v2, v3}, Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;->updateDelayRetry(IJ)Z

    .line 135
    .end local v2    # "delay":J
    :goto_1
    return-void
.end method

.method public static handleErrorCode(Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;)V
    .locals 2
    .param p0, "controller"    # Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;
    .param p1, "api"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;

    .line 23
    const-string v0, "default_error_type"

    const/4 v1, 0x0

    invoke-static {p0, p1, v0, v1}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRuleHandling;->handleErrorCode(Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;I)V

    .line 25
    return-void
.end method

.method public static handleErrorCode(Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;)V
    .locals 1
    .param p0, "controller"    # Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;
    .param p1, "request"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .param p2, "errorCode"    # Ljava/lang/String;

    .line 35
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRuleHandling;->handleErrorCode(Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;I)V

    .line 36
    return-void
.end method

.method private static handleErrorCode(Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;I)V
    .locals 4
    .param p0, "controller"    # Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;
    .param p1, "request"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .param p2, "errorCode"    # Ljava/lang/String;
    .param p3, "retryAfter"    # I

    .line 44
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 45
    invoke-static {p1, p2}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRuleHandling;->findErrorConfig(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;)Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    move-result-object v0

    .line 46
    .local v0, "error":Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;
    if-nez v0, :cond_0

    .line 47
    sget-object v1, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRuleHandling;->TAG:Ljava/lang/String;

    const-string v2, "error is null"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 48
    const-string v1, "default_error_type"

    invoke-static {p1, v1}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRuleHandling;->findErrorConfig(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;)Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;

    move-result-object v0

    .line 52
    :cond_0
    if-eqz v0, :cond_1

    .line 53
    sget-object v1, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRuleHandling;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "error code: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;->mErrorCode:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    invoke-static {p0, p1, v0, p3}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRuleHandling;->handleError(Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;I)V

    .line 62
    .end local v0    # "error":Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRule;
    :cond_1
    return-void
.end method

.method public static handleErrorHeader(Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;I)V
    .locals 3
    .param p0, "controller"    # Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;
    .param p1, "api"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .param p2, "errorCode"    # Ljava/lang/String;
    .param p3, "retryAfter"    # I

    .line 29
    sget-object v0, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRuleHandling;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "retryAfter: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " errorCode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 30
    invoke-static {p0, p1, p2, p3}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRuleHandling;->handleErrorCode(Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;I)V

    .line 31
    return-void
.end method

.method private static declared-synchronized increaseTotalRetryCounter()V
    .locals 3

    const-class v0, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRuleHandling;

    monitor-enter v0

    .line 138
    :try_start_0
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getTotalRetryCounter()I

    move-result v1

    .line 139
    .local v1, "totalCounter":I
    add-int/lit8 v1, v1, 0x1

    .line 140
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveTotalRetryCounter(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 141
    monitor-exit v0

    return-void

    .line 137
    .end local v1    # "totalCounter":I
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method
