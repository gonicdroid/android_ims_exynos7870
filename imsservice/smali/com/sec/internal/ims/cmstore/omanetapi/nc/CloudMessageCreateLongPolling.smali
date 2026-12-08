.class public Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateLongPolling;
.super Lcom/sec/internal/omanetapi/nc/NotificationList;
.source "CloudMessageCreateLongPolling.java"


# static fields
.field private static final TAG:Ljava/lang/String;

.field private static final serialVersionUID:J = -0x113782456bf1a545L


# instance fields
.field private final transient mIAPICallFlowListener:Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 36
    const-class v0, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateLongPolling;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateLongPolling;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;Ljava/lang/String;)V
    .locals 5
    .param p1, "callFlowListener"    # Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;
    .param p2, "channelURL"    # Ljava/lang/String;

    .line 41
    invoke-direct {p0, p2}, Lcom/sec/internal/omanetapi/nc/NotificationList;-><init>(Ljava/lang/String;)V

    .line 42
    move-object v0, p0

    .line 43
    .local v0, "httpInterface":Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    iput-object p1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateLongPolling;->mIAPICallFlowListener:Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;

    .line 45
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateLongPolling;->mBaseUrl:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/cmstore/utils/Util;->replaceUrlPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateLongPolling;->mBaseUrl:Ljava/lang/String;

    .line 48
    const/4 v1, 0x0

    .line 49
    .local v1, "longPollParam":Lcom/sec/internal/omanetapi/nc/data/LongPollingRequestParameters;
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getUserTelCtn()Ljava/lang/String;

    move-result-object v2

    .line 51
    .local v2, "line":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v3

    invoke-interface {v3, v2}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getValidTokenByLine(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 53
    .local v3, "pat":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v4

    invoke-interface {v4}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getContentType()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4, v3}, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateLongPolling;->initCommonRequestHeaders(Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    const/4 v4, 0x1

    invoke-virtual {p0, v1, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateLongPolling;->initPostRequest(Lcom/sec/internal/omanetapi/nc/data/LongPollingRequestParameters;Z)V

    .line 56
    new-instance v4, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateLongPolling$1;

    invoke-direct {v4, p0, v0, p1}, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateLongPolling$1;-><init>(Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateLongPolling;Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;)V

    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateLongPolling;->setCallback(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;)V

    .line 138
    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateLongPolling;)Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateLongPolling;

    .line 33
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateLongPolling;->mIAPICallFlowListener:Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;

    return-object v0
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    .line 33
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateLongPolling;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateLongPolling;Ljava/lang/String;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateLongPolling;
    .param p1, "x1"    # Ljava/lang/String;

    .line 33
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateLongPolling;->isMailBoxReset(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private isMailBoxReset(Ljava/lang/String;)Z
    .locals 8
    .param p1, "strbody"    # Ljava/lang/String;

    .line 166
    const/4 v0, 0x0

    .line 168
    .local v0, "isResetBox":Z
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 169
    .local v1, "JsonRoot":Lorg/json/JSONObject;
    const-string v2, "notificationList"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 170
    .local v2, "notifications":Lorg/json/JSONArray;
    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 171
    return v3

    .line 173
    :cond_0
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/json/JSONObject;

    .line 174
    .local v4, "notification":Lorg/json/JSONObject;
    if-nez v4, :cond_1

    .line 175
    return v3

    .line 177
    :cond_1
    const-string v5, "nmsEventList"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 178
    .local v5, "nmsEventList":Lorg/json/JSONObject;
    if-nez v5, :cond_2

    .line 179
    return v3

    .line 181
    :cond_2
    const-string v6, "nmsEvent"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    .line 182
    .local v6, "nmsEvents":Lorg/json/JSONArray;
    if-nez v6, :cond_3

    .line 183
    return v3

    .line 185
    :cond_3
    invoke-virtual {v6, v3}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/json/JSONObject;

    .line 186
    .local v3, "nmsEvent":Lorg/json/JSONObject;
    if-eqz v3, :cond_4

    const-string/jumbo v7, "resetBox"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v7, :cond_4

    .line 187
    const/4 v0, 0x1

    .line 192
    .end local v1    # "JsonRoot":Lorg/json/JSONObject;
    .end local v2    # "notifications":Lorg/json/JSONArray;
    .end local v3    # "nmsEvent":Lorg/json/JSONObject;
    .end local v4    # "notification":Lorg/json/JSONObject;
    .end local v5    # "nmsEventList":Lorg/json/JSONObject;
    .end local v6    # "nmsEvents":Lorg/json/JSONArray;
    :cond_4
    goto :goto_0

    .line 189
    :catch_0
    move-exception v1

    .line 190
    .local v1, "e":Lorg/json/JSONException;
    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateLongPolling;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    .line 193
    .end local v1    # "e":Lorg/json/JSONException;
    :goto_0
    return v0
.end method


# virtual methods
.method public getRetryInstance(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;)Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    .locals 3
    .param p1, "callback"    # Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;

    .line 142
    new-instance v0, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateLongPolling;

    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateLongPolling;->mIAPICallFlowListener:Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;

    .line 144
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getOMAChannelURL()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/nc/CloudMessageCreateLongPolling;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;Ljava/lang/String;)V

    .line 142
    return-object v0
.end method
