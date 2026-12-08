.class public Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageDeleteIndividualObject;
.super Lcom/sec/internal/omanetapi/nms/IndividualObject;
.source "CloudMessageDeleteIndividualObject.java"


# static fields
.field private static final serialVersionUID:J = 0x7139036afbcc6ca2L


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;Ljava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)V
    .locals 7
    .param p1, "callFlowListener"    # Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;
    .param p2, "objectId"    # Ljava/lang/String;
    .param p3, "dbparam"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    .line 24
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getNmsHost()Ljava/lang/String;

    move-result-object v2

    .line 25
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getOMAApiVersion()Ljava/lang/String;

    move-result-object v3

    .line 26
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getStoreName()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p3, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mLine:Ljava/lang/String;

    .line 24
    move-object v1, p0

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/omanetapi/nms/IndividualObject;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 29
    move-object v0, p0

    .line 32
    .local v0, "httpInterface":Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    iget-object v1, p3, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mLine:Ljava/lang/String;

    .line 33
    .local v1, "line":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v2

    invoke-interface {v2, v1}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getValidTokenByLine(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 34
    .local v2, "pat":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v3

    invoke-interface {v3}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getContentType()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageDeleteIndividualObject;->initCommonRequestHeaders(Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    invoke-virtual {p0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageDeleteIndividualObject;->initDeleteRequest()V

    .line 37
    new-instance v3, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageDeleteIndividualObject$1;

    invoke-direct {v3, p0, p3, p1, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageDeleteIndividualObject$1;-><init>(Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageDeleteIndividualObject;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;)V

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageDeleteIndividualObject;->setCallback(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;)V

    .line 74
    return-void
.end method


# virtual methods
.method public getRetryInstance(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;)Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    .locals 2
    .param p1, "callback"    # Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;

    .line 78
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v0

    invoke-virtual {p0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageDeleteIndividualObject;->getBoxId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getValidTokenByLine(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 79
    .local v0, "pat":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getContentType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageDeleteIndividualObject;->initCommonRequestHeaders(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    return-object p0
.end method
