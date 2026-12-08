.class public Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;
.super Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase;
.source "RefreshDeviceInfoFlow.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field private static final REFRESH_DEVICE_INFO:I = 0x1


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 35
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;

    .line 36
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->LOG_TAG:Ljava/lang/String;

    .line 35
    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;)V
    .locals 0
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "baseFlowImpl"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;
    .param p4, "databaseHelper"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    .line 42
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;)V

    .line 43
    return-void
.end method

.method private handleNativeLineChangeIf(Ljava/lang/String;)V
    .locals 2
    .param p1, "msisdn"    # Ljava/lang/String;

    .line 88
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getNativeMsisdn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 89
    .local v0, "nativeMsisdn":Ljava/lang/String;
    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 90
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->requestSimDeviceDeactivation()V

    .line 92
    :cond_0
    return-void
.end method

.method private handleRefreshDeviceResponse(Landroid/os/Bundle;Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;
    .locals 17
    .param p1, "bundleNSDSResponses"    # Landroid/os/Bundle;
    .param p2, "deviceId"    # Ljava/lang/String;

    .line 46
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {p0 .. p1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->getHttpErrRespCode(Landroid/os/Bundle;)I

    move-result v2

    .line 47
    .local v2, "errorResponseCode":I
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "handleRefreshDeviceResponse: errorResponseCode: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    new-instance v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;

    const-string v4, "getMSISDN"

    const/4 v5, -0x1

    invoke-direct {v3, v0, v2, v4, v5}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;-><init>(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase;ILjava/lang/String;I)V

    .line 51
    .local v3, "nsdsResponseStatus":Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;
    if-eqz v1, :cond_5

    if-lez v2, :cond_0

    move-object/from16 v15, p2

    move/from16 v16, v2

    goto/16 :goto_2

    .line 54
    :cond_0
    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetMSISDN;

    .line 55
    .local v5, "responseGetMsisdn":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetMSISDN;
    const-string/jumbo v6, "registeredMSISDN"

    invoke-virtual {v1, v6}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredMSISDN;

    .line 56
    .local v7, "responseRegisteredMSISDN":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredMSISDN;
    const-string/jumbo v8, "registeredDevices"

    invoke-virtual {v1, v8}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v9

    move-object v14, v9

    check-cast v14, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;

    .line 58
    .local v14, "responseRegisteredDevices":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;
    iget-object v9, v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    move-object/from16 v15, p2

    invoke-virtual {v9, v15}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getActiveAccountId(Ljava/lang/String;)J

    move-result-wide v12

    .line 59
    .local v12, "accountId":J
    sget-object v9, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "handleRefreshDeviceResponse: accountId: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    const/16 v9, 0x3e8

    if-eqz v5, :cond_1

    iget v10, v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetMSISDN;->responseCode:I

    if-ne v10, v9, :cond_1

    if-eqz v7, :cond_1

    iget v10, v7, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredMSISDN;->responseCode:I

    if-ne v10, v9, :cond_1

    if-eqz v14, :cond_1

    iget v10, v14, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;->responseCode:I

    if-ne v10, v9, :cond_1

    .line 64
    iget v4, v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetMSISDN;->responseCode:I

    iput v4, v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;->responseCode:I

    .line 65
    iget-object v4, v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetMSISDN;->msisdn:Ljava/lang/String;

    invoke-direct {v0, v4}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->handleNativeLineChangeIf(Ljava/lang/String;)V

    .line 67
    iget-object v8, v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v4, v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->mContext:Landroid/content/Context;

    const/4 v6, 0x0

    invoke-static {v4, v6}, Lcom/sec/internal/ims/entitlement/util/DeviceIdHelper;->getDeviceId(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v11

    move-wide v9, v12

    move/from16 v16, v2

    move-wide v1, v12

    .end local v2    # "errorResponseCode":I
    .end local v12    # "accountId":J
    .local v1, "accountId":J
    .local v16, "errorResponseCode":I
    move-object v12, v7

    move-object v13, v14

    invoke-virtual/range {v8 .. v13}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->syncLines(JLjava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredMSISDN;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;)V

    .line 69
    iget-object v4, v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v6, v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v6}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v1, v2, v6, v14}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->syncDevices(JLjava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;)V

    goto :goto_1

    .line 61
    .end local v1    # "accountId":J
    .end local v16    # "errorResponseCode":I
    .restart local v2    # "errorResponseCode":I
    .restart local v12    # "accountId":J
    :cond_1
    move/from16 v16, v2

    move-wide v1, v12

    .line 72
    .end local v2    # "errorResponseCode":I
    .end local v12    # "accountId":J
    .restart local v1    # "accountId":J
    .restart local v16    # "errorResponseCode":I
    if-eqz v5, :cond_2

    iget v10, v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetMSISDN;->responseCode:I

    if-eq v10, v9, :cond_2

    .line 73
    iput-object v4, v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;->methodName:Ljava/lang/String;

    .line 74
    iget v4, v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetMSISDN;->responseCode:I

    iput v4, v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;->responseCode:I

    goto :goto_0

    .line 75
    :cond_2
    if-eqz v7, :cond_3

    iget v4, v7, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredMSISDN;->responseCode:I

    if-eq v4, v9, :cond_3

    .line 76
    iput-object v6, v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;->methodName:Ljava/lang/String;

    .line 77
    iget v4, v7, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredMSISDN;->responseCode:I

    iput v4, v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;->responseCode:I

    goto :goto_0

    .line 78
    :cond_3
    if-eqz v14, :cond_4

    iget v4, v14, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;->responseCode:I

    if-eq v4, v9, :cond_4

    .line 79
    iput-object v8, v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;->methodName:Ljava/lang/String;

    .line 80
    iget v4, v14, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;->responseCode:I

    iput v4, v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;->responseCode:I

    .line 82
    :cond_4
    :goto_0
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->LOG_TAG:Ljava/lang/String;

    const-string v6, "handleRefreshDeviceResponse: device info refresh failed:"

    invoke-static {v4, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    :goto_1
    return-object v3

    .line 51
    .end local v1    # "accountId":J
    .end local v5    # "responseGetMsisdn":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetMSISDN;
    .end local v7    # "responseRegisteredMSISDN":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredMSISDN;
    .end local v14    # "responseRegisteredDevices":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;
    .end local v16    # "errorResponseCode":I
    .restart local v2    # "errorResponseCode":I
    :cond_5
    move-object/from16 v15, p2

    move/from16 v16, v2

    .line 52
    .end local v2    # "errorResponseCode":I
    .restart local v16    # "errorResponseCode":I
    :goto_2
    return-object v3
.end method

.method private refreshDeviceInfo()V
    .locals 9

    .line 144
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->isDeviceInOAuthMode(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 145
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/RefreshDeviceInfo;

    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->getLooper()Landroid/os/Looper;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    new-instance v5, Landroid/os/Messenger;

    invoke-direct {v5, p0}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    iget-object v7, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->mUserAgent:Ljava/lang/String;

    iget-object v8, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->mImeiForUA:Ljava/lang/String;

    const-string v6, "1.0"

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/RefreshDeviceInfo;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Landroid/os/Messenger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    .local v0, "refreshDeviceInfo":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/RefreshDeviceInfo;
    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/RefreshDeviceInfo;->refreshDeviceInfo(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 148
    .end local v0    # "refreshDeviceInfo":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/RefreshDeviceInfo;
    goto :goto_0

    .line 151
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Not in OAuth Mode, Waiting for clarification on how to deal with this."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 154
    :goto_0
    return-void
.end method

.method private requestSimDeviceDeactivation()V
    .locals 3

    .line 95
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "requestSimDeviceDeactivation()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->mContext:Landroid/content/Context;

    const-class v2, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 99
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.nsds.action.ACTION_SIM_DEVICE_DEACTIVATION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 100
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v1

    const-string v2, "imsi"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 101
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 102
    return-void
.end method

.method private translateErrorCode(ZLjava/lang/String;II)I
    .locals 2
    .param p1, "success"    # Z
    .param p2, "nsdsMethodName"    # Ljava/lang/String;
    .param p3, "operation"    # I
    .param p4, "nsdsErrorCode"    # I

    .line 157
    const/4 v0, -0x1

    .line 158
    .local v0, "errorCode":I
    if-nez p1, :cond_0

    if-eqz p2, :cond_0

    const/4 v1, -0x1

    if-eq p4, v1, :cond_0

    .line 159
    invoke-static {p2, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSErrorTranslator;->translate(Ljava/lang/String;II)I

    move-result v0

    .line 162
    :cond_0
    return v0
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 167
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "msg:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/16 v1, 0x6e

    if-eq v0, v1, :cond_0

    .line 177
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->LOG_TAG:Ljava/lang/String;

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

    .line 173
    :cond_0
    const/16 v0, 0x9

    .line 174
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-direct {p0, v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->handleRefreshDeviceResponse(Landroid/os/Bundle;Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;

    move-result-object v1

    const/4 v2, 0x0

    .line 173
    invoke-virtual {p0, v0, v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->performNextOperationIf(ILcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;Landroid/os/Bundle;)V

    .line 175
    goto :goto_0

    .line 170
    :cond_1
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->refreshDeviceInfo()V

    .line 171
    nop

    .line 179
    :goto_0
    return-void
.end method

.method protected notifyNSDSFlowResponse(ZLjava/lang/String;II)V
    .locals 5
    .param p1, "success"    # Z
    .param p2, "nsdsMethodName"    # Ljava/lang/String;
    .param p3, "operation"    # I
    .param p4, "nsdsErrorCode"    # I

    .line 183
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyNSDSFlowResponse: success "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " nsdsErrorCode "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 185
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 186
    .local v0, "translatedErroCodes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->translateErrorCode(ZLjava/lang/String;II)I

    move-result v1

    .line 187
    .local v1, "errorCode":I
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 190
    new-instance v2, Landroid/content/Intent;

    const-string v3, "com.samsung.nsds.action.DEVICE_INFO_REFRESHED"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 191
    .local v2, "intent":Landroid/content/Intent;
    const-string/jumbo v3, "request_status"

    invoke-virtual {v2, v3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 192
    iget v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->mRetryCount:I

    const-string/jumbo v4, "retry_count"

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 193
    iget v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->mDeviceEventType:I

    const-string v4, "device_event_type"

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 194
    const-string/jumbo v3, "orig_error_code"

    invoke-virtual {v2, v3, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 195
    const-string v3, "error_codes"

    invoke-virtual {v2, v3, v0}, Landroid/content/Intent;->putIntegerArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 196
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->mContext:Landroid/content/Context;

    sget-object v4, Lcom/sec/ims/extensions/ContextExt;->CURRENT_OR_SELF:Landroid/os/UserHandle;

    invoke-static {v3, v2, v4}, Lcom/sec/internal/ims/config/ImsUtil;->sendBroadcast(Landroid/content/Context;Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 197
    return-void
.end method

.method public performDeviceInfoRefresh(II)V
    .locals 5
    .param p1, "deviceEventType"    # I
    .param p2, "retryCount"    # I

    .line 105
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "performDeviceInfoRefresh: eventType-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    iput p1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->mDeviceEventType:I

    .line 107
    iput p2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->mRetryCount:I

    .line 108
    const/4 v0, -0x1

    .line 110
    .local v0, "nsdsBaseOperation":I
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->getMnoNsdsStrategy()Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;

    move-result-object v1

    .line 111
    .local v1, "mnoNsdsStrategy":Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;
    const/4 v2, 0x0

    const/4 v3, -0x1

    if-eqz v1, :cond_0

    .line 112
    iget v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->mDeviceEventType:I

    .line 113
    invoke-interface {v1, v4, v3, v3, v2}, Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;->getNextOperation(IIILandroid/os/Bundle;)I

    move-result v0

    .line 116
    :cond_0
    if-ne v0, v3, :cond_1

    .line 117
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "performDeviceInfoRefresh: next operation is empty."

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    return-void

    .line 120
    :cond_1
    invoke-virtual {p0, v0, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->queueOperation(ILandroid/os/Bundle;)V

    .line 121
    return-void
.end method

.method protected queueOperation(ILandroid/os/Bundle;)V
    .locals 3
    .param p1, "nsdsBaseOperation"    # I
    .param p2, "dataMap"    # Landroid/os/Bundle;

    .line 125
    const/4 v0, -0x1

    .line 126
    .local v0, "msgId":I
    const/16 v1, 0x9

    if-eq p1, v1, :cond_0

    .line 131
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "queueOperation: did not match any nsds base operations"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 128
    :cond_0
    const/4 v0, 0x1

    .line 129
    nop

    .line 135
    :goto_0
    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    .line 136
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 137
    .local v1, "message":Landroid/os/Message;
    invoke-virtual {v1, p2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 138
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/RefreshDeviceInfoFlow;->sendMessage(Landroid/os/Message;)Z

    .line 140
    .end local v1    # "message":Landroid/os/Message;
    :cond_1
    return-void
.end method
