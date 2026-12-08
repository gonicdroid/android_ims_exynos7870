.class public Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;
.super Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase;
.source "TmoSimSwapFlow.java"

# interfaces
.implements Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ISimSwapFlow;


# static fields
.field private static final DEACTIVATE_DEVICE:I = 0x0

.field private static final IAM_LOGOUT:I = 0x3

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final REMOVE_HUNT_GROUP:I = 0x1

.field private static final REMOVE_HUNT_GROUP_RESPONSE:I = 0x2


# instance fields
.field protected mAccountLogoutListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/AccountLogoutListener;

.field private mMsisdnsWaitingForHuntGroupResponse:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mOAuthAuthentication:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;

.field private mSimSwapCompletedListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/SimSwapCompletedListener;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 39
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;

    .line 40
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->LOG_TAG:Ljava/lang/String;

    .line 39
    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;)V
    .locals 4
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "baseFlowImpl"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;
    .param p4, "databaseHelper"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    .line 68
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;)V

    .line 51
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mMsisdnsWaitingForHuntGroupResponse:Ljava/util/List;

    .line 56
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow$1;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow$1;-><init>(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;)V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mAccountLogoutListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/AccountLogoutListener;

    .line 70
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    .line 71
    invoke-virtual {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, p1, v1, v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;-><init>(Landroid/os/Looper;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mOAuthAuthentication:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;

    .line 72
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 38
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;Ljava/lang/String;ZLjava/lang/String;II)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # Z
    .param p3, "x3"    # Ljava/lang/String;
    .param p4, "x4"    # I
    .param p5, "x5"    # I

    .line 38
    invoke-direct/range {p0 .. p5}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->sendBroadcast(Ljava/lang/String;ZLjava/lang/String;II)V

    return-void
.end method

.method private deactivateDevice()V
    .locals 12

    .line 141
    const/4 v0, 0x0

    .line 142
    .local v0, "wasOAuthMode":Z
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mContext:Landroid/content/Context;

    const-string v2, "oauth_mode_activation"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/entitlement/util/SimSwapNSDSConfigHelper;->getConfigValue(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 143
    .local v1, "wasOAuth":Ljava/lang/String;
    if-eqz v1, :cond_0

    const-string v2, "oauth"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 144
    const/4 v0, 0x1

    .line 147
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "deactivateDevice: OAuth mode "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 149
    new-instance v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/DeviceDeactivation;

    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->getLooper()Landroid/os/Looper;

    move-result-object v5

    iget-object v6, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mContext:Landroid/content/Context;

    iget-object v7, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    new-instance v8, Landroid/os/Messenger;

    invoke-direct {v8, p0}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    iget-object v10, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mUserAgent:Ljava/lang/String;

    iget-object v11, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mImeiForUA:Ljava/lang/String;

    const-string v9, "1.0"

    move-object v4, v2

    invoke-direct/range {v4 .. v11}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/DeviceDeactivation;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Landroid/os/Messenger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 151
    .local v2, "deviceDeactivation":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/DeviceDeactivation;
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mContext:Landroid/content/Context;

    const-string v4, "aka_token"

    invoke-static {v3, v4}, Lcom/sec/internal/ims/entitlement/util/SimSwapNSDSConfigHelper;->getConfigValue(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 152
    .local v3, "akaToken":Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mContext:Landroid/content/Context;

    const-string v5, "imsi_eap"

    invoke-static {v4, v5}, Lcom/sec/internal/ims/entitlement/util/SimSwapNSDSConfigHelper;->getConfigValue(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 153
    .local v4, "imsiEap":Ljava/lang/String;
    sget-object v5, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "deactivateDevice: was OAuth mode "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v7, " imsiEap: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " akaToken:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    const/4 v5, 0x0

    invoke-virtual {v2, v5, v4, v3, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/DeviceDeactivation;->deactivateDevice(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 156
    return-void
.end method

.method private getRequestHeaders(JJ)Ljava/util/Map;
    .locals 4
    .param p1, "lineId"    # J
    .param p3, "deviceId"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 204
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 205
    .local v0, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    .line 206
    invoke-virtual {v1, p1, p2, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getServiceInstanceFromSimSwapServices(JJ)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;

    move-result-object v1

    .line 207
    .local v1, "serviceInstanceDetail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;
    if-eqz v1, :cond_0

    .line 208
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SIT="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;->serviceInstanceToken:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Authorization"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 210
    :cond_0
    return-object v0
.end method

.method private handleRemoveHuntGroupResponse(Landroid/os/Message;)V
    .locals 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 214
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    .line 215
    .local v0, "bundle":Landroid/os/Bundle;
    const-string v1, "msisdn"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 216
    .local v1, "msisdn":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mMsisdnsWaitingForHuntGroupResponse:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 217
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Msisdns waiting for response"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mMsisdnsWaitingForHuntGroupResponse:Ljava/util/List;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mMsisdnsWaitingForHuntGroupResponse:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_0

    .line 219
    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->sendEmptyMessage(I)Z

    .line 221
    :cond_0
    return-void
.end method

.method private handleResponseDeactivation(Landroid/os/Bundle;)V
    .locals 12
    .param p1, "bundleNSDSResponses"    # Landroid/os/Bundle;

    .line 102
    const/4 v0, -0x1

    .line 103
    .local v0, "nsdsErrorCode":I
    const/4 v1, 0x0

    .line 104
    .local v1, "flowSuccess":Z
    const-string v2, "manageConnectivity"

    if-nez p1, :cond_0

    .line 105
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->LOG_TAG:Ljava/lang/String;

    const-string v4, "handleResponseDeactivation. reponse is null"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 107
    :cond_0
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;

    .line 108
    .local v3, "responseManageConnectivity":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;
    if-eqz v3, :cond_2

    .line 109
    iget v4, v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->responseCode:I

    const/16 v5, 0x3e8

    if-ne v4, v5, :cond_1

    .line 110
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->LOG_TAG:Ljava/lang/String;

    const-string v5, "ResponseManageConnectivity content"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "messageId: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->messageId:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "responseCode: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->responseCode:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    const/4 v1, 0x1

    goto :goto_0

    .line 115
    :cond_1
    iget v0, v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->responseCode:I

    .line 121
    .end local v3    # "responseManageConnectivity":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;
    :cond_2
    :goto_0
    const/4 v8, 0x2

    const-string v5, "com.samsung.nsds.action.SIM_DEVICE_DEACTIVATED"

    const-string v7, "manageConnectivity"

    move-object v4, p0

    move v6, v1

    move v9, v0

    invoke-direct/range {v4 .. v9}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->sendBroadcast(Ljava/lang/String;ZLjava/lang/String;II)V

    .line 125
    const/4 v3, 0x0

    .line 126
    .local v3, "wasOAuthMode":Z
    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mContext:Landroid/content/Context;

    const-string v5, "oauth_mode_activation"

    invoke-static {v4, v5}, Lcom/sec/internal/ims/entitlement/util/SimSwapNSDSConfigHelper;->getConfigValue(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 127
    .local v4, "wasOAuth":Ljava/lang/String;
    if-eqz v4, :cond_3

    const-string v5, "oauth"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 128
    const/4 v3, 0x1

    .line 130
    :cond_3
    if-eqz v3, :cond_4

    .line 131
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->performAccountLogout()V

    goto :goto_1

    .line 133
    :cond_4
    const/4 v5, 0x2

    invoke-virtual {p0, v1, v2, v5, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 135
    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v10, -0x1

    const/4 v11, -0x1

    const-string v7, "com.samsung.nsds.action.ACCOUNT_LOGOUT_COMPLETED"

    move-object v6, p0

    invoke-direct/range {v6 .. v11}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->sendBroadcast(Ljava/lang/String;ZLjava/lang/String;II)V

    .line 138
    :goto_1
    return-void
.end method

.method private handleSimSwapFromDeactivatedState()V
    .locals 14

    .line 252
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleSimSwapFromDeactivatedState()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 261
    const-string v3, "com.samsung.nsds.action.SIM_DEVICE_DEACTIVATED"

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, -0x1

    const/4 v7, -0x1

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->sendBroadcast(Ljava/lang/String;ZLjava/lang/String;II)V

    .line 262
    const-string v9, "com.samsung.nsds.action.ACCOUNT_LOGOUT_COMPLETED"

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/4 v12, -0x1

    const/4 v13, -0x1

    move-object v8, p0

    invoke-direct/range {v8 .. v13}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->sendBroadcast(Ljava/lang/String;ZLjava/lang/String;II)V

    .line 263
    const/4 v0, -0x1

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2, v0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 264
    return-void
.end method

.method private logout()V
    .locals 4

    .line 271
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->LOG_TAG:Ljava/lang/String;

    const-string v1, "logout()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 272
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mContext:Landroid/content/Context;

    const-string v1, "oauth_session_cookie"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/entitlement/util/SimSwapNSDSConfigHelper;->getConfigValue(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 275
    .local v0, "sessionCookie":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mOAuthAuthentication:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mAccountLogoutListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/AccountLogoutListener;

    const-string v3, "https://account.t-mobile.com/oauth2/v1/signout"

    invoke-virtual {v1, v2, v3, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OAuthAuthentication;->performIAMLogout(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/AccountLogoutListener;Ljava/lang/String;Ljava/lang/String;)V

    .line 277
    return-void
.end method

.method private removeHuntGroup(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;J)V
    .locals 18
    .param p1, "lineDetail"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;
    .param p2, "localDeviceId"    # J

    .line 181
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mMsisdnsWaitingForHuntGroupResponse:Ljava/util/List;

    iget-object v3, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->msisdn:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 182
    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    .line 183
    .local v2, "callback":Landroid/os/Message;
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    move-object v9, v3

    .line 184
    .local v9, "bundle":Landroid/os/Bundle;
    iget-object v3, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->msisdn:Ljava/lang/String;

    const-string v4, "msisdn"

    invoke-virtual {v9, v4, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 185
    invoke-virtual {v2, v9}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 186
    new-instance v10, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;

    .line 187
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->getLooper()Landroid/os/Looper;

    move-result-object v4

    iget-object v5, v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mContext:Landroid/content/Context;

    iget-object v6, v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    iget-object v7, v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    move-object v3, v10

    move-object v8, v2

    invoke-direct/range {v3 .. v8}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;Landroid/os/Message;)V

    .line 191
    .local v10, "wsgRemoveHuntGroup":Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;
    iget-wide v3, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->lineId:J

    move-wide/from16 v5, p2

    invoke-direct {v0, v3, v4, v5, v6}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->getRequestHeaders(JJ)Ljava/util/Map;

    move-result-object v3

    .line 192
    .local v3, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v4, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->msisdn:Ljava/lang/String;

    .line 193
    .local v4, "msisdn":Ljava/lang/String;
    const-string v7, "+"

    invoke-virtual {v4, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 194
    const/4 v7, 0x1

    invoke-virtual {v4, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 196
    :cond_0
    iget-wide v11, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->lineId:J

    const/4 v14, 0x0

    iget-object v7, v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mContext:Landroid/content/Context;

    .line 197
    const-string/jumbo v8, "wsgRemoveHuntGroupUrl"

    invoke-static {v7, v8}, Lcom/sec/internal/ims/entitlement/util/SimSwapNSDSConfigHelper;->getConfigValue(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    iget-object v7, v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mContext:Landroid/content/Context;

    .line 198
    const-string v8, "NATIVE_MSISDN"

    invoke-static {v7, v8}, Lcom/sec/internal/ims/entitlement/util/SimSwapNSDSConfigHelper;->getConfigValue(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    .line 196
    move-object v13, v4

    move-object/from16 v17, v3

    invoke-virtual/range {v10 .. v17}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->removeHuntGroup(JLjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    .line 200
    return-void
.end method

.method private removeHuntGroupForActiveVirtualLines()V
    .locals 6

    .line 163
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mMsisdnsWaitingForHuntGroupResponse:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 164
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mContext:Landroid/content/Context;

    const-string v1, "oauth_mode_activation"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/entitlement/util/SimSwapNSDSConfigHelper;->getConfigValue(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 166
    .local v0, "oAuth":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 167
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->sendEmptyMessage(I)Z

    goto :goto_1

    .line 169
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getActiveVirtualLinesForSimSwap(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 170
    .local v1, "activeLineDetails":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;>;"
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-nez v3, :cond_1

    .line 171
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->sendEmptyMessage(I)Z

    goto :goto_1

    .line 173
    :cond_1
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;

    .line 174
    .local v3, "lineDetail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;
    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getDeviceId(Ljava/lang/String;)I

    move-result v4

    int-to-long v4, v4

    invoke-direct {p0, v3, v4, v5}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->removeHuntGroup(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;J)V

    .line 175
    .end local v3    # "lineDetail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;
    goto :goto_0

    .line 178
    .end local v1    # "activeLineDetails":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;>;"
    :cond_2
    :goto_1
    return-void
.end method

.method private sendBroadcast(Ljava/lang/String;ZLjava/lang/String;II)V
    .locals 4
    .param p1, "action"    # Ljava/lang/String;
    .param p2, "success"    # Z
    .param p3, "nsdsMethodName"    # Ljava/lang/String;
    .param p4, "operation"    # I
    .param p5, "nsdsErrorCode"    # I

    .line 281
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 282
    .local v0, "translatedErrorCodes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    if-nez p2, :cond_0

    if-eqz p3, :cond_0

    const/4 v1, -0x1

    if-eq p5, v1, :cond_0

    .line 283
    invoke-static {p3, p4, p5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSErrorTranslator;->translate(Ljava/lang/String;II)I

    move-result v1

    .line 284
    .local v1, "errorCode":I
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 290
    .end local v1    # "errorCode":I
    :cond_0
    const-string v1, "com.samsung.nsds.action.ACCOUNT_LOGOUT_COMPLETED"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 291
    const/16 v1, 0x960

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 293
    :cond_1
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 294
    .local v1, "intent":Landroid/content/Intent;
    const-string/jumbo v2, "request_status"

    invoke-virtual {v1, v2, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 295
    const-string v2, "error_codes"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putIntegerArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 296
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mContext:Landroid/content/Context;

    sget-object v3, Lcom/sec/ims/extensions/ContextExt;->CURRENT_OR_SELF:Landroid/os/UserHandle;

    invoke-static {v2, v1, v3}, Lcom/sec/internal/ims/config/ImsUtil;->sendBroadcast(Landroid/content/Context;Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 297
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 225
    iget v0, p1, Landroid/os/Message;->what:I

    if-eqz v0, :cond_4

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/16 v1, 0x6f

    if-eq v0, v1, :cond_0

    .line 243
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->LOG_TAG:Ljava/lang/String;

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

    .line 237
    :cond_0
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->handleResponseDeactivation(Landroid/os/Bundle;)V

    .line 238
    goto :goto_0

    .line 240
    :cond_1
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->logout()V

    .line 241
    goto :goto_0

    .line 230
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Remove hunt group resposne is received."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 231
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->handleRemoveHuntGroupResponse(Landroid/os/Message;)V

    .line 232
    goto :goto_0

    .line 227
    :cond_3
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->removeHuntGroupForActiveVirtualLines()V

    .line 228
    goto :goto_0

    .line 234
    :cond_4
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->deactivateDevice()V

    .line 235
    nop

    .line 245
    :goto_0
    return-void
.end method

.method public handleSimSwap(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/SimSwapCompletedListener;)V
    .locals 3
    .param p1, "simSwapCompletedListener"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/SimSwapCompletedListener;

    .line 85
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mSimSwapCompletedListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/SimSwapCompletedListener;

    .line 86
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleSimSwap...."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mContext:Landroid/content/Context;

    const-string v1, "device_state"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/entitlement/util/SimSwapNSDSConfigHelper;->getConfigValue(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 89
    .local v0, "deviceState":Ljava/lang/String;
    const-string v1, "activated"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 90
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleSimSwap device state was: activated, should deactivate"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->performSimDeviceDeactivation()V

    goto :goto_0

    .line 93
    :cond_0
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->handleSimSwapFromDeactivatedState()V

    .line 95
    :goto_0
    return-void
.end method

.method protected notifyNSDSFlowResponse(ZLjava/lang/String;II)V
    .locals 4
    .param p1, "success"    # Z
    .param p2, "nsdsMethodName"    # Ljava/lang/String;
    .param p3, "operation"    # I
    .param p4, "nsdsErrorCode"    # I

    .line 301
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyNSDSFlowResponse: success "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 303
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 304
    .local v0, "translatedErroCodes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    if-nez p1, :cond_0

    if-eqz p2, :cond_0

    const/4 v1, -0x1

    if-eq p4, v1, :cond_0

    .line 305
    invoke-static {p2, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSErrorTranslator;->translate(Ljava/lang/String;II)I

    move-result v1

    .line 306
    .local v1, "errorCode":I
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 310
    .end local v1    # "errorCode":I
    :cond_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.samsung.nsds.action.SIM_SWAP_COMPLETED"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 311
    .local v1, "intent":Landroid/content/Intent;
    const-string/jumbo v2, "request_status"

    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 312
    const-string v2, "error_codes"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putIntegerArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 313
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mContext:Landroid/content/Context;

    sget-object v3, Lcom/sec/ims/extensions/ContextExt;->CURRENT_OR_SELF:Landroid/os/UserHandle;

    invoke-static {v2, v1, v3}, Lcom/sec/internal/ims/config/ImsUtil;->sendBroadcast(Landroid/content/Context;Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 315
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->mSimSwapCompletedListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/SimSwapCompletedListener;

    if-eqz v2, :cond_1

    .line 316
    invoke-interface {v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/SimSwapCompletedListener;->onSimSwapCompleted()V

    .line 318
    :cond_1
    return-void
.end method

.method public performAccountLogout()V
    .locals 1

    .line 267
    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->sendEmptyMessage(I)Z

    .line 268
    return-void
.end method

.method public performSimDeviceDeactivation()V
    .locals 1

    .line 98
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSimSwapFlow;->sendEmptyMessage(I)Z

    .line 99
    return-void
.end method

.method protected queueOperation(ILandroid/os/Bundle;)V
    .locals 0
    .param p1, "nextOperation"    # I
    .param p2, "dataMap"    # Landroid/os/Bundle;

    .line 322
    return-void
.end method
