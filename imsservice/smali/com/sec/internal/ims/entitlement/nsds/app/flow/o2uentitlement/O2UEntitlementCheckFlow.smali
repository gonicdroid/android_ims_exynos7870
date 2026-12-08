.class public Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;
.super Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase;
.source "O2UEntitlementCheckFlow.java"

# interfaces
.implements Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/IEntitlementCheck;


# static fields
.field private static final INIT_ENTITLEMENT_CHECK:I = 0x0

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final SERIVCE_ENTITLEMENT_CHECK:I = 0x1

.field private static isVolteEntitled:Z

.field private static isVowifiEntitled:Z

.field private static pollInterval:I


# instance fields
.field private mIsDeviceInEntitlementProgress:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 32
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->LOG_TAG:Ljava/lang/String;

    .line 37
    const/4 v0, 0x0

    sput-boolean v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->isVowifiEntitled:Z

    .line 38
    sput-boolean v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->isVolteEntitled:Z

    .line 40
    const/16 v0, 0x18

    sput v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->pollInterval:I

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;)V
    .locals 2
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "baseFlowImpl"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;
    .param p4, "databaseHelper"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    .line 49
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;)V

    .line 51
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->mIsDeviceInEntitlementProgress:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 52
    return-void
.end method

.method private checkServiceEntitlement()V
    .locals 11

    .line 162
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->getMnoNsdsStrategy()Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;

    move-result-object v0

    .line 163
    .local v0, "mnoStrategy":Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;
    if-nez v0, :cond_0

    .line 164
    return-void

    .line 167
    :cond_0
    iget v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->mDeviceEventType:I

    const/16 v2, 0xa

    if-ne v1, v2, :cond_1

    .line 168
    iget v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->mRetryCount:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->mRetryCount:I

    .line 171
    :cond_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 172
    .local v1, "serviceList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v0}, Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;->getNSDSServices()[Ljava/lang/String;

    move-result-object v2

    .line 173
    .local v2, "nsdsServices":[Ljava/lang/String;
    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_2

    aget-object v5, v2, v4

    .line 174
    .local v5, "nsdsService":Ljava/lang/String;
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 175
    sget-object v6, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "checkServiceEntitlement: add "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 173
    .end local v5    # "nsdsService":Ljava/lang/String;
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 178
    :cond_2
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->LOG_TAG:Ljava/lang/String;

    const-string v4, "checkServiceEntitlement: requesting entitlement check"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 179
    new-instance v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BulkEntitlementCheck;

    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->getLooper()Landroid/os/Looper;

    move-result-object v6

    iget-object v7, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->mContext:Landroid/content/Context;

    iget-object v8, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    new-instance v9, Landroid/os/Messenger;

    invoke-direct {v9, p0}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    .line 180
    invoke-interface {v0}, Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;->getNSDSApiVersion()Ljava/lang/String;

    move-result-object v10

    move-object v5, v3

    invoke-direct/range {v5 .. v10}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BulkEntitlementCheck;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Landroid/os/Messenger;Ljava/lang/String;)V

    .line 181
    .local v3, "bulkEntitlementCheck":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BulkEntitlementCheck;
    invoke-interface {v0}, Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;->needGetMSISDNForEntitlement()Z

    move-result v4

    invoke-virtual {v3, v1, v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BulkEntitlementCheck;->checkBulkEntitlement(Ljava/util/List;Z)V

    .line 182
    return-void
.end method

.method private handleEntitlementCheckResponse(Landroid/os/Bundle;)Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;
    .locals 3
    .param p1, "bundleNSDSResponses"    # Landroid/os/Bundle;

    .line 55
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;

    const-string/jumbo v1, "serviceEntitlementStatus"

    const/4 v2, -0x1

    invoke-direct {v0, p0, v2, v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;-><init>(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase;ILjava/lang/String;I)V

    .line 57
    .local v0, "nsdsResponseStatus":Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;
    if-nez p1, :cond_0

    .line 58
    return-object v0

    .line 61
    :cond_0
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseServiceEntitlementStatus;

    .line 64
    .local v1, "entitlementStatus":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseServiceEntitlementStatus;
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->handleResponseEntitlementStatus(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseServiceEntitlementStatus;)Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;

    move-result-object v0

    .line 65
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->setEntitlementInfo(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseServiceEntitlementStatus;)V

    .line 66
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->setPollIntervalInfo(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseServiceEntitlementStatus;)V

    .line 68
    return-object v0
.end method

.method private handleResponseEntitlementStatus(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseServiceEntitlementStatus;)Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;
    .locals 9
    .param p1, "response"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseServiceEntitlementStatus;

    .line 72
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;

    const/4 v1, -0x1

    const-string/jumbo v2, "serviceEntitlementStatus"

    invoke-direct {v0, p0, v1, v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;-><init>(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase;ILjava/lang/String;I)V

    .line 74
    .local v0, "nsdsResponseStatus":Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;
    if-eqz p1, :cond_5

    .line 75
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->LOG_TAG:Ljava/lang/String;

    const-string v2, "ResponseServiceEntitlementStatus content"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 76
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "messageId:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseServiceEntitlementStatus;->messageId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->getMnoNsdsStrategy()Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;

    move-result-object v1

    .line 79
    .local v1, "mnoStrategy":Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;
    iget v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseServiceEntitlementStatus;->responseCode:I

    const/16 v3, 0x3e8

    if-ne v2, v3, :cond_4

    iget-object v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseServiceEntitlementStatus;->serviceEntitlementList:Ljava/util/ArrayList;

    if-eqz v2, :cond_4

    .line 80
    iget-object v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseServiceEntitlementStatus;->serviceEntitlementList:Ljava/util/ArrayList;

    .line 81
    .local v2, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceEntitlement;>;"
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "serviceEntitlementList:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/util/ArrayList;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->emptyIfNull(Ljava/lang/Iterable;)Ljava/lang/Iterable;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceEntitlement;

    .line 84
    .local v5, "se":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceEntitlement;
    if-eqz v1, :cond_2

    invoke-interface {v1}, Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;->getEntitlementServicesMap()Ljava/util/Map;

    move-result-object v6

    iget-object v7, v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceEntitlement;->serviceName:Ljava/lang/String;

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_2

    .line 85
    iget v6, v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceEntitlement;->entitlementStatus:I

    if-ne v6, v3, :cond_0

    .line 86
    iput v3, v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;->responseCode:I

    goto :goto_1

    .line 87
    :cond_0
    iget v6, v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceEntitlement;->entitlementStatus:I

    const/16 v7, 0x418

    if-ne v6, v7, :cond_1

    .line 88
    iput v7, v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;->responseCode:I

    .line 91
    :cond_1
    :goto_1
    sget-object v6, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceEntitlement;->serviceName:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ":"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v8, v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceEntitlement;->entitlementStatus:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    .end local v5    # "se":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceEntitlement;
    :cond_2
    goto :goto_0

    .line 94
    .end local v2    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceEntitlement;>;"
    :cond_3
    goto :goto_2

    .line 95
    :cond_4
    iget v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseServiceEntitlementStatus;->responseCode:I

    iput v2, v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;->responseCode:I

    .line 99
    .end local v1    # "mnoStrategy":Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;
    :cond_5
    :goto_2
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "responseCode:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;->responseCode:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    return-object v0
.end method

.method private isDeviceInEntitlementProgress()Z
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->mIsDeviceInEntitlementProgress:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method private msgToString(I)Ljava/lang/String;
    .locals 1
    .param p1, "what"    # I

    .line 270
    if-eqz p1, :cond_3

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/16 v0, 0x65

    if-eq p1, v0, :cond_0

    .line 284
    const-string v0, "UNKNOWN"

    .local v0, "ret":Ljava/lang/String;
    goto :goto_0

    .line 278
    .end local v0    # "ret":Ljava/lang/String;
    :cond_0
    const-string v0, "RESPONSE_ENTITLMENT_CHECK"

    .line 279
    .restart local v0    # "ret":Ljava/lang/String;
    goto :goto_0

    .line 281
    .end local v0    # "ret":Ljava/lang/String;
    :cond_1
    const-string v0, "BULK_ENTITLEMENT_CHECK"

    .line 282
    .restart local v0    # "ret":Ljava/lang/String;
    goto :goto_0

    .line 275
    .end local v0    # "ret":Ljava/lang/String;
    :cond_2
    const-string v0, "SERIVCE_ENTITLEMENT_CHECK"

    .line 276
    .restart local v0    # "ret":Ljava/lang/String;
    goto :goto_0

    .line 272
    .end local v0    # "ret":Ljava/lang/String;
    :cond_3
    const-string v0, "INIT_ENTITLEMENT_CHECK"

    .line 273
    .restart local v0    # "ret":Ljava/lang/String;
    nop

    .line 286
    :goto_0
    return-object v0
.end method

.method private performNextOperation(II)V
    .locals 4
    .param p1, "deviceEventType"    # I
    .param p2, "retryCount"    # I

    .line 153
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->mIsDeviceInEntitlementProgress:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 154
    iput p1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->mDeviceEventType:I

    .line 155
    iput p2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->mRetryCount:I

    .line 157
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;

    const/4 v1, -0x1

    const/16 v2, 0x3e8

    const-string/jumbo v3, "serviceEntitlementStatus"

    invoke-direct {v0, p0, v2, v3, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;-><init>(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase;ILjava/lang/String;I)V

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->performNextOperationIf(ILcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;Landroid/os/Bundle;)V

    .line 159
    return-void
.end method

.method private resetEntitlementStatus()V
    .locals 3

    .line 222
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "resetEntitlementStatus"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 223
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->mIsDeviceInEntitlementProgress:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 224
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v1

    const-string v2, "imsi_eap"

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->removePrefForSlot(Landroid/content/Context;ILjava/lang/String;)V

    .line 226
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->clearDeferredMessage()V

    .line 227
    return-void
.end method

.method private setEntitlementInfo(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseServiceEntitlementStatus;)V
    .locals 10
    .param p1, "entitlementStatus"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseServiceEntitlementStatus;

    .line 112
    const/4 v0, 0x0

    sput-boolean v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->isVowifiEntitled:Z

    .line 113
    sput-boolean v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->isVolteEntitled:Z

    .line 115
    if-eqz p1, :cond_5

    .line 116
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->getMnoNsdsStrategy()Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;

    move-result-object v1

    .line 117
    .local v1, "mnoStrategy":Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;
    iget v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseServiceEntitlementStatus;->responseCode:I

    const/16 v3, 0x3e8

    if-ne v2, v3, :cond_5

    .line 118
    iget-object v2, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseServiceEntitlementStatus;->serviceEntitlementList:Ljava/util/ArrayList;

    .line 119
    .local v2, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceEntitlement;>;"
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->emptyIfNull(Ljava/lang/Iterable;)Ljava/lang/Iterable;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceEntitlement;

    .line 120
    .local v5, "se":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceEntitlement;
    const/4 v6, -0x1

    .line 121
    .local v6, "serviceId":I
    if-eqz v1, :cond_0

    invoke-interface {v1}, Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;->getEntitlementServicesMap()Ljava/util/Map;

    move-result-object v7

    iget-object v8, v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceEntitlement;->serviceName:Ljava/lang/String;

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-eqz v7, :cond_0

    .line 122
    invoke-interface {v1}, Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;->getEntitlementServicesMap()Ljava/util/Map;

    move-result-object v7

    iget-object v8, v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceEntitlement;->serviceName:Ljava/lang/String;

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 124
    :cond_0
    const/4 v7, 0x1

    if-eq v6, v7, :cond_3

    const/4 v8, 0x2

    if-eq v6, v8, :cond_1

    .line 134
    sget-object v7, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Unknown services: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceEntitlement;->serviceName:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 130
    :cond_1
    iget v8, v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceEntitlement;->entitlementStatus:I

    if-ne v8, v3, :cond_2

    goto :goto_1

    :cond_2
    move v7, v0

    :goto_1
    sput-boolean v7, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->isVolteEntitled:Z

    .line 131
    sget-object v7, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "isVolteEntitled:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v9, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->isVolteEntitled:Z

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    goto :goto_3

    .line 126
    :cond_3
    iget v8, v5, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceEntitlement;->entitlementStatus:I

    if-ne v8, v3, :cond_4

    goto :goto_2

    :cond_4
    move v7, v0

    :goto_2
    sput-boolean v7, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->isVowifiEntitled:Z

    .line 127
    sget-object v7, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "isVowifiEntitled:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v9, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->isVowifiEntitled:Z

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    nop

    .line 136
    .end local v5    # "se":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceEntitlement;
    .end local v6    # "serviceId":I
    :goto_3
    goto/16 :goto_0

    .line 139
    .end local v1    # "mnoStrategy":Lcom/sec/internal/ims/entitlement/nsds/strategy/IMnoNsdsStrategy;
    .end local v2    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceEntitlement;>;"
    :cond_5
    return-void
.end method

.method private setPollIntervalInfo(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseServiceEntitlementStatus;)V
    .locals 3
    .param p1, "entitlementStatus"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseServiceEntitlementStatus;

    .line 105
    if-eqz p1, :cond_0

    iget-object v0, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseServiceEntitlementStatus;->pollInterval:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    .line 106
    iget-object v0, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseServiceEntitlementStatus;->pollInterval:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sput v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->pollInterval:I

    .line 107
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setPollIntervalInfo: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v2, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->pollInterval:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " hour"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    :cond_0
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 203
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "msg:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->msgToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    iget v0, p1, Landroid/os/Message;->what:I

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/16 v1, 0x65

    if-eq v0, v1, :cond_0

    .line 217
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->LOG_TAG:Ljava/lang/String;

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

    .line 213
    :cond_0
    const/4 v0, 0x2

    .line 214
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->handleEntitlementCheckResponse(Landroid/os/Bundle;)Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;

    move-result-object v1

    const/4 v2, 0x0

    .line 213
    invoke-virtual {p0, v0, v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->performNextOperationIf(ILcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/NSDSAppFlowBase$NSDSResponseStatus;Landroid/os/Bundle;)V

    .line 215
    goto :goto_0

    .line 210
    :cond_1
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->checkServiceEntitlement()V

    .line 211
    goto :goto_0

    .line 207
    :cond_2
    iget v0, p1, Landroid/os/Message;->arg1:I

    iget v1, p1, Landroid/os/Message;->arg2:I

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->performNextOperation(II)V

    .line 208
    nop

    .line 219
    :goto_0
    return-void
.end method

.method public synthetic lambda$notifyNSDSFlowResponse$0$O2UEntitlementCheckFlow(Landroid/content/Intent;)V
    .locals 2
    .param p1, "intent"    # Landroid/content/Intent;

    .line 246
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/ims/extensions/ContextExt;->CURRENT_OR_SELF:Landroid/os/UserHandle;

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/config/ImsUtil;->sendBroadcast(Landroid/content/Context;Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 247
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->LOG_TAG:Ljava/lang/String;

    const-string v1, "notifyNSDSFlowResponse: sent now"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 248
    return-void
.end method

.method protected notifyNSDSFlowResponse(ZLjava/lang/String;II)V
    .locals 7
    .param p1, "success"    # Z
    .param p2, "method"    # Ljava/lang/String;
    .param p3, "operation"    # I
    .param p4, "code"    # I

    .line 231
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.nsds.action.ENTITLEMENT_CHECK_COMPLETED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 232
    .local v0, "intent":Landroid/content/Intent;
    const-string/jumbo v1, "request_status"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 233
    iget v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->mDeviceEventType:I

    const-string v2, "device_event_type"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 234
    sget-boolean v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->isVowifiEntitled:Z

    const-string/jumbo v3, "service_vowifi"

    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 235
    sget-boolean v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->isVolteEntitled:Z

    const-string/jumbo v4, "service_volte"

    invoke-virtual {v0, v4, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 236
    sget v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->pollInterval:I

    const-string/jumbo v5, "poll_interval"

    invoke-virtual {v0, v5, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 237
    iget v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->mDeviceEventType:I

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 238
    iget v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->mRetryCount:I

    const-string/jumbo v2, "retry_count"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 239
    const-string/jumbo v1, "req_toggle_off_op"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 240
    const-string/jumbo v1, "orig_error_code"

    invoke-virtual {v0, v1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 241
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v1

    const-string v2, "com.sec.vsim.ericssonnsds.SIM_SLOT_IDX"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 242
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v1

    const-string/jumbo v2, "phoneId"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 245
    new-instance v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/-$$Lambda$O2UEntitlementCheckFlow$8OBJ6UXbRbXkAidu0SOZiY5WLf0;

    .local v1, "mRunnable":Ljava/lang/Runnable;
    invoke-direct {v1, p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/-$$Lambda$O2UEntitlementCheckFlow$8OBJ6UXbRbXkAidu0SOZiY5WLf0;-><init>(Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;Landroid/content/Intent;)V

    .line 249
    const-wide/16 v5, 0x3e8

    invoke-virtual {p0, v1, v5, v6}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 251
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "notifyNSDSFlowResponse: isSuccess: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, ", isVowifiEntitled: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v6, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->isVowifiEntitled:Z

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, ", isVolteEntitled: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v6, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->isVolteEntitled:Z

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, ", pollInterval: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v6, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->pollInterval:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", mRetryCount: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->mRetryCount:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", ErrorCode: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 255
    if-eqz p1, :cond_0

    .line 256
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->mContext:Landroid/content/Context;

    sget-boolean v5, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->isVowifiEntitled:Z

    iget-object v6, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    .line 257
    invoke-virtual {v6}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v6

    .line 256
    invoke-static {v2, v3, v5, v6}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->setEntitlementCompleted(Landroid/content/Context;Ljava/lang/String;ZLjava/lang/String;)V

    .line 258
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->mContext:Landroid/content/Context;

    sget-boolean v3, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->isVolteEntitled:Z

    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    .line 259
    invoke-virtual {v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v5

    .line 258
    invoke-static {v2, v4, v3, v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->setEntitlementCompleted(Landroid/content/Context;Ljava/lang/String;ZLjava/lang/String;)V

    goto :goto_0

    .line 261
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->remove(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 262
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->remove(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 265
    :goto_0
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->resetEntitlementStatus()V

    .line 266
    return-void
.end method

.method public performE911AddressUpdate(I)V
    .locals 0
    .param p1, "deviceEventType"    # I

    .line 292
    return-void
.end method

.method public performEntitlementCheck(II)V
    .locals 3
    .param p1, "deviceEventType"    # I
    .param p2, "retryCount"    # I

    .line 142
    iput p2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->mRetryCount:I

    .line 143
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->isDeviceInEntitlementProgress()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 144
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "performEntitlementCheck: entitlement in progress"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 145
    invoke-virtual {p0, v1, p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->deferMessage(Landroid/os/Message;)V

    goto :goto_0

    .line 147
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "performEntitlementCheck"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    invoke-virtual {p0, v1, p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->sendMessage(Landroid/os/Message;)Z

    .line 150
    :goto_0
    return-void
.end method

.method public performRemovePushToken(I)V
    .locals 0
    .param p1, "deviceEventType"    # I

    .line 297
    return-void
.end method

.method protected queueOperation(ILandroid/os/Bundle;)V
    .locals 3
    .param p1, "nextOperation"    # I
    .param p2, "dataMap"    # Landroid/os/Bundle;

    .line 186
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "queueOperation:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->msgToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 187
    const/4 v0, -0x1

    .line 188
    .local v0, "msgId":I
    const/4 v1, 0x2

    if-ne p1, v1, :cond_0

    .line 189
    const/4 v0, 0x1

    goto :goto_0

    .line 191
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "queueOperation: did not match any nsds base operations"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 194
    :goto_0
    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    .line 195
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 196
    .local v1, "message":Landroid/os/Message;
    invoke-virtual {v1, p2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 197
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/o2uentitlement/O2UEntitlementCheckFlow;->sendMessage(Landroid/os/Message;)Z

    .line 199
    .end local v1    # "message":Landroid/os/Message;
    :cond_1
    return-void
.end method
