.class public Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;
.super Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/SIMDeviceImplicitActivation;
.source "TmoSimDeviceImplicitActivation.java"


# static fields
.field private static final ACTIVATE_VOWIFI_SERVICE:I = 0x3

.field private static final CHECK_LOCATION_AND_TC:I = 0x2

.field private static final GET_SERVICE_INSTANCE_TOKEN:I = 0x4

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final OPEN_LOC_AND_TC_WEBSHEET:I = 0xa

.field private static final RESULT_LOC_AND_TC_WEBSHEET:I = 0xb

.field private static final START_SIM_ACTIVATION:I = 0x1


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 56
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;

    .line 57
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->LOG_TAG:Ljava/lang/String;

    .line 56
    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;)V
    .locals 0
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "baseFlowImpl"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;
    .param p4, "databaseHelper"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    .line 71
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/SIMDeviceImplicitActivation;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;)V

    .line 72
    return-void
.end method

.method private activateVoWifiService()V
    .locals 10

    .line 280
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PushTokenHelper;->getPushToken(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 287
    .local v0, "pushToken":Ljava/lang/String;
    new-instance v9, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/VoWiFiProvisioning;

    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->getLooper()Landroid/os/Looper;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    new-instance v5, Landroid/os/Messenger;

    invoke-direct {v5, p0}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    iget-object v7, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mUserAgent:Ljava/lang/String;

    iget-object v8, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mImeiForUA:Ljava/lang/String;

    const-string v6, "1.0"

    move-object v1, v9

    invoke-direct/range {v1 .. v8}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/VoWiFiProvisioning;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Landroid/os/Messenger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object v2, v9

    .line 289
    .local v2, "voWiFiProvisioning":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/VoWiFiProvisioning;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v1

    .line 290
    .local v1, "slotId":I
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mNativeLineDetail:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;

    iget-object v3, v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->msisdn:Ljava/lang/String;

    if-nez v3, :cond_0

    .line 291
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mContext:Landroid/content/Context;

    invoke-static {v3, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSHelper;->getMSISDNFromSIM(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_0
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mNativeLineDetail:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;

    iget-object v3, v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->msisdn:Ljava/lang/String;

    .line 293
    .local v3, "msisdn":Ljava/lang/String;
    :goto_0
    const/4 v4, 0x0

    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mNativeLineDetail:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;

    iget-object v6, v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->serviceFingerPrint:Ljava/lang/String;

    const/4 v7, 0x0

    move-object v5, v0

    invoke-virtual/range {v2 .. v7}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/VoWiFiProvisioning;->activateVoWiFiService(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 295
    return-void
.end method

.method private checkLocationAndTC()V
    .locals 9

    .line 273
    new-instance v8, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/LocationRegistrationAndTCAcceptanceCheck;

    .line 274
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->getLooper()Landroid/os/Looper;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    new-instance v4, Landroid/os/Messenger;

    invoke-direct {v4, p0}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    iget-object v6, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mUserAgent:Ljava/lang/String;

    iget-object v7, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mImeiForUA:Ljava/lang/String;

    const-string v5, "1.0"

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/LocationRegistrationAndTCAcceptanceCheck;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Landroid/os/Messenger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 276
    .local v0, "manageLocationAndTC":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/LocationRegistrationAndTCAcceptanceCheck;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mNativeLineDetail:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;

    iget-object v1, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->serviceFingerPrint:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/LocationRegistrationAndTCAcceptanceCheck;->checkLocationAndTC(Ljava/lang/String;Z)V

    .line 277
    return-void
.end method

.method private getLocAndTcWebSheetData(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LocAndTcWebSheetData;
    .locals 2
    .param p1, "uri"    # Ljava/lang/String;
    .param p2, "data"    # Ljava/lang/String;

    .line 362
    const/4 v0, 0x0

    .line 363
    .local v0, "webSheetData":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LocAndTcWebSheetData;
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->getMnoNsdsStrategy()Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 364
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->getMnoNsdsStrategy()Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;

    move-result-object v1

    invoke-interface {v1, p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;->getLocAndTcWebSheetData(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LocAndTcWebSheetData;

    move-result-object v0

    .line 366
    :cond_0
    return-object v0
.end method

.method private getLocAndTcWebsheetRespCode(I)I
    .locals 2
    .param p1, "result"    # I

    .line 370
    const/4 v0, -0x1

    .line 371
    .local v0, "respCode":I
    if-eqz p1, :cond_2

    const/4 v1, 0x1

    if-eq p1, v1, :cond_1

    const/4 v1, 0x2

    if-eq p1, v1, :cond_0

    goto :goto_0

    .line 376
    :cond_0
    const/16 v0, 0x9c4

    .line 377
    goto :goto_0

    .line 373
    :cond_1
    const/16 v0, 0x3e8

    .line 374
    goto :goto_0

    .line 379
    :cond_2
    const/16 v0, 0x9c7

    .line 380
    nop

    .line 384
    :goto_0
    return v0
.end method

.method private getLocationAndTCStatusBundle(Landroid/os/Bundle;)Landroid/os/Bundle;
    .locals 6
    .param p1, "bundleNSDSResponses"    # Landroid/os/Bundle;

    .line 182
    const/4 v0, 0x0

    .line 183
    .local v0, "responseLocation":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageLocationAndTC;
    if-eqz p1, :cond_0

    .line 184
    nop

    .line 185
    const-string v1, "manageLocationAndTC"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    move-object v0, v1

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageLocationAndTC;

    .line 187
    :cond_0
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 189
    .local v1, "bundle":Landroid/os/Bundle;
    if-eqz v0, :cond_4

    .line 190
    const/4 v2, 0x0

    .line 192
    .local v2, "locAndTcStatus":Z
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageLocationAndTC;->locationStatus:Ljava/lang/Boolean;

    if-eqz v3, :cond_1

    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageLocationAndTC;->locationStatus:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_3

    :cond_1
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageLocationAndTC;->tcStatus:Ljava/lang/Boolean;

    if-eqz v3, :cond_2

    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageLocationAndTC;->tcStatus:Ljava/lang/Boolean;

    .line 193
    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 194
    :cond_2
    const/4 v2, 0x1

    .line 196
    :cond_3
    const-string v3, "loc_and_tc_status"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 197
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageLocationAndTC;->serverUrl:Ljava/lang/String;

    const-string v4, "loc_and_tc_server_url"

    invoke-virtual {v1, v4, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 198
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageLocationAndTC;->serverData:Ljava/lang/String;

    const-string v4, "loc_and_tc_server_data"

    invoke-virtual {v1, v4, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 200
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getLocationAndTCStatusBundle: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    .end local v2    # "locAndTcStatus":Z
    :cond_4
    return-object v1
.end method

.method private getServiceInstanceToken()V
    .locals 15

    .line 298
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mNativeLineDetail:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;

    iget-wide v1, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->lineId:J

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    .line 299
    invoke-virtual {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getServiceInstanceForLocalDevice(JLjava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;

    move-result-object v0

    .line 300
    .local v0, "serviceInstance":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;
    const-string/jumbo v1, "vowifi"

    .line 301
    .local v1, "serviceName":Ljava/lang/String;
    if-nez v0, :cond_0

    .line 302
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->LOG_TAG:Ljava/lang/String;

    const-string v3, "!!!!getServiceInstanceToken: service instanceshould not be null.!!!!"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 304
    const/4 v2, 0x0

    const/4 v3, 0x5

    const/4 v4, -0x1

    const-string v5, "manageService"

    invoke-virtual {p0, v2, v5, v3, v4}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 305
    return-void

    .line 307
    :cond_0
    iget-object v2, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;->serviceName:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 308
    iget-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;->serviceName:Ljava/lang/String;

    .line 311
    :cond_1
    new-instance v10, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;

    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->getLooper()Landroid/os/Looper;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    new-instance v6, Landroid/os/Messenger;

    invoke-direct {v6, p0}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    iget-object v8, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mUserAgent:Ljava/lang/String;

    iget-object v9, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mImeiForUA:Ljava/lang/String;

    const-string v7, "1.0"

    move-object v2, v10

    invoke-direct/range {v2 .. v9}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Landroid/os/Messenger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 313
    .local v2, "manageService":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;
    const/4 v3, 0x5

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x1

    iget-object v12, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;->serviceInstanceId:Ljava/lang/String;

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object v4, v1

    invoke-virtual/range {v2 .. v14}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;->performOperation(ILjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Z)V

    .line 316
    return-void
.end method

.method private handleActivateVoWifiResponse(Landroid/os/Bundle;)Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;
    .locals 7
    .param p1, "bundleNSDSResponses"    # Landroid/os/Bundle;

    .line 105
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->getHttpErrRespCode(Landroid/os/Bundle;)I

    move-result v0

    .line 106
    .local v0, "errorResponseCode":I
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleActivateVoWifiResponse: errorResponseCode: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 108
    new-instance v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;

    const-string v2, "manageService"

    const/4 v3, 0x0

    invoke-direct {v1, p0, v0, v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;-><init>(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase;ILjava/lang/String;I)V

    .line 111
    .local v1, "nsdsResponseStatus":Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;
    if-eqz p1, :cond_3

    if-lez v0, :cond_0

    goto :goto_0

    .line 114
    :cond_0
    nop

    .line 115
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;

    .line 116
    .local v2, "responseManageService":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;
    if-eqz v2, :cond_1

    .line 127
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->LOG_TAG:Ljava/lang/String;

    const-string v4, "ResponseManageService content"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "messageId:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;->messageId:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "responseCode:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;->responseCode:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    iget v3, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;->responseCode:I

    iput v3, v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;->responseCode:I

    .line 132
    iget v3, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;->responseCode:I

    const/16 v4, 0x3e8

    if-ne v3, v4, :cond_1

    iget-object v3, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;->serviceInstance:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;

    if-eqz v3, :cond_1

    iget-object v3, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;->serviceInstance:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;

    iget-object v3, v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->msisdn:Ljava/lang/String;

    if-eqz v3, :cond_1

    .line 135
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mNativeLineDetail:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;

    iget-wide v4, v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->lineId:J

    iget-object v6, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    .line 136
    invoke-virtual {v6}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v6

    .line 135
    invoke-virtual {v3, v4, v5, v6, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->updateServiceInstnceForLine(JLjava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;)V

    .line 141
    :cond_1
    iget v3, v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;->responseCode:I

    const/4 v4, -0x1

    if-ne v3, v4, :cond_2

    .line 142
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->LOG_TAG:Ljava/lang/String;

    const-string v4, "ResponseManageService failed"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 145
    :cond_2
    return-object v1

    .line 112
    .end local v2    # "responseManageService":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;
    :cond_3
    :goto_0
    return-object v1
.end method

.method private handleGetSITResponse(Landroid/os/Bundle;)Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;
    .locals 7
    .param p1, "bundleNSDSResponses"    # Landroid/os/Bundle;

    .line 149
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->getHttpErrRespCode(Landroid/os/Bundle;)I

    move-result v0

    .line 150
    .local v0, "errorResponseCode":I
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleGetSITResponse: errorResponseCode: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    new-instance v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;

    const-string v2, "manageService"

    const/4 v3, 0x5

    invoke-direct {v1, p0, v0, v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;-><init>(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase;ILjava/lang/String;I)V

    .line 155
    .local v1, "nsdsResponseStatus":Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;
    if-eqz p1, :cond_3

    if-lez v0, :cond_0

    goto :goto_0

    .line 158
    :cond_0
    nop

    .line 159
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;

    .line 160
    .local v2, "responseManageService":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;
    if-eqz v2, :cond_1

    .line 161
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "responseManageService for service instance token content"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "messageId:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;->messageId:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "responseCode:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;->responseCode:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    iget v3, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;->responseCode:I

    iput v3, v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;->responseCode:I

    .line 167
    iget v3, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;->responseCode:I

    const/16 v4, 0x3e8

    if-ne v3, v4, :cond_1

    .line 168
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mNativeLineDetail:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;

    iget-wide v4, v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->lineId:J

    iget-object v6, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    .line 169
    invoke-virtual {v6}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v6

    .line 168
    invoke-virtual {v3, v4, v5, v6, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->updateServiceInstanceToken(JLjava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;)I

    .line 171
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mNativeLineDetail:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;

    iget-wide v4, v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->lineId:J

    const/4 v6, 0x1

    invoke-virtual {v3, v4, v5, v6}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->updateLineStatus(JI)V

    .line 175
    :cond_1
    iget v3, v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;->responseCode:I

    const/4 v4, -0x1

    if-ne v3, v4, :cond_2

    .line 176
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "responseManageService for get instance-token failed"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 178
    :cond_2
    return-object v1

    .line 156
    .end local v2    # "responseManageService":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;
    :cond_3
    :goto_0
    return-object v1
.end method

.method private handleLocAndTcWebsheetResult(Landroid/os/Bundle;)V
    .locals 6
    .param p1, "bundle"    # Landroid/os/Bundle;

    .line 347
    const/4 v0, 0x0

    .line 348
    .local v0, "result":I
    if-eqz p1, :cond_0

    .line 349
    const-string v1, "com.sec.vsim.ericssonnsds.LOCATIONANDTC_RESULT_CODE"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 352
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleLocAndTcWebsheetResult: result "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 354
    const/16 v1, 0xc

    iput v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mDeviceEventType:I

    .line 356
    const/16 v1, 0x8

    new-instance v2, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;

    .line 357
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->getLocAndTcWebsheetRespCode(I)I

    move-result v3

    const/4 v4, -0x1

    const/4 v5, 0x0

    invoke-direct {v2, p0, v3, v5, v4}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;-><init>(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase;ILjava/lang/String;I)V

    .line 356
    invoke-virtual {p0, v1, v2, v5}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->performNextOperationIf(ILcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;Landroid/os/Bundle;)V

    .line 359
    return-void
.end method

.method private handleManageLocAndTcResponse(Landroid/os/Bundle;)Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;
    .locals 8
    .param p1, "bundleNSDSResponses"    # Landroid/os/Bundle;

    .line 75
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->getHttpErrRespCode(Landroid/os/Bundle;)I

    move-result v0

    .line 76
    .local v0, "errorResponseCode":I
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleManageLocAndTcResponse: errorResponseCode: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    new-instance v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;

    const/4 v2, -0x1

    const-string v3, "manageLocationAndTC"

    invoke-direct {v1, p0, v0, v3, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;-><init>(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase;ILjava/lang/String;I)V

    .line 80
    .local v1, "nsdsResponseStatus":Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;
    if-eqz p1, :cond_3

    if-lez v0, :cond_0

    goto :goto_0

    .line 83
    :cond_0
    nop

    .line 84
    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageLocationAndTC;

    .line 85
    .local v3, "responseLocation":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageLocationAndTC;
    if-eqz v3, :cond_1

    .line 86
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->LOG_TAG:Ljava/lang/String;

    const-string v5, "ResponseManageLocationAndTC content"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "messageId:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageLocationAndTC;->messageId:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "responseCode:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageLocationAndTC;->responseCode:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    iget v4, v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageLocationAndTC;->responseCode:I

    iput v4, v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;->responseCode:I

    .line 91
    iget v4, v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageLocationAndTC;->responseCode:I

    const/16 v5, 0x3e8

    if-ne v4, v5, :cond_1

    .line 93
    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mNativeLineDetail:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;

    iget-wide v5, v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->lineId:J

    iget-object v7, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    .line 94
    invoke-virtual {v7}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v7

    .line 93
    invoke-virtual {v4, v5, v6, v3, v7}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->updateLocationAndTcStatus(JLcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageLocationAndTC;Ljava/lang/String;)V

    .line 98
    :cond_1
    iget v4, v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;->responseCode:I

    if-ne v4, v2, :cond_2

    .line 99
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->LOG_TAG:Ljava/lang/String;

    const-string v4, "ResponseManageLocationAndTC  failed"

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    :cond_2
    return-object v1

    .line 81
    .end local v3    # "responseLocation":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageLocationAndTC;
    :cond_3
    :goto_0
    return-object v1
.end method

.method private openLocAndTCWebsheet(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "data"    # Ljava/lang/String;

    .line 319
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->getLocAndTcWebSheetData(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LocAndTcWebSheetData;

    move-result-object v0

    .line 320
    .local v0, "webSheetData":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LocAndTcWebSheetData;
    if-eqz v0, :cond_0

    .line 321
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "openLocAndTCWebsheet: url "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LocAndTcWebSheetData;->url:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 322
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "openLocAndTCWebsheet: serverData "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LocAndTcWebSheetData;->token:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 323
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "openLocAndTCWebsheet: clientName "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LocAndTcWebSheetData;->clientName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 324
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "openLocAndTCWebsheet: title "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LocAndTcWebSheetData;->title:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 327
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.sec.vsim.ericssonnsds.action.LOCATIONANDTC_OPEN_WEBSHEET"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 328
    .local v1, "i":Landroid/content/Intent;
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 329
    .local v2, "bundle":Landroid/os/Bundle;
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LocAndTcWebSheetData;->url:Ljava/lang/String;

    const-string v4, "com.sec.vsim.ericssonnsds.LOCATIONANDTC_URL"

    invoke-virtual {v2, v4, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 330
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LocAndTcWebSheetData;->token:Ljava/lang/String;

    const-string v4, "com.sec.vsim.ericssonnsds.LOCATIONANDTC_DATA"

    invoke-virtual {v2, v4, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 331
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LocAndTcWebSheetData;->clientName:Ljava/lang/String;

    const-string v4, "com.sec.vsim.ericssonnsds.LOCATIONANDTC_CLIENT_NAME"

    invoke-virtual {v2, v4, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 332
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LocAndTcWebSheetData;->title:Ljava/lang/String;

    const-string v4, "com.sec.vsim.ericssonnsds.LOCATIONANDTC_TITLE"

    invoke-virtual {v2, v4, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 334
    const/16 v3, 0xb

    .line 335
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->obtainMessage(I)Landroid/os/Message;

    move-result-object v3

    .line 334
    const-string v4, "com.sec.vsim.ericssonnsds.LOC_AND_TC_WEBSHEET_RESULT_MESSAGE"

    invoke-virtual {v2, v4, v3}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 336
    new-instance v3, Landroid/os/Messenger;

    invoke-direct {v3, p0}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    const-string v4, "com.sec.vsim.ericssonnsds.LOCATION_AND_TC_MESSENGER"

    invoke-virtual {v2, v4, v3}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 337
    invoke-virtual {v1, v2}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 338
    const/high16 v3, 0x10000000

    invoke-virtual {v1, v3}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 339
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mContext:Landroid/content/Context;

    invoke-virtual {v3, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 340
    .end local v1    # "i":Landroid/content/Intent;
    .end local v2    # "bundle":Landroid/os/Bundle;
    goto :goto_0

    .line 341
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "openLocAndTCWebsheet: missing server info, failed"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 342
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, -0x1

    invoke-virtual {p0, v1, v2, v3, v3}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 344
    :goto_0
    return-void
.end method

.method private startSimDeviceActivation()V
    .locals 11

    .line 253
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "startSimDeviceActivation:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 254
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->isDeviceInActivationProgress(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 255
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "SIMDevice Implicit Activation is in progress. Do not do any thing"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 256
    return-void

    .line 259
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "device_state"

    const-string v3, "activation_in_progress"

    invoke-static {v0, v1, v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->save(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 263
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSHelper;->getVIMSIforSIMDevice(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 264
    .local v0, "vimsiEap":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getMsisdn()Ljava/lang/String;

    move-result-object v1

    .line 266
    .local v1, "msisdn":Ljava/lang/String;
    new-instance v10, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/SIMDeviceActivation;

    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->getLooper()Landroid/os/Looper;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    new-instance v6, Landroid/os/Messenger;

    invoke-direct {v6, p0}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    iget-object v8, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mUserAgent:Ljava/lang/String;

    iget-object v9, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mImeiForUA:Ljava/lang/String;

    const-string v7, "1.0"

    move-object v2, v10

    invoke-direct/range {v2 .. v9}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/SIMDeviceActivation;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Landroid/os/Messenger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 268
    .local v2, "simDeviceActivation":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/SIMDeviceActivation;
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mDeviceGroup:Ljava/lang/String;

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mContext:Landroid/content/Context;

    iget-object v6, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    .line 269
    invoke-virtual {v6}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PushTokenHelper;->getPushToken(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v8, 0x0

    .line 268
    move-object v6, v0

    move-object v7, v1

    invoke-virtual/range {v2 .. v8}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/SIMDeviceActivation;->activateSIMDevice(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 270
    return-void
.end method

.method private translateErrorCode(ZLjava/lang/String;II)I
    .locals 2
    .param p1, "success"    # Z
    .param p2, "nsdsMethodName"    # Ljava/lang/String;
    .param p3, "operation"    # I
    .param p4, "nsdsErrorCode"    # I

    .line 388
    const/4 v0, -0x1

    .line 389
    .local v0, "errorCode":I
    const/16 v1, 0x9c4

    if-eq p4, v1, :cond_0

    const/16 v1, 0x9c7

    if-eq p4, v1, :cond_0

    .line 396
    if-nez p1, :cond_1

    if-eqz p2, :cond_1

    const/4 v1, -0x1

    if-eq p4, v1, :cond_1

    .line 397
    invoke-static {p2, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSErrorTranslator;->translate(Ljava/lang/String;II)I

    move-result v0

    goto :goto_0

    .line 393
    :cond_0
    move v0, p4

    .line 394
    nop

    .line 401
    :cond_1
    :goto_0
    return v0
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 406
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "msg:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 407
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_6

    const/4 v2, 0x2

    if-eq v0, v2, :cond_5

    const/4 v2, 0x3

    if-eq v0, v2, :cond_4

    const/4 v3, 0x4

    if-eq v0, v3, :cond_3

    const/16 v3, 0xa

    if-eq v0, v3, :cond_1

    const/16 v3, 0xb

    if-eq v0, v3, :cond_0

    const/4 v3, 0x0

    packed-switch v0, :pswitch_data_0

    .line 452
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown flow request: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 440
    :pswitch_0
    const/4 v0, 0x7

    .line 441
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->handleGetSITResponse(Landroid/os/Bundle;)Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;

    move-result-object v1

    .line 440
    invoke-virtual {p0, v0, v1, v3}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->performNextOperationIf(ILcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;Landroid/os/Bundle;)V

    .line 442
    goto :goto_0

    .line 435
    :pswitch_1
    const/4 v0, 0x6

    .line 437
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->handleActivateVoWifiResponse(Landroid/os/Bundle;)Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;

    move-result-object v1

    .line 435
    invoke-virtual {p0, v0, v1, v3}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->performNextOperationIf(ILcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;Landroid/os/Bundle;)V

    .line 438
    goto :goto_0

    .line 444
    :pswitch_2
    nop

    .line 445
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->handleManageLocAndTcResponse(Landroid/os/Bundle;)Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;

    move-result-object v0

    .line 446
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->getLocationAndTCStatusBundle(Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v1

    .line 444
    invoke-virtual {p0, v2, v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->performNextOperationIf(ILcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;Landroid/os/Bundle;)V

    .line 447
    goto :goto_0

    .line 431
    :pswitch_3
    nop

    .line 432
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->handleSimDeviceActivationResponse(Landroid/os/Bundle;)Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;

    move-result-object v0

    .line 431
    invoke-virtual {p0, v1, v0, v3}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->performNextOperationIf(ILcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;Landroid/os/Bundle;)V

    .line 433
    goto :goto_0

    .line 449
    :cond_0
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->handleLocAndTcWebsheetResult(Landroid/os/Bundle;)V

    .line 450
    goto :goto_0

    .line 421
    :cond_1
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    .line 422
    .local v0, "locationDatamap":Landroid/os/Bundle;
    if-eqz v0, :cond_2

    .line 423
    nop

    .line 424
    const-string v1, "loc_and_tc_server_url"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 425
    const-string v2, "loc_and_tc_server_data"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 423
    invoke-direct {p0, v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->openLocAndTCWebsheet(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 427
    :cond_2
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->LOG_TAG:Ljava/lang/String;

    const-string v2, "OPEN_LOC_AND_TC_WEBSHEET, Bundle is null"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 429
    goto :goto_0

    .line 418
    .end local v0    # "locationDatamap":Landroid/os/Bundle;
    :cond_3
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->getServiceInstanceToken()V

    .line 419
    goto :goto_0

    .line 415
    :cond_4
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->activateVoWifiService()V

    .line 416
    goto :goto_0

    .line 412
    :cond_5
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->checkLocationAndTC()V

    .line 413
    goto :goto_0

    .line 409
    :cond_6
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->startSimDeviceActivation()V

    .line 410
    nop

    .line 454
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x67
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected notifyNSDSFlowResponse(ZLjava/lang/String;II)V
    .locals 5
    .param p1, "success"    # Z
    .param p2, "nsdsMethodName"    # Ljava/lang/String;
    .param p3, "operation"    # I
    .param p4, "nsdsErrorCode"    # I

    .line 458
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyNSDSFlowResponse: success "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 460
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->updateDeviceState(Z)V

    .line 462
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 463
    .local v0, "translatedErroCodes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->translateErrorCode(ZLjava/lang/String;II)I

    move-result v1

    .line 464
    .local v1, "errorCode":I
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 467
    new-instance v2, Landroid/content/Intent;

    const-string v3, "com.samsung.nsds.action.SIM_DEVICE_ACTIVATED"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 468
    .local v2, "intent":Landroid/content/Intent;
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v3

    const-string v4, "com.sec.vsim.ericssonnsds.SIM_SLOT_IDX"

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 469
    const-string/jumbo v3, "request_status"

    invoke-virtual {v2, v3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 470
    iget v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mRetryCount:I

    const-string/jumbo v4, "retry_count"

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 471
    iget v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mDeviceEventType:I

    const-string v4, "device_event_type"

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 472
    const-string/jumbo v3, "orig_error_code"

    invoke-virtual {v2, v3, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 473
    const-string v3, "error_codes"

    invoke-virtual {v2, v3, v0}, Landroid/content/Intent;->putIntegerArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 474
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mContext:Landroid/content/Context;

    sget-object v4, Lcom/sec/ims/extensions/ContextExt;->CURRENT_OR_SELF:Landroid/os/UserHandle;

    invoke-static {v3, v2, v4}, Lcom/sec/internal/ims/config/ImsUtil;->sendBroadcast(Landroid/content/Context;Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 476
    sget-object v3, Lcom/sec/vsim/ericssonnsds/NSDSEventType;->SIM_DEVICE_ACTIVATED:Lcom/sec/vsim/ericssonnsds/NSDSEventType;

    invoke-virtual {v3}, Lcom/sec/vsim/ericssonnsds/NSDSEventType;->ordinal()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->notifyCallbackForNsdsEvent(I)V

    .line 477
    return-void
.end method

.method public performSimDeviceImplicitActivation(II)V
    .locals 5
    .param p1, "deviceEventType"    # I
    .param p2, "retryCount"    # I

    .line 207
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "performSimDeviceImplicitActivation: eventType-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 208
    iput p1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mDeviceEventType:I

    .line 209
    iput p2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mRetryCount:I

    .line 210
    const/4 v0, -0x1

    .line 211
    .local v0, "nsdsBaseOperation":I
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->getMnoNsdsStrategy()Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;

    move-result-object v1

    .line 212
    .local v1, "mnoNsdsStrategy":Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;
    const/4 v2, 0x0

    const/4 v3, -0x1

    if-eqz v1, :cond_0

    .line 213
    iget v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->mDeviceEventType:I

    invoke-interface {v1, v4, v3, v3, v2}, Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;->getNextOperation(IIILandroid/os/Bundle;)I

    move-result v0

    .line 215
    :cond_0
    if-ne v0, v3, :cond_1

    .line 216
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "performSimDeviceImplicitActivation: next operation is empty."

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 217
    return-void

    .line 219
    :cond_1
    invoke-virtual {p0, v0, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->queueOperation(ILandroid/os/Bundle;)V

    .line 220
    return-void
.end method

.method protected queueOperation(ILandroid/os/Bundle;)V
    .locals 3
    .param p1, "nsdsBaseOperation"    # I
    .param p2, "dataMap"    # Landroid/os/Bundle;

    .line 224
    const/4 v0, -0x1

    .line 225
    .local v0, "msgId":I
    const/4 v1, 0x1

    if-eq p1, v1, :cond_4

    const/4 v1, 0x3

    if-eq p1, v1, :cond_3

    const/4 v1, 0x6

    if-eq p1, v1, :cond_2

    const/4 v1, 0x7

    if-eq p1, v1, :cond_1

    const/16 v1, 0x8

    if-eq p1, v1, :cond_0

    .line 242
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "queueOperation: did not match any nsds base operations"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 239
    :cond_0
    const/16 v0, 0xa

    .line 240
    goto :goto_0

    .line 236
    :cond_1
    const/4 v0, 0x4

    .line 237
    goto :goto_0

    .line 233
    :cond_2
    const/4 v0, 0x3

    .line 234
    goto :goto_0

    .line 230
    :cond_3
    const/4 v0, 0x2

    .line 231
    goto :goto_0

    .line 227
    :cond_4
    const/4 v0, 0x1

    .line 228
    nop

    .line 245
    :goto_0
    const/4 v1, -0x1

    if-eq v0, v1, :cond_5

    .line 246
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 247
    .local v1, "message":Landroid/os/Message;
    invoke-virtual {v1, p2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 248
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimDeviceImplicitActivation;->sendMessage(Landroid/os/Message;)Z

    .line 250
    .end local v1    # "message":Landroid/os/Message;
    :cond_5
    return-void
.end method
