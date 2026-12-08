.class public Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;
.super Ljava/lang/Object;
.source "OAuthClient.java"


# static fields
.field protected static final DEVICE_ID:Ljava/lang/String; = "device_id"

.field private static final LOG_TAG:Ljava/lang/String;

.field private static sResponseLooper:Landroid/os/Looper;


# instance fields
.field private mAccessToken:Ljava/lang/String;

.field private mAccessTokenType:Ljava/lang/String;

.field private final mContext:Landroid/content/Context;

.field private mDeviceId:Ljava/lang/String;

.field private mImsi:Ljava/lang/String;

.field private mOAuthResponseHandler:Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthResponseHandler;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 51
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->LOG_TAG:Ljava/lang/String;

    .line 66
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->initOAuthResponseLooper()V

    .line 67
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "deviceUid"    # Ljava/lang/String;
    .param p3, "imsi"    # Ljava/lang/String;

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mAccessToken:Ljava/lang/String;

    .line 56
    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mAccessTokenType:Ljava/lang/String;

    .line 57
    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mDeviceId:Ljava/lang/String;

    .line 76
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mContext:Landroid/content/Context;

    .line 77
    iput-object p2, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mDeviceId:Ljava/lang/String;

    .line 78
    iput-object p3, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mImsi:Ljava/lang/String;

    .line 79
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->loadAccessTokenFromSharedPreference()V

    .line 80
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthResponseHandler;

    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->sResponseLooper:Landroid/os/Looper;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthResponseHandler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mOAuthResponseHandler:Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthResponseHandler;

    .line 81
    return-void
.end method

.method private buildRequestHeader(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;
    .locals 5
    .param p1, "method"    # Ljava/lang/String;
    .param p2, "sessionCookie"    # Ljava/lang/String;
    .param p3, "userAgent"    # Ljava/lang/String;
    .param p4, "deviceId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 212
    if-nez p1, :cond_0

    .line 213
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->LOG_TAG:Ljava/lang/String;

    const-string v1, "buildRequestHeader: method is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 214
    const/4 v0, 0x0

    return-object v0

    .line 216
    :cond_0
    const-string v0, "IAMLogout"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 217
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->getRequestHeaderForIAMLogout(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    return-object v0

    .line 218
    :cond_1
    const-string/jumbo v0, "requestAccessToken"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 219
    invoke-direct {p0, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->getRequestHeaderForAccessToken(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    return-object v0

    .line 222
    :cond_2
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 223
    .local v0, "header":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v1, "application/json"

    const-string v2, "Accept"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 224
    const-string v2, "Content-Type"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 225
    const-string v1, "getConsumerProfile"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 226
    const-string v1, "UseMsisdnAuthorization"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 227
    const-string/jumbo v1, "realTmoIdUpdate"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 228
    const-string v1, "getMsisdnAuthorizationStatus"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 229
    const-string v1, "cancelMsisdnAuthorization"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 230
    :cond_3
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->getAccessTokenType()Ljava/lang/String;

    move-result-object v1

    .line 231
    .local v1, "tokenType":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->getAccessToken()Ljava/lang/String;

    move-result-object v2

    .line 232
    .local v2, "token":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "Authorization"

    invoke-interface {v0, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 234
    .end local v1    # "tokenType":Ljava/lang/String;
    .end local v2    # "token":Ljava/lang/String;
    :cond_4
    return-object v0
.end method

.method public static getDeviceAgent()Ljava/lang/String;
    .locals 3

    .line 272
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 273
    .local v0, "builder":Ljava/lang/StringBuilder;
    const-string v1, "conn-mgr"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 274
    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 275
    const-string v2, "2.0"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 276
    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 277
    const-string v2, "Android"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 278
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 279
    sget-object v1, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 281
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private getDeviceId()Ljava/lang/String;
    .locals 2

    .line 95
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mDeviceId:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 96
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mContext:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sec/internal/ims/entitlement/util/DeviceIdHelper;->getDeviceIdIfExists(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mDeviceId:Ljava/lang/String;

    .line 98
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mDeviceId:Ljava/lang/String;

    return-object v0
.end method

.method private getHttpMethod(Ljava/lang/String;)Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;
    .locals 2
    .param p1, "method"    # Ljava/lang/String;

    .line 158
    sget-object v0, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->POST:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    .line 159
    .local v0, "httpMethod":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;
    const-string v1, "IAMLogout"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 160
    const-string v1, "getConsumerProfile"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 161
    const-string v1, "getMsisdnAuthorizationStatus"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 162
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->GET:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    .line 164
    :cond_1
    return-object v0
.end method

.method private getQueryParams(Ljava/lang/String;)Ljava/util/LinkedHashMap;
    .locals 3
    .param p1, "method"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 168
    const/4 v0, 0x0

    .line 169
    .local v0, "queryParams":Ljava/util/LinkedHashMap;, "Ljava/util/LinkedHashMap<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v1, "IAMLogout"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 170
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    move-object v0, v1

    .line 171
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mDeviceId:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSHelper;->getAccessToken(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "token"

    invoke-virtual {v0, v2, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 173
    :cond_0
    return-object v0
.end method

.method private getRequestHeaderForAccessToken(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;
    .locals 4
    .param p1, "userAgent"    # Ljava/lang/String;
    .param p2, "deviceId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 196
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 197
    .local v0, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v1, "Content-Type"

    const-string v2, "application/x-www-form-urlencoded"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 198
    const-string v1, "Content-Encoding"

    const-string v2, "gzip"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 200
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getRequestHeaderForAccessToken: userAgent "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " deviceId "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 202
    if-eqz p2, :cond_0

    if-eqz p1, :cond_0

    .line 203
    const-string v1, "User-Agent"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 204
    const-string v1, "device_id"

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 207
    :cond_0
    return-object v0
.end method

.method private getRequestHeaderForIAMLogout(Ljava/lang/String;)Ljava/util/Map;
    .locals 4
    .param p1, "pSessionCookie"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 106
    move-object v0, p1

    .line 107
    .local v0, "sessionCookie":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 108
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mDeviceId:Ljava/lang/String;

    const-string v3, "oauth_session_cookie"

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 111
    :cond_0
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 112
    .local v1, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->getDeviceAgent()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Device-Agent"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 113
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->getUserAgent()Ljava/lang/String;

    move-result-object v2

    const-string v3, "User-Agent"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 114
    const-string v2, "Accept"

    const-string v3, "application/json"

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 115
    const-string v2, "Cookie"

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    return-object v1
.end method

.method private getRequestUrl(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;)Ljava/lang/String;
    .locals 5
    .param p1, "request"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;

    .line 177
    const/4 v0, 0x0

    .line 178
    .local v0, "url":Ljava/lang/String;
    iget-object v1, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;->method:Ljava/lang/String;

    .line 179
    .local v1, "method":Ljava/lang/String;
    const-string/jumbo v2, "requestAccessToken"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 180
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mImsi:Ljava/lang/String;

    const-string v4, "entitlement_server_token_URI"

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getConfigValue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 181
    :cond_0
    const-string v2, "IAMLogout"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 182
    const-string v0, "https://account.t-mobile.com/oauth2/v1/signout"

    goto :goto_0

    .line 183
    :cond_1
    const-string v2, "getConsumerProfile"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 184
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mImsi:Ljava/lang/String;

    const-string v4, "IAMOConsumerProfileURI"

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getConfigValue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 185
    :cond_2
    const-string v2, "getDummyTmoId"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 186
    const-string v2, "UseMsisdnAuthorization"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 187
    const-string/jumbo v2, "realTmoIdUpdate"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 188
    const-string v2, "cancelMsisdnAuthorization"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 189
    const-string v2, "getMsisdnAuthorizationStatus"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 190
    :cond_3
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mContext:Landroid/content/Context;

    iget-object v3, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;->operation:Ljava/lang/String;

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mImsi:Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getCnsUrl(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 192
    :cond_4
    :goto_0
    return-object v0
.end method

.method private getToken(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .param p1, "method"    # Ljava/lang/String;
    .param p2, "msisdn"    # Ljava/lang/String;

    .line 361
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 362
    .local v0, "token":Ljava/lang/StringBuilder;
    const-string v1, "getDummyTmoId"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 363
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "client_id1="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mImsi:Ljava/lang/String;

    const-string v4, "IAMOAuthClientIDNSDS"

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getConfigValue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 364
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ",scope1="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mImsi:Ljava/lang/String;

    const-string v4, "IAMOAuthClientIDNSDSScope"

    const-string v5, "SES_GENERIC_DEVICE_CONNECTIVITY_SCOPE"

    invoke-static {v2, v3, v4, v5}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getConfigValue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 366
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ",uri1="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mImsi:Ljava/lang/String;

    const-string v4, "entitlement_server_redirect_URI"

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getConfigValue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 367
    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 369
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "msisdn="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 370
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ",device-name="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->getDisplayName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 371
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ",device-id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->getDeviceId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 372
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ",Timestamp="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->getTimeStamp()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 373
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getToken: Token before encrypt: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 374
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->getKey()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/entitlement/util/BlowFishHelper;->encrypt(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static getUserAgent()Ljava/lang/String;
    .locals 1

    .line 285
    const-string v0, "http.agent"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static initOAuthResponseLooper()V
    .locals 2

    .line 70
    new-instance v0, Landroid/os/HandlerThread;

    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->LOG_TAG:Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 71
    .local v0, "ht":Landroid/os/HandlerThread;
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 72
    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    sput-object v1, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->sResponseLooper:Landroid/os/Looper;

    .line 73
    return-void
.end method

.method private obtainParseOAuthResponseMessage(Ljava/lang/String;Landroid/os/Message;)Landroid/os/Message;
    .locals 2
    .param p1, "method"    # Ljava/lang/String;
    .param p2, "callback"    # Landroid/os/Message;

    .line 238
    if-nez p1, :cond_0

    .line 239
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->LOG_TAG:Ljava/lang/String;

    const-string v1, "obtainParseOAuthResponseMessage: method is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 242
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mOAuthResponseHandler:Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthResponseHandler;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthResponseHandler;->obtainParseOAuthResponseMessage(Ljava/lang/String;Landroid/os/Message;)Landroid/os/Message;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public buildAccessTokenRequest(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestAccessToken;
    .locals 5
    .param p1, "code"    # Ljava/lang/String;

    .line 391
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestAccessToken;

    invoke-direct {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestAccessToken;-><init>()V

    .line 392
    .local v0, "request":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestAccessToken;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mImsi:Ljava/lang/String;

    const-string v3, "IAMOAuthClientIDNSDS"

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getConfigValue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestAccessToken;->clientId:Ljava/lang/String;

    .line 393
    const-string v1, ""

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestAccessToken;->clientSecret:Ljava/lang/String;

    .line 394
    iput-object p1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestAccessToken;->code:Ljava/lang/String;

    .line 395
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mImsi:Ljava/lang/String;

    const-string v3, "IAMOAuthClientIDNSDSScope"

    const-string v4, "SES_GENERIC_DEVICE_CONNECTIVITY_SCOPE"

    invoke-static {v1, v2, v3, v4}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getConfigValue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestAccessToken;->scope:Ljava/lang/String;

    .line 396
    const-string v1, "authorization_code"

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestAccessToken;->grantType:Ljava/lang/String;

    .line 397
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mImsi:Ljava/lang/String;

    const-string v3, "entitlement_server_redirect_URI"

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getConfigValue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestAccessToken;->redirectUri:Ljava/lang/String;

    .line 398
    const-string/jumbo v1, "requestAccessToken"

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestAccessToken;->method:Ljava/lang/String;

    .line 399
    return-object v0
.end method

.method protected buildJSONFromRequest(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;)Lorg/json/JSONObject;
    .locals 6
    .param p1, "request"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;

    .line 251
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 252
    return-object v0

    .line 254
    :cond_0
    iget-object v1, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;->method:Ljava/lang/String;

    const-string v2, "IAMLogout"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;->method:Ljava/lang/String;

    .line 255
    const-string v2, "getConsumerProfile"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;->method:Ljava/lang/String;

    .line 256
    const-string v2, "getMsisdnAuthorizationStatus"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    .line 260
    :cond_1
    const/4 v0, 0x0

    .line 261
    .local v0, "requestJsonObject":Lorg/json/JSONObject;
    new-instance v1, Lcom/google/gson/GsonBuilder;

    invoke-direct {v1}, Lcom/google/gson/GsonBuilder;-><init>()V

    const/4 v2, 0x1

    new-array v2, v2, [I

    const/4 v3, 0x0

    const/16 v4, 0x80

    aput v4, v2, v3

    invoke-virtual {v1, v2}, Lcom/google/gson/GsonBuilder;->excludeFieldsWithModifiers([I)Lcom/google/gson/GsonBuilder;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/gson/GsonBuilder;->create()Lcom/google/gson/Gson;

    move-result-object v1

    .line 263
    .local v1, "gson":Lcom/google/gson/Gson;
    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-virtual {v1, p1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v2

    .line 266
    goto :goto_0

    .line 264
    :catch_0
    move-exception v2

    .line 265
    .local v2, "e":Ljava/lang/Exception;
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "could not build JSONObjectRequest:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 268
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_0
    return-object v0

    .line 257
    .end local v0    # "requestJsonObject":Lorg/json/JSONObject;
    .end local v1    # "gson":Lcom/google/gson/Gson;
    :cond_2
    :goto_1
    return-object v0
.end method

.method public buildRequestCancelMsisdnAuth(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestCancelMsisdnAuth;
    .locals 2
    .param p1, "msisdn"    # Ljava/lang/String;
    .param p2, "transactionId"    # Ljava/lang/String;

    .line 352
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestCancelMsisdnAuth;

    invoke-direct {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestCancelMsisdnAuth;-><init>()V

    .line 353
    .local v0, "request":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestCancelMsisdnAuth;
    const-string v1, "cancelMsisdnAuthorization"

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestCancelMsisdnAuth;->method:Ljava/lang/String;

    .line 354
    const-string v1, "cancel"

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestCancelMsisdnAuth;->operation:Ljava/lang/String;

    .line 355
    iput-object p1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestCancelMsisdnAuth;->msisdn:Ljava/lang/String;

    .line 356
    iput-object p2, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestCancelMsisdnAuth;->transactionId:Ljava/lang/String;

    .line 357
    return-object v0
.end method

.method public buildRequestGetDummyTmoId(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestGetDummyTmoId;
    .locals 2
    .param p1, "msisdn"    # Ljava/lang/String;

    .line 313
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestGetDummyTmoId;

    invoke-direct {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestGetDummyTmoId;-><init>()V

    .line 314
    .local v0, "request":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestGetDummyTmoId;
    const-string v1, "getDummyTmoId"

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestGetDummyTmoId;->method:Ljava/lang/String;

    .line 315
    const-string v1, "initiate"

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestGetDummyTmoId;->operation:Ljava/lang/String;

    .line 316
    iget-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestGetDummyTmoId;->method:Ljava/lang/String;

    invoke-direct {p0, v1, p1}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->getToken(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestGetDummyTmoId;->token:Ljava/lang/String;

    .line 317
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/entitlement/util/HashHelper;->getHashedValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestGetDummyTmoId;->deviceId:Ljava/lang/String;

    .line 318
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->getTimeStamp()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestGetDummyTmoId;->timeStamp:Ljava/lang/String;

    .line 319
    return-object v0
.end method

.method public buildRequestGetMsisdnAuthStatus()Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestGetMsisdnAuthStatus;
    .locals 2

    .line 345
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestGetMsisdnAuthStatus;

    invoke-direct {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestGetMsisdnAuthStatus;-><init>()V

    .line 346
    .local v0, "request":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestGetMsisdnAuthStatus;
    const-string v1, "getMsisdnAuthorizationStatus"

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestGetMsisdnAuthStatus;->method:Ljava/lang/String;

    .line 347
    const-string/jumbo v1, "query"

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestGetMsisdnAuthStatus;->operation:Ljava/lang/String;

    .line 348
    return-object v0
.end method

.method public buildRequestRealTmoIdUpdate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestRealTmoIdUpdate;
    .locals 2
    .param p1, "msisdn"    # Ljava/lang/String;
    .param p2, "emailId"    # Ljava/lang/String;
    .param p3, "pswd"    # Ljava/lang/String;

    .line 333
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestRealTmoIdUpdate;

    invoke-direct {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestRealTmoIdUpdate;-><init>()V

    .line 334
    .local v0, "request":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestRealTmoIdUpdate;
    const-string/jumbo v1, "realTmoIdUpdate"

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestRealTmoIdUpdate;->method:Ljava/lang/String;

    .line 335
    const-string v1, "authorizeUpdate"

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestRealTmoIdUpdate;->operation:Ljava/lang/String;

    .line 336
    iget-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestRealTmoIdUpdate;->method:Ljava/lang/String;

    invoke-direct {p0, v1, p1}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->getToken(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestRealTmoIdUpdate;->token:Ljava/lang/String;

    .line 337
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1}, Lcom/sec/internal/ims/entitlement/util/BlowFishHelper;->encrypt(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestRealTmoIdUpdate;->emailId:Ljava/lang/String;

    .line 338
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-static {p3, v1}, Lcom/sec/internal/ims/entitlement/util/BlowFishHelper;->encrypt(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestRealTmoIdUpdate;->pswd:Ljava/lang/String;

    .line 339
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/entitlement/util/HashHelper;->getHashedValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestRealTmoIdUpdate;->deviceId:Ljava/lang/String;

    .line 340
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->getTimeStamp()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestRealTmoIdUpdate;->timeStamp:Ljava/lang/String;

    .line 341
    return-object v0
.end method

.method public buildRequestUseMsisdnAuth(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestUseMsisdnAuth;
    .locals 2
    .param p1, "msisdn"    # Ljava/lang/String;

    .line 323
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestUseMsisdnAuth;

    invoke-direct {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestUseMsisdnAuth;-><init>()V

    .line 324
    .local v0, "request":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestUseMsisdnAuth;
    const-string v1, "UseMsisdnAuthorization"

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestUseMsisdnAuth;->method:Ljava/lang/String;

    .line 325
    const-string v1, "authorize"

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestUseMsisdnAuth;->operation:Ljava/lang/String;

    .line 326
    iget-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestUseMsisdnAuth;->method:Ljava/lang/String;

    invoke-direct {p0, v1, p1}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->getToken(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestUseMsisdnAuth;->token:Ljava/lang/String;

    .line 327
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/entitlement/util/HashHelper;->getHashedValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestUseMsisdnAuth;->deviceId:Ljava/lang/String;

    .line 328
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->getTimeStamp()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/RequestUseMsisdnAuth;->timeStamp:Ljava/lang/String;

    .line 329
    return-object v0
.end method

.method public executeOAuthRequest(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;Landroid/os/Message;Ljava/lang/String;Ljava/lang/String;)V
    .locals 10
    .param p1, "request"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;
    .param p2, "callback"    # Landroid/os/Message;
    .param p3, "userAgent"    # Ljava/lang/String;
    .param p4, "deviceId"    # Ljava/lang/String;

    .line 121
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->buildJSONFromRequest(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;)Lorg/json/JSONObject;

    move-result-object v0

    .line 122
    .local v0, "requestJsonObject":Lorg/json/JSONObject;
    iget-object v1, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;->method:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->getHttpMethod(Ljava/lang/String;)Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    move-result-object v1

    .line 124
    .local v1, "httpMethod":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;
    sget-object v2, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->GET:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 125
    const/4 v0, 0x0

    .line 127
    :cond_0
    new-instance v2, Lcom/sec/internal/ims/entitlement/util/HttpHelper;

    invoke-direct {v2}, Lcom/sec/internal/ims/entitlement/util/HttpHelper;-><init>()V

    .line 128
    .local v2, "httpHelper":Lcom/sec/internal/ims/entitlement/util/HttpHelper;
    nop

    .line 129
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->getRequestUrl(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;)Ljava/lang/String;

    move-result-object v4

    iget-object v3, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;->method:Ljava/lang/String;

    const/4 v5, 0x0

    invoke-direct {p0, v3, v5, p3, p4}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->buildRequestHeader(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v5

    iget-object v3, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;->method:Ljava/lang/String;

    .line 130
    invoke-direct {p0, v3}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->getQueryParams(Ljava/lang/String;)Ljava/util/LinkedHashMap;

    move-result-object v7

    const/4 v8, 0x0

    iget-object v3, p1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;->method:Ljava/lang/String;

    .line 132
    invoke-direct {p0, v3, p2}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->obtainParseOAuthResponseMessage(Ljava/lang/String;Landroid/os/Message;)Landroid/os/Message;

    move-result-object v9

    .line 128
    move-object v3, v1

    move-object v6, v0

    invoke-virtual/range {v2 .. v9}, Lcom/sec/internal/ims/entitlement/util/HttpHelper;->executeOAuthRequest(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;Ljava/lang/String;Ljava/util/Map;Lorg/json/JSONObject;Ljava/util/LinkedHashMap;ZLandroid/os/Message;)V

    .line 133
    return-void
.end method

.method public executeOAuthRequest(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;Landroid/os/Message;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 18
    .param p1, "request"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;
    .param p2, "callback"    # Landroid/os/Message;
    .param p3, "requestUrl"    # Ljava/lang/String;
    .param p4, "sessionCookie"    # Ljava/lang/String;
    .param p5, "userAgent"    # Ljava/lang/String;
    .param p6, "deviceId"    # Ljava/lang/String;

    .line 138
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {p0 .. p1}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->buildJSONFromRequest(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;)Lorg/json/JSONObject;

    move-result-object v2

    .line 139
    .local v2, "requestJsonObject":Lorg/json/JSONObject;
    iget-object v3, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;->method:Ljava/lang/String;

    invoke-direct {v0, v3}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->getHttpMethod(Ljava/lang/String;)Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    move-result-object v3

    .line 141
    .local v3, "httpMethod":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;
    sget-object v4, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->GET:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    invoke-virtual {v4, v3}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 142
    const/4 v2, 0x0

    .line 144
    :cond_0
    invoke-static/range {p3 .. p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 145
    invoke-direct/range {p0 .. p1}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->getRequestUrl(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;)Ljava/lang/String;

    move-result-object v4

    move-object v12, v4

    .end local p3    # "requestUrl":Ljava/lang/String;
    .local v4, "requestUrl":Ljava/lang/String;
    goto :goto_0

    .line 144
    .end local v4    # "requestUrl":Ljava/lang/String;
    .restart local p3    # "requestUrl":Ljava/lang/String;
    :cond_1
    move-object/from16 v12, p3

    .line 147
    .end local p3    # "requestUrl":Ljava/lang/String;
    .local v12, "requestUrl":Ljava/lang/String;
    :goto_0
    new-instance v4, Lcom/sec/internal/ims/entitlement/util/HttpHelper;

    invoke-direct {v4}, Lcom/sec/internal/ims/entitlement/util/HttpHelper;-><init>()V

    .line 148
    .local v4, "httpHelper":Lcom/sec/internal/ims/entitlement/util/HttpHelper;
    iget-object v5, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;->method:Ljava/lang/String;

    move-object/from16 v13, p4

    move-object/from16 v14, p5

    move-object/from16 v15, p6

    invoke-direct {v0, v5, v13, v14, v15}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->buildRequestHeader(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v16

    .line 150
    .local v16, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v5, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;->method:Ljava/lang/String;

    .line 152
    invoke-direct {v0, v5}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->getQueryParams(Ljava/lang/String;)Ljava/util/LinkedHashMap;

    move-result-object v9

    const/4 v10, 0x0

    iget-object v5, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthRequest;->method:Ljava/lang/String;

    .line 154
    move-object/from16 v11, p2

    invoke-direct {v0, v5, v11}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->obtainParseOAuthResponseMessage(Ljava/lang/String;Landroid/os/Message;)Landroid/os/Message;

    move-result-object v17

    .line 150
    move-object v5, v3

    move-object v6, v12

    move-object/from16 v7, v16

    move-object v8, v2

    move-object/from16 v11, v17

    invoke-virtual/range {v4 .. v11}, Lcom/sec/internal/ims/entitlement/util/HttpHelper;->executeOAuthRequest(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;Ljava/lang/String;Ljava/util/Map;Lorg/json/JSONObject;Ljava/util/LinkedHashMap;ZLandroid/os/Message;)V

    .line 155
    return-void
.end method

.method public getAccessToken()Ljava/lang/String;
    .locals 3

    .line 302
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mDeviceId:Ljava/lang/String;

    const-string v2, "access_token"

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mAccessToken:Ljava/lang/String;

    .line 303
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mAccessToken:Ljava/lang/String;

    return-object v0
.end method

.method public getAccessTokenType()Ljava/lang/String;
    .locals 3

    .line 307
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mDeviceId:Ljava/lang/String;

    const-string v2, "access_token_type"

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mAccessTokenType:Ljava/lang/String;

    .line 309
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mAccessTokenType:Ljava/lang/String;

    return-object v0
.end method

.method public getDisplayName()Ljava/lang/String;
    .locals 1

    .line 102
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/util/DeviceNameHelper;->getDeviceName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getKey()Ljava/lang/String;
    .locals 7

    .line 378
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 379
    .local v0, "key":Ljava/lang/StringBuilder;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mImsi:Ljava/lang/String;

    const-string v3, "bfEncText"

    const-string v4, "Phone20PRE"

    invoke-static {v1, v2, v3, v4}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getConfigValue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 381
    .local v1, "prefix":Ljava/lang/String;
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->getDeviceId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/internal/ims/entitlement/util/HashHelper;->getHashedValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 382
    .local v2, "hashedDeviceId":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->getTimeStamp()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/internal/ims/entitlement/util/HashHelper;->getHashedValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 383
    .local v3, "hashedTimeStamp":Ljava/lang/String;
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 384
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 385
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 386
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getKey: Key before hashing: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 387
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/sec/internal/ims/entitlement/util/HashHelper;->getHashedValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    return-object v4
.end method

.method public getTimeStamp()Ljava/lang/String;
    .locals 4

    .line 289
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mDeviceId:Ljava/lang/String;

    const-string/jumbo v2, "timeStamp"

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 292
    .local v0, "timeStamp":Ljava/lang/String;
    if-nez v0, :cond_0

    .line 293
    invoke-static {}, Lcom/sec/internal/ims/entitlement/util/DateUtil;->getTimeStamp()Ljava/lang/String;

    move-result-object v0

    .line 294
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mContext:Landroid/content/Context;

    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->getDeviceId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3, v2, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->save(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 297
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getTimeStamp(): "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 298
    return-object v0
.end method

.method public loadAccessTokenFromSharedPreference()V
    .locals 4

    .line 84
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mContext:Landroid/content/Context;

    const-string v1, "ericsson.nsds"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->getSharedPref(Landroid/content/Context;Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 86
    .local v0, "pref":Landroid/content/SharedPreferences;
    if-eqz v0, :cond_0

    .line 87
    const/4 v1, 0x0

    const-string v2, "access_token"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mAccessToken:Ljava/lang/String;

    .line 88
    const-string v2, "access_token_type"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mAccessTokenType:Ljava/lang/String;

    .line 91
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "loadAccessTokenFromSharedPreference: mAccessToken:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthClient;->mAccessToken:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 92
    return-void
.end method
