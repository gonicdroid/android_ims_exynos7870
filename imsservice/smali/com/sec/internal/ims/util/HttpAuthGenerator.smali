.class public Lcom/sec/internal/ims/util/HttpAuthGenerator;
.super Ljava/lang/Object;
.source "HttpAuthGenerator.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 40
    const-class v0, Lcom/sec/internal/ims/util/HttpAuthGenerator;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/util/HttpAuthGenerator;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static generate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p0, "challenge"    # Ljava/lang/String;
    .param p1, "uri"    # Ljava/lang/String;
    .param p2, "method"    # Ljava/lang/String;
    .param p3, "user"    # Ljava/lang/String;
    .param p4, "password"    # Ljava/lang/String;

    .line 50
    sget-object v0, Lcom/sec/internal/ims/util/HttpAuthGenerator;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "generateAuthHeader: challenge= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " uri="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " method="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 52
    sget-object v0, Lcom/sec/internal/ims/util/HttpAuthGenerator;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "generateAuthHeader: user="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " password="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 55
    .local v0, "element":[Ljava/lang/String;
    array-length v1, v0

    const/4 v2, 0x2

    if-lt v1, v2, :cond_2

    .line 59
    const/4 v1, 0x0

    aget-object v2, v0, v1

    const-string v3, "Digest"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 60
    invoke-static {p0, p1, p2, p3, p4}, Lcom/sec/internal/ims/util/HttpAuthGenerator;->generateDigestAuthHeader(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 61
    :cond_0
    aget-object v1, v0, v1

    const-string v2, "Basic"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 62
    invoke-static {p0, p1, p2, p3, p4}, Lcom/sec/internal/ims/util/HttpAuthGenerator;->generateBasicAuthHeader(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 65
    :cond_1
    const/4 v1, 0x0

    return-object v1

    .line 56
    :cond_2
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "challenge is not WWW-Authenticate"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static generateBasicAuthHeader(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 9
    .param p0, "challenge"    # Ljava/lang/String;
    .param p1, "uri"    # Ljava/lang/String;
    .param p2, "method"    # Ljava/lang/String;
    .param p3, "user"    # Ljava/lang/String;
    .param p4, "password"    # Ljava/lang/String;

    .line 158
    new-instance v0, Lorg/apache/http/message/BasicHeader;

    const-string v1, "WWW-Authenticate"

    invoke-direct {v0, v1, p0}, Lorg/apache/http/message/BasicHeader;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 159
    .local v0, "authChallenge":Lorg/apache/http/Header;
    new-instance v1, Lorg/apache/http/message/BasicHttpRequest;

    invoke-direct {v1, p2, p1}, Lorg/apache/http/message/BasicHttpRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    .local v1, "httpRequest":Lorg/apache/http/HttpRequest;
    new-instance v2, Lorg/apache/http/auth/UsernamePasswordCredentials;

    invoke-direct {v2, p3, p4}, Lorg/apache/http/auth/UsernamePasswordCredentials;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    .local v2, "cred":Lorg/apache/http/auth/Credentials;
    new-instance v3, Lorg/apache/http/impl/auth/BasicScheme;

    invoke-direct {v3}, Lorg/apache/http/impl/auth/BasicScheme;-><init>()V

    .line 162
    .local v3, "authscheme":Lorg/apache/http/auth/AuthScheme;
    const/4 v4, 0x0

    .line 165
    .local v4, "ret":Ljava/lang/String;
    :try_start_0
    invoke-interface {v3, v0}, Lorg/apache/http/auth/AuthScheme;->processChallenge(Lorg/apache/http/Header;)V

    .line 166
    invoke-interface {v3, v2, v1}, Lorg/apache/http/auth/AuthScheme;->authenticate(Lorg/apache/http/auth/Credentials;Lorg/apache/http/HttpRequest;)Lorg/apache/http/Header;

    move-result-object v5

    .line 167
    .local v5, "authResponse":Lorg/apache/http/Header;
    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "Authorization: "

    const-string v8, ""

    invoke-virtual {v6, v7, v8}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6
    :try_end_0
    .catch Lorg/apache/http/auth/MalformedChallengeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/apache/http/auth/AuthenticationException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v4, v6

    .line 172
    .end local v5    # "authResponse":Lorg/apache/http/Header;
    :goto_0
    goto :goto_1

    .line 170
    :catch_0
    move-exception v5

    .line 171
    .local v5, "e":Lorg/apache/http/auth/AuthenticationException;
    invoke-virtual {v5}, Lorg/apache/http/auth/AuthenticationException;->printStackTrace()V

    goto :goto_1

    .line 168
    .end local v5    # "e":Lorg/apache/http/auth/AuthenticationException;
    :catch_1
    move-exception v5

    .line 169
    .local v5, "e":Lorg/apache/http/auth/MalformedChallengeException;
    invoke-virtual {v5}, Lorg/apache/http/auth/MalformedChallengeException;->printStackTrace()V

    .end local v5    # "e":Lorg/apache/http/auth/MalformedChallengeException;
    goto :goto_0

    .line 174
    :goto_1
    sget-object v5, Lcom/sec/internal/ims/util/HttpAuthGenerator;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "generateBasicAuthHeader: response="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 175
    return-object v4
.end method

.method private static generateDigestAuthHeader(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 9
    .param p0, "challenge"    # Ljava/lang/String;
    .param p1, "uri"    # Ljava/lang/String;
    .param p2, "method"    # Ljava/lang/String;
    .param p3, "user"    # Ljava/lang/String;
    .param p4, "password"    # Ljava/lang/String;

    .line 136
    new-instance v0, Lorg/apache/http/message/BasicHeader;

    const-string v1, "WWW-Authenticate"

    invoke-direct {v0, v1, p0}, Lorg/apache/http/message/BasicHeader;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 137
    .local v0, "authChallenge":Lorg/apache/http/Header;
    new-instance v1, Lorg/apache/http/message/BasicHttpRequest;

    invoke-direct {v1, p2, p1}, Lorg/apache/http/message/BasicHttpRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 138
    .local v1, "httpRequest":Lorg/apache/http/HttpRequest;
    new-instance v2, Lorg/apache/http/auth/UsernamePasswordCredentials;

    invoke-direct {v2, p3, p4}, Lorg/apache/http/auth/UsernamePasswordCredentials;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 139
    .local v2, "cred":Lorg/apache/http/auth/Credentials;
    new-instance v3, Lorg/apache/http/impl/auth/DigestScheme;

    invoke-direct {v3}, Lorg/apache/http/impl/auth/DigestScheme;-><init>()V

    .line 140
    .local v3, "authscheme":Lorg/apache/http/auth/AuthScheme;
    const/4 v4, 0x0

    .line 143
    .local v4, "ret":Ljava/lang/String;
    :try_start_0
    invoke-interface {v3, v0}, Lorg/apache/http/auth/AuthScheme;->processChallenge(Lorg/apache/http/Header;)V

    .line 144
    invoke-interface {v3, v2, v1}, Lorg/apache/http/auth/AuthScheme;->authenticate(Lorg/apache/http/auth/Credentials;Lorg/apache/http/HttpRequest;)Lorg/apache/http/Header;

    move-result-object v5

    .line 145
    .local v5, "authResponse":Lorg/apache/http/Header;
    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "Authorization: "

    const-string v8, ""

    invoke-virtual {v6, v7, v8}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6
    :try_end_0
    .catch Lorg/apache/http/auth/MalformedChallengeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/apache/http/auth/AuthenticationException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v4, v6

    .line 150
    .end local v5    # "authResponse":Lorg/apache/http/Header;
    :goto_0
    goto :goto_1

    .line 148
    :catch_0
    move-exception v5

    .line 149
    .local v5, "e":Lorg/apache/http/auth/AuthenticationException;
    invoke-virtual {v5}, Lorg/apache/http/auth/AuthenticationException;->printStackTrace()V

    goto :goto_1

    .line 146
    .end local v5    # "e":Lorg/apache/http/auth/AuthenticationException;
    :catch_1
    move-exception v5

    .line 147
    .local v5, "e":Lorg/apache/http/auth/MalformedChallengeException;
    invoke-virtual {v5}, Lorg/apache/http/auth/MalformedChallengeException;->printStackTrace()V

    .end local v5    # "e":Lorg/apache/http/auth/MalformedChallengeException;
    goto :goto_0

    .line 152
    :goto_1
    sget-object v5, Lcom/sec/internal/ims/util/HttpAuthGenerator;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "generateDigestAuthHeader: response="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 153
    return-object v4
.end method

.method public static getAuthorizationHeader(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 12
    .param p0, "slotIndex"    # I
    .param p1, "requestUrl"    # Ljava/lang/String;
    .param p2, "wwwAuthenticateHeader"    # Ljava/lang/String;
    .param p3, "method"    # Ljava/lang/String;

    .line 70
    invoke-static {p0}, Lcom/sec/internal/ims/util/HttpAuthGenerator;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    .line 71
    .local v0, "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    invoke-static {p0}, Lcom/sec/internal/ims/util/HttpAuthGenerator;->getImConfig(I)Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v1

    .line 72
    .local v1, "imConfig":Lcom/sec/internal/ims/im/ImConfig;
    if-eqz v0, :cond_0

    const-string v2, "ft_with_gba"

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 75
    .local v2, "isFTwithGba":Z
    :goto_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 76
    sget-object v3, Lcom/sec/internal/ims/util/HttpAuthGenerator;->LOG_TAG:Ljava/lang/String;

    const-string v4, "getAuthorizationHeader: requestUrl is empty. get url from imConfig"

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImConfig;->getFtHttpCsUri()Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    .local v3, "url":Ljava/lang/String;
    goto :goto_1

    .line 79
    .end local v3    # "url":Ljava/lang/String;
    :cond_1
    move-object v3, p1

    .line 81
    .restart local v3    # "url":Ljava/lang/String;
    :goto_1
    sget-object v4, Lcom/sec/internal/ims/util/HttpAuthGenerator;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "url = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    const-string v4, "/"

    .line 87
    .local v4, "path":Ljava/lang/String;
    :try_start_0
    new-instance v5, Ljava/net/URI;

    invoke-direct {v5, v3}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 88
    .local v5, "naf":Ljava/net/URI;
    invoke-virtual {v5}, Ljava/net/URI;->getPath()Ljava/lang/String;

    move-result-object v6

    move-object v4, v6

    .line 89
    invoke-virtual {v5}, Ljava/net/URI;->getQuery()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_2

    .line 90
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "?"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/net/URI;->getQuery()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6
    :try_end_0
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v4, v6

    .line 94
    .end local v5    # "naf":Ljava/net/URI;
    :cond_2
    goto :goto_2

    .line 92
    :catch_0
    move-exception v5

    .line 93
    .local v5, "e":Ljava/net/URISyntaxException;
    invoke-virtual {v5}, Ljava/net/URISyntaxException;->printStackTrace()V

    .line 96
    .end local v5    # "e":Ljava/net/URISyntaxException;
    :goto_2
    sget-object v5, Lcom/sec/internal/ims/util/HttpAuthGenerator;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "path = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    const-string v5, ""

    .line 99
    .local v5, "response":Ljava/lang/String;
    move-object v6, p2

    .line 101
    .local v6, "challenge":Ljava/lang/String;
    const-string/jumbo v7, "response: "

    if-eqz v2, :cond_3

    .line 102
    sget-object v8, Lcom/sec/internal/ims/util/HttpAuthGenerator;->LOG_TAG:Ljava/lang/String;

    const-string v9, "FT with GBA is on"

    invoke-static {v8, v9}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    :try_start_1
    invoke-static {}, Lcom/sec/internal/ims/gba/GbaBootstrapping;->getInstance()Lcom/sec/internal/ims/gba/GbaBootstrapping;

    move-result-object v8

    .line 106
    .local v8, "gbaBootstrapping":Lcom/sec/internal/ims/gba/GbaBootstrapping;
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImConfig;->isFtHttpTrustAllCerts()Z

    move-result v9

    invoke-virtual {v8, v3, v9}, Lcom/sec/internal/ims/gba/GbaBootstrapping;->getBootstrappedSa(Ljava/lang/String;Z)Lcom/sec/internal/ims/gba/BootstrappedSa;

    move-result-object v9

    .line 110
    .local v9, "bootstrappedSa":Lcom/sec/internal/ims/gba/BootstrappedSa;
    nop

    .line 111
    invoke-virtual {v9}, Lcom/sec/internal/ims/gba/BootstrappedSa;->getBtid()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9}, Lcom/sec/internal/ims/gba/BootstrappedSa;->getGbaKey()Ljava/lang/String;

    move-result-object v11

    .line 110
    invoke-static {v6, v4, p3, v10, v11}, Lcom/sec/internal/ims/util/HttpAuthGenerator;->generate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-object v5, v10

    .line 115
    .end local v8    # "gbaBootstrapping":Lcom/sec/internal/ims/gba/GbaBootstrapping;
    .end local v9    # "bootstrappedSa":Lcom/sec/internal/ims/gba/BootstrappedSa;
    goto :goto_3

    .line 113
    :catch_1
    move-exception v8

    .line 114
    .local v8, "e":Ljava/lang/Exception;
    invoke-virtual {v8}, Ljava/lang/Exception;->printStackTrace()V

    .line 116
    .end local v8    # "e":Ljava/lang/Exception;
    :goto_3
    sget-object v8, Lcom/sec/internal/ims/util/HttpAuthGenerator;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v8, v7}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    .line 118
    :cond_3
    nop

    .line 119
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImConfig;->getFtHttpCsUser()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImConfig;->getFtHttpCsPwd()Ljava/lang/String;

    move-result-object v9

    .line 118
    invoke-static {v6, v4, p3, v8, v9}, Lcom/sec/internal/ims/util/HttpAuthGenerator;->generate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 120
    sget-object v8, Lcom/sec/internal/ims/util/HttpAuthGenerator;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v8, v7}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 123
    :goto_4
    return-object v5
.end method

.method private static getImConfig(I)Lcom/sec/internal/ims/im/ImConfig;
    .locals 1
    .param p0, "slotIndex"    # I

    .line 131
    invoke-static {p0}, Lcom/sec/internal/ims/im/ImConfig;->getInstance(I)Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v0

    return-object v0
.end method

.method private static getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .locals 1
    .param p0, "slotIndex"    # I

    .line 127
    invoke-static {p0}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    return-object v0
.end method
