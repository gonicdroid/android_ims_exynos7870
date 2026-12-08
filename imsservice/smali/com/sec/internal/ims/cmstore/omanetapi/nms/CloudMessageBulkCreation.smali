.class public Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageBulkCreation;
.super Lcom/sec/internal/omanetapi/nms/BulkCreation;
.source "CloudMessageBulkCreation.java"


# static fields
.field private static final serialVersionUID:J = 0x2c51a34e29b2c54bL


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;Lcom/sec/internal/ims/cmstore/params/ParamBulkCreation;)V
    .locals 13
    .param p1, "callFlowListener"    # Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;
    .param p2, "uploadparam"    # Lcom/sec/internal/ims/cmstore/params/ParamBulkCreation;

    .line 35
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getNmsHost()Ljava/lang/String;

    move-result-object v0

    .line 36
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getOMAApiVersion()Ljava/lang/String;

    move-result-object v1

    .line 37
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v2

    invoke-interface {v2}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getStoreName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p2, Lcom/sec/internal/ims/cmstore/params/ParamBulkCreation;->mLine:Ljava/lang/String;

    .line 35
    invoke-direct {p0, v0, v1, v2, v3}, Lcom/sec/internal/omanetapi/nms/BulkCreation;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 40
    iget-object v0, p2, Lcom/sec/internal/ims/cmstore/params/ParamBulkCreation;->uploadObjectInfo:Landroid/util/Pair;

    .line 42
    .local v0, "pair":Landroid/util/Pair;, "Landroid/util/Pair<Lcom/sec/internal/omanetapi/nms/data/ObjectList;Ljava/util/List<Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;>;"
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/omanetapi/nms/data/ObjectList;

    .line 43
    .local v1, "object":Lcom/sec/internal/omanetapi/nms/data/ObjectList;
    iget-object v2, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object v8, v2

    check-cast v8, Ljava/util/List;

    .line 45
    .local v8, "payloads":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    iget-object v9, p2, Lcom/sec/internal/ims/cmstore/params/ParamBulkCreation;->mLine:Ljava/lang/String;

    .line 46
    .local v9, "line":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v2

    invoke-interface {v2, v9}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getValidTokenByLine(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 47
    .local v10, "pat":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v2

    invoke-interface {v2}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getContentType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2, v10}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageBulkCreation;->initCommonRequestHeaders(Ljava/lang/String;Ljava/lang/String;)V

    .line 48
    const/4 v2, 0x1

    invoke-virtual {p0, v1, v2, v8}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageBulkCreation;->initPostRequest(Lcom/sec/internal/omanetapi/nms/data/ObjectList;ZLjava/util/List;)V

    .line 49
    const-wide/32 v2, 0x493e0

    invoke-virtual {p0, v2, v3}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageBulkCreation;->setWriteTimeout(J)V

    .line 51
    move-object v7, p0

    .line 52
    .local v7, "httpInterface":Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    move-object v4, v1

    .line 53
    .local v4, "inputobj":Lcom/sec/internal/omanetapi/nms/data/ObjectList;
    iget-object v11, p2, Lcom/sec/internal/ims/cmstore/params/ParamBulkCreation;->bufferDbParamList:Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    .line 55
    .local v11, "bufferDbInfo":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    new-instance v12, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageBulkCreation$1;

    move-object v2, v12

    move-object v3, p0

    move-object v5, v11

    move-object v6, p1

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageBulkCreation$1;-><init>(Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageBulkCreation;Lcom/sec/internal/omanetapi/nms/data/ObjectList;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;)V

    invoke-virtual {p0, v12}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageBulkCreation;->setCallback(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;)V

    .line 145
    return-void
.end method


# virtual methods
.method public getRetryInstance(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;)Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    .locals 2
    .param p1, "callback"    # Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;

    .line 149
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v0

    invoke-virtual {p0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageBulkCreation;->getBoxId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getValidTokenByLine(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 150
    .local v0, "pat":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getContentType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageBulkCreation;->initCommonRequestHeaders(Ljava/lang/String;Ljava/lang/String;)V

    .line 151
    return-object p0
.end method
