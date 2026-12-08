.class public Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;
.super Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase;
.source "ReprovisionLine.java"


# static fields
.field private static final FLOW_COMPLETED:I = 0x7

.field private static final FLOW_NAME_ACTIVATE_VOWIFI_SERVICE:Ljava/lang/String; = "activateVoWifiService"

.field private static final FLOW_NAME_GET_SERVICE_INSTANCE_TOKEN:Ljava/lang/String; = "getServiceInstanceToken"

.field private static final GET_SERVICE_INSTANCE_TOKEN:I = 0x4

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final MANAGE_SERVICE_PROVISION_GEN_FAILURE:I = 0x5dc

.field private static final PROVISION_SERVICE:I = 0x3


# instance fields
.field private final mAccountId:J

.field private mFlowNameMessageId:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mLineId:J

.field private mVirtualMsisdn:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 40
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;

    .line 41
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->LOG_TAG:Ljava/lang/String;

    .line 40
    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;J)V
    .locals 1
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "baseFlowImpl"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;
    .param p4, "databaseHelper"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .param p5, "accountId"    # J

    .line 65
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;)V

    .line 61
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mFlowNameMessageId:Ljava/util/Map;

    .line 66
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->initFlowMap()V

    .line 67
    iput-wide p5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mAccountId:J

    .line 68
    return-void
.end method

.method private activateVoWifiService()V
    .locals 14

    .line 181
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "activateVoWifiService: msisdn "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mVirtualMsisdn:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 183
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PushTokenHelper;->getPushToken(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 184
    .local v0, "pushToken":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-wide v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mLineId:J

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    .line 185
    invoke-virtual {v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getLineDetail(JLjava/lang/String;Z)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;

    move-result-object v1

    .line 192
    .local v1, "lineDetail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;
    if-nez v1, :cond_0

    .line 193
    const/4 v2, 0x0

    const/4 v3, -0x1

    const/16 v4, 0x5dc

    invoke-virtual {p0, v5, v2, v3, v4}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 194
    return-void

    .line 197
    :cond_0
    new-instance v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/VoWiFiProvisioning;

    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->getLooper()Landroid/os/Looper;

    move-result-object v7

    iget-object v8, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mContext:Landroid/content/Context;

    iget-object v9, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    new-instance v10, Landroid/os/Messenger;

    invoke-direct {v10, p0}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    iget-object v12, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mUserAgent:Ljava/lang/String;

    iget-object v13, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mImeiForUA:Ljava/lang/String;

    const-string v11, "1.0"

    move-object v6, v2

    invoke-direct/range {v6 .. v13}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/VoWiFiProvisioning;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Landroid/os/Messenger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 199
    .local v2, "voWiFiProvisioning":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/VoWiFiProvisioning;
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v8

    .line 200
    .local v8, "slotId":I
    iget-object v3, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->msisdn:Ljava/lang/String;

    if-nez v3, :cond_1

    .line 201
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mContext:Landroid/content/Context;

    invoke-static {v3, v8}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSHelper;->getMSISDNFromSIM(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_1
    iget-object v3, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->msisdn:Ljava/lang/String;

    .line 203
    .local v3, "msisdn":Ljava/lang/String;
    :goto_0
    const/4 v4, 0x0

    iget-object v6, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->serviceFingerPrint:Ljava/lang/String;

    const/4 v7, 0x1

    move-object v5, v0

    invoke-virtual/range {v2 .. v7}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/VoWiFiProvisioning;->activateVoWiFiService(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 205
    return-void
.end method

.method private getServiceInstanceToken()V
    .locals 11

    .line 208
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getServiceInstanceToken: msisdn "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mVirtualMsisdn:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 212
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-wide v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mLineId:J

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    .line 213
    invoke-virtual {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getServiceInstanceForLocalDevice(JLjava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;

    move-result-object v0

    .line 220
    .local v0, "serviceInstance":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;
    if-nez v0, :cond_0

    .line 221
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->LOG_TAG:Ljava/lang/String;

    const-string v2, "getServiceInstanceToken: ServiceInstanceDetail should not be null"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 222
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, -0x1

    const/16 v4, 0x5dc

    invoke-virtual {p0, v1, v2, v3, v4}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 223
    return-void

    .line 225
    :cond_0
    const-string/jumbo v1, "vowifi"

    .line 226
    .local v1, "serviceName":Ljava/lang/String;
    iget-object v2, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;->serviceName:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 227
    iget-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;->serviceName:Ljava/lang/String;

    .line 229
    :cond_1
    new-instance v10, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/RetrieveServiceInstanceTokenForVirtualSIM;

    .line 230
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->getLooper()Landroid/os/Looper;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    new-instance v6, Landroid/os/Messenger;

    invoke-direct {v6, p0}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    iget-object v8, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mUserAgent:Ljava/lang/String;

    iget-object v9, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mImeiForUA:Ljava/lang/String;

    const-string v7, "1.0"

    move-object v2, v10

    invoke-direct/range {v2 .. v9}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/RetrieveServiceInstanceTokenForVirtualSIM;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Landroid/os/Messenger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 231
    .local v2, "retrieveServiceInstanceTokenForVirtualSIM":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/RetrieveServiceInstanceTokenForVirtualSIM;
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mVirtualMsisdn:Ljava/lang/String;

    iget-object v4, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;->serviceInstanceId:Ljava/lang/String;

    .line 232
    invoke-virtual {v2, v3, v1, v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/RetrieveServiceInstanceTokenForVirtualSIM;->retrieveServiceInstanceTokenForVirtualSIM(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 233
    return-void
.end method

.method private handleActivateVoWifiResponse(Landroid/os/Bundle;)V
    .locals 7
    .param p1, "bundleNSDSResponses"    # Landroid/os/Bundle;

    .line 83
    const-string v0, "manageService"

    const/4 v1, 0x0

    if-nez p1, :cond_0

    .line 84
    const/4 v2, -0x1

    invoke-virtual {p0, v1, v0, v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 85
    return-void

    .line 87
    :cond_0
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;

    .line 88
    .local v2, "responseManageService":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;
    const/4 v3, -0x1

    .line 89
    .local v3, "nsdsErrorCode":I
    if-eqz v2, :cond_2

    .line 100
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->LOG_TAG:Ljava/lang/String;

    const-string v5, "ResponseManageService content"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "messageId:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;->messageId:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 102
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "responseCode:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;->responseCode:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    iget v4, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;->responseCode:I

    const/16 v5, 0x3e8

    if-ne v4, v5, :cond_1

    .line 106
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-wide v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mLineId:J

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v4, v5, v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->updateServiceInstnceForLine(JLjava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;)V

    .line 108
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mFlowNameMessageId:Ljava/util/Map;

    .line 109
    const-string v1, "activateVoWifiService"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 108
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 110
    .local v0, "message":Landroid/os/Message;
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->sendMessage(Landroid/os/Message;)Z

    .line 111
    return-void

    .line 113
    .end local v0    # "message":Landroid/os/Message;
    :cond_1
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->LOG_TAG:Ljava/lang/String;

    const-string v5, "ResponseManageService failed"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    iget v3, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;->responseCode:I

    goto :goto_0

    .line 117
    :cond_2
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->LOG_TAG:Ljava/lang/String;

    const-string v5, "ResponseManageService is NULL"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 119
    :goto_0
    invoke-virtual {p0, v1, v0, v1, v3}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 120
    return-void
.end method

.method private handleSITResponse(Landroid/os/Bundle;)V
    .locals 8
    .param p1, "bundleNSDSResponses"    # Landroid/os/Bundle;

    .line 123
    const/4 v0, 0x0

    const-string v1, "manageService"

    if-nez p1, :cond_0

    .line 124
    const/4 v2, 0x5

    const/4 v3, -0x1

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 125
    return-void

    .line 127
    :cond_0
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;

    .line 128
    .local v1, "responseManageService":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;
    const-string/jumbo v2, "registeredDevices"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;

    .line 129
    .local v2, "responseRegisteredDevices":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;
    const/16 v3, 0x3e8

    if-eqz v1, :cond_2

    .line 130
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v5, "responseManageService for service instance token content"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "messageId:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;->messageId:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 133
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "responseCode:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;->responseCode:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    iget v4, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;->responseCode:I

    if-ne v4, v3, :cond_1

    iget v4, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;->responseCode:I

    if-ne v4, v3, :cond_1

    .line 137
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-wide v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mLineId:J

    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v3, v4, v5, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->updateServiceInstanceToken(JLjava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;)I

    .line 140
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mFlowNameMessageId:Ljava/util/Map;

    .line 141
    const-string v3, "getServiceInstanceToken"

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 140
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->sendMessage(Landroid/os/Message;)Z

    .line 142
    return-void

    .line 144
    :cond_1
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->LOG_TAG:Ljava/lang/String;

    const-string v5, "get instance-token failed:"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 147
    :cond_2
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v5, "responseManageService is NULL"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    :goto_0
    if-eqz v2, :cond_3

    iget v4, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;->responseCode:I

    if-ne v4, v3, :cond_3

    .line 152
    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-wide v5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mAccountId:J

    iget-object v7, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v7}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v5, v6, v7, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->syncDevices(JLjava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;)V

    .line 156
    :cond_3
    const/4 v4, 0x0

    .line 157
    .local v4, "failedMethodName":Ljava/lang/String;
    const/4 v5, -0x1

    .line 158
    .local v5, "failedOperation":I
    const/4 v6, -0x1

    .line 159
    .local v6, "nsdsErrorCode":I
    if-eqz v1, :cond_4

    iget v7, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;->responseCode:I

    if-eq v7, v3, :cond_4

    .line 160
    const-string v4, "manageService"

    .line 161
    const/4 v5, 0x5

    .line 162
    iget v6, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;->responseCode:I

    goto :goto_1

    .line 163
    :cond_4
    if-eqz v2, :cond_5

    iget v7, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;->responseCode:I

    if-eq v7, v3, :cond_5

    .line 164
    const-string/jumbo v4, "registeredDevices"

    .line 165
    iget v6, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;->responseCode:I

    .line 168
    :cond_5
    :goto_1
    invoke-virtual {p0, v0, v4, v5, v6}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 169
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->LOG_TAG:Ljava/lang/String;

    const-string v3, "get Service instance token failed:"

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 170
    return-void
.end method

.method private initFlowMap()V
    .locals 3

    .line 75
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mFlowNameMessageId:Ljava/util/Map;

    .line 76
    const/4 v1, 0x4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 75
    const-string v2, "activateVoWifiService"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mFlowNameMessageId:Ljava/util/Map;

    .line 79
    const/4 v1, 0x7

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 78
    const-string v2, "getServiceInstanceToken"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 237
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_4

    const/4 v1, 0x4

    if-eq v0, v1, :cond_3

    const/4 v1, 0x7

    if-eq v0, v1, :cond_2

    const/16 v1, 0x69

    if-eq v0, v1, :cond_1

    const/16 v1, 0x6a

    if-eq v0, v1, :cond_0

    .line 254
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->LOG_TAG:Ljava/lang/String;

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

    .line 248
    :cond_0
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->handleSITResponse(Landroid/os/Bundle;)V

    .line 249
    goto :goto_0

    .line 245
    :cond_1
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->handleActivateVoWifiResponse(Landroid/os/Bundle;)V

    .line 246
    goto :goto_0

    .line 251
    :cond_2
    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, -0x1

    invoke-virtual {p0, v0, v1, v2, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 252
    goto :goto_0

    .line 242
    :cond_3
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->getServiceInstanceToken()V

    .line 243
    goto :goto_0

    .line 239
    :cond_4
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->activateVoWifiService()V

    .line 240
    nop

    .line 256
    :goto_0
    return-void
.end method

.method protected notifyNSDSFlowResponse(ZLjava/lang/String;II)V
    .locals 7
    .param p1, "success"    # Z
    .param p2, "nsdsMethodName"    # Ljava/lang/String;
    .param p3, "operation"    # I
    .param p4, "nsdsErrorCode"    # I

    .line 260
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 261
    .local v0, "translatedErroCodes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v1, 0x0

    .line 262
    .local v1, "broadcastNeeded":Z
    if-nez p1, :cond_1

    .line 263
    const/16 v2, 0x5dc

    if-eqz p2, :cond_0

    const/4 v3, -0x1

    if-eq p4, v3, :cond_0

    if-eq p4, v2, :cond_0

    .line 264
    invoke-static {p2, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSErrorTranslator;->translate(Ljava/lang/String;II)I

    move-result v3

    .line 265
    .local v3, "errorCode":I
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 267
    .end local v3    # "errorCode":I
    :cond_0
    if-ne p4, v2, :cond_2

    .line 268
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 271
    :cond_1
    const/4 v1, 0x1

    .line 274
    :cond_2
    :goto_0
    const-string v2, "com.samsung.nsds.action.LINE_ACTIVATED"

    .line 276
    .local v2, "action":Ljava/lang/String;
    if-nez p1, :cond_3

    const/16 v3, 0x5df

    .line 277
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 276
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 278
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->LOG_TAG:Ljava/lang/String;

    const-string v4, "deactivating the line in db and broadcasting line de-activation"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 279
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v4

    iget-wide v5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mLineId:J

    invoke-virtual {v3, v4, v5, v6}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->deactivateLine(Ljava/lang/String;J)V

    .line 280
    const-string v2, "com.samsung.nsds.action.LINE_DEACTIVATED"

    .line 281
    const/4 v1, 0x1

    .line 284
    :cond_3
    if-eqz v1, :cond_4

    .line 285
    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 287
    .local v3, "intent":Landroid/content/Intent;
    const/4 v4, 0x1

    const-string/jumbo v5, "request_status"

    invoke-virtual {v3, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 288
    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mVirtualMsisdn:Ljava/lang/String;

    const-string v5, "line_msisdn"

    invoke-virtual {v3, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 289
    const-string v4, "error_codes"

    invoke-virtual {v3, v4, v0}, Landroid/content/Intent;->putIntegerArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 290
    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mContext:Landroid/content/Context;

    sget-object v5, Lcom/sec/ims/extensions/ContextExt;->CURRENT_OR_SELF:Landroid/os/UserHandle;

    invoke-static {v4, v3, v5}, Lcom/sec/internal/ims/config/ImsUtil;->sendBroadcast(Landroid/content/Context;Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 292
    .end local v3    # "intent":Landroid/content/Intent;
    :cond_4
    return-void
.end method

.method protected queueOperation(ILandroid/os/Bundle;)V
    .locals 0
    .param p1, "nextOperation"    # I
    .param p2, "dataMap"    # Landroid/os/Bundle;

    .line 296
    return-void
.end method

.method public reprovision(JLjava/lang/String;)V
    .locals 3
    .param p1, "lineId"    # J
    .param p3, "virtualMsisdn"    # Ljava/lang/String;

    .line 173
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "performVirtualMsisdnActivation()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 174
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "performVirtualMsisdnActivation: msisdn "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 175
    iput-wide p1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mLineId:J

    .line 176
    iput-object p3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->mVirtualMsisdn:Ljava/lang/String;

    .line 177
    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ReprovisionLine;->sendEmptyMessage(I)Z

    .line 178
    return-void
.end method
