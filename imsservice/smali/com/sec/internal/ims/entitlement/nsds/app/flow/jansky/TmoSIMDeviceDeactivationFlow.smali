.class public Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;
.super Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase;
.source "TmoSIMDeviceDeactivationFlow.java"

# interfaces
.implements Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/ISIMDeviceDeactivation;


# static fields
.field private static final DEACTIVATE_DEVICE:I = 0x0

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final REMOVE_HUNT_GROUP:I = 0x1

.field private static final REMOVE_HUNT_GROUP_RESPONSE:I = 0x2


# instance fields
.field private mForcedDueToAuthFailure:Z

.field private mMessenger:Landroid/os/Messenger;

.field private mMsisdnsWaitingForHuntGroupResponse:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 34
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;Landroid/os/Messenger;)V
    .locals 1
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "baseFlowImpl"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;
    .param p4, "databaseHelper"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .param p5, "messenger"    # Landroid/os/Messenger;

    .line 52
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;)V

    .line 40
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->mForcedDueToAuthFailure:Z

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->mMsisdnsWaitingForHuntGroupResponse:Ljava/util/List;

    .line 53
    iput-object p5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->mMessenger:Landroid/os/Messenger;

    .line 54
    return-void
.end method

.method private handleRemvoeHuntGroupResponse(Landroid/os/Message;)V
    .locals 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 152
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    .line 153
    .local v0, "bundle":Landroid/os/Bundle;
    const-string v1, "msisdn"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 154
    .local v1, "msisdn":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->mMsisdnsWaitingForHuntGroupResponse:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 155
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Msisdns waiting for response"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->mMsisdnsWaitingForHuntGroupResponse:Ljava/util/List;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->mMsisdnsWaitingForHuntGroupResponse:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_0

    .line 157
    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->sendEmptyMessage(I)Z

    .line 159
    :cond_0
    return-void
.end method

.method private handleResponseDeactivation(Landroid/os/Bundle;)V
    .locals 7
    .param p1, "bundleNSDSResponses"    # Landroid/os/Bundle;

    .line 68
    const/4 v0, -0x1

    .line 69
    .local v0, "nsdsErrorCode":I
    const/4 v1, 0x0

    .line 70
    .local v1, "flowSuccess":Z
    const-string v2, "manageConnectivity"

    if-nez p1, :cond_0

    .line 71
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->LOG_TAG:Ljava/lang/String;

    const-string v4, "handleRefreshDeviceResponse. reponse is null"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 73
    :cond_0
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;

    .line 74
    .local v3, "responseManageConnectivity":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;
    if-eqz v3, :cond_2

    .line 75
    iget v4, v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->responseCode:I

    const/16 v5, 0x3e8

    if-ne v4, v5, :cond_1

    .line 76
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->LOG_TAG:Ljava/lang/String;

    const-string v5, "ResponseManageConnectivity content"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "messageId: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->messageId:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "responseCode: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->responseCode:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    const/4 v1, 0x1

    goto :goto_0

    .line 81
    :cond_1
    iget v0, v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->responseCode:I

    .line 85
    .end local v3    # "responseManageConnectivity":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;
    :cond_2
    :goto_0
    const/4 v3, 0x2

    invoke-virtual {p0, v1, v2, v3, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 87
    return-void
.end method

.method private performDeactivation()V
    .locals 11

    .line 90
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    .line 91
    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->isDeviceInOAuthMode(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    .line 93
    .local v0, "isOAuthMode":Z
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "performDeactivation: OAuth mode "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    new-instance v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/DeviceDeactivation;

    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->getLooper()Landroid/os/Looper;

    move-result-object v4

    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->mContext:Landroid/content/Context;

    iget-object v6, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    new-instance v7, Landroid/os/Messenger;

    invoke-direct {v7, p0}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    iget-object v9, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->mUserAgent:Ljava/lang/String;

    iget-object v10, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->mImeiForUA:Ljava/lang/String;

    const-string v8, "1.0"

    move-object v3, v1

    invoke-direct/range {v3 .. v10}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/DeviceDeactivation;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Landroid/os/Messenger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    .local v1, "deviceDeactivation":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/DeviceDeactivation;
    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/DeviceDeactivation;->deactivateDevice(Ljava/lang/String;Z)V

    .line 98
    return-void
.end method

.method private removeHuntGroup(JLjava/lang/String;)V
    .locals 9
    .param p1, "lineId"    # J
    .param p3, "msisdn"    # Ljava/lang/String;

    .line 141
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->mMsisdnsWaitingForHuntGroupResponse:Ljava/util/List;

    invoke-interface {v0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 142
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 143
    .local v0, "callback":Landroid/os/Message;
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    move-object v7, v1

    .line 144
    .local v7, "bundle":Landroid/os/Bundle;
    const-string v1, "msisdn"

    invoke-virtual {v7, v1, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 145
    invoke-virtual {v0, v7}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 146
    new-instance v8, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;

    .line 147
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->getLooper()Landroid/os/Looper;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    move-object v1, v8

    move-object v6, v0

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;Landroid/os/Message;)V

    .line 148
    .local v1, "wsgRemoveHuntGroup":Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;
    const/4 v2, 0x0

    invoke-virtual {v1, p1, p2, p3, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->removeHuntGroup(JLjava/lang/String;Z)V

    .line 149
    return-void
.end method

.method private removeHuntGroupForActiveVirtualLines()V
    .locals 6

    .line 128
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->mMsisdnsWaitingForHuntGroupResponse:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 129
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    .line 130
    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    .line 129
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getActiveVirtualLines(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 131
    .local v0, "activeVirtualLineDetails":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;>;"
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_0

    .line 132
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->sendEmptyMessage(I)Z

    goto :goto_1

    .line 134
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;

    .line 135
    .local v2, "lineDetail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;
    iget-wide v3, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->lineId:J

    iget-object v5, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->msisdn:Ljava/lang/String;

    invoke-direct {p0, v3, v4, v5}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->removeHuntGroup(JLjava/lang/String;)V

    .line 136
    .end local v2    # "lineDetail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;
    goto :goto_0

    .line 138
    :cond_1
    :goto_1
    return-void
.end method

.method private resetDeviceStatus()V
    .locals 6

    .line 101
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->isDeviceInOAuthMode(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 103
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    .line 104
    .local v0, "msg":Landroid/os/Message;
    const/4 v1, 0x5

    iput v1, v0, Landroid/os/Message;->what:I

    .line 105
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 106
    .local v1, "data":Landroid/os/Bundle;
    iget-boolean v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->mForcedDueToAuthFailure:Z

    const-string v3, "force_due_to_auth_failure"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 107
    invoke-virtual {v0, v1}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 109
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->mMessenger:Landroid/os/Messenger;

    invoke-virtual {v2, v0}, Landroid/os/Messenger;->send(Landroid/os/Message;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 113
    goto :goto_0

    .line 110
    :catch_0
    move-exception v2

    .line 111
    .local v2, "re":Landroid/os/RemoteException;
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Could not notify NSDSMultiSimService to logout:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/os/RemoteException;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 112
    invoke-virtual {v2}, Landroid/os/RemoteException;->printStackTrace()V

    .line 114
    .end local v0    # "msg":Landroid/os/Message;
    .end local v1    # "data":Landroid/os/Bundle;
    .end local v2    # "re":Landroid/os/RemoteException;
    :goto_0
    goto :goto_1

    .line 115
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "device_state"

    const-string v3, "deactivated"

    invoke-static {v0, v1, v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->save(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    .line 119
    .local v0, "deviceUid":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getActiveAccountId(Ljava/lang/String;)J

    move-result-wide v1

    .line 122
    .local v1, "accountId":J
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    invoke-virtual {v3, v1, v2, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->disableActiveAccount(JLjava/lang/String;)V

    .line 124
    .end local v0    # "deviceUid":Ljava/lang/String;
    .end local v1    # "accountId":J
    :goto_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->mForcedDueToAuthFailure:Z

    .line 125
    return-void
.end method


# virtual methods
.method public deactivateDevice(Z)V
    .locals 3
    .param p1, "forcedDueToAuthFailure"    # Z

    .line 58
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->isDeviceActivated(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 59
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "requestSimDeviceDeactivation: not activated"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    const/4 v0, 0x0

    const/4 v2, -0x1

    invoke-virtual {p0, v1, v0, v2, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 61
    return-void

    .line 63
    :cond_0
    iput-boolean p1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->mForcedDueToAuthFailure:Z

    .line 64
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->sendEmptyMessage(I)Z

    .line 65
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 164
    iget v0, p1, Landroid/os/Message;->what:I

    if-eqz v0, :cond_3

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/16 v1, 0x6f

    if-eq v0, v1, :cond_0

    .line 179
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->LOG_TAG:Ljava/lang/String;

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

    .line 176
    :cond_0
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->handleResponseDeactivation(Landroid/os/Bundle;)V

    .line 177
    goto :goto_0

    .line 169
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Remove hunt group resposne is received."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 170
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->handleRemvoeHuntGroupResponse(Landroid/os/Message;)V

    .line 171
    goto :goto_0

    .line 166
    :cond_2
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->removeHuntGroupForActiveVirtualLines()V

    .line 167
    goto :goto_0

    .line 173
    :cond_3
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->performDeactivation()V

    .line 174
    nop

    .line 181
    :goto_0
    return-void
.end method

.method protected notifyNSDSFlowResponse(ZLjava/lang/String;II)V
    .locals 4
    .param p1, "success"    # Z
    .param p2, "nsdsMethodName"    # Ljava/lang/String;
    .param p3, "operation"    # I
    .param p4, "nsdsErrorCode"    # I

    .line 185
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyNSDSFlowResponse: success "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 187
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->resetDeviceStatus()V

    .line 189
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 190
    .local v0, "translatedErroCodes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    if-nez p1, :cond_0

    if-eqz p2, :cond_0

    const/4 v1, -0x1

    if-eq p4, v1, :cond_0

    .line 191
    invoke-static {p2, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSErrorTranslator;->translate(Ljava/lang/String;II)I

    move-result v1

    .line 192
    .local v1, "errorCode":I
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 195
    .end local v1    # "errorCode":I
    :cond_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.samsung.nsds.action.SIM_DEVICE_DEACTIVATED"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 196
    .local v1, "intent":Landroid/content/Intent;
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v2

    const-string v3, "com.sec.vsim.ericssonnsds.SIM_SLOT_IDX"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 197
    const-string/jumbo v2, "request_status"

    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 198
    const-string v2, "error_codes"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putIntegerArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 199
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/TmoSIMDeviceDeactivationFlow;->mContext:Landroid/content/Context;

    sget-object v3, Lcom/sec/ims/extensions/ContextExt;->CURRENT_OR_SELF:Landroid/os/UserHandle;

    invoke-static {v2, v1, v3}, Lcom/sec/internal/ims/config/ImsUtil;->sendBroadcast(Landroid/content/Context;Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 200
    return-void
.end method

.method protected queueOperation(ILandroid/os/Bundle;)V
    .locals 0
    .param p1, "nextOperation"    # I
    .param p2, "dataMap"    # Landroid/os/Bundle;

    .line 204
    return-void
.end method
