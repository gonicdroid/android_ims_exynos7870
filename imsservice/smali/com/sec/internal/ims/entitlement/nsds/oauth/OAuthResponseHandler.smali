.class public Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthResponseHandler;
.super Landroid/os/Handler;
.source "OAuthResponseHandler.java"


# static fields
.field private static final KEY_CALLBACK:Ljava/lang/String; = "callback"

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final METHOD_ID_CANCEL_MSISDN_AUTH:I = 0x8

.field private static final METHOD_ID_GET_CONSUMER_PROFILE:I = 0x3

.field private static final METHOD_ID_GET_DUMMY_TMOID:I = 0x4

.field private static final METHOD_ID_GET_MSISDN_AUTH_STATUS:I = 0x5

.field private static final METHOD_ID_IAM_LOGOUT:I = 0x2

.field private static final METHOD_ID_REAL_TMO_ID_UPDATE:I = 0x7

.field private static final METHOD_ID_REQUEST_ACCESS_TOKEN:I = 0x1

.field private static final METHOD_ID_USE_MSISDN_AUTH:I = 0x6

.field private static final PARSE_OAUTH_RESPONSE:I = 0x1

.field private static final sMapOAuthMethods:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 32
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthResponseHandler;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthResponseHandler;->LOG_TAG:Ljava/lang/String;

    .line 49
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthResponseHandler;->sMapOAuthMethods:Ljava/util/Map;

    .line 52
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthResponseHandler;->sMapOAuthMethods:Ljava/util/Map;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "requestAccessToken"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthResponseHandler;->sMapOAuthMethods:Ljava/util/Map;

    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "IAMLogout"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 54
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthResponseHandler;->sMapOAuthMethods:Ljava/util/Map;

    const/4 v1, 0x3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "getConsumerProfile"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthResponseHandler;->sMapOAuthMethods:Ljava/util/Map;

    const/4 v1, 0x4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "getDummyTmoId"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthResponseHandler;->sMapOAuthMethods:Ljava/util/Map;

    const/4 v1, 0x5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "getMsisdnAuthorizationStatus"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthResponseHandler;->sMapOAuthMethods:Ljava/util/Map;

    const/4 v1, 0x6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "UseMsisdnAuthorization"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthResponseHandler;->sMapOAuthMethods:Ljava/util/Map;

    const/4 v1, 0x7

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "realTmoIdUpdate"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthResponseHandler;->sMapOAuthMethods:Ljava/util/Map;

    const/16 v1, 0x8

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "cancelMsisdnAuthorization"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;)V
    .locals 0
    .param p1, "looper"    # Landroid/os/Looper;

    .line 63
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 64
    return-void
.end method

.method private extractJsonObjectFromOAuthResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)Lcom/google/gson/JsonObject;
    .locals 6
    .param p1, "result"    # Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 138
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getDataString()Ljava/lang/String;

    move-result-object v0

    .line 140
    .local v0, "json":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 141
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthResponseHandler;->LOG_TAG:Ljava/lang/String;

    const-string v3, "extractJsonObjectFromOAuthResponse: no json result"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    return-object v2

    .line 145
    :cond_0
    const/4 v1, 0x0

    .line 148
    .local v1, "object":Lcom/google/gson/JsonObject;
    :try_start_0
    new-instance v3, Lcom/google/gson/JsonParser;

    invoke-direct {v3}, Lcom/google/gson/JsonParser;-><init>()V

    .line 149
    .local v3, "parser":Lcom/google/gson/JsonParser;
    invoke-virtual {v3, v0}, Lcom/google/gson/JsonParser;->parse(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v4

    invoke-virtual {v4}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v2
    :try_end_0
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v2

    .line 154
    .end local v3    # "parser":Lcom/google/gson/JsonParser;
    nop

    .line 156
    return-object v1

    .line 150
    :catch_0
    move-exception v3

    .line 151
    .local v3, "e":Ljava/lang/RuntimeException;
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthResponseHandler;->LOG_TAG:Ljava/lang/String;

    const-string v5, "cannot parse result"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    invoke-virtual {v3}, Ljava/lang/RuntimeException;->printStackTrace()V

    .line 153
    return-object v2
.end method

.method private parseOAuthResonse(ILcom/sec/internal/ims/util/httpclient/HttpResponseParams;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthResponse;
    .locals 3
    .param p1, "methodId"    # I
    .param p2, "result"    # Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 103
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthResponseHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "parseOAuthResponse: result: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    const/4 v0, 0x0

    if-nez p2, :cond_0

    .line 106
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthResponseHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "parseOAuthResponse: Check for http failure. most likely connection reset by peer"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 107
    return-object v0

    .line 109
    :cond_0
    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    .line 111
    .local v1, "gson":Lcom/google/gson/Gson;
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthResponseHandler;->extractJsonObjectFromOAuthResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)Lcom/google/gson/JsonObject;

    move-result-object v2

    .line 112
    .local v2, "jsonObject":Lcom/google/gson/JsonObject;
    if-nez v2, :cond_1

    .line 113
    return-object v0

    .line 115
    :cond_1
    packed-switch p1, :pswitch_data_0

    .line 134
    return-object v0

    .line 131
    :pswitch_0
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseCancelMsisdnAuth;

    invoke-virtual {v1, v2, v0}, Lcom/google/gson/Gson;->fromJson(Lcom/google/gson/JsonElement;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthResponse;

    return-object v0

    .line 125
    :pswitch_1
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseRealTmoIdUpdate;

    invoke-virtual {v1, v2, v0}, Lcom/google/gson/Gson;->fromJson(Lcom/google/gson/JsonElement;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthResponse;

    return-object v0

    .line 129
    :pswitch_2
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseUseMsisdnAuth;

    invoke-virtual {v1, v2, v0}, Lcom/google/gson/Gson;->fromJson(Lcom/google/gson/JsonElement;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthResponse;

    return-object v0

    .line 127
    :pswitch_3
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetMsisdnAuthStatus;

    invoke-virtual {v1, v2, v0}, Lcom/google/gson/Gson;->fromJson(Lcom/google/gson/JsonElement;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthResponse;

    return-object v0

    .line 123
    :pswitch_4
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetDummyTmoId;

    invoke-virtual {v1, v2, v0}, Lcom/google/gson/Gson;->fromJson(Lcom/google/gson/JsonElement;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthResponse;

    return-object v0

    .line 121
    :pswitch_5
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseGetConsumerProfile;

    invoke-virtual {v1, v2, v0}, Lcom/google/gson/Gson;->fromJson(Lcom/google/gson/JsonElement;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthResponse;

    return-object v0

    .line 119
    :pswitch_6
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseIAMLogout;

    invoke-virtual {v1, v2, v0}, Lcom/google/gson/Gson;->fromJson(Lcom/google/gson/JsonElement;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthResponse;

    return-object v0

    .line 117
    :pswitch_7
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseAccessToken;

    invoke-virtual {v1, v2, v0}, Lcom/google/gson/Gson;->fromJson(Lcom/google/gson/JsonElement;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthResponse;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 77
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    .line 78
    .local v0, "data":Landroid/os/Bundle;
    const/4 v1, 0x0

    .line 79
    .local v1, "callback":Landroid/os/Message;
    if-eqz v0, :cond_0

    .line 80
    const-string v2, "callback"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    move-object v1, v2

    check-cast v1, Landroid/os/Message;

    .line 82
    :cond_0
    if-nez v1, :cond_1

    .line 83
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthResponseHandler;->LOG_TAG:Ljava/lang/String;

    const-string v3, "handleMessage(): callback is null. return..."

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    return-void

    .line 86
    :cond_1
    iget v2, p1, Landroid/os/Message;->what:I

    const/4 v3, 0x1

    if-eq v2, v3, :cond_2

    .line 95
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthResponseHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Response for Unknown EricssonNSDSRequest: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p1, Landroid/os/Message;->what:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 89
    :cond_2
    iget v2, p1, Landroid/os/Message;->arg2:I

    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    invoke-direct {p0, v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthResponseHandler;->parseOAuthResonse(ILcom/sec/internal/ims/util/httpclient/HttpResponseParams;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthResponse;

    move-result-object v2

    .line 91
    .local v2, "oAuthResponse":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthResponse;
    iput-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 92
    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 93
    nop

    .line 97
    .end local v2    # "oAuthResponse":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/OAuthResponse;
    :goto_0
    return-void
.end method

.method public obtainParseOAuthResponseMessage(Ljava/lang/String;Landroid/os/Message;)Landroid/os/Message;
    .locals 3
    .param p1, "methodName"    # Ljava/lang/String;
    .param p2, "callback"    # Landroid/os/Message;

    .line 67
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthResponseHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 68
    .local v0, "message":Landroid/os/Message;
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 69
    .local v1, "data":Landroid/os/Bundle;
    const-string v2, "callback"

    invoke-virtual {v1, v2, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 70
    invoke-virtual {v0, v1}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 71
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/oauth/OAuthResponseHandler;->sMapOAuthMethods:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iput v2, v0, Landroid/os/Message;->arg2:I

    .line 72
    return-object v0
.end method
