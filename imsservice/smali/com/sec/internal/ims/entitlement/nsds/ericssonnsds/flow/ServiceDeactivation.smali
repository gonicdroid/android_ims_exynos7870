.class public Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ServiceDeactivation;
.super Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;
.source "ServiceDeactivation.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 12
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ServiceDeactivation;

    .line 13
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ServiceDeactivation;->LOG_TAG:Ljava/lang/String;

    .line 12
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

    .line 17
    invoke-direct/range {p0 .. p7}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/OperationUsingManageService;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/BaseFlowImpl;Landroid/os/Messenger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 18
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ServiceDeactivation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "created."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 19
    return-void
.end method


# virtual methods
.method public deactivateService(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 2
    .param p1, "serviceName"    # Ljava/lang/String;
    .param p2, "serviceInstanceId"    # Ljava/lang/String;
    .param p3, "includeAuthorizationHeader"    # Z

    .line 28
    const/4 v0, 0x2

    iput v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ServiceDeactivation;->mOperation:I

    .line 29
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ServiceDeactivation;->mIncludeServiceItem:Z

    .line 30
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ServiceDeactivation;->mServiceItem:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceItem;

    .line 31
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ServiceDeactivation;->mIncludeServiceInstance:Z

    .line 32
    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 38
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;

    invoke-direct {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ServiceDeactivation;->mServiceInstance:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;

    .line 39
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ServiceDeactivation;->mServiceInstance:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;

    iput-object p1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->serviceName:Ljava/lang/String;

    .line 40
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ServiceDeactivation;->mServiceInstance:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;

    iput-object p2, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceInstance;->serviceInstanceId:Ljava/lang/String;

    .line 42
    iput-boolean p3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ServiceDeactivation;->mIncludeAuthorizationHeader:Z

    .line 43
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ServiceDeactivation;->executeOperationWithChallenge()V

    .line 44
    return-void

    .line 33
    :cond_1
    :goto_0
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/flow/ServiceDeactivation;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "serviceName and serviceInstanceId cannot be null when service instance is required"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 36
    return-void
.end method
