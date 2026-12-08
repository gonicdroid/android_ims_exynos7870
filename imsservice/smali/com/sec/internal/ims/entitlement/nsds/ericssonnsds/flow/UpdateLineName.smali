.class public Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/UpdateLineName;
.super Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;
.source "UpdateLineName.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private mLineId:J

.field private mLineName:Ljava/lang/String;

.field private mLineNameUpdateListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/LineNameUpdateListener;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 17
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/UpdateLineName;

    .line 18
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/UpdateLineName;->LOG_TAG:Ljava/lang/String;

    .line 17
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
    invoke-direct/range {p0 .. p7}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Landroid/os/Messenger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 27
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/UpdateLineName;->LOG_TAG:Ljava/lang/String;

    const-string v1, "created."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 28
    return-void
.end method


# virtual methods
.method protected processResponse(Landroid/os/Bundle;)Z
    .locals 6
    .param p1, "bundleNSDSResponses"    # Landroid/os/Bundle;

    .line 32
    const/4 v0, 0x0

    .line 33
    .local v0, "responseManageService":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;
    if-eqz p1, :cond_0

    .line 34
    const-string v1, "manageService"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    move-object v0, v1

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;

    .line 36
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/UpdateLineName;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "processResponse"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 37
    const/4 v1, 0x0

    .line 38
    .local v1, "updateStatus":Z
    if-eqz v0, :cond_1

    iget v2, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageService;->responseCode:I

    const/16 v3, 0x3e8

    if-ne v2, v3, :cond_1

    .line 40
    const/4 v1, 0x1

    .line 42
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/UpdateLineName;->mLineNameUpdateListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/LineNameUpdateListener;

    if-eqz v2, :cond_2

    .line 43
    iget-wide v3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/UpdateLineName;->mLineId:J

    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/UpdateLineName;->mLineName:Ljava/lang/String;

    invoke-interface {v2, v3, v4, v5, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/LineNameUpdateListener;->onLineNameUpdated(JLjava/lang/String;Z)V

    .line 45
    :cond_2
    const/4 v2, 0x1

    return v2
.end method

.method public updateLineName(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/LineNameUpdateListener;)V
    .locals 2
    .param p1, "lineId"    # J
    .param p3, "lineName"    # Ljava/lang/String;
    .param p4, "serviceName"    # Ljava/lang/String;
    .param p5, "serviceInstanceId"    # Ljava/lang/String;
    .param p6, "lineNameUpdateListener"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/LineNameUpdateListener;

    .line 53
    iput-wide p1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/UpdateLineName;->mLineId:J

    .line 54
    iput-object p3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/UpdateLineName;->mLineName:Ljava/lang/String;

    .line 55
    iput-object p6, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/UpdateLineName;->mLineNameUpdateListener:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/LineNameUpdateListener;

    .line 56
    const/4 v0, 0x7

    iput v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/UpdateLineName;->mOperation:I

    .line 57
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/UpdateLineName;->mIncludeServiceItem:Z

    .line 58
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/UpdateLineName;->mServiceItem:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceItem;

    .line 59
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/UpdateLineName;->mIncludeServiceInstance:Z

    .line 61
    new-instance v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;

    invoke-direct {v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/UpdateLineName;->mServiceInstance:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;

    .line 62
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/UpdateLineName;->mServiceInstance:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;

    iput-object p4, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->serviceName:Ljava/lang/String;

    .line 63
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/UpdateLineName;->mServiceInstance:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;

    iput-object p5, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->serviceInstanceId:Ljava/lang/String;

    .line 64
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/UpdateLineName;->mServiceInstance:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;

    iput-object p3, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->friendlyName:Ljava/lang/String;

    .line 66
    iput-boolean v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/UpdateLineName;->mIncludeAuthorizationHeader:Z

    .line 67
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/UpdateLineName;->executeOperationWithChallenge()V

    .line 68
    return-void
.end method
