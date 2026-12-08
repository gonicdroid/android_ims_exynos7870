.class Lcom/sec/internal/ims/scab/CABXdmManager;
.super Ljava/lang/Object;
.source "CABXdmManager.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field private static final mCABRequestHttpMethodMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;",
            ">;"
        }
    .end annotation
.end field

.field private static final mMessageIdForParsingResponseMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mAddressBookUrl:Ljava/lang/String;

.field private mLineBanUrl:Ljava/lang/String;

.field private mResponseHandler:Lcom/sec/internal/ims/scab/CABXdmResponseHandler;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 25
    const-class v0, Lcom/sec/internal/ims/scab/CABXdmManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/scab/CABXdmManager;->LOG_TAG:Ljava/lang/String;

    .line 49
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/scab/CABXdmManager;->mCABRequestHttpMethodMap:Ljava/util/Map;

    .line 53
    sget-object v0, Lcom/sec/internal/ims/scab/CABXdmManager;->mCABRequestHttpMethodMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->GET:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    const-string v2, "getBANinfo"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 54
    sget-object v0, Lcom/sec/internal/ims/scab/CABXdmManager;->mCABRequestHttpMethodMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->GET:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    const-string v3, "getBusinessAddressBookRequest"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    sget-object v0, Lcom/sec/internal/ims/scab/CABXdmManager;->mCABRequestHttpMethodMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->GET:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    const-string v4, "getConsumerAddressBookRequest"

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    sget-object v0, Lcom/sec/internal/ims/scab/CABXdmManager;->mCABRequestHttpMethodMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->PUT:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    const-string/jumbo v5, "putConsumerAddressBookRequest"

    invoke-interface {v0, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    sget-object v0, Lcom/sec/internal/ims/scab/CABXdmManager;->mCABRequestHttpMethodMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->PUT:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    const-string/jumbo v6, "putConsumerContactRequest"

    invoke-interface {v0, v6, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    sget-object v0, Lcom/sec/internal/ims/scab/CABXdmManager;->mCABRequestHttpMethodMap:Ljava/util/Map;

    sget-object v1, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->DELETE:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    const-string v7, "deleteConsumerContactRequest"

    invoke-interface {v0, v7, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/scab/CABXdmManager;->mMessageIdForParsingResponseMap:Ljava/util/Map;

    .line 68
    sget-object v0, Lcom/sec/internal/ims/scab/CABXdmManager;->mMessageIdForParsingResponseMap:Ljava/util/Map;

    .line 69
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 68
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    sget-object v0, Lcom/sec/internal/ims/scab/CABXdmManager;->mMessageIdForParsingResponseMap:Ljava/util/Map;

    .line 71
    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 70
    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    sget-object v0, Lcom/sec/internal/ims/scab/CABXdmManager;->mMessageIdForParsingResponseMap:Ljava/util/Map;

    .line 73
    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 72
    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    sget-object v0, Lcom/sec/internal/ims/scab/CABXdmManager;->mMessageIdForParsingResponseMap:Ljava/util/Map;

    .line 75
    const/4 v1, 0x3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 74
    invoke-interface {v0, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    sget-object v0, Lcom/sec/internal/ims/scab/CABXdmManager;->mMessageIdForParsingResponseMap:Ljava/util/Map;

    .line 77
    const/4 v1, 0x4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 76
    invoke-interface {v0, v6, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    sget-object v0, Lcom/sec/internal/ims/scab/CABXdmManager;->mMessageIdForParsingResponseMap:Ljava/util/Map;

    .line 79
    const/4 v1, 0x5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 78
    invoke-interface {v0, v7, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    return-void
.end method

.method private buildReqestHeaders(Lcom/sec/internal/ims/scab/data/CABRequest;)Ljava/util/Map;
    .locals 6
    .param p1, "request"    # Lcom/sec/internal/ims/scab/data/CABRequest;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/scab/data/CABRequest;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 83
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 85
    .local v0, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SIT "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lcom/sec/internal/ims/scab/data/CABRequest;->mSIT:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Authorization"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 87
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABRequest;->mName:Ljava/lang/String;

    const-string v2, "getBANinfo"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "Accept"

    if-eqz v1, :cond_0

    .line 88
    const-string v1, "application/json"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    .line 89
    :cond_0
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABRequest;->mName:Ljava/lang/String;

    const-string v3, "getBusinessAddressBookRequest"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    const-string v3, "application/json,application/vnd.oma.cab-address-book+xml"

    if-eqz v1, :cond_1

    .line 90
    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    .line 92
    :cond_1
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABRequest;->mName:Ljava/lang/String;

    const-string v4, "getConsumerAddressBookRequest"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 93
    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 95
    :cond_2
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABRequest;->mName:Ljava/lang/String;

    const-string/jumbo v2, "putConsumerAddressBookRequest"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "Content-Type"

    const-string v3, "X-Associated-Id"

    const-string v4, "X-Client-UID"

    if-eqz v1, :cond_3

    .line 96
    const-string v1, "application/vnd.oma.cab-address-book+xml"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABRequest;->mUuid:Ljava/lang/String;

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABRequest;->mAssociatedIds:Ljava/lang/String;

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 99
    :cond_3
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABRequest;->mName:Ljava/lang/String;

    const-string/jumbo v5, "putConsumerContactRequest"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    const-string v5, "If-Match"

    if-eqz v1, :cond_4

    .line 100
    const-string v1, "application/xcap-el+xml"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABRequest;->mUuid:Ljava/lang/String;

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABRequest;->mEtag:Ljava/lang/String;

    invoke-interface {v0, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABRequest;->mAssociatedIds:Ljava/lang/String;

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 105
    :cond_4
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABRequest;->mName:Ljava/lang/String;

    const-string v2, "deleteConsumerContactRequest"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 106
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABRequest;->mUuid:Ljava/lang/String;

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABRequest;->mEtag:Ljava/lang/String;

    invoke-interface {v0, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABRequest;->mAssociatedIds:Ljava/lang/String;

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 110
    :cond_5
    sget-object v1, Lcom/sec/internal/ims/scab/CABXdmManager;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unknown request: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p1, Lcom/sec/internal/ims/scab/data/CABRequest;->mName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    :goto_0
    return-object v0
.end method

.method private executeRequest(Lcom/sec/internal/ims/scab/data/CABRequest;)V
    .locals 5
    .param p1, "request"    # Lcom/sec/internal/ims/scab/data/CABRequest;

    .line 141
    new-instance v0, Lcom/sec/internal/ims/scab/CABHttpTxn;

    invoke-direct {v0}, Lcom/sec/internal/ims/scab/CABHttpTxn;-><init>()V

    .line 143
    .local v0, "txn":Lcom/sec/internal/ims/scab/CABHttpTxn;
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/scab/CABXdmManager;->getRequestUrl(Lcom/sec/internal/ims/scab/data/CABRequest;)Ljava/lang/String;

    move-result-object v1

    .line 144
    .local v1, "url":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/scab/CABXdmManager;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "request url:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 145
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/scab/CABHttpTxn;->setRequestURL(Ljava/lang/String;)V

    .line 148
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/scab/CABXdmManager;->buildReqestHeaders(Lcom/sec/internal/ims/scab/data/CABRequest;)Ljava/util/Map;

    move-result-object v2

    .line 149
    .local v2, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/scab/CABHttpTxn;->setRequestHeaders(Ljava/util/Map;)V

    .line 152
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/scab/CABXdmManager;->getHttpRequestMethod(Lcom/sec/internal/ims/scab/data/CABRequest;)Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/scab/CABHttpTxn;->setRequestMethod(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;)V

    .line 155
    iget-object v3, p1, Lcom/sec/internal/ims/scab/data/CABRequest;->mBody:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/scab/CABXdmManager;->obtainParseResponseMessage(Lcom/sec/internal/ims/scab/data/CABRequest;)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/scab/CABHttpTxn;->executeRequest(Ljava/lang/String;Landroid/os/Message;)V

    .line 156
    return-void
.end method

.method private getHttpRequestMethod(Lcom/sec/internal/ims/scab/data/CABRequest;)Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;
    .locals 2
    .param p1, "request"    # Lcom/sec/internal/ims/scab/data/CABRequest;

    .line 132
    sget-object v0, Lcom/sec/internal/ims/scab/CABXdmManager;->mCABRequestHttpMethodMap:Ljava/util/Map;

    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABRequest;->mName:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    return-object v0
.end method

.method private getRequestUrl(Lcom/sec/internal/ims/scab/data/CABRequest;)Ljava/lang/String;
    .locals 3
    .param p1, "request"    # Lcom/sec/internal/ims/scab/data/CABRequest;

    .line 117
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 118
    .local v0, "url":Ljava/lang/StringBuilder;
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABRequest;->mName:Ljava/lang/String;

    const-string v2, "getBANinfo"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 119
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABXdmManager;->mLineBanUrl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 121
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABXdmManager;->mAddressBookUrl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 123
    :goto_0
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABRequest;->mEntity:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 124
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABRequest;->mContactId:Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 125
    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 126
    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABRequest;->mContactId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 128
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private invalidParam(Ljava/lang/String;)Z
    .locals 1
    .param p1, "val"    # Ljava/lang/String;

    .line 159
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private obtainParseResponseMessage(Lcom/sec/internal/ims/scab/data/CABRequest;)Landroid/os/Message;
    .locals 4
    .param p1, "request"    # Lcom/sec/internal/ims/scab/data/CABRequest;

    .line 136
    sget-object v0, Lcom/sec/internal/ims/scab/CABXdmManager;->mMessageIdForParsingResponseMap:Ljava/util/Map;

    iget-object v1, p1, Lcom/sec/internal/ims/scab/data/CABRequest;->mName:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 137
    .local v0, "messageId":I
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABXdmManager;->mResponseHandler:Lcom/sec/internal/ims/scab/CABXdmResponseHandler;

    iget v2, p1, Lcom/sec/internal/ims/scab/data/CABRequest;->mRid:I

    const/4 v3, -0x1

    invoke-virtual {v1, v0, v2, v3}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    return-object v1
.end method


# virtual methods
.method public deleteContact(Lcom/sec/internal/ims/xdm/event/XdmDeleteContactParams;)V
    .locals 12
    .param p1, "params"    # Lcom/sec/internal/ims/xdm/event/XdmDeleteContactParams;

    .line 249
    sget-object v0, Lcom/sec/internal/ims/scab/CABXdmManager;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "deleteContact(): params = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 251
    iget-object v0, p1, Lcom/sec/internal/ims/xdm/event/XdmDeleteContactParams;->mXui:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABXdmManager;->invalidParam(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p1, Lcom/sec/internal/ims/xdm/event/XdmDeleteContactParams;->mAccessToken:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABXdmManager;->invalidParam(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 260
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABXdmManager;->mResponseHandler:Lcom/sec/internal/ims/scab/CABXdmResponseHandler;

    iget-object v1, p1, Lcom/sec/internal/ims/xdm/event/XdmDeleteContactParams;->mCallback:Landroid/os/Message;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->addCallback(Landroid/os/Message;)I

    move-result v0

    .line 262
    .local v0, "rid":I
    new-instance v1, Lcom/sec/internal/ims/scab/data/CABRequest;

    iget-object v5, p1, Lcom/sec/internal/ims/xdm/event/XdmDeleteContactParams;->mXui:Ljava/lang/String;

    iget-object v6, p1, Lcom/sec/internal/ims/xdm/event/XdmDeleteContactParams;->mAccessToken:Ljava/lang/String;

    iget-object v7, p1, Lcom/sec/internal/ims/xdm/event/XdmDeleteContactParams;->mContactId:Ljava/lang/String;

    const/4 v8, 0x0

    iget-object v9, p1, Lcom/sec/internal/ims/xdm/event/XdmDeleteContactParams;->mAssociatedIds:Ljava/lang/String;

    iget-object v10, p1, Lcom/sec/internal/ims/xdm/event/XdmDeleteContactParams;->mUuid:Ljava/lang/String;

    iget-object v11, p1, Lcom/sec/internal/ims/xdm/event/XdmDeleteContactParams;->mEtag:Ljava/lang/String;

    const-string v4, "deleteConsumerContactRequest"

    move-object v2, v1

    move v3, v0

    invoke-direct/range {v2 .. v11}, Lcom/sec/internal/ims/scab/data/CABRequest;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 265
    .local v1, "request":Lcom/sec/internal/ims/scab/data/CABRequest;
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/scab/CABXdmManager;->executeRequest(Lcom/sec/internal/ims/scab/data/CABRequest;)V

    .line 266
    return-void

    .line 252
    .end local v0    # "rid":I
    .end local v1    # "request":Lcom/sec/internal/ims/scab/data/CABRequest;
    :cond_1
    :goto_0
    sget-object v0, Lcom/sec/internal/ims/scab/CABXdmManager;->LOG_TAG:Ljava/lang/String;

    const-string v1, "deleteContact(): invalid params"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 253
    iget-object v0, p1, Lcom/sec/internal/ims/xdm/event/XdmDeleteContactParams;->mCallback:Landroid/os/Message;

    if-eqz v0, :cond_2

    .line 254
    iget-object v0, p1, Lcom/sec/internal/ims/xdm/event/XdmDeleteContactParams;->mCallback:Landroid/os/Message;

    new-instance v1, Lcom/sec/internal/ims/xdm/event/XdmResponse;

    const/4 v2, 0x0

    const/4 v3, -0x1

    const-string v4, "invalid params"

    invoke-direct {v1, v2, v3, v4}, Lcom/sec/internal/ims/xdm/event/XdmResponse;-><init>(ZILjava/lang/String;)V

    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 255
    iget-object v0, p1, Lcom/sec/internal/ims/xdm/event/XdmDeleteContactParams;->mCallback:Landroid/os/Message;

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 257
    :cond_2
    return-void
.end method

.method public downloadContacts(Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsParams;)V
    .locals 5
    .param p1, "params"    # Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsParams;

    .line 163
    sget-object v0, Lcom/sec/internal/ims/scab/CABXdmManager;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "downloadContacts(): params = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    iget-object v0, p1, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsParams;->mXui:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABXdmManager;->invalidParam(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p1, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsParams;->mAccessToken:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABXdmManager;->invalidParam(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 174
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABXdmManager;->mResponseHandler:Lcom/sec/internal/ims/scab/CABXdmResponseHandler;

    iget-object v1, p1, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsParams;->mCallback:Landroid/os/Message;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->addCallback(Landroid/os/Message;)I

    move-result v0

    .line 177
    .local v0, "rid":I
    iget-object v1, p1, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsParams;->mHandler:Landroid/os/Handler;

    if-eqz v1, :cond_1

    .line 178
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABXdmManager;->mResponseHandler:Lcom/sec/internal/ims/scab/CABXdmResponseHandler;

    iget-object v2, p1, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsParams;->mHandler:Landroid/os/Handler;

    iget v3, p1, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsParams;->mWhat:I

    iget-object v4, p1, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsParams;->mUserObj:Ljava/lang/Object;

    invoke-virtual {v1, v0, v2, v3, v4}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->registerNotifyListener(ILandroid/os/Handler;ILjava/lang/Object;)V

    .line 180
    new-instance v1, Lcom/sec/internal/ims/scab/data/CABRequest;

    iget-object v2, p1, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsParams;->mXui:Ljava/lang/String;

    iget-object v3, p1, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsParams;->mAccessToken:Ljava/lang/String;

    const-string v4, "getBusinessAddressBookRequest"

    invoke-direct {v1, v0, v4, v2, v3}, Lcom/sec/internal/ims/scab/data/CABRequest;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .local v1, "request":Lcom/sec/internal/ims/scab/data/CABRequest;
    goto :goto_0

    .line 183
    .end local v1    # "request":Lcom/sec/internal/ims/scab/data/CABRequest;
    :cond_1
    new-instance v1, Lcom/sec/internal/ims/scab/data/CABRequest;

    iget-object v2, p1, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsParams;->mXui:Ljava/lang/String;

    iget-object v3, p1, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsParams;->mAccessToken:Ljava/lang/String;

    const-string v4, "getConsumerAddressBookRequest"

    invoke-direct {v1, v0, v4, v2, v3}, Lcom/sec/internal/ims/scab/data/CABRequest;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 187
    .restart local v1    # "request":Lcom/sec/internal/ims/scab/data/CABRequest;
    :goto_0
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/scab/CABXdmManager;->executeRequest(Lcom/sec/internal/ims/scab/data/CABRequest;)V

    .line 188
    return-void

    .line 166
    .end local v0    # "rid":I
    .end local v1    # "request":Lcom/sec/internal/ims/scab/data/CABRequest;
    :cond_2
    :goto_1
    sget-object v0, Lcom/sec/internal/ims/scab/CABXdmManager;->LOG_TAG:Ljava/lang/String;

    const-string v1, "downloadContacts(): invalid params"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 167
    iget-object v0, p1, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsParams;->mCallback:Landroid/os/Message;

    if-eqz v0, :cond_3

    .line 168
    iget-object v0, p1, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsParams;->mCallback:Landroid/os/Message;

    new-instance v1, Lcom/sec/internal/ims/xdm/event/XdmResponse;

    const/4 v2, 0x0

    const/4 v3, -0x1

    const-string v4, "invalid params"

    invoke-direct {v1, v2, v3, v4}, Lcom/sec/internal/ims/xdm/event/XdmResponse;-><init>(ZILjava/lang/String;)V

    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 169
    iget-object v0, p1, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsParams;->mCallback:Landroid/os/Message;

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 171
    :cond_3
    return-void
.end method

.method public getBanInfo(Lcom/sec/internal/ims/xdm/event/XdmGetBanParams;)V
    .locals 5
    .param p1, "params"    # Lcom/sec/internal/ims/xdm/event/XdmGetBanParams;

    .line 269
    sget-object v0, Lcom/sec/internal/ims/scab/CABXdmManager;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getBanInfo(): params = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 271
    iget-object v0, p1, Lcom/sec/internal/ims/xdm/event/XdmGetBanParams;->mXui:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABXdmManager;->invalidParam(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p1, Lcom/sec/internal/ims/xdm/event/XdmGetBanParams;->mAccessToken:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABXdmManager;->invalidParam(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 280
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABXdmManager;->mResponseHandler:Lcom/sec/internal/ims/scab/CABXdmResponseHandler;

    iget-object v1, p1, Lcom/sec/internal/ims/xdm/event/XdmGetBanParams;->mCallback:Landroid/os/Message;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->addCallback(Landroid/os/Message;)I

    move-result v0

    .line 282
    .local v0, "rid":I
    new-instance v1, Lcom/sec/internal/ims/scab/data/CABRequest;

    iget-object v2, p1, Lcom/sec/internal/ims/xdm/event/XdmGetBanParams;->mXui:Ljava/lang/String;

    iget-object v3, p1, Lcom/sec/internal/ims/xdm/event/XdmGetBanParams;->mAccessToken:Ljava/lang/String;

    const-string v4, "getBANinfo"

    invoke-direct {v1, v0, v4, v2, v3}, Lcom/sec/internal/ims/scab/data/CABRequest;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 284
    .local v1, "request":Lcom/sec/internal/ims/scab/data/CABRequest;
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/scab/CABXdmManager;->executeRequest(Lcom/sec/internal/ims/scab/data/CABRequest;)V

    .line 285
    return-void

    .line 272
    .end local v0    # "rid":I
    .end local v1    # "request":Lcom/sec/internal/ims/scab/data/CABRequest;
    :cond_1
    :goto_0
    sget-object v0, Lcom/sec/internal/ims/scab/CABXdmManager;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getBanInfo(): invalid params"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 273
    iget-object v0, p1, Lcom/sec/internal/ims/xdm/event/XdmGetBanParams;->mCallback:Landroid/os/Message;

    if-eqz v0, :cond_2

    .line 274
    iget-object v0, p1, Lcom/sec/internal/ims/xdm/event/XdmGetBanParams;->mCallback:Landroid/os/Message;

    const/4 v1, 0x0

    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 275
    iget-object v0, p1, Lcom/sec/internal/ims/xdm/event/XdmGetBanParams;->mCallback:Landroid/os/Message;

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 277
    :cond_2
    return-void
.end method

.method public init()V
    .locals 3

    .line 36
    sget-object v0, Lcom/sec/internal/ims/scab/CABXdmManager;->LOG_TAG:Ljava/lang/String;

    const-string v1, "init"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 38
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "ResponseHandler"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    .line 40
    .local v0, "thread":Landroid/os/HandlerThread;
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 41
    new-instance v1, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/sec/internal/ims/scab/CABXdmManager;->mResponseHandler:Lcom/sec/internal/ims/scab/CABXdmResponseHandler;

    .line 42
    return-void
.end method

.method public modifyContact(Lcom/sec/internal/ims/xdm/event/XdmModifyContactParams;)V
    .locals 13
    .param p1, "params"    # Lcom/sec/internal/ims/xdm/event/XdmModifyContactParams;

    .line 226
    sget-object v0, Lcom/sec/internal/ims/scab/CABXdmManager;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "modifyContact(): params = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    iget-object v0, p1, Lcom/sec/internal/ims/xdm/event/XdmModifyContactParams;->mXui:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABXdmManager;->invalidParam(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p1, Lcom/sec/internal/ims/xdm/event/XdmModifyContactParams;->mAccessToken:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABXdmManager;->invalidParam(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 237
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABXdmManager;->mResponseHandler:Lcom/sec/internal/ims/scab/CABXdmResponseHandler;

    iget-object v1, p1, Lcom/sec/internal/ims/xdm/event/XdmModifyContactParams;->mCallback:Landroid/os/Message;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->addCallback(Landroid/os/Message;)I

    move-result v0

    .line 239
    .local v0, "rid":I
    iget-object v1, p1, Lcom/sec/internal/ims/xdm/event/XdmModifyContactParams;->mContact:Lcom/sec/internal/ims/scab/Contact;

    const/4 v2, 0x1

    .line 240
    invoke-static {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->getContactElement(Lcom/sec/internal/ims/scab/Contact;Z)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v1

    .line 239
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlCreator;->toXml(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Ljava/lang/String;

    move-result-object v1

    .line 242
    .local v1, "body":Ljava/lang/String;
    new-instance v12, Lcom/sec/internal/ims/scab/data/CABRequest;

    iget-object v5, p1, Lcom/sec/internal/ims/xdm/event/XdmModifyContactParams;->mXui:Ljava/lang/String;

    iget-object v6, p1, Lcom/sec/internal/ims/xdm/event/XdmModifyContactParams;->mAccessToken:Ljava/lang/String;

    iget-object v7, p1, Lcom/sec/internal/ims/xdm/event/XdmModifyContactParams;->mContactId:Ljava/lang/String;

    iget-object v9, p1, Lcom/sec/internal/ims/xdm/event/XdmModifyContactParams;->mAssociatedIds:Ljava/lang/String;

    iget-object v10, p1, Lcom/sec/internal/ims/xdm/event/XdmModifyContactParams;->mUuid:Ljava/lang/String;

    iget-object v11, p1, Lcom/sec/internal/ims/xdm/event/XdmModifyContactParams;->mEtag:Ljava/lang/String;

    const-string/jumbo v4, "putConsumerContactRequest"

    move-object v2, v12

    move v3, v0

    move-object v8, v1

    invoke-direct/range {v2 .. v11}, Lcom/sec/internal/ims/scab/data/CABRequest;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 245
    .local v2, "request":Lcom/sec/internal/ims/scab/data/CABRequest;
    invoke-direct {p0, v2}, Lcom/sec/internal/ims/scab/CABXdmManager;->executeRequest(Lcom/sec/internal/ims/scab/data/CABRequest;)V

    .line 246
    return-void

    .line 229
    .end local v0    # "rid":I
    .end local v1    # "body":Ljava/lang/String;
    .end local v2    # "request":Lcom/sec/internal/ims/scab/data/CABRequest;
    :cond_1
    :goto_0
    sget-object v0, Lcom/sec/internal/ims/scab/CABXdmManager;->LOG_TAG:Ljava/lang/String;

    const-string v1, "modifyContact(): invalid params"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    iget-object v0, p1, Lcom/sec/internal/ims/xdm/event/XdmModifyContactParams;->mCallback:Landroid/os/Message;

    if-eqz v0, :cond_2

    .line 231
    iget-object v0, p1, Lcom/sec/internal/ims/xdm/event/XdmModifyContactParams;->mCallback:Landroid/os/Message;

    new-instance v1, Lcom/sec/internal/ims/xdm/event/XdmResponse;

    const/4 v2, 0x0

    const/4 v3, -0x1

    const-string v4, "invalid params"

    invoke-direct {v1, v2, v3, v4}, Lcom/sec/internal/ims/xdm/event/XdmResponse;-><init>(ZILjava/lang/String;)V

    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 232
    iget-object v0, p1, Lcom/sec/internal/ims/xdm/event/XdmModifyContactParams;->mCallback:Landroid/os/Message;

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 234
    :cond_2
    return-void
.end method

.method public populateWsgRequestUrl(Ljava/lang/String;)V
    .locals 2
    .param p1, "wsgBaseUrl"    # Ljava/lang/String;

    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/phone20/lineManagement/v1/lines/ban/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABXdmManager;->mLineBanUrl:Ljava/lang/String;

    .line 46
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/phone20/AB_Management/v1/addressBook/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABXdmManager;->mAddressBookUrl:Ljava/lang/String;

    .line 47
    return-void
.end method

.method public uploadContacts(Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;)V
    .locals 14
    .param p1, "params"    # Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;

    .line 191
    sget-object v0, Lcom/sec/internal/ims/scab/CABXdmManager;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "uploadContacts(): params = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    iget-object v0, p1, Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;->mXui:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABXdmManager;->invalidParam(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_3

    iget-object v0, p1, Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;->mAccessToken:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABXdmManager;->invalidParam(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 202
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABXdmManager;->mResponseHandler:Lcom/sec/internal/ims/scab/CABXdmResponseHandler;

    iget-object v2, p1, Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;->mCallback:Landroid/os/Message;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/scab/CABXdmResponseHandler;->addCallback(Landroid/os/Message;)I

    move-result v0

    .line 204
    .local v0, "rid":I
    const-string v2, ""

    .line 205
    .local v2, "body":Ljava/lang/String;
    const-string v13, ""

    .line 207
    .local v13, "contactId":Ljava/lang/String;
    iget-object v3, p1, Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;->mEtag:Ljava/lang/String;

    if-nez v3, :cond_1

    .line 208
    iget-object v1, p1, Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;->mContactList:Ljava/util/List;

    .line 209
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->getAddressBookElement(Ljava/util/List;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v1

    .line 208
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlCreator;->toXml(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Ljava/lang/String;

    move-result-object v1

    .line 210
    .end local v2    # "body":Ljava/lang/String;
    .local v1, "body":Ljava/lang/String;
    new-instance v2, Lcom/sec/internal/ims/scab/data/CABRequest;

    iget-object v6, p1, Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;->mXui:Ljava/lang/String;

    iget-object v7, p1, Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;->mAccessToken:Ljava/lang/String;

    const/4 v8, 0x0

    iget-object v10, p1, Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;->mAssociatedIds:Ljava/lang/String;

    iget-object v11, p1, Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;->mUuid:Ljava/lang/String;

    const/4 v12, 0x0

    const-string/jumbo v5, "putConsumerAddressBookRequest"

    move-object v3, v2

    move v4, v0

    move-object v9, v1

    invoke-direct/range {v3 .. v12}, Lcom/sec/internal/ims/scab/data/CABRequest;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .local v2, "request":Lcom/sec/internal/ims/scab/data/CABRequest;
    goto :goto_1

    .line 213
    .end local v1    # "body":Ljava/lang/String;
    .local v2, "body":Ljava/lang/String;
    :cond_1
    iget-object v3, p1, Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;->mContactList:Ljava/util/List;

    if-eqz v3, :cond_2

    iget-object v3, p1, Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;->mContactList:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_2

    .line 214
    iget-object v3, p1, Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;->mContactList:Ljava/util/List;

    .line 215
    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/scab/Contact;

    const/4 v4, 0x1

    invoke-static {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlDataStructureWrapper;->getContactElement(Lcom/sec/internal/ims/scab/Contact;Z)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v3

    .line 214
    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlCreator;->toXml(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Ljava/lang/String;

    move-result-object v2

    .line 217
    iget-object v3, p1, Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;->mContactList:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/scab/Contact;

    iget-object v1, v1, Lcom/sec/internal/ims/scab/Contact;->mContactId:Ljava/lang/String;

    .end local v13    # "contactId":Ljava/lang/String;
    .local v1, "contactId":Ljava/lang/String;
    goto :goto_0

    .line 219
    .end local v1    # "contactId":Ljava/lang/String;
    .restart local v13    # "contactId":Ljava/lang/String;
    :cond_2
    move-object v1, v13

    .end local v13    # "contactId":Ljava/lang/String;
    .restart local v1    # "contactId":Ljava/lang/String;
    :goto_0
    new-instance v13, Lcom/sec/internal/ims/scab/data/CABRequest;

    iget-object v6, p1, Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;->mXui:Ljava/lang/String;

    iget-object v7, p1, Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;->mAccessToken:Ljava/lang/String;

    iget-object v10, p1, Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;->mAssociatedIds:Ljava/lang/String;

    iget-object v11, p1, Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;->mUuid:Ljava/lang/String;

    iget-object v12, p1, Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;->mEtag:Ljava/lang/String;

    const-string/jumbo v5, "putConsumerContactRequest"

    move-object v3, v13

    move v4, v0

    move-object v8, v1

    move-object v9, v2

    invoke-direct/range {v3 .. v12}, Lcom/sec/internal/ims/scab/data/CABRequest;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object v13, v1

    move-object v1, v2

    move-object v2, v3

    .line 222
    .local v1, "body":Ljava/lang/String;
    .local v2, "request":Lcom/sec/internal/ims/scab/data/CABRequest;
    .restart local v13    # "contactId":Ljava/lang/String;
    :goto_1
    invoke-direct {p0, v2}, Lcom/sec/internal/ims/scab/CABXdmManager;->executeRequest(Lcom/sec/internal/ims/scab/data/CABRequest;)V

    .line 223
    return-void

    .line 194
    .end local v0    # "rid":I
    .end local v1    # "body":Ljava/lang/String;
    .end local v2    # "request":Lcom/sec/internal/ims/scab/data/CABRequest;
    .end local v13    # "contactId":Ljava/lang/String;
    :cond_3
    :goto_2
    sget-object v0, Lcom/sec/internal/ims/scab/CABXdmManager;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "uploadContacts(): invalid params"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    iget-object v0, p1, Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;->mCallback:Landroid/os/Message;

    if-eqz v0, :cond_4

    .line 196
    iget-object v0, p1, Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;->mCallback:Landroid/os/Message;

    new-instance v2, Lcom/sec/internal/ims/xdm/event/XdmResponse;

    const/4 v3, -0x1

    const-string v4, "invalid params"

    invoke-direct {v2, v1, v3, v4}, Lcom/sec/internal/ims/xdm/event/XdmResponse;-><init>(ZILjava/lang/String;)V

    iput-object v2, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 197
    iget-object v0, p1, Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;->mCallback:Landroid/os/Message;

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 199
    :cond_4
    return-void
.end method
