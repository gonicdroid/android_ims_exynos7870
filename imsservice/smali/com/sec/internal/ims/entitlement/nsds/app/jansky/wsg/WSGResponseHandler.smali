.class public Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGResponseHandler;
.super Landroid/os/Handler;
.source "WSGResponseHandler.java"


# static fields
.field private static final KEY_CALLBACK:Ljava/lang/String; = "callback"

.field private static final LOG_TAG:Ljava/lang/String;

.field public static final PARSE_ADD_HUNT_GROUP_REPSONSE:I = 0x4

.field public static final PARSE_AKA_AUTH_RESPONSE:I = 0x6

.field public static final PARSE_AKA_CHALLENGE_RESPONSE:I = 0x7

.field public static final PARSE_GET_LINE_ATTRIBUTRES_REPSONSE:I = 0x3

.field public static final PARSE_GET_LINE_TYPE_REPSONSE:I = 0x8

.field public static final PARSE_GET_TRN_REPSONSE:I = 0x1

.field public static final PARSE_REMOVE_HUNT_GROUP_REPSONSE:I = 0x5

.field public static final PARSE_SERVICE_SUBSCRIPTION_REPSONSE:I = 0x2

.field private static sParseResponseMessageIdList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static sParseResponseMessageIds:[Ljava/lang/Integer;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 25
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGResponseHandler;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGResponseHandler;->LOG_TAG:Ljava/lang/String;

    .line 38
    const/16 v0, 0x8

    new-array v1, v0, [Ljava/lang/Integer;

    .line 39
    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v1, v4

    .line 40
    const/4 v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v2

    .line 41
    const/4 v2, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v3

    .line 42
    const/4 v3, 0x4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v2

    .line 43
    const/4 v2, 0x5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v3

    .line 44
    const/4 v3, 0x6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v2

    .line 45
    const/4 v2, 0x7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v3

    .line 46
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v1, v2

    sput-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGResponseHandler;->sParseResponseMessageIds:[Ljava/lang/Integer;

    .line 49
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGResponseHandler;->sParseResponseMessageIds:[Ljava/lang/Integer;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGResponseHandler;->sParseResponseMessageIdList:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;)V
    .locals 0
    .param p1, "looper"    # Landroid/os/Looper;

    .line 52
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 53
    return-void
.end method

.method private getNonceFromWWWAuthenticateHeader(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)Ljava/lang/String;
    .locals 5
    .param p1, "httpResponseParams"    # Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 179
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getHeaders()Ljava/util/Map;

    move-result-object v0

    const-string v1, "WWW-Authenticate"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 180
    .local v0, "wwwAuthHeaders":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v0, :cond_0

    .line 181
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 182
    .local v1, "headerValue":Ljava/lang/String;
    new-instance v2, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;

    invoke-direct {v2}, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;-><init>()V

    .line 183
    .local v2, "wwwAuthHeaderParser":Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;
    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->parseHeaderValue(Ljava/lang/String;)Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;

    move-result-object v3

    .line 184
    .local v3, "wwwAuthParsedHeader":Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;
    invoke-virtual {v3}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getNonce()Ljava/lang/String;

    move-result-object v4

    return-object v4

    .line 186
    .end local v1    # "headerValue":Ljava/lang/String;
    .end local v2    # "wwwAuthHeaderParser":Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;
    .end local v3    # "wwwAuthParsedHeader":Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGResponseHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, " Could not parse nonce from WWW-Authenticaticate header"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 187
    const/4 v1, 0x0

    return-object v1
.end method

.method private parseAddHuntGroupResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;
    .locals 3
    .param p1, "httpResponseParams"    # Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 204
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;

    invoke-direct {v0}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;-><init>()V

    .line 205
    .local v0, "huntGroupResponse":Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v1

    iput v1, v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;->responseCode:I

    .line 206
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v1

    const/16 v2, 0xc8

    if-eq v1, v2, :cond_0

    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v1

    const/16 v2, 0xc9

    if-ne v1, v2, :cond_1

    .line 207
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGResponseHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "ADD_HUNT_GROUP is successful"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 209
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getHeaders()Ljava/util/Map;

    move-result-object v1

    const-string v2, "Location"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 210
    .local v1, "locationHeaders":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v1, :cond_1

    .line 211
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iput-object v2, v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;->huntGroupUri:Ljava/lang/String;

    .line 214
    .end local v1    # "locationHeaders":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_1
    return-object v0
.end method

.method private parseAkaAuthResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/AkaAuthResponse;
    .locals 6
    .param p1, "responseParams"    # Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 123
    if-nez p1, :cond_0

    .line 124
    const/4 v0, 0x0

    return-object v0

    .line 126
    :cond_0
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    .line 127
    .local v0, "gson":Lcom/google/gson/Gson;
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getDataString()Ljava/lang/String;

    move-result-object v1

    .line 128
    .local v1, "json":Ljava/lang/String;
    new-instance v2, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/AkaAuthResponse;

    invoke-direct {v2}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/AkaAuthResponse;-><init>()V

    .line 130
    .local v2, "akaAuthResponse":Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/AkaAuthResponse;
    :try_start_0
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 131
    const-class v3, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/AkaAuthResponse;

    invoke-virtual {v0, v1, v3}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/AkaAuthResponse;

    move-object v2, v3

    .line 132
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGResponseHandler;->getNonceFromWWWAuthenticateHeader(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/AkaAuthResponse;->nonce:Ljava/lang/String;

    .line 133
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v3

    iput v3, v2, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/AkaAuthResponse;->responseCode:I

    .line 134
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGResponseHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "parsed nonce info from response:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v2, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/AkaAuthResponse;->nonce:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    .line 139
    :cond_1
    goto :goto_0

    .line 136
    :catch_0
    move-exception v3

    .line 137
    .local v3, "e":Lcom/google/gson/JsonSyntaxException;
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGResponseHandler;->LOG_TAG:Ljava/lang/String;

    const-string v5, "cannot parse result"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    invoke-virtual {v3}, Lcom/google/gson/JsonSyntaxException;->printStackTrace()V

    .line 140
    .end local v3    # "e":Lcom/google/gson/JsonSyntaxException;
    :goto_0
    return-object v2
.end method

.method private parseAkaChallengeResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/AkaChallengeResposne;
    .locals 6
    .param p1, "responseParams"    # Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 144
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    .line 145
    .local v0, "gson":Lcom/google/gson/Gson;
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getDataString()Ljava/lang/String;

    move-result-object v1

    .line 146
    .local v1, "json":Ljava/lang/String;
    const/4 v2, 0x0

    .line 148
    .local v2, "akaChallengeResponse":Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/AkaChallengeResposne;
    :try_start_0
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 149
    const-class v3, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/AkaChallengeResposne;

    invoke-virtual {v0, v1, v3}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/AkaChallengeResposne;

    move-object v2, v3

    .line 150
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v3

    iput v3, v2, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/AkaChallengeResposne;->responseCode:I

    .line 151
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGResponseHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "aka token in challenge response:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v2, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/AkaChallengeResposne;->akaToken:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    .line 156
    :cond_0
    goto :goto_0

    .line 153
    :catch_0
    move-exception v3

    .line 154
    .local v3, "e":Lcom/google/gson/JsonSyntaxException;
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGResponseHandler;->LOG_TAG:Ljava/lang/String;

    const-string v5, "cannot parse result"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    invoke-virtual {v3}, Lcom/google/gson/JsonSyntaxException;->printStackTrace()V

    .line 157
    .end local v3    # "e":Lcom/google/gson/JsonSyntaxException;
    :goto_0
    return-object v2
.end method

.method private parseGetLineTypeResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/GetLineTypeResponse;
    .locals 6
    .param p1, "responseParams"    # Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 161
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    .line 162
    .local v0, "gson":Lcom/google/gson/Gson;
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getDataString()Ljava/lang/String;

    move-result-object v1

    .line 163
    .local v1, "json":Ljava/lang/String;
    const/4 v2, 0x0

    .line 165
    .local v2, "getLineTypeResponse":Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/GetLineTypeResponse;
    :try_start_0
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 166
    const-class v3, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/GetLineTypeResponse;

    invoke-virtual {v0, v1, v3}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/GetLineTypeResponse;

    move-object v2, v3

    .line 167
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v3

    iput v3, v2, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/GetLineTypeResponse;->responseCode:I

    .line 168
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGResponseHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "line type in getLineType response:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v2, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/GetLineTypeResponse;->lineType:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    .line 173
    :cond_0
    goto :goto_0

    .line 170
    :catch_0
    move-exception v3

    .line 171
    .local v3, "e":Lcom/google/gson/JsonSyntaxException;
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGResponseHandler;->LOG_TAG:Ljava/lang/String;

    const-string v5, "cannot parse result"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 172
    invoke-virtual {v3}, Lcom/google/gson/JsonSyntaxException;->printStackTrace()V

    .line 174
    .end local v3    # "e":Lcom/google/gson/JsonSyntaxException;
    :goto_0
    return-object v2
.end method

.method private parseGetTrnResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)Ljava/lang/String;
    .locals 3
    .param p1, "httpResponseParams"    # Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 191
    const-string v0, ""

    .line 192
    .local v0, "trn":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v1

    const/16 v2, 0xc9

    if-ne v1, v2, :cond_0

    .line 193
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGResponseHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "GET_TRN is successful"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getHeaders()Ljava/util/Map;

    move-result-object v1

    const-string v2, "Location"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 196
    .local v1, "locationHeaders":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v1, :cond_0

    .line 197
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v0, v2

    check-cast v0, Ljava/lang/String;

    .line 200
    .end local v1    # "locationHeaders":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_0
    return-object v0
.end method

.method private parseRemoveHuntGroupResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;
    .locals 2
    .param p1, "httpResponseParams"    # Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 218
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;

    invoke-direct {v0}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;-><init>()V

    .line 219
    .local v0, "huntGroupResponse":Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v1

    iput v1, v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;->responseCode:I

    .line 220
    return-object v0
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 69
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    .line 70
    .local v0, "data":Landroid/os/Bundle;
    const/4 v1, 0x0

    .line 71
    .local v1, "callback":Landroid/os/Message;
    if-eqz v0, :cond_0

    .line 72
    const-string v2, "callback"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    move-object v1, v2

    check-cast v1, Landroid/os/Message;

    .line 74
    :cond_0
    if-nez v1, :cond_1

    .line 75
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGResponseHandler;->LOG_TAG:Ljava/lang/String;

    const-string v3, "handleMessage()- Callback is null. return...."

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 76
    return-void

    .line 80
    :cond_1
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v2, :cond_2

    .line 81
    iget v2, p1, Landroid/os/Message;->what:I

    packed-switch v2, :pswitch_data_0

    .line 114
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGResponseHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Response for Unknown WSG request: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p1, Landroid/os/Message;->what:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 109
    :pswitch_0
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGResponseHandler;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Parsing GetLineTypeResponse"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGResponseHandler;->parseGetLineTypeResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/GetLineTypeResponse;

    move-result-object v2

    .line 111
    .local v2, "getLineTypeResponse":Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/GetLineTypeResponse;
    iput-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 112
    goto :goto_0

    .line 104
    .end local v2    # "getLineTypeResponse":Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/GetLineTypeResponse;
    :pswitch_1
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGResponseHandler;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Parsing AkaChallengeResposne"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGResponseHandler;->parseAkaChallengeResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/AkaChallengeResposne;

    move-result-object v2

    .line 106
    .local v2, "akaChallengeResponse":Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/AkaChallengeResposne;
    iput-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 107
    goto :goto_0

    .line 99
    .end local v2    # "akaChallengeResponse":Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/AkaChallengeResposne;
    :pswitch_2
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGResponseHandler;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Parsing AkaAuthResponse"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGResponseHandler;->parseAkaAuthResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/AkaAuthResponse;

    move-result-object v2

    .line 101
    .local v2, "akaAuthResponse":Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/AkaAuthResponse;
    iput-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 102
    goto :goto_0

    .line 93
    .end local v2    # "akaAuthResponse":Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/AkaAuthResponse;
    :pswitch_3
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGResponseHandler;->parseRemoveHuntGroupResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;

    move-result-object v2

    iput-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 94
    goto :goto_0

    .line 90
    :pswitch_4
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGResponseHandler;->parseAddHuntGroupResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/data/HuntGroupResponse;

    move-result-object v2

    iput-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 91
    goto :goto_0

    .line 97
    :pswitch_5
    goto :goto_0

    .line 88
    :pswitch_6
    goto :goto_0

    .line 84
    :pswitch_7
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGResponseHandler;->parseGetTrnResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 118
    :cond_2
    :goto_0
    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 119
    return-void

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

.method public obtainParsesponseMessage(ILandroid/os/Message;)Landroid/os/Message;
    .locals 3
    .param p1, "messageId"    # I
    .param p2, "callback"    # Landroid/os/Message;

    .line 56
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGResponseHandler;->sParseResponseMessageIdList:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 60
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGResponseHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 61
    .local v0, "message":Landroid/os/Message;
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 62
    .local v1, "data":Landroid/os/Bundle;
    const-string v2, "callback"

    invoke-virtual {v1, v2, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 63
    invoke-virtual {v0, v1}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 64
    return-object v0

    .line 57
    .end local v0    # "message":Landroid/os/Message;
    .end local v1    # "data":Landroid/os/Bundle;
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "invalid message Id:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
