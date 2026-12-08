.class public Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;
.super Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;
.source "OperationUsingManageService.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field protected mIncludeServiceInstance:Z

.field protected mIncludeServiceItem:Z

.field protected mOperation:I

.field protected mServiceInstance:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;

.field protected mServiceItem:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceItem;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 30
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;

    .line 31
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;->LOG_TAG:Ljava/lang/String;

    .line 30
    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Landroid/os/Messenger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "baseFlowImpl"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;
    .param p4, "messenger"    # Landroid/os/Messenger;
    .param p5, "version"    # Ljava/lang/String;
    .param p6, "userAgent"    # Ljava/lang/String;
    .param p7, "imei"    # Ljava/lang/String;

    .line 26
    invoke-direct/range {p0 .. p7}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Landroid/os/Messenger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 27
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "created."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 28
    return-void
.end method


# virtual methods
.method public buildRequests(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;)[Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;
    .locals 11
    .param p1, "nsdsCommonParams"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;

    .line 41
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getNSDSClient()Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSClient;

    move-result-object v0

    .line 42
    .local v0, "nsdsClient":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSClient;
    new-instance v1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    move-object v9, v1

    .line 43
    .local v9, "messageIdGenerator":Ljava/util/concurrent/atomic/AtomicInteger;
    nop

    .line 44
    invoke-virtual {v9}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v2

    .line 45
    invoke-virtual {p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;->getChallengeResponse()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;->getAkaToken()Ljava/lang/String;

    move-result-object v5

    .line 46
    invoke-virtual {p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;->getImsiEap()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;->getDeviceId()Ljava/lang/String;

    move-result-object v8

    .line 44
    const/4 v3, 0x1

    const/4 v6, 0x0

    move-object v1, v0

    invoke-virtual/range {v1 .. v8}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSClient;->buildAuthenticationRequest(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Request3gppAuthentication;

    move-result-object v10

    .line 47
    .local v10, "requestAuthentication":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;
    nop

    .line 48
    invoke-virtual {v9}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v2

    iget v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;->mOperation:I

    iget-boolean v4, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;->mIncludeServiceItem:Z

    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;->mServiceItem:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceItem;

    iget-boolean v6, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;->mIncludeServiceInstance:Z

    iget-object v7, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;->mServiceInstance:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;

    .line 49
    invoke-virtual {p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;->getDeviceId()Ljava/lang/String;

    move-result-object v8

    .line 48
    invoke-virtual/range {v1 .. v8}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSClient;->buildManageServiceRequest(IIZLcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceItem;ZLcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestManageService;

    move-result-object v1

    .line 50
    .local v1, "requestManageService":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;
    const/4 v2, 0x2

    new-array v2, v2, [Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;

    const/4 v3, 0x0

    aput-object v10, v2, v3

    const/4 v3, 0x1

    aput-object v1, v2, v3

    return-object v2
.end method

.method protected executeOperationWithChallenge()V
    .locals 3

    .line 88
    const/16 v0, 0x22

    .line 89
    .local v0, "baseFlowMsgType":I
    iget v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;->mOperation:I

    const/4 v2, 0x5

    if-ne v1, v2, :cond_0

    .line 90
    const/16 v0, 0x23

    goto :goto_0

    .line 91
    :cond_0
    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    .line 92
    const/16 v0, 0x24

    goto :goto_0

    .line 93
    :cond_1
    const/4 v2, 0x7

    if-ne v1, v2, :cond_2

    .line 94
    const/16 v0, 0x2b

    .line 97
    :cond_2
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    new-instance v2, Landroid/os/Messenger;

    invoke-direct {v2, p0}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    invoke-virtual {v1, v0, p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->performOperation(ILcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;Landroid/os/Messenger;)V

    .line 98
    return-void
.end method

.method protected getResponseMessage()Landroid/os/Message;
    .locals 3

    .line 75
    const/16 v0, 0x69

    .line 76
    .local v0, "respMsgId":I
    iget v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;->mOperation:I

    const/4 v2, 0x5

    if-ne v1, v2, :cond_0

    .line 77
    const/16 v0, 0x6a

    goto :goto_0

    .line 78
    :cond_0
    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    .line 79
    const/16 v0, 0x6b

    goto :goto_0

    .line 80
    :cond_1
    const/4 v2, 0x7

    if-ne v1, v2, :cond_2

    .line 81
    const/16 v0, 0x72

    .line 83
    :cond_2
    :goto_0
    const/4 v1, 0x0

    invoke-static {v1, v0}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object v1

    return-object v1
.end method

.method public performOperation(ILjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Z)V
    .locals 2
    .param p1, "operation"    # I
    .param p2, "serviceName"    # Ljava/lang/String;
    .param p3, "includeServiceItem"    # Z
    .param p4, "serviceFingerPrint"    # Ljava/lang/String;
    .param p5, "targetSubscriber"    # Ljava/lang/String;
    .param p6, "startTime"    # Ljava/lang/String;
    .param p7, "endTime"    # Ljava/lang/String;
    .param p8, "serviceItemExpirationTime"    # I
    .param p9, "includeServiceInstance"    # Z
    .param p10, "serviceInstanceId"    # Ljava/lang/String;
    .param p11, "friendlyName"    # Ljava/lang/String;
    .param p12, "includeAuthorizationHeader"    # Z

    .line 125
    iput p1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;->mOperation:I

    .line 127
    iput-boolean p3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;->mIncludeServiceItem:Z

    .line 128
    iput-boolean p9, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;->mIncludeServiceInstance:Z

    .line 129
    iget-boolean v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;->mIncludeServiceItem:Z

    iget-boolean v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;->mIncludeServiceInstance:Z

    if-ne v0, v1, :cond_0

    .line 130
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "service item and service instance cannot be included at the same time"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    return-void

    .line 134
    :cond_0
    if-eqz p3, :cond_2

    .line 135
    if-nez p2, :cond_1

    .line 136
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "service name of service item cannot be null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    return-void

    .line 140
    :cond_1
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceItem;

    invoke-direct {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceItem;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;->mServiceItem:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceItem;

    .line 141
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;->mServiceItem:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceItem;

    iput-object p2, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceItem;->serviceName:Ljava/lang/String;

    .line 142
    iput-object p4, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceItem;->serviceFingerprint:Ljava/lang/String;

    .line 143
    const/4 v1, 0x4

    if-ne p1, v1, :cond_2

    .line 144
    iput-object p5, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceItem;->targetSubscriber:Ljava/lang/String;

    .line 145
    iput-object p6, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceItem;->startTime:Ljava/lang/String;

    .line 146
    iput-object p7, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceItem;->endTime:Ljava/lang/String;

    .line 147
    invoke-static {p8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceItem;->expirationTime:Ljava/lang/Integer;

    .line 150
    :cond_2
    if-eqz p9, :cond_6

    .line 151
    if-eqz p2, :cond_5

    if-nez p10, :cond_3

    goto :goto_0

    .line 158
    :cond_3
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;

    invoke-direct {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;->mServiceInstance:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;

    .line 159
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;->mServiceInstance:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;

    iput-object p2, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->serviceName:Ljava/lang/String;

    .line 160
    iput-object p10, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->serviceInstanceId:Ljava/lang/String;

    .line 161
    const/4 v0, 0x7

    if-ne p1, v0, :cond_4

    if-nez p11, :cond_4

    .line 163
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "friendly name cannot be null for ASSIGN_NAME"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    return-void

    .line 167
    :cond_4
    if-ne p1, v0, :cond_6

    .line 168
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;->mServiceInstance:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;

    iput-object p11, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->friendlyName:Ljava/lang/String;

    goto :goto_1

    .line 152
    :cond_5
    :goto_0
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "serviceName and serviceInstanceId cannot be null when service instance is requiredtrue"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    return-void

    .line 172
    :cond_6
    :goto_1
    iput-boolean p12, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;->mIncludeAuthorizationHeader:Z

    .line 173
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;->executeOperationWithChallenge()V

    .line 174
    return-void
.end method

.method protected processResponse(Landroid/os/Bundle;)Z
    .locals 3
    .param p1, "bundleNSDSResponses"    # Landroid/os/Bundle;

    .line 55
    const/4 v0, 0x0

    .line 57
    .local v0, "responseManageService":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;
    if-eqz p1, :cond_0

    .line 58
    const-string v1, "manageService"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    move-object v0, v1

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;

    goto :goto_0

    .line 60
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "responseCollection is null"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    :goto_0
    iget v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;->mOperation:I

    const/4 v2, 0x5

    if-eq v1, v2, :cond_2

    const/4 v2, 0x7

    if-eq v1, v2, :cond_2

    .line 65
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;->retryForServerError(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v1, 0x1

    .line 63
    :goto_2
    return v1
.end method

.method public shouldIncludeAuthHeader()Z
    .locals 1

    .line 70
    const/4 v0, 0x1

    return v0
.end method
