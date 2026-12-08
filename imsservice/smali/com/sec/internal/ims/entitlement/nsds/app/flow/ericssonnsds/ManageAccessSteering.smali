.class public Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ManageAccessSteering;
.super Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase;
.source "ManageAccessSteering.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field public static final UPDATE_ACCESS_STEERING:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 27
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ManageAccessSteering;

    .line 28
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ManageAccessSteering;->LOG_TAG:Ljava/lang/String;

    .line 27
    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;)V
    .locals 0
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "baseFlowImpl"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;
    .param p4, "databaseHelper"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    .line 34
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;)V

    .line 35
    return-void
.end method

.method private handleResponseUpdateAccessSteering(Landroid/os/Bundle;)V
    .locals 7
    .param p1, "bundleNSDSResponses"    # Landroid/os/Bundle;

    .line 64
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ManageAccessSteering;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleResponseUpdateAccessSteering()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ManageAccessSteering;->getHttpErrRespCode(Landroid/os/Bundle;)I

    move-result v0

    .line 67
    .local v0, "errorResponseCode":I
    const/4 v1, 0x0

    .line 69
    .local v1, "isSuccess":Z
    const/4 v2, -0x1

    const-string v3, "manageSteering"

    if-eqz p1, :cond_3

    if-lez v0, :cond_0

    goto :goto_1

    .line 73
    :cond_0
    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageSteering;

    .line 74
    .local v4, "responseManageSteering":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageSteering;
    if-eqz v4, :cond_2

    .line 75
    iget v5, v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageSteering;->responseCode:I

    const/16 v6, 0x3e8

    if-ne v5, v6, :cond_1

    .line 76
    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ManageAccessSteering;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->updateAccessSteeringResponse(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageSteering;)V

    .line 77
    const/4 v1, 0x1

    goto :goto_0

    .line 79
    :cond_1
    iget v0, v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageSteering;->responseCode:I

    goto :goto_0

    .line 82
    :cond_2
    sget-object v5, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ManageAccessSteering;->LOG_TAG:Ljava/lang/String;

    const-string v6, "ResponseManageConnectivity is NULL"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    const/16 v0, 0xbb8

    .line 86
    :goto_0
    invoke-virtual {p0, v1, v3, v2, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ManageAccessSteering;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 87
    return-void

    .line 70
    .end local v4    # "responseManageSteering":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageSteering;
    :cond_3
    :goto_1
    invoke-virtual {p0, v1, v3, v2, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ManageAccessSteering;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 71
    return-void
.end method

.method private updateDeviceAccessSteering()V
    .locals 12

    .line 48
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ManageAccessSteering;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    invoke-virtual {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getPolicyFingerprint()Ljava/lang/String;

    move-result-object v0

    .line 49
    .local v0, "policyFingerprint":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ManageAccessSteering;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getDeviceInfo(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInfo;

    move-result-object v1

    .line 51
    .local v1, "deviceInfo":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInfo;
    if-eqz v1, :cond_0

    iget-object v2, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInfo;->location:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Location;

    if-eqz v2, :cond_0

    .line 52
    iget-object v2, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInfo;->location:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Location;

    iget-object v2, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Location;->metadata:Ljava/lang/String;

    .line 53
    .local v2, "metadata":Ljava/lang/String;
    if-eqz v2, :cond_0

    .line 54
    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    const/4 v4, 0x2

    invoke-static {v3, v4}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    .line 55
    iget-object v3, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInfo;->location:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Location;

    iput-object v2, v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Location;->metadata:Ljava/lang/String;

    .line 58
    .end local v2    # "metadata":Ljava/lang/String;
    :cond_0
    new-instance v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/DeviceAccessSteering;

    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ManageAccessSteering;->getLooper()Landroid/os/Looper;

    move-result-object v5

    iget-object v6, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ManageAccessSteering;->mContext:Landroid/content/Context;

    iget-object v7, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ManageAccessSteering;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    new-instance v8, Landroid/os/Messenger;

    invoke-direct {v8, p0}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    iget-object v10, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ManageAccessSteering;->mUserAgent:Ljava/lang/String;

    iget-object v11, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ManageAccessSteering;->mImeiForUA:Ljava/lang/String;

    const-string v9, "3.0"

    move-object v4, v2

    invoke-direct/range {v4 .. v11}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/DeviceAccessSteering;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Landroid/os/Messenger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    .local v2, "deviceAccessSteering":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/DeviceAccessSteering;
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ManageAccessSteering;->mDeviceGroup:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v0, v1, v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/DeviceAccessSteering;->updateAccessSteering(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInfo;Z)V

    .line 61
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 91
    iget v0, p1, Landroid/os/Message;->what:I

    if-eqz v0, :cond_1

    const/16 v1, 0x75

    if-eq v0, v1, :cond_0

    .line 99
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ManageAccessSteering;->LOG_TAG:Ljava/lang/String;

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

    .line 96
    :cond_0
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ManageAccessSteering;->handleResponseUpdateAccessSteering(Landroid/os/Bundle;)V

    .line 97
    goto :goto_0

    .line 93
    :cond_1
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ManageAccessSteering;->updateDeviceAccessSteering()V

    .line 94
    nop

    .line 101
    :goto_0
    return-void
.end method

.method protected notifyNSDSFlowResponse(ZLjava/lang/String;II)V
    .locals 4
    .param p1, "success"    # Z
    .param p2, "nsdsMethodName"    # Ljava/lang/String;
    .param p3, "operation"    # I
    .param p4, "nsdsErrorCode"    # I

    .line 124
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ManageAccessSteering;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyNSDSFlowResponse: success "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 126
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 127
    .local v0, "translatedErroCodes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    if-nez p1, :cond_0

    if-eqz p2, :cond_0

    const/4 v1, -0x1

    if-eq p4, v1, :cond_0

    .line 128
    invoke-static {p2, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSErrorTranslator;->translate(Ljava/lang/String;II)I

    move-result v1

    .line 129
    .local v1, "errorCode":I
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 132
    .end local v1    # "errorCode":I
    :cond_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.samsung.nsds.action.ACCESS_STEERING_UPDATED"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 133
    .local v1, "intent":Landroid/content/Intent;
    const-string/jumbo v2, "request_status"

    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 134
    iget v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ManageAccessSteering;->mDeviceEventType:I

    const-string v3, "device_event_type"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 135
    iget v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ManageAccessSteering;->mRetryCount:I

    const-string/jumbo v3, "retry_count"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 136
    const-string/jumbo v2, "orig_error_code"

    invoke-virtual {v1, v2, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 137
    const-string v2, "error_codes"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putIntegerArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 138
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ManageAccessSteering;->mContext:Landroid/content/Context;

    sget-object v3, Lcom/sec/ims/extensions/ContextExt;->CURRENT_OR_SELF:Landroid/os/UserHandle;

    invoke-static {v2, v1, v3}, Lcom/sec/internal/ims/config/ImsUtil;->sendBroadcast(Landroid/content/Context;Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 139
    return-void
.end method

.method public performAccessSteeringUpdate(II)V
    .locals 4
    .param p1, "deviceEventType"    # I
    .param p2, "retryCount"    # I

    .line 38
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ManageAccessSteering;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "performAccessSteeringUpdate: eventType "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " retryCount "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 40
    iput p1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ManageAccessSteering;->mDeviceEventType:I

    .line 41
    iput p2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ManageAccessSteering;->mRetryCount:I

    .line 43
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;

    const/4 v1, -0x1

    const/16 v2, 0x3e8

    const-string v3, "manageSteering"

    invoke-direct {v0, p0, v2, v3, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;-><init>(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase;ILjava/lang/String;I)V

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ManageAccessSteering;->performNextOperationIf(ILcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;Landroid/os/Bundle;)V

    .line 45
    return-void
.end method

.method protected queueOperation(ILandroid/os/Bundle;)V
    .locals 3
    .param p1, "nsdsBaseOperation"    # I
    .param p2, "dataMap"    # Landroid/os/Bundle;

    .line 105
    const/4 v0, -0x1

    .line 106
    .local v0, "msgId":I
    const/16 v1, 0xc

    if-eq p1, v1, :cond_0

    .line 111
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ManageAccessSteering;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "queueOperation: did not match any nsds base operations"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 108
    :cond_0
    const/4 v0, 0x0

    .line 109
    nop

    .line 115
    :goto_0
    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    .line 116
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ManageAccessSteering;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 117
    .local v1, "message":Landroid/os/Message;
    invoke-virtual {v1, p2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 118
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ManageAccessSteering;->sendMessage(Landroid/os/Message;)Z

    .line 120
    .end local v1    # "message":Landroid/os/Message;
    :cond_1
    return-void
.end method
