.class public Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;
.super Landroid/os/Handler;
.source "OMAPollingScheduler.java"

# interfaces
.implements Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;
.implements Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler$ReSyncParam;
    }
.end annotation


# static fields
.field public static final POLLING_TIME_OUT:J = 0x57e40L

.field public static final TAG:Ljava/lang/String;


# instance fields
.field private final NO_RETRY_AFTER_VALUE:I

.field private mINetAPIEventListener:Lcom/sec/internal/ims/cmstore/interfaces/INetAPIEventListener;

.field private mIsCreateSubscriptionRunning:Z

.field private mIsOnePollingRunning:Z

.field private mIsPollingNonStopRunning:Z

.field private mIsPollingStarted:Z

.field private mIsSchedulerRunning:Z

.field private final mLine:Ljava/lang/String;

.field private mOnApiSucceedOnceListenerList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/sec/internal/ims/cmstore/omanetapi/OMANetAPIHandler$OnApiSucceedOnceListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mUIInterface:Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 43
    const-class v0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Lcom/sec/internal/ims/cmstore/interfaces/INetAPIEventListener;Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;)V
    .locals 1
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "APIEventListener"    # Lcom/sec/internal/ims/cmstore/interfaces/INetAPIEventListener;
    .param p3, "uicallback"    # Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;

    .line 62
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 46
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getUserTelCtn()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mLine:Ljava/lang/String;

    .line 50
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mINetAPIEventListener:Lcom/sec/internal/ims/cmstore/interfaces/INetAPIEventListener;

    .line 52
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsPollingStarted:Z

    .line 53
    iput-boolean v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsSchedulerRunning:Z

    .line 54
    iput-boolean v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsOnePollingRunning:Z

    .line 55
    iput-boolean v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsPollingNonStopRunning:Z

    .line 56
    iput-boolean v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsCreateSubscriptionRunning:Z

    .line 57
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mOnApiSucceedOnceListenerList:Ljava/util/ArrayList;

    .line 58
    const/4 v0, -0x1

    iput v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->NO_RETRY_AFTER_VALUE:I

    .line 63
    iput-object p2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mINetAPIEventListener:Lcom/sec/internal/ims/cmstore/interfaces/INetAPIEventListener;

    .line 64
    iput-object p3, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mUIInterface:Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;

    .line 65
    invoke-static {}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler$ReSyncParam;->update()V

    .line 66
    return-void
.end method

.method private apiShouldMoveOn()Z
    .locals 4

    .line 386
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getLastFailedApi()Ljava/lang/Class;

    move-result-object v0

    .line 387
    .local v0, "lastFailedApi":Ljava/lang/Class;, "Ljava/lang/Class<+Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;>;"
    if-eqz v0, :cond_0

    .line 388
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "apiShouldMoveOn lastFailedApi:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 389
    const-class v1, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateLargeDataPolling;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 390
    const/4 v1, 0x1

    return v1

    .line 393
    :cond_0
    const/4 v1, 0x0

    return v1
.end method

.method private checkAndUpdateSubscriptionChannel()V
    .locals 5

    .line 520
    const/4 v0, 0x0

    .line 521
    .local v0, "NOT_EXIST":I
    invoke-static {}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler$ReSyncParam;->update()V

    .line 522
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v1

    .line 523
    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getOMASubscriptionTime()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_0

    .line 524
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    const-string v2, "getOMASubscriptionTime : never"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 525
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->CREATE_SUBSCRIPTION_CHANNEL:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->sendEmptyMessage(I)Z

    goto :goto_1

    .line 526
    :cond_0
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->isSubscriptionChannelGoingExpired()Z

    move-result v1

    if-nez v1, :cond_2

    iget-boolean v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsPollingNonStopRunning:Z

    if-nez v1, :cond_1

    goto :goto_0

    .line 531
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    const-string/jumbo v2, "subscription is fine, just send long polling"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 532
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->SEND_LONG_POLLING_REQUEST:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->sendEmptyMessage(I)Z

    goto :goto_1

    .line 527
    :cond_2
    :goto_0
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isSubscriptionChannelGoingExpired : true || mIsPollingNonStopRunning: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsPollingNonStopRunning:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 529
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->UPDATE_SUBSCRIPTION_CHANNEL:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->sendEmptyMessage(I)Z

    .line 534
    :goto_1
    return-void
.end method

.method private gotoHandlerEvent(ILjava/lang/Object;)V
    .locals 1
    .param p1, "event"    # I
    .param p2, "param"    # Ljava/lang/Object;

    .line 314
    if-eqz p2, :cond_0

    .line 315
    invoke-virtual {p0, p1, p2}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    .line 317
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->sendEmptyMessage(I)Z

    .line 319
    :goto_0
    return-void
.end method

.method private gotoHandlerEventOnFailure(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;)V
    .locals 2
    .param p1, "request"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;

    .line 322
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    const-string v1, "gotoHandlerEventOnFailure"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 324
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->isRetryEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 325
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    const-string v1, "onFailedCall, go to session gen API if necessary"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 326
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mINetAPIEventListener:Lcom/sec/internal/ims/cmstore/interfaces/INetAPIEventListener;

    const/4 v1, -0x1

    invoke-interface {v0, p0, p1, v1}, Lcom/sec/internal/ims/cmstore/interfaces/INetAPIEventListener;->onFallbackToProvision(Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;I)V

    .line 328
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsOnePollingRunning:Z

    .line 329
    iput-boolean v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsSchedulerRunning:Z

    .line 330
    iput-boolean v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsPollingNonStopRunning:Z

    .line 331
    iput-boolean v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsCreateSubscriptionRunning:Z

    goto :goto_0

    .line 333
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->DOWNLOAD_RETRIVED:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->sendEmptyMessage(I)Z

    .line 335
    :goto_0
    return-void
.end method

.method private isSubscriptionChannelGoingExpired()Z
    .locals 11

    .line 506
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    .line 507
    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getOMASubscriptionTime()J

    move-result-wide v0

    .line 508
    .local v0, "subscriptionTime":J
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v2

    .line 509
    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getOMASubscriptionChannelDuration()I

    move-result v2

    int-to-long v2, v2

    const-wide/16 v4, 0x3e8

    mul-long/2addr v2, v4

    .line 510
    .local v2, "channelDuration":J
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 511
    .local v4, "currentTime":J
    const-wide/32 v6, 0x57e40

    add-long/2addr v6, v4

    add-long v8, v0, v2

    sub-long/2addr v6, v8

    .line 512
    .local v6, "life":J
    sget-object v8, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v10, "subscriptionTime : "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 513
    sget-object v8, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "channelDuration : "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 514
    sget-object v8, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "currentTime : "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 515
    sget-object v8, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "life : "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 516
    const-wide/16 v8, 0x0

    cmp-long v8, v6, v8

    if-lez v8, :cond_0

    const/4 v8, 0x1

    goto :goto_0

    :cond_0
    const/4 v8, 0x0

    :goto_0
    return v8
.end method

.method private declared-synchronized onApiTreatAsSucceed(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;)V
    .locals 4
    .param p1, "request"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;

    monitor-enter p0

    .line 367
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mINetAPIEventListener:Lcom/sec/internal/ims/cmstore/interfaces/INetAPIEventListener;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/cmstore/interfaces/INetAPIEventListener;->onOmaSuccess(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;)V

    .line 368
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->isRetryEnabled()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 369
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getControllerOfLastFailedApi()Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->apiShouldMoveOn()Z

    move-result v0

    if-eqz v0, :cond_3

    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mOnApiSucceedOnceListenerList:Ljava/util/ArrayList;

    .line 370
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_3

    .line 371
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    const-string v1, "API in polling scheduler succeed, ready to move on"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 372
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mOnApiSucceedOnceListenerList.size() = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mOnApiSucceedOnceListenerList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 373
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mOnApiSucceedOnceListenerList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/cmstore/omanetapi/OMANetAPIHandler$OnApiSucceedOnceListener;

    .line 374
    .local v1, "onApiSucceedOnceListener":Lcom/sec/internal/ims/cmstore/omanetapi/OMANetAPIHandler$OnApiSucceedOnceListener;
    if-eqz v1, :cond_1

    .line 375
    invoke-interface {v1}, Lcom/sec/internal/ims/cmstore/omanetapi/OMANetAPIHandler$OnApiSucceedOnceListener;->onMoveOn()V

    goto :goto_1

    .line 377
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    const-string v3, "onApiSucceedOnceListener == null, NULL ptr is added into mOnApiSucceedOnceListenerList somewhere!"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 379
    .end local v1    # "onApiSucceedOnceListener":Lcom/sec/internal/ims/cmstore/omanetapi/OMANetAPIHandler$OnApiSucceedOnceListener;
    :goto_1
    goto :goto_0

    .line 380
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mOnApiSucceedOnceListenerList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 383
    :cond_3
    monitor-exit p0

    return-void

    .line 366
    .end local p1    # "request":Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private shouldSendPollRequest()Z
    .locals 1

    .line 537
    iget-boolean v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsPollingStarted:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsOnePollingRunning:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsSchedulerRunning:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method public deleteNotificationSubscriptionResource()V
    .locals 5

    .line 485
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    const-string v1, "deleteNotificationSubscriptionResource"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 486
    invoke-virtual {p0}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->pause()V

    .line 487
    invoke-static {}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler$ReSyncParam;->access$300()Ljava/lang/String;

    move-result-object v0

    .line 488
    .local v0, "subscriptionChannelResUrl":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v2, ""

    if-nez v1, :cond_0

    .line 489
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->DELETE_SUBCRIPTION_CHANNEL:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    .line 490
    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v1

    .line 489
    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 491
    .local v1, "subscriptionmsg":Landroid/os/Message;
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->sendMessage(Landroid/os/Message;)Z

    .line 492
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveOMASubscriptionResUrl(Ljava/lang/String;)V

    .line 494
    .end local v1    # "subscriptionmsg":Landroid/os/Message;
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getOMAChannelResURL()Ljava/lang/String;

    move-result-object v1

    .line 495
    .local v1, "omaChannelUrl":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 496
    sget-object v3, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->DELETE_NOTIFICATION_CHANNEL:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    .line 497
    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v3

    .line 496
    invoke-virtual {p0, v3, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    .line 498
    .local v3, "notificationmsg":Landroid/os/Message;
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->sendMessage(Landroid/os/Message;)Z

    .line 499
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v4

    invoke-virtual {v4, v2}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveOMAChannelResURL(Ljava/lang/String;)V

    .line 500
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v4

    invoke-virtual {v4, v2}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveOMACallBackURL(Ljava/lang/String;)V

    .line 501
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v4

    invoke-virtual {v4, v2}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveOMAChannelURL(Ljava/lang/String;)V

    .line 503
    .end local v3    # "notificationmsg":Landroid/os/Message;
    :cond_1
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 9
    .param p1, "msg"    # Landroid/os/Message;

    .line 95
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 97
    iget v0, p1, Landroid/os/Message;->what:I

    invoke-static {v0}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->valueOf(I)Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    move-result-object v0

    .line 98
    .local v0, "event":Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "message: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    invoke-virtual {p0}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->logWorkingStatus()V

    .line 100
    if-nez v0, :cond_0

    .line 101
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    const-string v2, "OMASyncEventType is null. Set to default"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 102
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->DEFAULT:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    .line 105
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler$1;->$SwitchMap$com$sec$internal$ims$cmstore$omanetapi$OMASyncEventType:[I

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const-string v2, "Polling is still running or polling shoud not be send. Check flags."

    const-string v3, ""

    const/4 v4, 0x1

    const/4 v5, 0x0

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_1

    .line 306
    :pswitch_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->deleteNotificationSubscriptionResource()V

    .line 307
    goto/16 :goto_1

    .line 297
    :pswitch_1
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v1, :cond_e

    .line 298
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/cmstore/params/HttpResParamsWrapper;

    .line 299
    .local v1, "paramsWrapper":Lcom/sec/internal/ims/cmstore/params/HttpResParamsWrapper;
    iget-object v2, v1, Lcom/sec/internal/ims/cmstore/params/HttpResParamsWrapper;->mApi:Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->onApiTreatAsSucceed(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;)V

    .line 300
    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->CHECK_SUBSCRIPTION_AND_START_LONG_POLLING:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    .line 301
    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v2

    iget-object v3, v1, Lcom/sec/internal/ims/cmstore/params/HttpResParamsWrapper;->mBufDbParams:Ljava/lang/Object;

    .line 300
    invoke-direct {p0, v2, v3}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->gotoHandlerEvent(ILjava/lang/Object;)V

    .line 303
    .end local v1    # "paramsWrapper":Lcom/sec/internal/ims/cmstore/params/HttpResParamsWrapper;
    goto/16 :goto_1

    .line 291
    :pswitch_2
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v1, :cond_e

    .line 292
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;

    .line 293
    .local v1, "api":Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->onApiTreatAsSucceed(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;)V

    .line 294
    .end local v1    # "api":Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    goto/16 :goto_1

    .line 285
    :pswitch_3
    iput-boolean v5, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsCreateSubscriptionRunning:Z

    .line 286
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    const-string v2, "create subscription finished, change mIsCreateSubscriptionRunning to false"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 289
    goto/16 :goto_1

    .line 281
    :pswitch_4
    iput-boolean v5, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsOnePollingRunning:Z

    .line 282
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    const-string/jumbo v2, "one polling finished, change mIsPollingRunning to false"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 283
    goto/16 :goto_1

    .line 276
    :pswitch_5
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    const-string v2, "SYNC_ERR"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 277
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mUIInterface:Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;

    sget-object v2, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->SteadyStateError_ErrMsg7:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v2

    const-string/jumbo v3, "pop_up"

    invoke-interface {v1, v2, v3, v5}, Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;->notifyUIScreen(ILjava/lang/String;I)V

    .line 279
    goto/16 :goto_1

    .line 273
    :pswitch_6
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mINetAPIEventListener:Lcom/sec/internal/ims/cmstore/interfaces/INetAPIEventListener;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/cmstore/interfaces/INetAPIEventListener;->onPauseCMNNetApiWithResumeDelay(I)V

    .line 274
    goto/16 :goto_1

    .line 260
    :pswitch_7
    iput-boolean v5, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsOnePollingRunning:Z

    .line 261
    iput-boolean v5, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsSchedulerRunning:Z

    .line 262
    iput-boolean v5, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsPollingNonStopRunning:Z

    .line 263
    iput-boolean v5, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsCreateSubscriptionRunning:Z

    .line 264
    new-instance v1, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;

    invoke-direct {v1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;-><init>()V

    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mLine:Ljava/lang/String;

    .line 265
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;->setLine(Ljava/lang/String;)Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;->build()Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;

    move-result-object v1

    .line 266
    .local v1, "paramCredExpired":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;
    const-wide/16 v2, 0x0

    .line 267
    .local v2, "delay":J
    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v4, :cond_1

    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v4, v4, Ljava/lang/Number;

    if-eqz v4, :cond_1

    .line 268
    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    .line 270
    :cond_1
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mINetAPIEventListener:Lcom/sec/internal/ims/cmstore/interfaces/INetAPIEventListener;

    invoke-interface {v4, v1, v2, v3}, Lcom/sec/internal/ims/cmstore/interfaces/INetAPIEventListener;->onOmaAuthenticationFailed(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;J)V

    .line 271
    goto/16 :goto_1

    .line 246
    .end local v1    # "paramCredExpired":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;
    .end local v2    # "delay":J
    :pswitch_8
    iget-boolean v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsSchedulerRunning:Z

    if-eqz v1, :cond_3

    .line 247
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v1, :cond_2

    .line 248
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    .line 249
    .local v1, "api":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ReExecute API "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " after 302 by using new url"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 251
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/HttpController;->getInstance()Lcom/sec/internal/ims/util/httpclient/HttpController;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/util/httpclient/HttpController;->execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    .line 252
    .end local v1    # "api":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    goto/16 :goto_1

    .line 253
    :cond_2
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    const-string v2, "API is null for MSTORE_REDIRECT"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1

    .line 256
    :cond_3
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    const-string v2, "MSTORE_REDIRECT: scheduler paused"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 258
    goto/16 :goto_1

    .line 241
    :pswitch_9
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mINetAPIEventListener:Lcom/sec/internal/ims/cmstore/interfaces/INetAPIEventListener;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;

    .line 242
    invoke-interface {v1, v2}, Lcom/sec/internal/ims/cmstore/interfaces/INetAPIEventListener;->onCloudObjectNotificationUpdated(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;)V

    .line 243
    goto/16 :goto_1

    .line 236
    :pswitch_a
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mINetAPIEventListener:Lcom/sec/internal/ims/cmstore/interfaces/INetAPIEventListener;

    new-instance v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;

    invoke-direct {v2}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;-><init>()V

    sget-object v3, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$ActionType;->MAILBOX_RESET:Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$ActionType;

    .line 237
    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;->setActionType(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$ActionType;)Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;

    move-result-object v2

    .line 238
    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$Builder;->build()Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;

    move-result-object v2

    .line 236
    invoke-interface {v1, v2}, Lcom/sec/internal/ims/cmstore/interfaces/INetAPIEventListener;->onCloudSyncStopped(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;)V

    .line 239
    goto/16 :goto_1

    .line 225
    :pswitch_b
    invoke-static {}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler$ReSyncParam;->update()V

    .line 226
    invoke-static {}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler$ReSyncParam;->access$300()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 227
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/HttpController;->getInstance()Lcom/sec/internal/ims/util/httpclient/HttpController;

    move-result-object v1

    new-instance v2, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageUpdateSubscriptionChannel;

    .line 229
    invoke-static {}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler$ReSyncParam;->access$100()Ljava/lang/String;

    move-result-object v3

    .line 230
    invoke-static {}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler$ReSyncParam;->access$300()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, p0, v3, v4, p0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageUpdateSubscriptionChannel;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;)V

    .line 227
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/httpclient/HttpController;->execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    goto/16 :goto_1

    .line 232
    :cond_4
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    const-string v2, "empty res URL"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 234
    goto/16 :goto_1

    .line 205
    :pswitch_c
    const-string v1, ""

    .line 206
    .local v1, "url":Ljava/lang/String;
    const/4 v2, 0x0

    .line 207
    .local v2, "isNeedRecreateChannel":Z
    iget-object v5, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v5, v5, Lcom/sec/internal/omanetapi/nc/data/ChannelDeleteData;

    if-eqz v5, :cond_5

    .line 208
    iget-object v5, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v5, Lcom/sec/internal/omanetapi/nc/data/ChannelDeleteData;

    .line 209
    .local v5, "deleteData":Lcom/sec/internal/omanetapi/nc/data/ChannelDeleteData;
    iget-object v1, v5, Lcom/sec/internal/omanetapi/nc/data/ChannelDeleteData;->channelUrl:Ljava/lang/String;

    .line 210
    iget-boolean v2, v5, Lcom/sec/internal/omanetapi/nc/data/ChannelDeleteData;->isNeedRecreateChannel:Z

    .line 211
    sget-object v6, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    const-string v7, "need recreate channel"

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    .end local v5    # "deleteData":Lcom/sec/internal/omanetapi/nc/data/ChannelDeleteData;
    goto :goto_0

    .line 213
    :cond_5
    iget-object v5, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v1, v5

    check-cast v1, Ljava/lang/String;

    .line 215
    :goto_0
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_e

    .line 216
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/HttpController;->getInstance()Lcom/sec/internal/ims/util/httpclient/HttpController;

    move-result-object v5

    new-instance v6, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageDeleteIndividualChannel;

    .line 218
    const-string v7, "/"

    invoke-virtual {v1, v7}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v7

    add-int/2addr v7, v4

    invoke-virtual {v1, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v6, p0, p0, v4, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageDeleteIndividualChannel;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;Ljava/lang/String;Z)V

    .line 216
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/util/httpclient/HttpController;->execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    .line 219
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveOMAChannelResURL(Ljava/lang/String;)V

    .line 220
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveOMACallBackURL(Ljava/lang/String;)V

    .line 221
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveOMAChannelURL(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 200
    .end local v1    # "url":Ljava/lang/String;
    .end local v2    # "isNeedRecreateChannel":Z
    :pswitch_d
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/HttpController;->getInstance()Lcom/sec/internal/ims/util/httpclient/HttpController;

    move-result-object v1

    new-instance v2, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageDeleteIndividualSubscription;

    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-direct {v2, p0, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageDeleteIndividualSubscription;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/httpclient/HttpController;->execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    .line 202
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v1

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveOMASubscriptionResUrl(Ljava/lang/String;)V

    .line 203
    goto/16 :goto_1

    .line 181
    :pswitch_e
    iget-boolean v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsSchedulerRunning:Z

    if-eqz v1, :cond_7

    .line 182
    iget-boolean v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsOnePollingRunning:Z

    if-nez v1, :cond_6

    .line 183
    iput-boolean v4, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsOnePollingRunning:Z

    .line 184
    iput-boolean v4, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsPollingNonStopRunning:Z

    .line 185
    new-instance v1, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateLongPolling;

    .line 186
    invoke-static {}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler$ReSyncParam;->access$200()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateLongPolling;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;Ljava/lang/String;)V

    .line 187
    .local v1, "polling":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    const-wide/32 v2, 0x57e40

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setReadTimeout(J)V

    .line 188
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/HttpController;->getInstance()Lcom/sec/internal/ims/util/httpclient/HttpController;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/util/httpclient/HttpController;->execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    .line 189
    .end local v1    # "polling":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    goto/16 :goto_1

    .line 190
    :cond_6
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    const-string/jumbo v2, "polling is already running.."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1

    .line 193
    :cond_7
    iput-boolean v5, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsOnePollingRunning:Z

    .line 194
    iput-boolean v5, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsPollingNonStopRunning:Z

    .line 195
    iput-boolean v5, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsCreateSubscriptionRunning:Z

    .line 196
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    const-string v2, "mIsSchedulerRunning: not running"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    goto/16 :goto_1

    .line 165
    :pswitch_f
    iget-boolean v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsCreateSubscriptionRunning:Z

    if-eqz v1, :cond_8

    .line 166
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    const-string v2, "create subscription channel is already running"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1

    .line 168
    :cond_8
    invoke-static {}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler$ReSyncParam;->update()V

    .line 169
    invoke-static {}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler$ReSyncParam;->access$000()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_9

    .line 170
    iput-boolean v4, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsCreateSubscriptionRunning:Z

    .line 171
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/HttpController;->getInstance()Lcom/sec/internal/ims/util/httpclient/HttpController;

    move-result-object v1

    new-instance v8, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageCreateSubscriptionChannel;

    .line 173
    invoke-static {}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler$ReSyncParam;->access$000()Ljava/lang/String;

    move-result-object v4

    .line 174
    invoke-static {}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler$ReSyncParam;->access$100()Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x0

    move-object v2, v8

    move-object v3, p0

    move-object v6, p0

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageCreateSubscriptionChannel;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;Z)V

    .line 171
    invoke-virtual {v1, v8}, Lcom/sec/internal/ims/util/httpclient/HttpController;->execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    goto/16 :goto_1

    .line 176
    :cond_9
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    const-string v2, "empty callback URL"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 179
    goto/16 :goto_1

    .line 155
    :pswitch_10
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->shouldSendPollRequest()Z

    move-result v1

    if-eqz v1, :cond_a

    .line 156
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->checkAndUpdateSubscriptionChannel()V

    goto/16 :goto_1

    .line 159
    :cond_a
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 162
    goto/16 :goto_1

    .line 151
    :pswitch_11
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/HttpController;->getInstance()Lcom/sec/internal/ims/util/httpclient/HttpController;

    move-result-object v1

    new-instance v2, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateNotificationChannels;

    invoke-direct {v2, p0, p0, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateNotificationChannels;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;Z)V

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/httpclient/HttpController;->execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    .line 153
    goto/16 :goto_1

    .line 139
    :pswitch_12
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getOMAChannelResURL()Ljava/lang/String;

    move-result-object v1

    .line 140
    .local v1, "resUrl":Ljava/lang/String;
    const/4 v2, 0x0

    .line 141
    .local v2, "channelId":Ljava/lang/String;
    sget-object v3, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "resUrl: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_b

    .line 143
    const/16 v3, 0x2f

    invoke-virtual {v1, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    add-int/2addr v3, v4

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 144
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/HttpController;->getInstance()Lcom/sec/internal/ims/util/httpclient/HttpController;

    move-result-object v3

    new-instance v4, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageGetIndividualNotificationChannelInfo;

    invoke-direct {v4, p0, p0, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageGetIndividualNotificationChannelInfo;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/util/httpclient/HttpController;->execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    goto :goto_1

    .line 147
    :cond_b
    sget-object v3, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->CREATE_NOTIFICATION_CHANNEL:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->sendEmptyMessage(I)Z

    .line 149
    goto :goto_1

    .line 135
    .end local v1    # "resUrl":Ljava/lang/String;
    .end local v2    # "channelId":Ljava/lang/String;
    :pswitch_13
    iput-boolean v5, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsSchedulerRunning:Z

    .line 136
    iput-boolean v5, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsPollingNonStopRunning:Z

    .line 137
    goto :goto_1

    .line 131
    :pswitch_14
    iput-boolean v5, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsSchedulerRunning:Z

    .line 132
    iput-boolean v5, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsPollingStarted:Z

    .line 133
    goto :goto_1

    .line 116
    :pswitch_15
    iget-boolean v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsSchedulerRunning:Z

    if-nez v1, :cond_d

    .line 117
    iput-boolean v4, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsSchedulerRunning:Z

    .line 118
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->shouldSendPollRequest()Z

    move-result v1

    if-eqz v1, :cond_c

    .line 119
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->CHECK_NOTIFICATION_CHANNEL:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->sendEmptyMessage(I)Z

    goto :goto_1

    .line 121
    :cond_c
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    iput-boolean v4, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsPollingNonStopRunning:Z

    goto :goto_1

    .line 127
    :cond_d
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    const-string v2, "already running"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    goto :goto_1

    .line 110
    :pswitch_16
    iput-boolean v4, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsPollingStarted:Z

    .line 111
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->shouldSendPollRequest()Z

    move-result v1

    if-eqz v1, :cond_e

    .line 112
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->CHECK_NOTIFICATION_CHANNEL:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->sendEmptyMessage(I)Z

    .line 311
    :cond_e
    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected logWorkingStatus()V
    .locals 3

    .line 541
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mLine: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mLine:Ljava/lang/String;

    invoke-static {v2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 542
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "logWorkingStatus: [mIsPollingStarted: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsPollingStarted:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " mIsSchedulerRunning: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsSchedulerRunning:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " mIsPollingRunning: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mIsOnePollingRunning:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 545
    return-void
.end method

.method public onFailedCall(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;)V
    .locals 2
    .param p1, "request"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;

    .line 431
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    const-string v1, "onFailedCall"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 432
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->gotoHandlerEventOnFailure(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;)V

    .line 433
    return-void
.end method

.method public onFailedCall(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)V
    .locals 0
    .param p1, "request"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .param p2, "newParam"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    .line 426
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->gotoHandlerEventOnFailure(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;)V

    .line 427
    return-void
.end method

.method public onFailedCall(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;)V
    .locals 2
    .param p1, "request"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .param p2, "errorCode"    # Ljava/lang/String;

    .line 421
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    const-string v1, "not used in this handler"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 422
    return-void
.end method

.method public onFailedEvent(ILjava/lang/Object;)V
    .locals 0
    .param p1, "event"    # I
    .param p2, "param"    # Ljava/lang/Object;

    .line 437
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->gotoHandlerEvent(ILjava/lang/Object;)V

    .line 438
    return-void
.end method

.method public onFixedFlow(I)V
    .locals 2
    .param p1, "event"    # I

    .line 458
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    const-string v1, "not used in this handler"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 459
    return-void
.end method

.method public onFixedFlowWithMessage(Landroid/os/Message;)V
    .locals 2
    .param p1, "msg"    # Landroid/os/Message;

    .line 453
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    const-string v1, "not used in this handler"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 454
    return-void
.end method

.method public onGoToEvent(ILjava/lang/Object;)V
    .locals 1
    .param p1, "event"    # I
    .param p2, "param"    # Ljava/lang/Object;

    .line 359
    if-eqz p2, :cond_0

    .line 360
    invoke-virtual {p0, p1, p2}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    .line 362
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->sendEmptyMessage(I)Z

    .line 364
    :goto_0
    return-void
.end method

.method public onMoveOnToNext(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/Object;)V
    .locals 2
    .param p1, "request"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .param p2, "param"    # Ljava/lang/Object;

    .line 398
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/HttpResParamsWrapper;

    invoke-direct {v0, p1, p2}, Lcom/sec/internal/ims/cmstore/params/HttpResParamsWrapper;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/Object;)V

    .line 399
    .local v0, "paramsWrapper":Lcom/sec/internal/ims/cmstore/params/HttpResParamsWrapper;
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->MOVE_ON:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v1

    invoke-direct {p0, v1, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->gotoHandlerEvent(ILjava/lang/Object;)V

    .line 400
    return-void
.end method

.method public onOverRequest(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;I)V
    .locals 2
    .param p1, "request"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .param p2, "errorCode"    # Ljava/lang/String;
    .param p3, "retryAfter"    # I

    .line 442
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->isRetryEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 444
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    const-string v1, "onOverRequest, go to session gen API if necessary"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 445
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mINetAPIEventListener:Lcom/sec/internal/ims/cmstore/interfaces/INetAPIEventListener;

    invoke-interface {v0, p0, p1, p3}, Lcom/sec/internal/ims/cmstore/interfaces/INetAPIEventListener;->onFallbackToProvision(Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;I)V

    goto :goto_0

    .line 447
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->DOWNLOAD_RETRIVED:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->sendEmptyMessage(I)Z

    .line 449
    :goto_0
    return-void
.end method

.method public onSuccessfulCall(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;)V
    .locals 2
    .param p1, "request"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;

    .line 409
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/HttpResParamsWrapper;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/sec/internal/ims/cmstore/params/HttpResParamsWrapper;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/Object;)V

    .line 410
    .local v0, "paramsWrapper":Lcom/sec/internal/ims/cmstore/params/HttpResParamsWrapper;
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->MOVE_ON:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v1

    invoke-direct {p0, v1, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->gotoHandlerEvent(ILjava/lang/Object;)V

    .line 411
    return-void
.end method

.method public onSuccessfulCall(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;)V
    .locals 1
    .param p1, "request"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .param p2, "callFlow"    # Ljava/lang/String;

    .line 404
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->API_SUCCEED:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v0

    invoke-direct {p0, v0, p1}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->gotoHandlerEvent(ILjava/lang/Object;)V

    .line 405
    return-void
.end method

.method public onSuccessfulEvent(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;ILjava/lang/Object;)V
    .locals 1
    .param p1, "request"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .param p2, "event"    # I
    .param p3, "param"    # Ljava/lang/Object;

    .line 415
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->API_SUCCEED:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v0

    invoke-direct {p0, v0, p1}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->gotoHandlerEvent(ILjava/lang/Object;)V

    .line 416
    invoke-direct {p0, p2, p3}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->gotoHandlerEvent(ILjava/lang/Object;)V

    .line 417
    return-void
.end method

.method public pause()V
    .locals 1

    .line 345
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->PAUSE:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->sendEmptyMessage(I)Z

    .line 346
    return-void
.end method

.method public resume()V
    .locals 1

    .line 350
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->RESUME:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->sendEmptyMessage(I)Z

    .line 351
    return-void
.end method

.method public declared-synchronized setOnApiSucceedOnceListener(Lcom/sec/internal/ims/cmstore/omanetapi/OMANetAPIHandler$OnApiSucceedOnceListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/sec/internal/ims/cmstore/omanetapi/OMANetAPIHandler$OnApiSucceedOnceListener;

    monitor-enter p0

    .line 549
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "setOnApiSucceedOnceListener()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 550
    if-nez p1, :cond_0

    .line 551
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    const-string v1, "listener == null, onOmaApiCredentialFailed, clear mOnApiSucceedOnceListenerList"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 552
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mOnApiSucceedOnceListenerList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    goto :goto_0

    .line 554
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->mOnApiSucceedOnceListenerList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 556
    :goto_0
    monitor-exit p0

    return-void

    .line 548
    .end local p1    # "listener":Lcom/sec/internal/ims/cmstore/omanetapi/OMANetAPIHandler$OnApiSucceedOnceListener;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public start()V
    .locals 1

    .line 338
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->START:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->sendEmptyMessage(I)Z

    .line 342
    return-void
.end method

.method public stop()V
    .locals 1

    .line 354
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->STOP:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->sendEmptyMessage(I)Z

    .line 355
    return-void
.end method

.method public update(I)Z
    .locals 1
    .param p1, "eventType"    # I

    .line 463
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->sendMessage(Landroid/os/Message;)Z

    .line 464
    const/4 v0, 0x1

    return v0
.end method

.method public updateDelay(IJ)Z
    .locals 2
    .param p1, "eventType"    # I
    .param p2, "delay"    # J

    .line 469
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    const-string v1, "not used in this handler"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 470
    const/4 v0, 0x1

    return v0
.end method

.method public updateDelayRetry(IJ)Z
    .locals 1
    .param p1, "eventType"    # I
    .param p2, "delay"    # J

    .line 476
    const/4 v0, 0x0

    return v0
.end method

.method public updateMessage(Landroid/os/Message;)Z
    .locals 1
    .param p1, "msg"    # Landroid/os/Message;

    .line 481
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->sendMessage(Landroid/os/Message;)Z

    move-result v0

    return v0
.end method
