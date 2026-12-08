.class public Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;
.super Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase;
.source "TmoVoWiFiSubscriptionRemovedByCare.java"


# static fields
.field private static final DEACTIVATE_LINE:I = 0x4

.field public static final GET_AVAILABLE_MSISDNS:I = 0x1

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final REMOVE_HUNT_GROUP:I = 0x2

.field private static final REMOVE_HUNT_GROUP_RESPONSE:I = 0x3


# instance fields
.field private mLineId:J

.field private mRemoveLineAfterDeactivation:Z

.field private mVirtualMsisdn:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 32
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;)V
    .locals 0
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "baseFlowImpl"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;
    .param p4, "databaseHelper"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    .line 44
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;)V

    .line 46
    return-void
.end method

.method private deactivateLine()V
    .locals 11

    .line 70
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "deactivate Line:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mVirtualMsisdn:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-wide v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mLineId:J

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    .line 72
    invoke-virtual {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getServiceInstanceForLocalDevice(JLjava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;

    move-result-object v0

    .line 73
    .local v0, "serviceInstance":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;
    if-eqz v0, :cond_1

    iget-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;->serviceInstanceId:Ljava/lang/String;

    if-nez v1, :cond_0

    goto :goto_0

    .line 81
    :cond_0
    const-string/jumbo v1, "vowifi"

    .line 83
    .local v1, "serviceName":Ljava/lang/String;
    new-instance v10, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ServiceDeactivation;

    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->getLooper()Landroid/os/Looper;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    new-instance v6, Landroid/os/Messenger;

    invoke-direct {v6, p0}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    iget-object v8, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mUserAgent:Ljava/lang/String;

    iget-object v9, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mImeiForUA:Ljava/lang/String;

    const-string v7, "1.0"

    move-object v2, v10

    invoke-direct/range {v2 .. v9}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ServiceDeactivation;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Landroid/os/Messenger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 85
    .local v2, "serviceDeactivation":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ServiceDeactivation;
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;->serviceInstanceId:Ljava/lang/String;

    const/4 v4, 0x1

    invoke-virtual {v2, v1, v3, v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ServiceDeactivation;->deactivateService(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 87
    return-void

    .line 75
    .end local v1    # "serviceName":Ljava/lang/String;
    .end local v2    # "serviceDeactivation":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ServiceDeactivation;
    :cond_1
    :goto_0
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->LOG_TAG:Ljava/lang/String;

    const-string v2, "!!!!!Should not have come here. Line is not activated yet!!!!!"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, -0x1

    const-string v4, "manageService"

    invoke-virtual {p0, v1, v4, v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 78
    return-void
.end method

.method private getAvailableMsisdns()V
    .locals 9

    .line 60
    new-instance v8, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/RetrieveAvailableMSISDNs;

    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->getLooper()Landroid/os/Looper;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    new-instance v4, Landroid/os/Messenger;

    invoke-direct {v4, p0}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    iget-object v6, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mUserAgent:Ljava/lang/String;

    iget-object v7, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mImeiForUA:Ljava/lang/String;

    const-string v5, "1.0"

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/RetrieveAvailableMSISDNs;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Landroid/os/Messenger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    .local v0, "availableMSISDNRetrieval":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/RetrieveAvailableMSISDNs;
    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/RetrieveAvailableMSISDNs;->retriveAvailableMSISDNs(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 63
    return-void
.end method

.method private handleDeactivteServiceResponse(Landroid/os/Bundle;)V
    .locals 4
    .param p1, "bundleNSDSResponses"    # Landroid/os/Bundle;

    .line 96
    if-nez p1, :cond_0

    .line 97
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->LOG_TAG:Ljava/lang/String;

    const-string v1, "deactivte ServiceResponse is NULL"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->LOG_TAG:Ljava/lang/String;

    const-string v1, "deactivating the line in db and broadcasting line de-activation"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    iget-wide v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mLineId:J

    invoke-virtual {v0, v1, v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->deactivateLine(Ljava/lang/String;J)V

    .line 103
    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, -0x1

    invoke-virtual {p0, v0, v1, v2, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 105
    return-void
.end method

.method private processRegisteredMsisdnResponse(Landroid/os/Bundle;)V
    .locals 3
    .param p1, "bundleNSDSResponses"    # Landroid/os/Bundle;

    .line 136
    const-string v0, "ResponseRegisteredMSISDN is NULL"

    if-nez p1, :cond_0

    .line 137
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->LOG_TAG:Ljava/lang/String;

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 139
    :cond_0
    const-string/jumbo v1, "registeredMSISDN"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredMSISDN;

    .line 140
    .local v1, "responseRegisteredMsisdn":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredMSISDN;
    if-eqz v1, :cond_1

    .line 141
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->shouldRemoveLineAfterDeactivation(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredMSISDN;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mRemoveLineAfterDeactivation:Z

    goto :goto_0

    .line 143
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->LOG_TAG:Ljava/lang/String;

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 146
    .end local v1    # "responseRegisteredMsisdn":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredMSISDN;
    :goto_0
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->startLineDeactivation()V

    .line 147
    return-void
.end method

.method private processRemoveHuntGroupResponse(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;)V
    .locals 2
    .param p1, "huntGroupResponse"    # Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;

    .line 122
    if-eqz p1, :cond_2

    .line 123
    iget v0, p1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;->responseCode:I

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_0

    .line 124
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Remove Hunt group success"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 125
    :cond_0
    iget v0, p1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;->responseCode:I

    const/16 v1, 0x19c

    if-ne v0, v1, :cond_1

    .line 127
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->removeHuntGroup(Z)V

    goto :goto_0

    .line 129
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Remove Hunt group failed"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    :cond_2
    :goto_0
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->sendMessage(Landroid/os/Message;)Z

    .line 133
    return-void
.end method

.method private removeHuntGroup(Z)V
    .locals 11
    .param p1, "authenticateWithSMSCode"    # Z

    .line 108
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mVirtualMsisdn:Ljava/lang/String;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getLineIdOnDevice(Ljava/lang/String;Ljava/lang/String;I)J

    move-result-wide v0

    .line 109
    .local v0, "lineId":J
    const-wide/16 v4, 0x0

    cmp-long v2, v0, v4

    if-gez v2, :cond_0

    .line 110
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "removeHuntGroup: ignore. line could have been removed from refreshDeviceInfo"

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    const/4 v2, 0x0

    const/4 v4, -0x1

    invoke-virtual {p0, v3, v2, v4, v4}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 113
    return-void

    .line 115
    :cond_0
    new-instance v2, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;

    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->getLooper()Landroid/os/Looper;

    move-result-object v6

    iget-object v7, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mContext:Landroid/content/Context;

    iget-object v8, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    iget-object v9, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    const/4 v3, 0x3

    .line 116
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->obtainMessage(I)Landroid/os/Message;

    move-result-object v10

    move-object v5, v2

    invoke-direct/range {v5 .. v10}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;Landroid/os/Message;)V

    .line 117
    .local v2, "wsgRemoveHuntGroup":Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mVirtualMsisdn:Ljava/lang/String;

    invoke-virtual {v2, v0, v1, v3, p1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->removeHuntGroup(JLjava/lang/String;Z)V

    .line 118
    return-void
.end method

.method private startLineDeactivation()V
    .locals 1

    .line 66
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->sendEmptyMessage(I)Z

    .line 67
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 165
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_5

    const/4 v1, 0x2

    if-eq v0, v1, :cond_4

    const/4 v1, 0x3

    if-eq v0, v1, :cond_3

    const/4 v1, 0x4

    if-eq v0, v1, :cond_2

    const/16 v1, 0x6b

    if-eq v0, v1, :cond_1

    const/16 v1, 0x74

    if-eq v0, v1, :cond_0

    .line 185
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->LOG_TAG:Ljava/lang/String;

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

    .line 170
    :cond_0
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->processRegisteredMsisdnResponse(Landroid/os/Bundle;)V

    .line 171
    goto :goto_0

    .line 182
    :cond_1
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->handleDeactivteServiceResponse(Landroid/os/Bundle;)V

    .line 183
    goto :goto_0

    .line 179
    :cond_2
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->deactivateLine()V

    .line 180
    goto :goto_0

    .line 176
    :cond_3
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->processRemoveHuntGroupResponse(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;)V

    .line 177
    goto :goto_0

    .line 173
    :cond_4
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->removeHuntGroup(Z)V

    .line 174
    goto :goto_0

    .line 167
    :cond_5
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->getAvailableMsisdns()V

    .line 168
    nop

    .line 187
    :goto_0
    return-void
.end method

.method protected notifyNSDSFlowResponse(ZLjava/lang/String;II)V
    .locals 5
    .param p1, "success"    # Z
    .param p2, "nsdsMethodName"    # Ljava/lang/String;
    .param p3, "operation"    # I
    .param p4, "nsdsErrorCode"    # I

    .line 191
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyNSDSFlowResponse: success "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 195
    .local v0, "translatedErroCodes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-boolean v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mRemoveLineAfterDeactivation:Z

    if-eqz v1, :cond_0

    .line 196
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "removing line after deactivtation:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mVirtualMsisdn:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 197
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v2

    iget-wide v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mLineId:J

    invoke-virtual {v1, v2, v3, v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->deleteLineAndServices(Ljava/lang/String;J)V

    .line 198
    const/16 v1, 0xa8c

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 202
    :cond_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.samsung.nsds.action.LINE_DEACTIVATED"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 203
    .local v1, "intent":Landroid/content/Intent;
    const-string/jumbo v2, "request_status"

    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 204
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mVirtualMsisdn:Ljava/lang/String;

    const-string v3, "line_msisdn"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 205
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mVirtualMsisdn:Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/sec/internal/ims/entitlement/util/LineNameHelper;->getLineNameFromDB(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "line_name"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 206
    const-string v2, "error_codes"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putIntegerArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 207
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mContext:Landroid/content/Context;

    sget-object v3, Lcom/sec/ims/extensions/ContextExt;->CURRENT_OR_SELF:Landroid/os/UserHandle;

    invoke-static {v2, v1, v3}, Lcom/sec/internal/ims/config/ImsUtil;->sendBroadcast(Landroid/content/Context;Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 208
    return-void
.end method

.method protected queueOperation(ILandroid/os/Bundle;)V
    .locals 0
    .param p1, "nextOperation"    # I
    .param p2, "dataMap"    # Landroid/os/Bundle;

    .line 212
    return-void
.end method

.method public removeSubscription(JLjava/lang/String;)V
    .locals 3
    .param p1, "lineId"    # J
    .param p3, "msisdn"    # Ljava/lang/String;

    .line 49
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "remove subscription for msisdn:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    if-eqz p3, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getNativeMsisdn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 51
    iput-wide p1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mLineId:J

    .line 52
    iput-object p3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mVirtualMsisdn:Ljava/lang/String;

    .line 53
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->sendEmptyMessage(I)Z

    goto :goto_0

    .line 55
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Ignore removing subscription for native line"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    :goto_0
    return-void
.end method

.method public shouldRemoveLineAfterDeactivation(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredMSISDN;)Z
    .locals 4
    .param p1, "responseRegisteredMsisdns"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredMSISDN;

    .line 155
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 156
    .local v0, "incomingMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v1, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredMSISDN;->registeredMSISDNs:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;

    .line 157
    .local v2, "registeredMsisdn":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;
    iget-object v3, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;->msisdn:Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 158
    .end local v2    # "registeredMsisdn":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RegisteredMSISDN;
    goto :goto_0

    .line 160
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoVoWiFiSubscriptionRemovedByCare;->mVirtualMsisdn:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    return v1
.end method
