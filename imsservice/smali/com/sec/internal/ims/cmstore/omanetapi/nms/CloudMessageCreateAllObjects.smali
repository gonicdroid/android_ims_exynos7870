.class public Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageCreateAllObjects;
.super Lcom/sec/internal/omanetapi/nms/AllObjects;
.source "CloudMessageCreateAllObjects.java"


# static fields
.field private static final serialVersionUID:J = 0x2c51a34e29b2c54bL


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;Lcom/sec/internal/ims/cmstore/params/ParamObjectUpload;)V
    .locals 13
    .param p1, "callFlowListener"    # Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;
    .param p2, "uploadparam"    # Lcom/sec/internal/ims/cmstore/params/ParamObjectUpload;

    .line 29
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getNmsHost()Ljava/lang/String;

    move-result-object v0

    .line 30
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getOMAApiVersion()Ljava/lang/String;

    move-result-object v1

    .line 31
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v2

    invoke-interface {v2}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getStoreName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p2, Lcom/sec/internal/ims/cmstore/params/ParamObjectUpload;->bufferDbParam:Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    iget-object v3, v3, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mLine:Ljava/lang/String;

    .line 29
    invoke-direct {p0, v0, v1, v2, v3}, Lcom/sec/internal/omanetapi/nms/AllObjects;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    iget-object v0, p2, Lcom/sec/internal/ims/cmstore/params/ParamObjectUpload;->uploadObjectInfo:Landroid/util/Pair;

    .line 36
    .local v0, "pair":Landroid/util/Pair;, "Landroid/util/Pair<Lcom/sec/internal/omanetapi/nms/data/Object;Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/omanetapi/nms/data/Object;

    .line 37
    .local v1, "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    iget-object v2, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object v8, v2

    check-cast v8, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    .line 39
    .local v8, "payloads":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    iget-object v2, p2, Lcom/sec/internal/ims/cmstore/params/ParamObjectUpload;->bufferDbParam:Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    iget-object v9, v2, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mLine:Ljava/lang/String;

    .line 40
    .local v9, "line":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v2

    invoke-interface {v2, v9}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getValidTokenByLine(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 41
    .local v10, "pat":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v2

    invoke-interface {v2}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getContentType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2, v10}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageCreateAllObjects;->initCommonRequestHeaders(Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    const/4 v2, 0x1

    invoke-virtual {p0, v1, v2, v8}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageCreateAllObjects;->initPostRequest(Lcom/sec/internal/omanetapi/nms/data/Object;ZLcom/sec/internal/ims/util/httpclient/HttpPostBody;)V

    .line 44
    move-object v5, p0

    .line 45
    .local v5, "httpInterface":Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    move-object v7, v1

    .line 46
    .local v7, "inputobj":Lcom/sec/internal/omanetapi/nms/data/Object;
    iget-object v11, p2, Lcom/sec/internal/ims/cmstore/params/ParamObjectUpload;->bufferDbParam:Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    .line 48
    .local v11, "bufferDbInfo":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    new-instance v12, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageCreateAllObjects$1;

    move-object v2, v12

    move-object v3, p0

    move-object v4, p1

    move-object v6, v11

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageCreateAllObjects$1;-><init>(Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageCreateAllObjects;Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;Lcom/sec/internal/omanetapi/nms/data/Object;)V

    invoke-virtual {p0, v12}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageCreateAllObjects;->setCallback(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;)V

    .line 101
    return-void
.end method


# virtual methods
.method public getRetryInstance(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;)Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    .locals 2
    .param p1, "callback"    # Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;

    .line 105
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v0

    invoke-virtual {p0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageCreateAllObjects;->getBoxId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getValidTokenByLine(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 106
    .local v0, "pat":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getContentType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageCreateAllObjects;->initCommonRequestHeaders(Ljava/lang/String;Ljava/lang/String;)V

    .line 107
    return-object p0
.end method
