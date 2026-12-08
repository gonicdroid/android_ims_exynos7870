.class public Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;
.super Landroid/os/Handler;
.source "PendingLineStatusHelper.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

.field private mContext:Landroid/content/Context;

.field private mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 37
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "looper"    # Landroid/os/Looper;
    .param p3, "baseFlowImpl"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;
    .param p4, "nsdsDatabaseHelper"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    .line 44
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 45
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->mContext:Landroid/content/Context;

    .line 46
    iput-object p3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    .line 47
    iput-object p4, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    .line 48
    return-void
.end method

.method private broadcastPendingMsisdnApproval(Ljava/lang/String;Z)V
    .locals 4
    .param p1, "transactionId"    # Ljava/lang/String;
    .param p2, "success"    # Z

    .line 139
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 140
    .local v0, "translatedErroCodes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/16 v1, 0x899

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 141
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.samsung.nsds.action.MSISDN_AUTHORIZED"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 142
    .local v1, "intent":Landroid/content/Intent;
    const-string/jumbo v2, "request_status"

    invoke-virtual {v1, v2, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 143
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getPendingLineMsisdn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "msisdn"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 144
    const-string v2, "error_codes"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putIntegerArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 145
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->mContext:Landroid/content/Context;

    sget-object v3, Lcom/sec/ims/extensions/ContextExt;->CURRENT_OR_SELF:Landroid/os/UserHandle;

    invoke-static {v2, v1, v3}, Lcom/sec/internal/ims/config/ImsUtil;->sendBroadcast(Landroid/content/Context;Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 146
    return-void
.end method

.method private handleResponseChangeActivation(Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 13
    .param p1, "transactionId"    # Ljava/lang/String;
    .param p2, "bundleNSDSResponses"    # Landroid/os/Bundle;

    .line 71
    const/4 v0, 0x0

    if-nez p2, :cond_0

    .line 72
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleRefreshDeviceResponse. reponse is null"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->broadcastPendingMsisdnApproval(Ljava/lang/String;Z)V

    .line 74
    return-void

    .line 76
    :cond_0
    nop

    .line 77
    const-string v1, "manageConnectivity"

    invoke-virtual {p2, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;

    .line 78
    .local v1, "responseManageConnectivity":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;
    nop

    .line 79
    const-string/jumbo v2, "registeredMSISDN"

    invoke-virtual {p2, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredMSISDN;

    .line 80
    .local v2, "responseRegisteredMsisdn":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredMSISDN;
    nop

    .line 81
    const-string/jumbo v3, "registeredDevices"

    invoke-virtual {p2, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v9, v3

    check-cast v9, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;

    .line 83
    .local v9, "responseRegisteredDevices":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;
    if-eqz v1, :cond_3

    if-eqz v2, :cond_3

    if-eqz v9, :cond_3

    .line 85
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->LOG_TAG:Ljava/lang/String;

    const-string v4, " activated oAuth mode with manageconnectivity content"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 86
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "messageId:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->messageId:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "responseCode:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->responseCode:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    iget v3, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->responseCode:I

    const/16 v10, 0x3e8

    if-ne v3, v10, :cond_4

    .line 91
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getActiveAccountId(Ljava/lang/String;)J

    move-result-wide v11

    .line 92
    .local v11, "accountId":J
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v11, v12, v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->enableAccount(JLjava/lang/String;)V

    .line 93
    iget v3, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredMSISDN;->responseCode:I

    if-ne v3, v10, :cond_1

    iget v3, v9, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;->responseCode:I

    if-ne v3, v10, :cond_1

    .line 95
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v4

    const-string v5, "oauth_mode_activation"

    const-string v6, "oauth"

    invoke-static {v3, v4, v5, v6}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->save(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->mContext:Landroid/content/Context;

    invoke-static {v4, v0}, Lcom/sec/internal/ims/entitlement/util/DeviceIdHelper;->getDeviceId(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v6

    move-wide v4, v11

    move-object v7, v2

    move-object v8, v9

    invoke-virtual/range {v3 .. v8}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->syncLines(JLjava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredMSISDN;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;)V

    .line 104
    :cond_1
    iget v0, v9, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;->responseCode:I

    if-ne v0, v10, :cond_2

    .line 105
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    .line 106
    invoke-virtual {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v3

    .line 105
    invoke-virtual {v0, v11, v12, v3, v9}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->syncDevices(JLjava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;)V

    .line 108
    :cond_2
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->broadcastPendingMsisdnApproval(Ljava/lang/String;Z)V

    .line 109
    return-void

    .line 112
    .end local v11    # "accountId":J
    :cond_3
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->LOG_TAG:Ljava/lang/String;

    const-string v4, "manageConnectivity is NULL"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    :cond_4
    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->broadcastPendingMsisdnApproval(Ljava/lang/String;Z)V

    .line 115
    return-void
.end method

.method private performChangeActivation(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 9
    .param p1, "transactionId"    # Ljava/lang/String;
    .param p2, "userAgent"    # Ljava/lang/String;
    .param p3, "imei"    # Ljava/lang/String;

    .line 118
    new-instance v8, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ChangeActivation;

    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->getLooper()Landroid/os/Looper;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    new-instance v4, Landroid/os/Messenger;

    invoke-direct {v4, p0}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    const-string v5, "1.0"

    move-object v0, v8

    move-object v6, p2

    move-object v7, p3

    invoke-direct/range {v0 .. v7}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ChangeActivation;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Landroid/os/Messenger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 120
    .local v0, "changeActivation":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ChangeActivation;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v7

    .line 121
    .local v7, "imsi":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->mContext:Landroid/content/Context;

    invoke-static {v1, v7}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSHelper;->getVIMSIforSIMDevice(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 122
    .local v8, "vimsiEap":Ljava/lang/String;
    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object v1, p1

    move-object v5, v8

    invoke-virtual/range {v0 .. v6}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ChangeActivation;->changeActivation(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 123
    return-void
.end method

.method private performDummyAccountLogout()V
    .locals 6

    .line 126
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    .line 127
    .local v0, "deviceUid":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getActiveAccountId(Ljava/lang/String;)J

    move-result-wide v1

    .line 128
    .local v1, "accountId":J
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    invoke-virtual {v3, v1, v2, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->isDummyAccount(JLjava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 130
    new-instance v3, Landroid/content/Intent;

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->mContext:Landroid/content/Context;

    const-class v5, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;

    invoke-direct {v3, v4, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 131
    .local v3, "intent":Landroid/content/Intent;
    const-string v4, "com.samsung.nsds.action.ACTION_REQUEST_LOGOUT"

    invoke-virtual {v3, v4}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 132
    const/16 v4, 0x899

    const-string v5, "logout_reason_code"

    invoke-virtual {v3, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 133
    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v4, v3}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 135
    .end local v3    # "intent":Landroid/content/Intent;
    :cond_0
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 150
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x6c

    if-eq v0, v1, :cond_0

    .line 155
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown message: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 152
    :cond_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->handleResponseChangeActivation(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 153
    nop

    .line 157
    :goto_0
    return-void
.end method

.method public updatePendingLineStatus(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .param p1, "transactionId"    # Ljava/lang/String;
    .param p2, "granteeMsisdn"    # Ljava/lang/String;
    .param p3, "grantStatus"    # Ljava/lang/String;
    .param p4, "userAgent"    # Ljava/lang/String;
    .param p5, "imei"    # Ljava/lang/String;

    .line 52
    invoke-static {p3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->get(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->ordinal()I

    move-result v0

    .line 53
    .local v0, "status":I
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    invoke-virtual {v1, p2, p1, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->updatePendingLine(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    .line 55
    .local v1, "noUpdates":I
    invoke-static {p3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->get(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

    move-result-object v2

    .line 56
    .local v2, "statusType":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "updatePendingLineStatus: pending line "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " has been "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    invoke-virtual {v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->ordinal()I

    move-result v3

    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->APPROVED:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

    invoke-virtual {v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->ordinal()I

    move-result v4

    if-ne v3, v4, :cond_0

    .line 61
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    invoke-virtual {v3, p2, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->deletePendingLine(Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    if-lez v1, :cond_1

    .line 63
    invoke-direct {p0, p1, p4, p5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->performChangeActivation(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 65
    :cond_0
    invoke-virtual {v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->ordinal()I

    move-result v3

    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->REJECTED:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

    invoke-virtual {v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->ordinal()I

    move-result v4

    if-ne v3, v4, :cond_1

    .line 66
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/PendingLineStatusHelper;->performDummyAccountLogout()V

    .line 68
    :cond_1
    :goto_0
    return-void
.end method
