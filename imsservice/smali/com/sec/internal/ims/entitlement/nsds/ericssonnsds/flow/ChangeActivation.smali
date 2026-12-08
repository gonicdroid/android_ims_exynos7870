.class public Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ChangeActivation;
.super Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;
.source "ChangeActivation.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private mDeviceGroup:Ljava/lang/String;

.field private mIsAvailable:Ljava/lang/Boolean;

.field private mNeedRegisteredDevices:Z

.field private mServiceName:Ljava/lang/String;

.field private mTransactionId:Ljava/lang/String;

.field private mVIMSI:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 19
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ChangeActivation;

    .line 20
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ChangeActivation;->LOG_TAG:Ljava/lang/String;

    .line 19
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

    .line 24
    invoke-direct/range {p0 .. p7}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Landroid/os/Messenger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 25
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ChangeActivation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "created."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 26
    return-void
.end method


# virtual methods
.method public buildRequests(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;)[Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;
    .locals 11
    .param p1, "nsdsCommonParams"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;

    .line 37
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ChangeActivation;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getNSDSClient()Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSClient;

    move-result-object v0

    .line 38
    .local v0, "nsdsClient":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSClient;
    new-instance v1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    move-object v9, v1

    .line 39
    .local v9, "messageIdGenerator":Ljava/util/concurrent/atomic/AtomicInteger;
    nop

    .line 40
    invoke-virtual {v9}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v2

    .line 41
    invoke-virtual {p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;->getChallengeResponse()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;->getAkaToken()Ljava/lang/String;

    move-result-object v5

    .line 42
    invoke-virtual {p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;->getImsiEap()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;->getDeviceId()Ljava/lang/String;

    move-result-object v8

    .line 40
    const/4 v3, 0x1

    const/4 v6, 0x0

    move-object v1, v0

    invoke-virtual/range {v1 .. v8}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSClient;->buildAuthenticationRequest(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Request3gppAuthentication;

    move-result-object v10

    .line 43
    .local v10, "requestAuthentication":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;
    nop

    .line 44
    invoke-virtual {v9}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v2

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ChangeActivation;->mVIMSI:Ljava/lang/String;

    iget-object v6, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ChangeActivation;->mDeviceGroup:Ljava/lang/String;

    .line 46
    invoke-virtual {p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;->getDeviceId()Ljava/lang/String;

    move-result-object v8

    .line 44
    const/4 v3, 0x4

    const/4 v5, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v1 .. v8}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSClient;->buildManageConnectivityRequest(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestManageConnectivity;

    move-result-object v7

    .line 47
    .local v7, "requestManageConnectivity":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;
    nop

    .line 48
    invoke-virtual {v9}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v2

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ChangeActivation;->mServiceName:Ljava/lang/String;

    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ChangeActivation;->mIsAvailable:Ljava/lang/Boolean;

    .line 49
    invoke-virtual {p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;->getDeviceId()Ljava/lang/String;

    move-result-object v6

    .line 48
    const/4 v4, 0x0

    invoke-virtual/range {v1 .. v6}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSClient;->buildRegisteredMSISDNRequest(ILjava/lang/String;ILjava/lang/Boolean;Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestRegisteredMSISDN;

    move-result-object v1

    .line 50
    .local v1, "requestRegisteredMSISDN":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;
    iget-boolean v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ChangeActivation;->mNeedRegisteredDevices:Z

    const/4 v3, 0x1

    const/4 v5, 0x2

    if-eqz v2, :cond_0

    .line 51
    nop

    .line 52
    invoke-virtual {v9}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v2

    invoke-virtual {p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;->getDeviceId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v2, v6}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSClient;->buildGetDevicesRequest(ILjava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestRegisteredDevices;

    move-result-object v2

    .line 53
    .local v2, "requestRegisteredDevices":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;
    const/4 v6, 0x4

    new-array v6, v6, [Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;

    aput-object v10, v6, v4

    aput-object v7, v6, v3

    aput-object v1, v6, v5

    const/4 v3, 0x3

    aput-object v2, v6, v3

    return-object v6

    .line 56
    .end local v2    # "requestRegisteredDevices":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;
    :cond_0
    new-array v2, v5, [Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;

    aput-object v10, v2, v4

    aput-object v7, v2, v3

    return-object v2
.end method

.method public changeActivation(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)V
    .locals 0
    .param p1, "transactionId"    # Ljava/lang/String;
    .param p2, "deviceGroup"    # Ljava/lang/String;
    .param p3, "needRegisteredDevices"    # Z
    .param p4, "serviceName"    # Ljava/lang/String;
    .param p5, "vimsiEap"    # Ljava/lang/String;
    .param p6, "isAvailable"    # Ljava/lang/Boolean;

    .line 95
    iput-object p5, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ChangeActivation;->mVIMSI:Ljava/lang/String;

    .line 97
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ChangeActivation;->mTransactionId:Ljava/lang/String;

    .line 98
    iput-object p2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ChangeActivation;->mDeviceGroup:Ljava/lang/String;

    .line 100
    iput-boolean p3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ChangeActivation;->mNeedRegisteredDevices:Z

    .line 101
    iput-object p4, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ChangeActivation;->mServiceName:Ljava/lang/String;

    .line 102
    iput-object p6, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ChangeActivation;->mIsAvailable:Ljava/lang/Boolean;

    .line 104
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ChangeActivation;->executeOperationWithChallenge()V

    .line 105
    return-void
.end method

.method protected executeOperationWithChallenge()V
    .locals 3

    .line 82
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ChangeActivation;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    new-instance v1, Landroid/os/Messenger;

    invoke-direct {v1, p0}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    const/16 v2, 0x25

    invoke-virtual {v0, v2, p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->performOperation(ILcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;Landroid/os/Messenger;)V

    .line 83
    return-void
.end method

.method protected getResponseMessage()Landroid/os/Message;
    .locals 3

    .line 63
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ChangeActivation;->mTransactionId:Ljava/lang/String;

    const/4 v1, 0x0

    const/16 v2, 0x6c

    invoke-static {v1, v2, v0}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    return-object v0
.end method

.method protected processResponse(Landroid/os/Bundle;)Z
    .locals 2
    .param p1, "bundleNSDSResponses"    # Landroid/os/Bundle;

    .line 68
    if-nez p1, :cond_0

    .line 69
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ChangeActivation;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "responseCollection is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public shouldIncludeAuthHeader()Z
    .locals 1

    .line 77
    const/4 v0, 0x1

    return v0
.end method
