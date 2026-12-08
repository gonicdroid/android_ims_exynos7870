.class public Lcom/sec/internal/ims/aec/AECSharedInfo;
.super Ljava/lang/Object;
.source "AECSharedInfo.java"


# instance fields
.field private mEapChallenge:Ljava/lang/String;

.field private mEapChallengeResp:Ljava/lang/String;

.field private mHostName:Ljava/lang/String;

.field private mHttpHeader:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private mHttpParam:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mHttpPostData:Lorg/json/JSONObject;

.field private mHttpResponse:Lcom/sec/internal/ims/aec/AECHttpController$Response;

.field private mHttpUrls:Ljava/util/Queue;

.field private mParsedXml:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mUserAgent:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mHttpResponse:Lcom/sec/internal/ims/aec/AECHttpController$Response;

    .line 17
    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mHttpHeader:Ljava/util/Map;

    .line 18
    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mHttpParam:Ljava/util/Map;

    .line 19
    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mHttpPostData:Lorg/json/JSONObject;

    .line 20
    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mParsedXml:Ljava/util/Map;

    .line 21
    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mEapChallenge:Ljava/lang/String;

    .line 22
    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mEapChallengeResp:Ljava/lang/String;

    .line 23
    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mHostName:Ljava/lang/String;

    .line 24
    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mUserAgent:Ljava/lang/String;

    .line 25
    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mHttpUrls:Ljava/util/Queue;

    return-void
.end method

.method private initHttpHeaders()V
    .locals 4

    .line 145
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mHttpHeader:Ljava/util/Map;

    .line 146
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mHttpHeader:Ljava/util/Map;

    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/AECSharedInfo;->getHostName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v2, "Host"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 147
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mHttpHeader:Ljava/util/Map;

    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/AECSharedInfo;->getUserAgent()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v2, "User-Agent"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 148
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mHttpHeader:Ljava/util/Map;

    const-string v1, "Keep-Alive"

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v2, "Connection"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 149
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mHttpHeader:Ljava/util/Map;

    const-string v1, "application/vnd.gsma.eap-relay.v1.0+json, text/vnd.wap.connectivity-xml"

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v2, "Accept"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 151
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mHttpHeader:Ljava/util/Map;

    const-string v1, "max-age=0"

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v2, "Cache-Control"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 152
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    .line 153
    .local v0, "currentLocale":Ljava/util/Locale;
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mHttpHeader:Ljava/util/Map;

    .line 154
    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v2

    const-string v3, "-"

    invoke-virtual {v2, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 153
    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    const-string v3, "Accept-Language"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 155
    return-void
.end method


# virtual methods
.method public addHttpHeader(Ljava/lang/String;Ljava/util/List;)V
    .locals 1
    .param p1, "field"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 61
    .local p2, "values":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mHttpHeader:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    return-void
.end method

.method public addHttpParam(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .line 70
    :try_start_0
    const-string v0, "app"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 71
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mHttpParam:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 73
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mHttpParam:Ljava/util/Map;

    const-string/jumbo v1, "utf-8"

    invoke-static {p2, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    .line 77
    :goto_0
    goto :goto_1

    .line 75
    :catch_0
    move-exception v0

    .line 76
    .local v0, "e":Ljava/io/UnsupportedEncodingException;
    invoke-virtual {v0}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    .line 78
    .end local v0    # "e":Ljava/io/UnsupportedEncodingException;
    :goto_1
    return-void
.end method

.method public addHttpPostData(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .line 86
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mHttpPostData:Lorg/json/JSONObject;

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 89
    goto :goto_0

    .line 87
    :catch_0
    move-exception v0

    .line 88
    .local v0, "e":Lorg/json/JSONException;
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    .line 90
    .end local v0    # "e":Lorg/json/JSONException;
    :goto_0
    return-void
.end method

.method public clearAECSharedInfo()V
    .locals 1

    .line 28
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mHttpResponse:Lcom/sec/internal/ims/aec/AECHttpController$Response;

    .line 29
    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mHttpHeader:Ljava/util/Map;

    .line 30
    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mHttpParam:Ljava/util/Map;

    .line 31
    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mHttpPostData:Lorg/json/JSONObject;

    .line 32
    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mParsedXml:Ljava/util/Map;

    .line 33
    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mEapChallenge:Ljava/lang/String;

    .line 34
    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mEapChallengeResp:Ljava/lang/String;

    .line 35
    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mHostName:Ljava/lang/String;

    .line 36
    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mHttpUrls:Ljava/util/Queue;

    .line 37
    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mUserAgent:Ljava/lang/String;

    .line 38
    return-void
.end method

.method public getEapChallenge()Ljava/lang/String;
    .locals 1

    .line 109
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mEapChallenge:Ljava/lang/String;

    return-object v0
.end method

.method public getEapChallengeResp()Ljava/lang/String;
    .locals 1

    .line 117
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mEapChallengeResp:Ljava/lang/String;

    return-object v0
.end method

.method public getHostName()Ljava/lang/String;
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mHostName:Ljava/lang/String;

    return-object v0
.end method

.method public getHttpHeaders()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 57
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mHttpHeader:Ljava/util/Map;

    return-object v0
.end method

.method public getHttpParams()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 65
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mHttpParam:Ljava/util/Map;

    return-object v0
.end method

.method public getHttpPostData()Lorg/json/JSONObject;
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mHttpPostData:Lorg/json/JSONObject;

    return-object v0
.end method

.method public getHttpResponse()Lcom/sec/internal/ims/aec/AECHttpController$Response;
    .locals 1

    .line 93
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mHttpResponse:Lcom/sec/internal/ims/aec/AECHttpController$Response;

    return-object v0
.end method

.method public getParsedXml()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 101
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mParsedXml:Ljava/util/Map;

    return-object v0
.end method

.method public getUrls()Ljava/util/Queue;
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mHttpUrls:Ljava/util/Queue;

    return-object v0
.end method

.method public getUserAgent()Ljava/lang/String;
    .locals 1

    .line 125
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mUserAgent:Ljava/lang/String;

    return-object v0
.end method

.method public initHttpGetInfo()V
    .locals 1

    .line 135
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/AECSharedInfo;->initHttpHeaders()V

    .line 136
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mHttpParam:Ljava/util/Map;

    .line 137
    return-void
.end method

.method public initHttpPostInfo()V
    .locals 1

    .line 140
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/AECSharedInfo;->initHttpHeaders()V

    .line 141
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mHttpPostData:Lorg/json/JSONObject;

    .line 142
    return-void
.end method

.method public setEapChallenge(Ljava/lang/String;)V
    .locals 0
    .param p1, "eapChallenge"    # Ljava/lang/String;

    .line 113
    iput-object p1, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mEapChallenge:Ljava/lang/String;

    .line 114
    return-void
.end method

.method public setEapChallengeResp(Ljava/lang/String;)V
    .locals 0
    .param p1, "eapChallengeResp"    # Ljava/lang/String;

    .line 121
    iput-object p1, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mEapChallengeResp:Ljava/lang/String;

    .line 122
    return-void
.end method

.method public setHostName(Ljava/lang/String;)V
    .locals 0
    .param p1, "hostName"    # Ljava/lang/String;

    .line 53
    iput-object p1, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mHostName:Ljava/lang/String;

    .line 54
    return-void
.end method

.method public setHttpResponse(Lcom/sec/internal/ims/aec/AECHttpController$Response;)V
    .locals 0
    .param p1, "response"    # Lcom/sec/internal/ims/aec/AECHttpController$Response;

    .line 97
    iput-object p1, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mHttpResponse:Lcom/sec/internal/ims/aec/AECHttpController$Response;

    .line 98
    return-void
.end method

.method public setParsedXml(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 105
    .local p1, "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mParsedXml:Ljava/util/Map;

    .line 106
    return-void
.end method

.method public setUrls(Ljava/util/Queue;)V
    .locals 0
    .param p1, "urls"    # Ljava/util/Queue;

    .line 45
    iput-object p1, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mHttpUrls:Ljava/util/Queue;

    .line 46
    return-void
.end method

.method public setUserAgent(Ljava/lang/String;)V
    .locals 3
    .param p1, "entitlementVersion"    # Ljava/lang/String;

    .line 129
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    sget-object v1, Lcom/sec/internal/ims/aec/AECNamespace$Build;->TERMINAL_VENDOR:Ljava/lang/String;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/aec/AECNamespace$Build;->TERMINAL_SW_VERSION:Ljava/lang/String;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/aec/AECNamespace$Build;->ANDROID_OS_VERSION:Ljava/lang/String;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    const-string v1, "PRD-TS43/%s %s/%s IMS-Entitlement/6 OS-Android/%s"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECSharedInfo;->mUserAgent:Ljava/lang/String;

    .line 132
    return-void
.end method
