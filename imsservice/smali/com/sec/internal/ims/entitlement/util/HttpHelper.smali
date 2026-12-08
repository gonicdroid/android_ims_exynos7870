.class public Lcom/sec/internal/ims/entitlement/util/HttpHelper;
.super Ljava/lang/Object;
.source "HttpHelper.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field protected mHttpController:Lcom/sec/internal/ims/util/httpclient/HttpController;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 30
    const-class v0, Lcom/sec/internal/ims/entitlement/util/HttpHelper;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/util/HttpHelper;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/HttpController;->getInstance()Lcom/sec/internal/ims/util/httpclient/HttpController;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/util/HttpHelper;->mHttpController:Lcom/sec/internal/ims/util/httpclient/HttpController;

    .line 35
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 29
    sget-object v0, Lcom/sec/internal/ims/entitlement/util/HttpHelper;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method private buildHttpRequestCallback(Landroid/os/Message;)Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;
    .locals 1
    .param p1, "OnComplete"    # Landroid/os/Message;

    .line 107
    new-instance v0, Lcom/sec/internal/ims/entitlement/util/HttpHelper$1;

    invoke-direct {v0, p0, p1}, Lcom/sec/internal/ims/entitlement/util/HttpHelper$1;-><init>(Lcom/sec/internal/ims/entitlement/util/HttpHelper;Landroid/os/Message;)V

    .line 124
    .local v0, "callback":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;
    return-object v0
.end method

.method private createHttpRequestParams(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;Ljava/lang/String;Ljava/util/Map;Landroid/os/Message;)Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    .locals 2
    .param p1, "method"    # Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;
    .param p2, "url"    # Ljava/lang/String;
    .param p4, "onComplete"    # Landroid/os/Message;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Landroid/os/Message;",
            ")",
            "Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;"
        }
    .end annotation

    .line 101
    .local p3, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-direct {p0, p4}, Lcom/sec/internal/ims/entitlement/util/HttpHelper;->buildHttpRequestCallback(Landroid/os/Message;)Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;

    move-result-object v0

    .line 102
    .local v0, "callback":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;
    new-instance v1, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    invoke-direct {v1, p1, p2, p3, v0}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;-><init>(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;Ljava/lang/String;Ljava/util/Map;Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;)V

    .line 103
    .local v1, "requestParams":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    return-object v1
.end method

.method private static isContentMatching(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2
    .param p0, "orgType"    # Ljava/lang/String;
    .param p1, "targetType"    # Ljava/lang/String;

    .line 128
    nop

    .line 129
    invoke-static {p1}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 130
    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    .line 128
    return v0
.end method


# virtual methods
.method public executeMultipartRequest(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Landroid/os/Message;)V
    .locals 5
    .param p1, "method"    # Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;
    .param p2, "url"    # Ljava/lang/String;
    .param p5, "onComplete"    # Landroid/os/Message;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/util/httpclient/HttpPostBody;",
            ">;",
            "Landroid/os/Message;",
            ")V"
        }
    .end annotation

    .line 70
    .local p3, "header":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .local p4, "multipartsBody":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    invoke-direct {p0, p1, p2, p3, p5}, Lcom/sec/internal/ims/entitlement/util/HttpHelper;->createHttpRequestParams(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;Ljava/lang/String;Ljava/util/Map;Landroid/os/Message;)Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    move-result-object v0

    .line 71
    .local v0, "requestParams":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    const-string v1, "Content-Type"

    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 72
    .local v1, "headerContentType":Ljava/lang/String;
    if-eqz v1, :cond_0

    const-string v2, "multipart/"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/entitlement/util/HttpHelper;->isContentMatching(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 73
    sget-object v2, Lcom/sec/internal/ims/entitlement/util/HttpHelper;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "set multipart body"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    new-instance v2, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    const-string v3, "form-data;name=\"attachments\""

    const-string v4, "multipart/mixed"

    invoke-direct {v2, v3, v4, p4}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 76
    .local v2, "multipartBody":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setPostBody(Lcom/sec/internal/ims/util/httpclient/HttpPostBody;)V

    .line 77
    .end local v2    # "multipartBody":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    goto :goto_0

    .line 78
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/entitlement/util/HttpHelper;->LOG_TAG:Ljava/lang/String;

    const-string v3, "ContentType is not set properly for multipart request"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 81
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/util/HttpHelper;->mHttpController:Lcom/sec/internal/ims/util/httpclient/HttpController;

    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/util/httpclient/HttpController;->execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    .line 82
    return-void
.end method

.method public executeNSDSRequest(Ljava/lang/String;Ljava/util/Map;Lorg/json/JSONArray;Landroid/os/Message;)V
    .locals 7
    .param p1, "url"    # Ljava/lang/String;
    .param p3, "jsonArray"    # Lorg/json/JSONArray;
    .param p4, "onComplete"    # Landroid/os/Message;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lorg/json/JSONArray;",
            "Landroid/os/Message;",
            ")V"
        }
    .end annotation

    .line 65
    .local p2, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-virtual/range {v0 .. v6}, Lcom/sec/internal/ims/entitlement/util/HttpHelper;->executeNSDSRequest(Ljava/lang/String;Ljava/util/Map;Lorg/json/JSONArray;Landroid/os/Message;Ljavax/net/SocketFactory;Lcom/squareup/okhttp/Dns;)V

    .line 66
    return-void
.end method

.method public executeNSDSRequest(Ljava/lang/String;Ljava/util/Map;Lorg/json/JSONArray;Landroid/os/Message;Ljavax/net/SocketFactory;Lcom/squareup/okhttp/Dns;)V
    .locals 2
    .param p1, "url"    # Ljava/lang/String;
    .param p3, "jsonArray"    # Lorg/json/JSONArray;
    .param p4, "onComplete"    # Landroid/os/Message;
    .param p5, "socketFactory"    # Ljavax/net/SocketFactory;
    .param p6, "dns"    # Lcom/squareup/okhttp/Dns;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lorg/json/JSONArray;",
            "Landroid/os/Message;",
            "Ljavax/net/SocketFactory;",
            "Lcom/squareup/okhttp/Dns;",
            ")V"
        }
    .end annotation

    .line 53
    .local p2, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    sget-object v0, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->POST:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    invoke-direct {p0, v0, p1, p2, p4}, Lcom/sec/internal/ims/entitlement/util/HttpHelper;->createHttpRequestParams(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;Ljava/lang/String;Ljava/util/Map;Landroid/os/Message;)Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    move-result-object v0

    .line 54
    .local v0, "requestParams":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    if-eqz p5, :cond_0

    .line 55
    invoke-virtual {v0, p5}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setSocketFactory(Ljavax/net/SocketFactory;)V

    .line 57
    :cond_0
    if-eqz p6, :cond_1

    .line 58
    invoke-virtual {v0, p6}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setDns(Lcom/squareup/okhttp/Dns;)V

    .line 60
    :cond_1
    invoke-virtual {v0, p3}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setPostBody(Lorg/json/JSONArray;)V

    .line 61
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/util/HttpHelper;->mHttpController:Lcom/sec/internal/ims/util/httpclient/HttpController;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/util/httpclient/HttpController;->execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    .line 62
    return-void
.end method

.method public executeOAuthRequest(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;Ljava/lang/String;Ljava/util/Map;Lorg/json/JSONObject;Ljava/util/LinkedHashMap;ZLandroid/os/Message;)V
    .locals 3
    .param p1, "method"    # Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;
    .param p2, "url"    # Ljava/lang/String;
    .param p4, "jsonObject"    # Lorg/json/JSONObject;
    .param p6, "isQueryParamsEncoded"    # Z
    .param p7, "onComplete"    # Landroid/os/Message;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lorg/json/JSONObject;",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;Z",
            "Landroid/os/Message;",
            ")V"
        }
    .end annotation

    .line 88
    .local p3, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .local p5, "queryParams":Ljava/util/LinkedHashMap;, "Ljava/util/LinkedHashMap<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-direct {p0, p1, p2, p3, p7}, Lcom/sec/internal/ims/entitlement/util/HttpHelper;->createHttpRequestParams(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;Ljava/lang/String;Ljava/util/Map;Landroid/os/Message;)Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    move-result-object v0

    .line 89
    .local v0, "requestParams":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    if-eqz p4, :cond_0

    .line 90
    invoke-virtual {v0, p4}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setPostBody(Lorg/json/JSONObject;)V

    .line 93
    :cond_0
    if-eqz p5, :cond_1

    invoke-virtual {p5}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 94
    sget-object v1, Lcom/sec/internal/ims/entitlement/util/HttpHelper;->LOG_TAG:Ljava/lang/String;

    const-string v2, "executeOAuthRequest: added query parameters"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    new-instance v1, Lcom/sec/internal/ims/util/httpclient/HttpQueryParams;

    invoke-direct {v1, p5, p6}, Lcom/sec/internal/ims/util/httpclient/HttpQueryParams;-><init>(Ljava/util/LinkedHashMap;Z)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setQueryParams(Lcom/sec/internal/ims/util/httpclient/HttpQueryParams;)V

    .line 97
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/util/HttpHelper;->mHttpController:Lcom/sec/internal/ims/util/httpclient/HttpController;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/util/httpclient/HttpController;->execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    .line 98
    return-void
.end method

.method public executeRequest(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Landroid/os/Message;)V
    .locals 5
    .param p1, "method"    # Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;
    .param p2, "url"    # Ljava/lang/String;
    .param p4, "postBody"    # Ljava/lang/String;
    .param p5, "onComplete"    # Landroid/os/Message;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Landroid/os/Message;",
            ")V"
        }
    .end annotation

    .line 38
    .local p3, "header":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-direct {p0, p1, p2, p3, p5}, Lcom/sec/internal/ims/entitlement/util/HttpHelper;->createHttpRequestParams(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;Ljava/lang/String;Ljava/util/Map;Landroid/os/Message;)Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    move-result-object v0

    .line 39
    .local v0, "requestParams":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    const-string v1, "Content-Type"

    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 40
    .local v1, "headerContentType":Ljava/lang/String;
    if-eqz v1, :cond_0

    const-string v2, "application/x-www-form-urlencoded"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 42
    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setPostBody(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 43
    :catch_0
    move-exception v2

    .line 44
    .local v2, "exception":Lorg/json/JSONException;
    sget-object v3, Lcom/sec/internal/ims/entitlement/util/HttpHelper;->LOG_TAG:Ljava/lang/String;

    const-string v4, "Could not convert string to JSONObject"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 45
    .end local v2    # "exception":Lorg/json/JSONException;
    :goto_0
    goto :goto_1

    .line 46
    :cond_0
    if-eqz p4, :cond_1

    .line 47
    invoke-virtual {v0, p4}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setPostBody(Ljava/lang/String;)V

    .line 49
    :cond_1
    :goto_1
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/util/HttpHelper;->mHttpController:Lcom/sec/internal/ims/util/httpclient/HttpController;

    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/util/httpclient/HttpController;->execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    .line 50
    return-void
.end method
