.class public Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/DeviceAccessSteering;
.super Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;
.source "DeviceAccessSteering.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private mDeviceGroup:Ljava/lang/String;

.field private mDeviceInfo:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInfo;

.field private mPoliciesFingerprint:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 26
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/DeviceAccessSteering;

    .line 27
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/DeviceAccessSteering;->LOG_TAG:Ljava/lang/String;

    .line 26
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

    .line 22
    invoke-direct/range {p0 .. p7}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Landroid/os/Messenger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 23
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/DeviceAccessSteering;->LOG_TAG:Ljava/lang/String;

    const-string v1, "created."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 24
    return-void
.end method


# virtual methods
.method public buildRequests(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;)[Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;
    .locals 10
    .param p1, "nsdsCommonParams"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;

    .line 35
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/DeviceAccessSteering;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    invoke-virtual {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->getNSDSClient()Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSClient;

    move-result-object v0

    .line 36
    .local v0, "nsdsClient":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSClient;
    new-instance v1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    move-object v9, v1

    .line 37
    .local v9, "messageIdGenerator":Ljava/util/concurrent/atomic/AtomicInteger;
    nop

    .line 38
    invoke-virtual {v9}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v2

    .line 39
    invoke-virtual {p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;->getChallengeResponse()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;->getAkaToken()Ljava/lang/String;

    move-result-object v5

    .line 40
    invoke-virtual {p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;->getImsiEap()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;->getDeviceId()Ljava/lang/String;

    move-result-object v8

    .line 37
    const/4 v3, 0x1

    const/4 v6, 0x0

    move-object v1, v0

    invoke-virtual/range {v1 .. v8}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSClient;->buildAuthenticationRequest(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Request3gppAuthentication;

    move-result-object v7

    .line 41
    .local v7, "requestAuthentication":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;
    invoke-virtual {v9}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v2

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/DeviceAccessSteering;->mDeviceGroup:Ljava/lang/String;

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/DeviceAccessSteering;->mPoliciesFingerprint:Ljava/lang/String;

    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/DeviceAccessSteering;->mDeviceInfo:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInfo;

    .line 42
    invoke-virtual {p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSCommonParameters;->getDeviceId()Ljava/lang/String;

    move-result-object v6

    .line 41
    invoke-virtual/range {v1 .. v6}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSClient;->buildManageSteeringRequest(ILjava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInfo;Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestManageSteering;

    move-result-object v1

    .line 44
    .local v1, "requestManageSteering":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;
    const/4 v2, 0x2

    new-array v2, v2, [Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSRequest;

    const/4 v3, 0x0

    aput-object v7, v2, v3

    const/4 v3, 0x1

    aput-object v1, v2, v3

    return-object v2
.end method

.method protected executeOperationWithChallenge()V
    .locals 3

    .line 59
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/DeviceAccessSteering;->mBaseFlowImpl:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;

    new-instance v1, Landroid/os/Messenger;

    invoke-direct {v1, p0}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    const/16 v2, 0x2e

    invoke-virtual {v0, v2, p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;->performOperation(ILcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/NSDSBaseProcedure;Landroid/os/Messenger;)V

    .line 60
    return-void
.end method

.method protected getResponseMessage()Landroid/os/Message;
    .locals 2

    .line 49
    const/4 v0, 0x0

    const/16 v1, 0x75

    invoke-static {v0, v1}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object v0

    return-object v0
.end method

.method protected processResponse(Landroid/os/Bundle;)Z
    .locals 5
    .param p1, "bundleNSDSResponses"    # Landroid/os/Bundle;

    .line 64
    const/4 v0, 0x0

    .line 65
    .local v0, "responseManageSteering":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageSteering;
    const/4 v1, 0x1

    if-eqz p1, :cond_0

    .line 66
    const-string v2, "manageSteering"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    move-object v0, v2

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageSteering;

    .line 67
    new-array v2, v1, [Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    .line 68
    .local v2, "nsdsResponses":[Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/DeviceAccessSteering;->retryForServerError([Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 69
    return v3

    .line 72
    .end local v2    # "nsdsResponses":[Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;
    :cond_0
    if-eqz v0, :cond_1

    .line 73
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/DeviceAccessSteering;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "responseManageSteering responseCode:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageSteering;->responseCode:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 76
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/DeviceAccessSteering;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "responseManageSteering is null"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    :goto_0
    return v1
.end method

.method public shouldIncludeAuthHeader()Z
    .locals 1

    .line 54
    iget-boolean v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/DeviceAccessSteering;->mIncludeAuthorizationHeader:Z

    return v0
.end method

.method public updateAccessSteering(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInfo;Z)V
    .locals 0
    .param p1, "deviceGroup"    # Ljava/lang/String;
    .param p2, "policiesFingerprint"    # Ljava/lang/String;
    .param p3, "deviceInfo"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInfo;
    .param p4, "includeAuthorizationHeader"    # Z

    .line 83
    iput-object p2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/DeviceAccessSteering;->mPoliciesFingerprint:Ljava/lang/String;

    .line 84
    iput-object p3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/DeviceAccessSteering;->mDeviceInfo:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceInfo;

    .line 85
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/DeviceAccessSteering;->mDeviceGroup:Ljava/lang/String;

    .line 86
    iput-boolean p4, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/DeviceAccessSteering;->mIncludeAuthorizationHeader:Z

    .line 87
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/DeviceAccessSteering;->executeOperationWithChallenge()V

    .line 88
    return-void
.end method
