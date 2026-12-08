.class public abstract Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;
.super Landroid/os/Handler;
.source "WSGFlowWithSITAuthorization.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field protected static final RETRIEVE_NEW_SIT_FAILED:I = 0xa


# instance fields
.field protected mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

.field protected mContext:Landroid/content/Context;

.field protected mCountRetryForSITRequest:I

.field protected mLineId:J

.field protected final mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

.field protected mPendingRequestMsg:Landroid/os/Message;

.field protected mWsgClient:Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 39
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;)V
    .locals 6
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "baseFlowImpl"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;
    .param p4, "nsdsDatabaseHelper"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    .line 52
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 48
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->mCountRetryForSITRequest:I

    .line 53
    iput-object p2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->mContext:Landroid/content/Context;

    .line 54
    iput-object p3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    .line 55
    iput-object p4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    .line 57
    invoke-virtual {p3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v0

    .line 58
    .local v0, "slotId":I
    new-instance v1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    .line 59
    invoke-virtual {v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->mContext:Landroid/content/Context;

    invoke-static {v5, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSHelper;->getImei(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->mWsgClient:Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;

    .line 61
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->LOG_TAG:Ljava/lang/String;

    const-string v2, "created."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    return-void
.end method

.method private getMnoVSimStrategy()Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;
    .locals 2

    .line 140
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v0

    .line 141
    .local v0, "slotId":I
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->mContext:Landroid/content/Context;

    invoke-static {v1, v0}, Lcom/sec/internal/ims/entitlement/nsds/strategy/MnoNsdsStrategyCreator;->getInstance(Landroid/content/Context;I)Lcom/sec/internal/ims/entitlement/nsds/strategy/MnoNsdsStrategyCreator;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/strategy/MnoNsdsStrategyCreator;->getMnoStrategy()Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;

    move-result-object v1

    return-object v1
.end method

.method private handleSITResponse(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;Landroid/os/Bundle;)V
    .locals 8
    .param p1, "serviceInstance"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;
    .param p2, "bundleNSDSResponses"    # Landroid/os/Bundle;

    .line 106
    if-eqz p1, :cond_0

    iget-object v0, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->msisdn:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v0, ""

    .line 107
    .local v0, "msisdn":Ljava/lang/String;
    :goto_0
    const/4 v1, 0x0

    if-nez p2, :cond_1

    .line 108
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "get instance-token failed: msisdn:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->reportNewSITFailed()V

    .line 110
    iput-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->mPendingRequestMsg:Landroid/os/Message;

    .line 111
    return-void

    .line 113
    :cond_1
    const-string v2, "manageService"

    invoke-virtual {p2, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;

    .line 114
    .local v2, "responseManageService":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;
    if-eqz v2, :cond_3

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 115
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "responseManageService for service instance token content"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "messageId:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;->messageId:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "responseCode:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;->responseCode:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    iget v3, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;->responseCode:I

    const/16 v4, 0x3e8

    if-ne v3, v4, :cond_2

    .line 123
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-wide v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->mLineId:J

    iget-object v6, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->mContext:Landroid/content/Context;

    const/4 v7, 0x0

    invoke-static {v6, v7}, Lcom/sec/internal/ims/entitlement/util/DeviceIdHelper;->getDeviceId(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v4, v5, v6, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->updateServiceInstanceToken(JLjava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;)I

    .line 125
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->mPendingRequestMsg:Landroid/os/Message;

    if-eqz v3, :cond_4

    .line 126
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->sendMessage(Landroid/os/Message;)Z

    goto :goto_1

    .line 129
    :cond_2
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->LOG_TAG:Ljava/lang/String;

    const-string v4, "get instance-token failed:"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->reportNewSITFailed()V

    goto :goto_1

    .line 133
    :cond_3
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->LOG_TAG:Ljava/lang/String;

    const-string v4, "ResponseManageService is NULL. get instance-token failed:"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->reportNewSITFailed()V

    .line 136
    :cond_4
    :goto_1
    iput-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->mPendingRequestMsg:Landroid/os/Message;

    .line 137
    return-void
.end method

.method private reportNewSITFailed()V
    .locals 2

    .line 169
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->mPendingRequestMsg:Landroid/os/Message;

    if-eqz v0, :cond_0

    .line 170
    const/16 v1, 0xa

    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 171
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->sendMessage(Landroid/os/Message;)Z

    .line 173
    :cond_0
    return-void
.end method


# virtual methods
.method protected buildJSONFromRequest(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;)Ljava/lang/String;
    .locals 6
    .param p1, "wsgRequest"    # Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;

    .line 80
    const/4 v0, 0x0

    .line 81
    .local v0, "requestJson":Ljava/lang/String;
    new-instance v1, Lcom/google/gson/GsonBuilder;

    invoke-direct {v1}, Lcom/google/gson/GsonBuilder;-><init>()V

    const/4 v2, 0x1

    new-array v2, v2, [I

    const/4 v3, 0x0

    const/16 v4, 0x80

    aput v4, v2, v3

    invoke-virtual {v1, v2}, Lcom/google/gson/GsonBuilder;->excludeFieldsWithModifiers([I)Lcom/google/gson/GsonBuilder;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/gson/GsonBuilder;->create()Lcom/google/gson/Gson;

    move-result-object v1

    .line 83
    .local v1, "gson":Lcom/google/gson/Gson;
    :try_start_0
    invoke-virtual {v1, p1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v2

    .line 86
    goto :goto_0

    .line 84
    :catch_0
    move-exception v2

    .line 85
    .local v2, "e":Ljava/lang/Exception;
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "could not buld JSONArrayRequests:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 88
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_0
    return-object v0
.end method

.method protected executeRequest(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;Ljava/lang/String;Landroid/os/Message;)V
    .locals 1
    .param p1, "wsgRequest"    # Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;
    .param p2, "postBody"    # Ljava/lang/String;
    .param p3, "callback"    # Landroid/os/Message;

    .line 65
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->mWsgClient:Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->executeRequest(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;Ljava/lang/String;Landroid/os/Message;)V

    .line 66
    return-void
.end method

.method protected executeRequest(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;Ljava/lang/String;Landroid/os/Message;Ljava/util/Map;)V
    .locals 1
    .param p1, "wsgRequest"    # Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;
    .param p2, "postBody"    # Ljava/lang/String;
    .param p3, "callback"    # Landroid/os/Message;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;",
            "Ljava/lang/String;",
            "Landroid/os/Message;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 70
    .local p4, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->mWsgClient:Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGClient;->executeRequest(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/WSGRequest;Ljava/lang/String;Landroid/os/Message;Ljava/util/Map;)V

    .line 71
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 177
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x6a

    if-eq v0, v1, :cond_0

    .line 182
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown flow request: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 179
    :cond_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->handleSITResponse(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;Landroid/os/Bundle;)V

    .line 180
    nop

    .line 184
    :goto_0
    return-void
.end method

.method protected requestNewSIT(Ljava/lang/String;)V
    .locals 12
    .param p1, "msisdn"    # Ljava/lang/String;

    .line 145
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "requestNewSIT: msisdn:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v0

    .line 149
    .local v0, "slotId":I
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->getMnoVSimStrategy()Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;

    move-result-object v1

    .line 150
    .local v1, "mnoVSimStrategy":Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;
    const/4 v2, 0x0

    if-nez v1, :cond_0

    move-object v10, v2

    goto :goto_0

    :cond_0
    invoke-interface {v1, v0}, Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;->getUserAgent(I)Ljava/lang/String;

    move-result-object v3

    move-object v10, v3

    .line 151
    .local v10, "userAgent":Ljava/lang/String;
    :goto_0
    if-nez v1, :cond_1

    move-object v11, v2

    goto :goto_1

    :cond_1
    invoke-interface {v1, v0}, Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;->getImeiForUAHeader(I)Ljava/lang/String;

    move-result-object v3

    move-object v11, v3

    .line 153
    .local v11, "imeiForUA":Ljava/lang/String;
    :goto_1
    new-instance v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/RetrieveServiceInstanceTokenForVirtualSIM;

    .line 154
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->getLooper()Landroid/os/Looper;

    move-result-object v5

    iget-object v6, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->mContext:Landroid/content/Context;

    iget-object v7, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    new-instance v8, Landroid/os/Messenger;

    invoke-direct {v8, p0}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    const-string v9, "1.0"

    move-object v4, v3

    invoke-direct/range {v4 .. v11}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/RetrieveServiceInstanceTokenForVirtualSIM;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Landroid/os/Messenger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 155
    .local v3, "retrieveServiceInstanceTokenForVirtualSIM":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/RetrieveServiceInstanceTokenForVirtualSIM;
    const-string/jumbo v4, "vowifi"

    .line 156
    .local v4, "serviceName":Ljava/lang/String;
    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-wide v6, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->mLineId:J

    iget-object v8, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    .line 157
    invoke-virtual {v8}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v6, v7, v8}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getServiceInstanceForLocalDevice(JLjava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;

    move-result-object v5

    .line 158
    .local v5, "serviceInstance":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;
    if-nez v5, :cond_2

    .line 159
    sget-object v6, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v7, "service instance is null"

    invoke-static {v6, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 160
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->reportNewSITFailed()V

    .line 161
    iput-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->mPendingRequestMsg:Landroid/os/Message;

    .line 162
    return-void

    .line 164
    :cond_2
    iget-object v2, v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;->serviceInstanceId:Ljava/lang/String;

    .line 165
    invoke-virtual {v3, p1, v4, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/RetrieveServiceInstanceTokenForVirtualSIM;->retrieveServiceInstanceTokenForVirtualSIM(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 166
    return-void
.end method

.method protected retryForAuthorizationFailed(Ljava/lang/String;)V
    .locals 3
    .param p1, "msisdn"    # Ljava/lang/String;

    .line 92
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "new SIT request retry count:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->mCountRetryForSITRequest:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    iget v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->mCountRetryForSITRequest:I

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    .line 94
    add-int/2addr v0, v1

    iput v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->mCountRetryForSITRequest:I

    .line 95
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Retrying new SIT request"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->requestNewSIT(Ljava/lang/String;)V

    goto :goto_0

    .line 98
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->LOG_TAG:Ljava/lang/String;

    const-string v1, "get instance-token failed:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->mPendingRequestMsg:Landroid/os/Message;

    const/16 v1, 0xa

    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 100
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->sendMessage(Landroid/os/Message;)Z

    .line 101
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGFlowWithSITAuthorization;->mPendingRequestMsg:Landroid/os/Message;

    .line 103
    :goto_0
    return-void
.end method
