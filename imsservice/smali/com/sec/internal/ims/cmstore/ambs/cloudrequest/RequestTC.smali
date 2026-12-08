.class public Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;
.super Lcom/sec/internal/ims/cmstore/ambs/globalsetting/BaseProvisionAPIRequest;
.source "RequestTC.java"


# static fields
.field private static final serialVersionUID:J = -0x1b0ca376feec41aeL


# instance fields
.field private final TAG:Ljava/lang/String;

.field private mTcId:Ljava/lang/String;

.field private mTcType:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;)V
    .locals 2
    .param p1, "callFlowListener"    # Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;

    .line 37
    const-string v0, "application/json"

    invoke-direct {p0, v0, p1}, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/BaseProvisionAPIRequest;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;)V

    .line 29
    const-class v0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;->TAG:Ljava/lang/String;

    .line 31
    const-string v0, "Url"

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;->mTcType:Ljava/lang/String;

    .line 33
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;->mTcId:Ljava/lang/String;

    .line 38
    move-object v0, p0

    .line 40
    .local v0, "httpInterface":Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    sget-object v1, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->GET:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;->setMethod(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;)V

    .line 42
    invoke-virtual {p0}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;->updateUrl()V

    .line 44
    new-instance v1, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC$1;

    invoke-direct {v1, p0, p1, v0}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC$1;-><init>(Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;)V

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;->setCallback(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;)V

    .line 93
    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;

    .line 23
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;->mTcId:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$002(Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;
    .param p1, "x1"    # Ljava/lang/String;

    .line 23
    iput-object p1, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;->mTcId:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;

    .line 23
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;

    .line 23
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;->mTcType:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;
    .param p1, "x1"    # Ljava/lang/String;

    .line 23
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;->goFailedCall(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;

    .line 23
    invoke-virtual {p0}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;->goSuccessfulCall()V

    return-void
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 23
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;->checkRetryAfter(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)I

    move-result v0

    return v0
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;
    .param p1, "x1"    # Ljava/lang/String;

    .line 23
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;->goFailedCall(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;
    .param p1, "x1"    # Ljava/lang/String;

    .line 23
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;->goFailedCall(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getRetryInstance(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;)Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    .locals 2
    .param p1, "callback"    # Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;

    .line 105
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;->TAG:Ljava/lang/String;

    const-string v1, "getRetryInstance"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    new-instance v0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;

    invoke-direct {v0, p1}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;)V

    return-object v0
.end method

.method public updateUrl()V
    .locals 2

    .line 96
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->CPS_HOST_NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/tc/v1/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "msgstoreoemtbs"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "?contentType=Url"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 99
    .local v0, "url":Ljava/lang/String;
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;->setUrl(Ljava/lang/String;)V

    .line 101
    return-void
.end method
