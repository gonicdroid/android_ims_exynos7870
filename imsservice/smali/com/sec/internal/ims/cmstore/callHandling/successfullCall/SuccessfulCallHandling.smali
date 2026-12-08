.class public Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessfulCallHandling;
.super Ljava/lang/Object;
.source "SuccessfulCallHandling.java"


# static fields
.field public static final HAPPY_PATH_DEFAULT:Ljava/lang/String; = "HAP.DEF"

.field public static final TAG:Ljava/lang/String;

.field private static final ZERO_DELAY:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 21
    const-class v0, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessfulCallHandling;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessfulCallHandling;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static callHandling(Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;)V
    .locals 3
    .param p0, "controller"    # Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;
    .param p1, "request"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;

    .line 29
    const-string v0, "HAP.DEF"

    const-wide/16 v1, 0x0

    invoke-static {p0, p1, v0, v1, v2}, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessfulCallHandling;->internalCallHandling(Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;J)V

    .line 30
    return-void
.end method

.method public static callHandling(Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;)V
    .locals 2
    .param p0, "controller"    # Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;
    .param p1, "request"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .param p2, "callFlow"    # Ljava/lang/String;

    .line 35
    const-wide/16 v0, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessfulCallHandling;->internalCallHandling(Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;J)V

    .line 36
    return-void
.end method

.method private static findEvent(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;)Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;
    .locals 5
    .param p0, "api"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .param p1, "callFlow"    # Ljava/lang/String;

    .line 115
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 116
    return-object v1

    .line 119
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v0

    .line 120
    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getSuccessfullCallFlowTranslator()Ljava/util/Map;

    move-result-object v0

    if-nez v0, :cond_1

    .line 121
    return-object v1

    .line 124
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v0

    .line 125
    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getSuccessfullCallFlowTranslator()Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 126
    .local v0, "savedCallFlow":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;>;"
    if-eqz v0, :cond_3

    .line 127
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;

    .line 128
    .local v3, "flow":Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;
    iget-object v4, v3, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;->mFlow:Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 129
    iget-object v1, v3, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;->mProvisionEventType:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    return-object v1

    .line 131
    .end local v3    # "flow":Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessCallFlow;
    :cond_2
    goto :goto_0

    .line 133
    :cond_3
    return-object v1
.end method

.method private static internalCallHandling(Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;J)V
    .locals 7
    .param p0, "controller"    # Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;
    .param p1, "request"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .param p2, "callFlow"    # Ljava/lang/String;
    .param p3, "delay"    # J

    .line 41
    sget-object v0, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessfulCallHandling;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "API "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 42
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " Called Successfully"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 41
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 45
    invoke-static {}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->getInstance()Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;

    move-result-object v0

    .line 46
    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->getLastFailedRequest()Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;

    move-result-object v0

    .line 47
    .local v0, "top":Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    .line 48
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    .line 47
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 49
    invoke-static {}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->getInstance()Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->pop()Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;

    move-result-object v1

    .line 50
    .local v1, "popApi":Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    if-nez v1, :cond_0

    const/4 v3, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    .line 51
    .local v3, "popApiName":Ljava/lang/String;
    :goto_0
    sget-object v4, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessfulCallHandling;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " Pop from Retry Stack"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    .end local v1    # "popApi":Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .end local v3    # "popApiName":Ljava/lang/String;
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getTotalRetryCounter()I

    move-result v1

    .line 57
    .local v1, "retryCounter":I
    invoke-static {}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->getInstance()Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    if-lez v1, :cond_2

    .line 58
    invoke-static {p1, p2}, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessfulCallHandling;->isEndOfCallFlow(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 59
    sget-object v2, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessfulCallHandling;->TAG:Ljava/lang/String;

    const-string v4, "end of call flow. stack is empty. reset the counter to 0"

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v2

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveTotalRetryCounter(I)V

    .line 64
    :cond_2
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    const-class v4, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccount;

    .line 65
    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 66
    sget-object v2, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessfulCallHandling;->TAG:Ljava/lang/String;

    const-string v3, "RequestAccount request has no happy path in strategy"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    return-void

    .line 70
    :cond_3
    sget-object v2, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessfulCallHandling;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Proceeding Flow:: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    invoke-static {p1, p2}, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessfulCallHandling;->findEvent(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;)Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    move-result-object v2

    .line 72
    .local v2, "event":Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;
    if-eqz v2, :cond_4

    .line 73
    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v3

    invoke-virtual {p0, v3, p3, p4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->updateDelay(IJ)Z

    goto :goto_2

    .line 75
    :cond_4
    sget-object v4, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessfulCallHandling;->TAG:Ljava/lang/String;

    const-string v5, "event is null. end of call flow"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 76
    invoke-static {}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->getInstance()Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_6

    .line 77
    sget-object v3, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessfulCallHandling;->TAG:Ljava/lang/String;

    const-string/jumbo v4, "stack is NOT empty"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    invoke-static {}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->getInstance()Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;

    move-result-object v3

    .line 79
    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->getLastFailedRequest()Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;

    move-result-object v3

    .line 80
    .local v3, "retry":Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    if-eqz v3, :cond_5

    .line 81
    sget-object v4, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessfulCallHandling;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Retry API:: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 81
    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    invoke-static {}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->getInstance()Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;

    move-result-object v4

    invoke-virtual {v4, v3, p0}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->retryApi(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;)V

    goto :goto_1

    .line 85
    :cond_5
    sget-object v4, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessfulCallHandling;->TAG:Ljava/lang/String;

    const-string v5, "Retry API:: is null"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    .end local v3    # "retry":Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    :goto_1
    goto :goto_2

    .line 88
    :cond_6
    sget-object v4, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessfulCallHandling;->TAG:Ljava/lang/String;

    const-string/jumbo v5, "stack is empty. reset the counter to 0"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveTotalRetryCounter(I)V

    .line 92
    :goto_2
    return-void
.end method

.method private static isEndOfCallFlow(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;)Z
    .locals 3
    .param p0, "request"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .param p1, "callFlow"    # Ljava/lang/String;

    .line 95
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 96
    .local v0, "requestName":Ljava/lang/String;
    const-class v1, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 97
    return v2

    .line 99
    :cond_0
    const-class v1, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccount;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 100
    const-string v1, "HAP.REQACCOUNT.EXIST_USER"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 101
    return v2

    .line 103
    :cond_1
    const-class v1, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestCreateAccount;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 104
    return v2

    .line 106
    :cond_2
    const-class v1, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestPat;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 107
    return v2

    .line 109
    :cond_3
    const/4 v1, 0x0

    return v1
.end method
