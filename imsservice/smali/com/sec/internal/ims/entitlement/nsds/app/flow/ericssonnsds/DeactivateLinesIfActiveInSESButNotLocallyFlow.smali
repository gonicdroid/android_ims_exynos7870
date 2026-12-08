.class public Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;
.super Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase;
.source "DeactivateLinesIfActiveInSESButNotLocallyFlow.java"


# static fields
.field private static final DEACTIVATE_LINES_IF_NECESSARY:I

.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private mCallback:Landroid/os/Message;

.field private mMsisdnIdsMapWaitingForResponse:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private mResponseRegisteredDevices:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 40
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;)V
    .locals 1
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "baseFlowImpl"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;
    .param p4, "databaseHelper"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;
    .param p5, "responseRegisteredDevices"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;

    .line 49
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;)V

    .line 45
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->mMsisdnIdsMapWaitingForResponse:Ljava/util/Map;

    .line 50
    iput-object p5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->mResponseRegisteredDevices:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;

    .line 51
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 39
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;

    .line 39
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->mMsisdnIdsMapWaitingForResponse:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;)Landroid/os/Message;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;

    .line 39
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->mCallback:Landroid/os/Message;

    return-object v0
.end method

.method private deactivateLine(J)V
    .locals 7
    .param p1, "lineId"    # J

    .line 117
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, p1, p2, v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getLineDetail(JLjava/lang/String;Z)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;

    move-result-object v0

    .line 118
    .local v0, "lineDetail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;
    new-instance v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;

    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->getLooper()Landroid/os/Looper;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;)V

    .line 120
    .local v1, "virtualLineDeactivation":Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;
    if-nez v0, :cond_0

    .line 121
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "deactivateLine failed: lineId:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 122
    return-void

    .line 125
    :cond_0
    iget-object v4, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->msisdn:Ljava/lang/String;

    new-instance v5, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow$1;

    invoke-direct {v5, p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow$1;-><init>(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;)V

    const/4 v6, 0x1

    move-wide v2, p1

    invoke-virtual/range {v1 .. v6}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/VirtualLineDeactivation;->startLineDeactivation(JLjava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/LineActivationChangeListener;Z)V

    .line 139
    return-void
.end method

.method private deactivateLinesIfStatusNotInSyncWithSESInternal()V
    .locals 10

    .line 66
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->mMsisdnIdsMapWaitingForResponse:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 67
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    .line 68
    .local v0, "localDeviceUniqueId":Ljava/lang/String;
    if-nez v0, :cond_0

    .line 69
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->LOG_TAG:Ljava/lang/String;

    const-string v2, "localDeviceUniqueId is null. return..."

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    return-void

    .line 72
    :cond_0
    const/4 v1, 0x0

    .line 73
    .local v1, "localDeviceInstance":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInstance;
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->mResponseRegisteredDevices:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;

    iget-object v2, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;->deviceInstance:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInstance;

    .line 74
    .local v3, "deviceInstance":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInstance;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    iget-object v4, v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInstance;->deviceId:Ljava/lang/String;

    .line 75
    invoke-static {v4}, Lcom/sec/internal/ims/entitlement/util/Base64Decoder;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 76
    move-object v1, v3

    .line 77
    goto :goto_1

    .line 79
    .end local v3    # "deviceInstance":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInstance;
    :cond_1
    goto :goto_0

    .line 81
    :cond_2
    :goto_1
    if-eqz v1, :cond_5

    iget-object v2, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInstance;->serviceInstances:Ljava/util/ArrayList;

    if-eqz v2, :cond_5

    .line 82
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    .line 83
    invoke-virtual {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v3

    .line 82
    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->getAllActiveLineDetails(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    .line 84
    .local v2, "activeMsisdnsLineDetailsMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;>;"
    if-eqz v2, :cond_4

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v3

    if-lez v3, :cond_4

    .line 85
    iget-object v3, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInstance;->serviceInstances:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;

    .line 86
    .local v4, "serviceInstance":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;
    iget-object v5, v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->msisdn:Ljava/lang/String;

    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;

    .line 87
    .local v5, "lineDetailInDb":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;
    if-eqz v5, :cond_3

    iget-object v6, v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->msisdn:Ljava/lang/String;

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_3

    iget-object v6, v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->serviceInstanceId:Ljava/lang/String;

    if-eqz v6, :cond_3

    iget-object v6, v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->serviceInstanceId:Ljava/lang/String;

    iget-object v7, v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->serviceInstanceId:Ljava/lang/String;

    .line 89
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    .line 90
    sget-object v6, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->LOG_TAG:Ljava/lang/String;

    const-string v7, "!!!Line is active in SES but not active locally.!!!"

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    sget-object v6, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "deactivateLinesIfStatusNotInSyncWithSESInternal: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->msisdn:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    iget-object v6, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->mMsisdnIdsMapWaitingForResponse:Ljava/util/Map;

    iget-object v7, v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->msisdn:Ljava/lang/String;

    iget-object v8, v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->msisdn:Ljava/lang/String;

    .line 99
    invoke-interface {v2, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;

    iget-wide v8, v8, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;->lineId:J

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    .line 98
    invoke-interface {v6, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    invoke-direct {p0, v4}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->getSITAndDeActivateLine(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;)V

    .line 103
    .end local v4    # "serviceInstance":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;
    .end local v5    # "lineDetailInDb":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;
    :cond_3
    goto :goto_2

    .line 105
    .end local v2    # "activeMsisdnsLineDetailsMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;>;"
    :cond_4
    goto :goto_3

    .line 106
    :cond_5
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->LOG_TAG:Ljava/lang/String;

    const-string v3, "!!!serviceInstances is null for local device!!!"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    :goto_3
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->mMsisdnIdsMapWaitingForResponse:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    if-nez v2, :cond_6

    .line 110
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->mCallback:Landroid/os/Message;

    if-eqz v2, :cond_6

    .line 111
    invoke-virtual {v2}, Landroid/os/Message;->sendToTarget()V

    .line 114
    :cond_6
    return-void
.end method

.method private getSITAndDeActivateLine(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;)V
    .locals 12
    .param p1, "serviceInstance"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;

    .line 172
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->mMsisdnIdsMapWaitingForResponse:Ljava/util/Map;

    iget-object v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->msisdn:Ljava/lang/String;

    .line 173
    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    .line 174
    invoke-virtual {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v3

    .line 172
    invoke-virtual {v0, v1, v2, p1, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->updateServiceInstnceForLine(JLcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;Ljava/lang/String;)V

    .line 175
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/RetrieveServiceInstanceTokenForVirtualSIM;

    .line 176
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->getLooper()Landroid/os/Looper;

    move-result-object v5

    iget-object v6, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->mContext:Landroid/content/Context;

    iget-object v7, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    new-instance v8, Landroid/os/Messenger;

    invoke-direct {v8, p0}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    iget-object v10, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->mUserAgent:Ljava/lang/String;

    iget-object v11, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->mImeiForUA:Ljava/lang/String;

    const-string v9, "1.0"

    move-object v4, v0

    invoke-direct/range {v4 .. v11}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/RetrieveServiceInstanceTokenForVirtualSIM;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Landroid/os/Messenger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 177
    .local v0, "retrieveServiceInstanceTokenForVirtualSIM":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/RetrieveServiceInstanceTokenForVirtualSIM;
    const-string/jumbo v1, "vowifi"

    .line 179
    .local v1, "serviceName":Ljava/lang/String;
    iget-object v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->msisdn:Ljava/lang/String;

    iget-object v3, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->serviceInstanceId:Ljava/lang/String;

    .line 180
    invoke-virtual {v0, v2, v1, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/RetrieveServiceInstanceTokenForVirtualSIM;->retrieveServiceInstanceTokenForVirtualSIM(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 182
    return-void
.end method

.method private handleSITResponse(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;Landroid/os/Bundle;)V
    .locals 6
    .param p1, "serviceInstance"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;
    .param p2, "bundleNSDSResponses"    # Landroid/os/Bundle;

    .line 142
    if-eqz p2, :cond_3

    if-nez p1, :cond_0

    goto :goto_1

    .line 147
    :cond_0
    const-string v0, "manageService"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;

    .line 148
    .local v0, "responseManageService":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;
    if-eqz v0, :cond_2

    .line 149
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "responseManageService for service instance token content"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 151
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "messageId:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;->messageId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "responseCode:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;->responseCode:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 154
    iget v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;->responseCode:I

    const/16 v2, 0x3e8

    if-ne v1, v2, :cond_1

    .line 155
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->mMsisdnIdsMapWaitingForResponse:Ljava/util/Map;

    iget-object v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->msisdn:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 156
    .local v1, "lineId":J
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->mContext:Landroid/content/Context;

    const/4 v5, 0x0

    invoke-static {v4, v5}, Lcom/sec/internal/ims/entitlement/util/DeviceIdHelper;->getDeviceId(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v1, v2, v4, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->updateServiceInstanceToken(JLjava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;)I

    .line 158
    invoke-direct {p0, v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->deactivateLine(J)V

    .line 159
    .end local v1    # "lineId":J
    goto :goto_0

    .line 160
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->LOG_TAG:Ljava/lang/String;

    const-string v2, "get instance-token failed:"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    :cond_2
    :goto_0
    return-void

    .line 143
    .end local v0    # "responseManageService":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;
    :cond_3
    :goto_1
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "get instance-token failed: serviceInstance:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    return-void
.end method


# virtual methods
.method public deactivateLinesIfNecessary(Landroid/os/Message;)V
    .locals 1
    .param p1, "callback"    # Landroid/os/Message;

    .line 54
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->mCallback:Landroid/os/Message;

    .line 55
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->sendEmptyMessage(I)Z

    .line 56
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 186
    iget v0, p1, Landroid/os/Message;->what:I

    if-eqz v0, :cond_1

    const/16 v1, 0x6a

    if-eq v0, v1, :cond_0

    .line 194
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->LOG_TAG:Ljava/lang/String;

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

    .line 191
    :cond_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->handleSITResponse(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;Landroid/os/Bundle;)V

    .line 192
    goto :goto_0

    .line 188
    :cond_1
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/DeactivateLinesIfActiveInSESButNotLocallyFlow;->deactivateLinesIfStatusNotInSyncWithSESInternal()V

    .line 189
    nop

    .line 196
    :goto_0
    return-void
.end method

.method protected notifyNSDSFlowResponse(ZLjava/lang/String;II)V
    .locals 0
    .param p1, "success"    # Z
    .param p2, "nsdsMethodName"    # Ljava/lang/String;
    .param p3, "operation"    # I
    .param p4, "nsdsErrorCode"    # I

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
