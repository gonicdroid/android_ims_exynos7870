.class public Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/RefreshDeviceInfo;
.super Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;
.source "RefreshDeviceInfo.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private mDeviceId:Ljava/lang/String;

.field private mIsAvailable:Ljava/lang/Boolean;

.field private mServiceName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 25
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/RefreshDeviceInfo;

    .line 26
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/RefreshDeviceInfo;->LOG_TAG:Ljava/lang/String;

    .line 25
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

    .line 30
    invoke-direct/range {p0 .. p7}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Landroid/os/Messenger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 31
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/RefreshDeviceInfo;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/RefreshDeviceInfo;->mDeviceId:Ljava/lang/String;

    .line 33
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/RefreshDeviceInfo;->LOG_TAG:Ljava/lang/String;

    const-string v1, "created."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 34
    return-void
.end method


# virtual methods
.method public buildRequests(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;)[Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;
    .locals 10
    .param p1, "nsdsCommonParams"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;

    .line 42
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/RefreshDeviceInfo;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getNSDSClient()Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSClient;

    move-result-object v0

    .line 43
    .local v0, "nsdsClient":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSClient;
    new-instance v1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    move-object v9, v1

    .line 44
    .local v9, "messageIdGenerator":Ljava/util/concurrent/atomic/AtomicInteger;
    nop

    .line 45
    invoke-virtual {v9}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v2

    .line 46
    invoke-virtual {p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;->getChallengeResponse()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;->getAkaToken()Ljava/lang/String;

    move-result-object v5

    .line 47
    invoke-virtual {p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;->getImsiEap()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;->getDeviceId()Ljava/lang/String;

    move-result-object v8

    .line 45
    const/4 v3, 0x1

    const/4 v6, 0x0

    move-object v1, v0

    invoke-virtual/range {v1 .. v8}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSClient;->buildAuthenticationRequest(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Request3gppAuthentication;

    move-result-object v7

    .line 48
    .local v7, "requestAuthentication":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;
    nop

    .line 49
    invoke-virtual {v9}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v1

    invoke-virtual {p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;->getDeviceId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSClient;->buildGetDevicesRequest(ILjava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestRegisteredDevices;

    move-result-object v8

    .line 50
    .local v8, "requestRegisteredDevices":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;
    nop

    .line 51
    invoke-virtual {v9}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v2

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/RefreshDeviceInfo;->mServiceName:Ljava/lang/String;

    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/RefreshDeviceInfo;->mIsAvailable:Ljava/lang/Boolean;

    .line 52
    invoke-virtual {p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;->getDeviceId()Ljava/lang/String;

    move-result-object v6

    .line 51
    const/4 v4, 0x0

    move-object v1, v0

    invoke-virtual/range {v1 .. v6}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSClient;->buildRegisteredMSISDNRequest(ILjava/lang/String;ILjava/lang/Boolean;Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestRegisteredMSISDN;

    move-result-object v1

    .line 53
    .local v1, "requestRegisteredMSISDN":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;
    nop

    .line 54
    invoke-virtual {v9}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v2

    invoke-virtual {p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;->getDeviceId()Ljava/lang/String;

    move-result-object v3

    .line 53
    invoke-virtual {v0, v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSClient;->buildGetMSISDNRequest(ILjava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestGetMSISDN;

    move-result-object v2

    .line 56
    .local v2, "requestGetMSISDN":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;
    const/4 v3, 0x4

    new-array v3, v3, [Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;

    aput-object v7, v3, v4

    const/4 v4, 0x1

    aput-object v8, v3, v4

    const/4 v4, 0x2

    aput-object v1, v3, v4

    const/4 v4, 0x3

    aput-object v2, v3, v4

    return-object v3
.end method

.method protected executeOperationWithChallenge()V
    .locals 3

    .line 87
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/RefreshDeviceInfo;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    new-instance v1, Landroid/os/Messenger;

    invoke-direct {v1, p0}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    const/16 v2, 0x27

    invoke-virtual {v0, v2, p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->performOperation(ILcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;Landroid/os/Messenger;)V

    .line 88
    return-void
.end method

.method protected getResponseMessage()Landroid/os/Message;
    .locals 3

    .line 63
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/RefreshDeviceInfo;->mDeviceId:Ljava/lang/String;

    const/4 v1, 0x0

    const/16 v2, 0x6e

    invoke-static {v1, v2, v0}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    return-object v0
.end method

.method protected processResponse(Landroid/os/Bundle;)Z
    .locals 6
    .param p1, "bundleNSDSResponses"    # Landroid/os/Bundle;

    .line 68
    const/4 v0, 0x0

    .line 69
    .local v0, "responseRegisteredDevices":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;
    const/4 v1, 0x0

    .line 70
    .local v1, "responseRegisteredMSISDN":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredMSISDN;
    const/4 v2, 0x0

    .line 71
    .local v2, "responseGetMSISDN":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetMSISDN;
    if-eqz p1, :cond_0

    .line 72
    const-string/jumbo v3, "registeredDevices"

    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v0, v3

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredDevices;

    .line 73
    const-string/jumbo v3, "registeredMSISDN"

    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v1, v3

    check-cast v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRegisteredMSISDN;

    .line 74
    const-string v3, "getMSISDN"

    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v2, v3

    check-cast v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetMSISDN;

    .line 76
    :cond_0
    const/4 v3, 0x3

    new-array v3, v3, [Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    const/4 v4, 0x1

    aput-object v1, v3, v4

    const/4 v5, 0x2

    aput-object v0, v3, v5

    .line 77
    .local v3, "nsdsResponses":[Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/RefreshDeviceInfo;->retryForServerError([Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;)Z

    move-result v5

    xor-int/2addr v4, v5

    return v4
.end method

.method public refreshDeviceInfo(Ljava/lang/String;Ljava/lang/Boolean;)V
    .locals 0
    .param p1, "serviceName"    # Ljava/lang/String;
    .param p2, "isAvailable"    # Ljava/lang/Boolean;

    .line 91
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/RefreshDeviceInfo;->mServiceName:Ljava/lang/String;

    .line 92
    iput-object p2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/RefreshDeviceInfo;->mIsAvailable:Ljava/lang/Boolean;

    .line 94
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/tmo/RefreshDeviceInfo;->executeOperationWithChallenge()V

    .line 95
    return-void
.end method

.method public shouldIncludeAuthHeader()Z
    .locals 1

    .line 82
    const/4 v0, 0x1

    return v0
.end method
