.class public Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;
.super Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase;
.source "VirtualLineDeactivation.java"


# static fields
.field private static final DEACTIVATE_LINE:I = 0x3

.field private static final FLOW_START:I = 0x64

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final REMOVE_HUNT_GROUP:I = 0x1

.field private static final REMOVE_HUNT_GROUP_RESPONSE:I = 0x2


# instance fields
.field private mForcedDonotNotify:Z

.field private mLineActivationChangeListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/LineActivationChangeListener;

.field private mLineId:J

.field private mVirtualMsisdn:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 36
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;

    .line 37
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->LOG_TAG:Ljava/lang/String;

    .line 36
    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;)V
    .locals 0
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "baseFlowImpl"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;
    .param p4, "databaseHelper"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    .line 56
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;)V

    .line 58
    return-void
.end method

.method private deactivateLine()V
    .locals 12

    .line 86
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-wide v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->mLineId:J

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    .line 87
    invoke-virtual {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getServiceInstanceForLocalDevice(JLjava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;

    move-result-object v0

    .line 88
    .local v0, "serviceInstance":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;
    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object v2, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;->serviceInstanceId:Ljava/lang/String;

    if-nez v2, :cond_0

    goto :goto_0

    .line 97
    :cond_0
    const-string/jumbo v2, "vowifi"

    .line 99
    .local v2, "serviceName":Ljava/lang/String;
    new-instance v11, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ServiceDeactivation;

    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->getLooper()Landroid/os/Looper;

    move-result-object v4

    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->mContext:Landroid/content/Context;

    iget-object v6, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    new-instance v7, Landroid/os/Messenger;

    invoke-direct {v7, p0}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    iget-object v9, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->mUserAgent:Ljava/lang/String;

    iget-object v10, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->mImeiForUA:Ljava/lang/String;

    const-string v8, "1.0"

    move-object v3, v11

    invoke-direct/range {v3 .. v10}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ServiceDeactivation;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Landroid/os/Messenger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    .local v3, "serviceDeactivation":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ServiceDeactivation;
    iget-object v4, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ServiceInstanceDetail;->serviceInstanceId:Ljava/lang/String;

    invoke-virtual {v3, v2, v4, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ServiceDeactivation;->deactivateService(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 103
    return-void

    .line 90
    .end local v2    # "serviceName":Ljava/lang/String;
    .end local v3    # "serviceDeactivation":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ServiceDeactivation;
    :cond_1
    :goto_0
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->LOG_TAG:Ljava/lang/String;

    const-string v3, "!!!!!Should not have come here. Line is not activated yes!!!!!"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 92
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-wide v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->mLineId:J

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v4, v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->updateLineStatus(JI)V

    .line 93
    const/4 v2, 0x2

    const/4 v3, -0x1

    const-string v4, "manageService"

    invoke-virtual {p0, v1, v4, v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 94
    return-void
.end method

.method private handleDeactivteServiceResponse(Landroid/os/Bundle;)V
    .locals 7
    .param p1, "bundleNSDSResponses"    # Landroid/os/Bundle;

    .line 106
    const/4 v0, -0x1

    const-string v1, "manageService"

    const/4 v2, 0x0

    if-nez p1, :cond_0

    .line 107
    invoke-virtual {p0, v2, v1, v2, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 108
    return-void

    .line 111
    :cond_0
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;

    .line 112
    .local v3, "responseManageService":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;
    const/4 v4, -0x1

    .line 113
    .local v4, "nsdsErrorCode":I
    if-eqz v3, :cond_1

    iget v5, v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;->responseCode:I

    const/16 v6, 0x3e8

    if-ne v5, v6, :cond_1

    .line 114
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->mContext:Landroid/content/Context;

    invoke-static {v5, v2}, Lcom/sec/internal/ims/entitlement/util/DeviceIdHelper;->getDeviceId(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    iget-wide v5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->mLineId:J

    invoke-virtual {v1, v2, v5, v6}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->deactivateLine(Ljava/lang/String;J)V

    .line 116
    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2, v0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    goto :goto_1

    .line 118
    :cond_1
    if-eqz v3, :cond_2

    .line 119
    iget v4, v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;->responseCode:I

    goto :goto_0

    .line 121
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->LOG_TAG:Ljava/lang/String;

    const-string v5, "ResponseManageService is NULL"

    invoke-static {v0, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    :goto_0
    const/4 v0, 0x2

    invoke-virtual {p0, v2, v1, v0, v4}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->notifyNSDSFlowResponse(ZLjava/lang/String;II)V

    .line 125
    :goto_1
    return-void
.end method

.method private processRemoveHuntGroupResponse(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;)V
    .locals 2
    .param p1, "huntGroupResponse"    # Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;

    .line 135
    if-eqz p1, :cond_2

    .line 136
    iget v0, p1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;->responseCode:I

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_0

    .line 137
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Remove Hunt group success"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 138
    :cond_0
    iget v0, p1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;->responseCode:I

    const/16 v1, 0x19c

    if-ne v0, v1, :cond_1

    .line 140
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->removeHuntGroup(Z)V

    goto :goto_0

    .line 142
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Remove Hunt group failed"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 145
    :cond_2
    :goto_0
    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->sendMessage(Landroid/os/Message;)Z

    .line 146
    return-void
.end method

.method private removeHuntGroup(Z)V
    .locals 7
    .param p1, "authenticateWithSMSCode"    # Z

    .line 128
    new-instance v6, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;

    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->getLooper()Landroid/os/Looper;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    .line 129
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->obtainMessage(I)Landroid/os/Message;

    move-result-object v5

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;Landroid/os/Message;)V

    .line 130
    .local v0, "wsgRemoveHuntGroup":Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;
    iget-wide v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->mLineId:J

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->mVirtualMsisdn:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3, p1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/WSGRemoveHuntGroup;->removeHuntGroup(JLjava/lang/String;Z)V

    .line 131
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 150
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_4

    const/4 v1, 0x2

    if-eq v0, v1, :cond_3

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    const/16 v1, 0x64

    if-eq v0, v1, :cond_1

    const/16 v2, 0x6b

    if-eq v0, v2, :cond_0

    .line 169
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->LOG_TAG:Ljava/lang/String;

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

    .line 164
    :cond_0
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->removeMessages(I)V

    .line 165
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Flow completed"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->handleDeactivteServiceResponse(Landroid/os/Bundle;)V

    .line 167
    goto :goto_0

    .line 152
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Flow has started"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    goto :goto_0

    .line 161
    :cond_2
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->deactivateLine()V

    .line 162
    goto :goto_0

    .line 158
    :cond_3
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->processRemoveHuntGroupResponse(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;)V

    .line 159
    goto :goto_0

    .line 155
    :cond_4
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->removeHuntGroup(Z)V

    .line 156
    nop

    .line 171
    :goto_0
    return-void
.end method

.method protected notifyNSDSFlowResponse(ZLjava/lang/String;II)V
    .locals 8
    .param p1, "success"    # Z
    .param p2, "nsdsMethodName"    # Ljava/lang/String;
    .param p3, "operation"    # I
    .param p4, "nsdsErrorCode"    # I

    .line 175
    iget-boolean v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->mForcedDonotNotify:Z

    if-eqz v0, :cond_1

    .line 176
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyNSDSFlowResponse: forcedDonotNotify, success "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 177
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->mLineActivationChangeListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/LineActivationChangeListener;

    if-eqz v2, :cond_0

    .line 178
    iget-wide v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->mLineId:J

    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->mVirtualMsisdn:Ljava/lang/String;

    const/4 v6, 0x1

    move v7, p1

    invoke-interface/range {v2 .. v7}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/LineActivationChangeListener;->lineStatusChanged(JLjava/lang/String;IZ)V

    .line 180
    :cond_0
    return-void

    .line 182
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 183
    .local v0, "translatedErroCodes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    if-nez p1, :cond_2

    if-eqz p2, :cond_2

    const/4 v1, -0x1

    if-eq p4, v1, :cond_2

    .line 184
    invoke-static {p2, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSErrorTranslator;->translate(Ljava/lang/String;II)I

    move-result v1

    .line 185
    .local v1, "errorCode":I
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 189
    .end local v1    # "errorCode":I
    :cond_2
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.samsung.nsds.action.LINE_DEACTIVATED"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 190
    .local v1, "intent":Landroid/content/Intent;
    const-string/jumbo v2, "request_status"

    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 191
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->mVirtualMsisdn:Ljava/lang/String;

    const-string v3, "line_msisdn"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 192
    const-string v2, "error_codes"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putIntegerArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 193
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->mContext:Landroid/content/Context;

    sget-object v3, Lcom/sec/ims/extensions/ContextExt;->CURRENT_OR_SELF:Landroid/os/UserHandle;

    invoke-static {v2, v1, v3}, Lcom/sec/internal/ims/config/ImsUtil;->sendBroadcast(Landroid/content/Context;Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 194
    return-void
.end method

.method protected queueOperation(ILandroid/os/Bundle;)V
    .locals 0
    .param p1, "nextOperation"    # I
    .param p2, "dataMap"    # Landroid/os/Bundle;

    .line 198
    return-void
.end method

.method public startLineDeactivation(JLjava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/LineActivationChangeListener;)V
    .locals 1
    .param p1, "lineId"    # J
    .param p3, "msisdn"    # Ljava/lang/String;
    .param p4, "callback"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/LineActivationChangeListener;

    .line 62
    iput-wide p1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->mLineId:J

    .line 63
    iput-object p3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->mVirtualMsisdn:Ljava/lang/String;

    .line 64
    iput-object p4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->mLineActivationChangeListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/LineActivationChangeListener;

    .line 65
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->mForcedDonotNotify:Z

    .line 66
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->sendEmptyMessage(I)Z

    .line 67
    return-void
.end method

.method public startLineDeactivation(JLjava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/LineActivationChangeListener;Z)V
    .locals 3
    .param p1, "lineId"    # J
    .param p3, "msisdn"    # Ljava/lang/String;
    .param p4, "callback"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/LineActivationChangeListener;
    .param p5, "forcedDonotNotify"    # Z

    .line 70
    const/16 v0, 0x64

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->hasMessages(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 71
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "ongoing deactivation for msisdn:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->mVirtualMsisdn:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " Ignore new: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " one till it is done"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    return-void

    .line 75
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->LOG_TAG:Ljava/lang/String;

    const-string v2, "There is no ongoing activation "

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 76
    const-wide/16 v1, 0x258

    invoke-virtual {p0, v0, v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->sendEmptyMessageDelayed(IJ)Z

    .line 78
    iput-wide p1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->mLineId:J

    .line 79
    iput-object p3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->mVirtualMsisdn:Ljava/lang/String;

    .line 80
    iput-object p4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->mLineActivationChangeListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/LineActivationChangeListener;

    .line 81
    iput-boolean p5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->mForcedDonotNotify:Z

    .line 82
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->sendEmptyMessage(I)Z

    .line 83
    return-void
.end method
