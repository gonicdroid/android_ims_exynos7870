.class public Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateNotificationChannels;
.super Lcom/sec/internal/omanetapi/nc/NotificationChannels;
.source "CloudMessageCreateNotificationChannels.java"


# static fields
.field private static final TAG:Ljava/lang/String;

.field private static final serialVersionUID:J = 0x2dcbb94549cdb780L


# instance fields
.field private final transient mIAPICallFlowListener:Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;

.field private final transient mIControllerCommonInterface:Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 33
    const-class v0, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateNotificationChannels;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateNotificationChannels;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;Z)V
    .locals 6
    .param p1, "callFlowListener"    # Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;
    .param p2, "callCommonInterface"    # Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;
    .param p3, "isNeedDeleteSubscription"    # Z

    .line 38
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getNcHost()Ljava/lang/String;

    move-result-object v0

    .line 39
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getOMAApiVersion()Ljava/lang/String;

    move-result-object v1

    .line 40
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getUserTelCtn()Ljava/lang/String;

    move-result-object v2

    .line 38
    invoke-direct {p0, v0, v1, v2}, Lcom/sec/internal/omanetapi/nc/NotificationChannels;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    move-object v0, p0

    .line 43
    .local v0, "httpInterface":Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    iput-object p1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateNotificationChannels;->mIAPICallFlowListener:Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;

    .line 44
    iput-object p2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateNotificationChannels;->mIControllerCommonInterface:Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;

    .line 46
    new-instance v1, Lcom/sec/internal/omanetapi/nc/data/NotificationChannel;

    invoke-direct {v1}, Lcom/sec/internal/omanetapi/nc/data/NotificationChannel;-><init>()V

    .line 47
    .local v1, "notificationChannel":Lcom/sec/internal/omanetapi/nc/data/NotificationChannel;
    const-string v2, ""

    iput-object v2, v1, Lcom/sec/internal/omanetapi/nc/data/NotificationChannel;->clientCorrelator:Ljava/lang/String;

    .line 48
    iput-object v2, v1, Lcom/sec/internal/omanetapi/nc/data/NotificationChannel;->applicationTag:Ljava/lang/String;

    .line 49
    const v2, 0x15180

    iput v2, v1, Lcom/sec/internal/omanetapi/nc/data/NotificationChannel;->channelLifetime:I

    .line 51
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->isGcmReplacePolling()Z

    move-result v2

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    if-eqz v2, :cond_0

    .line 52
    sget-object v2, Lcom/sec/internal/omanetapi/nc/data/ChannelType;->NativeChannel:Lcom/sec/internal/omanetapi/nc/data/ChannelType;

    iput-object v2, v1, Lcom/sec/internal/omanetapi/nc/data/NotificationChannel;->channelType:Lcom/sec/internal/omanetapi/nc/data/ChannelType;

    .line 53
    new-instance v2, Lcom/sec/internal/omanetapi/nc/data/GcmChannelData;

    invoke-direct {v2}, Lcom/sec/internal/omanetapi/nc/data/GcmChannelData;-><init>()V

    .line 54
    .local v2, "channelData":Lcom/sec/internal/omanetapi/nc/data/GcmChannelData;
    const-string v5, "GCM"

    iput-object v5, v2, Lcom/sec/internal/omanetapi/nc/data/GcmChannelData;->channelSubType:Ljava/lang/String;

    .line 55
    const-string v5, "1.0"

    iput-object v5, v2, Lcom/sec/internal/omanetapi/nc/data/GcmChannelData;->channelSubTypeVersion:Ljava/lang/String;

    .line 56
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v5

    .line 57
    invoke-virtual {v5}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getGcmTokenFromVsim()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v2, Lcom/sec/internal/omanetapi/nc/data/GcmChannelData;->registrationToken:Ljava/lang/String;

    .line 58
    iput-object v4, v2, Lcom/sec/internal/omanetapi/nc/data/GcmChannelData;->maxNotifications:Ljava/lang/Integer;

    .line 59
    iput-object v2, v1, Lcom/sec/internal/omanetapi/nc/data/NotificationChannel;->channelData:Lcom/sec/internal/omanetapi/nc/data/ChannelData;

    .line 60
    .end local v2    # "channelData":Lcom/sec/internal/omanetapi/nc/data/GcmChannelData;
    goto :goto_0

    .line 61
    :cond_0
    sget-object v2, Lcom/sec/internal/omanetapi/nc/data/ChannelType;->LongPolling:Lcom/sec/internal/omanetapi/nc/data/ChannelType;

    iput-object v2, v1, Lcom/sec/internal/omanetapi/nc/data/NotificationChannel;->channelType:Lcom/sec/internal/omanetapi/nc/data/ChannelType;

    .line 62
    new-instance v2, Lcom/sec/internal/omanetapi/nc/data/LongPollingData;

    invoke-direct {v2}, Lcom/sec/internal/omanetapi/nc/data/LongPollingData;-><init>()V

    .line 63
    .local v2, "channelData":Lcom/sec/internal/omanetapi/nc/data/LongPollingData;
    iput-object v4, v2, Lcom/sec/internal/omanetapi/nc/data/LongPollingData;->maxNotifications:Ljava/lang/Integer;

    .line 64
    iput-object v2, v1, Lcom/sec/internal/omanetapi/nc/data/NotificationChannel;->channelData:Lcom/sec/internal/omanetapi/nc/data/ChannelData;

    .line 67
    .end local v2    # "channelData":Lcom/sec/internal/omanetapi/nc/data/LongPollingData;
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getUserTelCtn()Ljava/lang/String;

    move-result-object v2

    .line 68
    .local v2, "line":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v4

    invoke-interface {v4, v2}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getValidTokenByLine(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 70
    .local v4, "pat":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v5

    invoke-interface {v5}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getContentType()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateNotificationChannels;->initCommonRequestHeaders(Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    invoke-virtual {p0, v1, v3}, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateNotificationChannels;->initPostRequest(Lcom/sec/internal/omanetapi/nc/data/NotificationChannel;Z)V

    .line 73
    new-instance v3, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateNotificationChannels$1;

    invoke-direct {v3, p0, v0, p3, p1}, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateNotificationChannels$1;-><init>(Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateNotificationChannels;Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;ZLcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;)V

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateNotificationChannels;->setCallback(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;)V

    .line 153
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 29
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateNotificationChannels;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateNotificationChannels;)Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateNotificationChannels;

    .line 29
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateNotificationChannels;->mIAPICallFlowListener:Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;

    return-object v0
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateNotificationChannels;)Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateNotificationChannels;

    .line 29
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateNotificationChannels;->mIControllerCommonInterface:Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;

    return-object v0
.end method


# virtual methods
.method public getRetryInstance(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;)Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    .locals 4
    .param p1, "callback"    # Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;

    .line 157
    new-instance v0, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateNotificationChannels;

    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateNotificationChannels;->mIAPICallFlowListener:Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;

    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateNotificationChannels;->mIControllerCommonInterface:Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateNotificationChannels;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;Z)V

    return-object v0
.end method
