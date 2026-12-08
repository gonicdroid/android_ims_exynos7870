.class public Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;
.super Lcom/sec/internal/ims/util/parser/HttpHeaderParser;
.source "WwwAuthHeaderParser.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "WwwAuthHeaderParser"


# instance fields
.field private paramSplitHeader:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 41
    invoke-direct {p0}, Lcom/sec/internal/ims/util/parser/HttpHeaderParser;-><init>()V

    .line 39
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->paramSplitHeader:Ljava/lang/String;

    .line 42
    return-void
.end method

.method private parse(Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;Ljava/lang/String;)V
    .locals 3
    .param p1, "parsedAuthHeader"    # Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;
    .param p2, "headerVal"    # Ljava/lang/String;

    .line 88
    const-string v0, "WwwAuthHeaderParser"

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 89
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "parse headerVal :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->setScheme(Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;Ljava/lang/String;)V

    .line 91
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->setRealm(Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;Ljava/lang/String;)V

    .line 92
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->setNonce(Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;Ljava/lang/String;)V

    .line 93
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->setAlgorithm(Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;Ljava/lang/String;)V

    .line 94
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->setQop(Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;Ljava/lang/String;)V

    .line 95
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->setStale(Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;Ljava/lang/String;)V

    .line 96
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->setOpaque(Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;Ljava/lang/String;)V

    .line 97
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->toString()Ljava/lang/String;

    goto :goto_0

    .line 99
    :cond_0
    const-string v1, "Null Arguments"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    :goto_0
    return-void
.end method

.method private setAlgorithm(Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;Ljava/lang/String;)V
    .locals 2
    .param p1, "parsedAuthHeader"    # Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;
    .param p2, "headerVal"    # Ljava/lang/String;

    .line 135
    const/4 v0, 0x0

    .line 136
    .local v0, "algorithmVal":Ljava/lang/String;
    const-string v1, "algorithm[\\s]*="

    invoke-virtual {p0, v1, p2}, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->getSplitHeader(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->paramSplitHeader:Ljava/lang/String;

    .line 137
    iget-object v1, p0, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->paramSplitHeader:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 138
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->getParamValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 140
    :cond_0
    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->setAlgorithm(Ljava/lang/String;)V

    .line 141
    return-void
.end method

.method private setNonce(Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;Ljava/lang/String;)V
    .locals 3
    .param p1, "parsedAuthHeader"    # Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;
    .param p2, "headerVal"    # Ljava/lang/String;

    .line 123
    const/4 v0, 0x0

    .line 124
    .local v0, "nonceVal":Ljava/lang/String;
    const-string v1, "nonce[\\s]*="

    invoke-virtual {p0, v1, p2}, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->getSplitHeader(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->paramSplitHeader:Ljava/lang/String;

    .line 125
    iget-object v1, p0, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->paramSplitHeader:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 126
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->getParamValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 128
    :cond_0
    const-string v1, ","

    invoke-virtual {p2, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 129
    .local v1, "indexOfComma":I
    add-int/lit8 v2, v1, 0x1

    invoke-virtual {p2, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 131
    .end local v1    # "indexOfComma":I
    :goto_0
    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->setNonce(Ljava/lang/String;)V

    .line 132
    return-void
.end method

.method private setOpaque(Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;Ljava/lang/String;)V
    .locals 2
    .param p1, "parsedAuthHeader"    # Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;
    .param p2, "headerVal"    # Ljava/lang/String;

    .line 156
    const/4 v0, 0x0

    .line 157
    .local v0, "opaqueVal":Ljava/lang/String;
    const-string/jumbo v1, "opaque[\\s]*="

    invoke-virtual {p0, v1, p2}, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->getSplitHeader(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->paramSplitHeader:Ljava/lang/String;

    .line 158
    iget-object v1, p0, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->paramSplitHeader:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 159
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->getParamValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 161
    :cond_0
    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->setOpaque(Ljava/lang/String;)V

    .line 162
    return-void
.end method

.method private setQop(Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;Ljava/lang/String;)V
    .locals 4
    .param p1, "parsedAuthHeader"    # Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;
    .param p2, "headerVal"    # Ljava/lang/String;

    .line 144
    const/4 v0, 0x0

    .line 145
    .local v0, "qopVal":Ljava/lang/String;
    const-string v1, "WwwAuthHeaderParser"

    const-string v2, "Set QOP "

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 146
    const-string/jumbo v2, "qop[\\s]*="

    invoke-virtual {p0, v2, p2}, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->getSplitHeader(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->paramSplitHeader:Ljava/lang/String;

    .line 147
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Set QOP paramSplitHeader :"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->paramSplitHeader:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    iget-object v2, p0, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->paramSplitHeader:Ljava/lang/String;

    if-eqz v2, :cond_0

    .line 149
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->getParamValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 150
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "QOP value is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    :cond_0
    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->setQop(Ljava/lang/String;)V

    .line 153
    return-void
.end method

.method private setRealm(Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;Ljava/lang/String;)V
    .locals 2
    .param p1, "parsedAuthHeader"    # Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;
    .param p2, "headerVal"    # Ljava/lang/String;

    .line 114
    const/4 v0, 0x0

    .line 115
    .local v0, "realmVal":Ljava/lang/String;
    const-string/jumbo v1, "realm[\\s]*="

    invoke-virtual {p0, v1, p2}, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->getSplitHeader(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->paramSplitHeader:Ljava/lang/String;

    .line 116
    iget-object v1, p0, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->paramSplitHeader:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 117
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->getParamValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 119
    :cond_0
    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->setRealm(Ljava/lang/String;)V

    .line 120
    return-void
.end method

.method private setScheme(Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;Ljava/lang/String;)V
    .locals 2
    .param p1, "parsedAuthHeader"    # Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;
    .param p2, "headerVal"    # Ljava/lang/String;

    .line 104
    const-string v0, "Digest"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 105
    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->setScheme(Ljava/lang/String;)V

    goto :goto_0

    .line 106
    :cond_0
    const-string v0, "Basic"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 107
    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->setScheme(Ljava/lang/String;)V

    goto :goto_0

    .line 109
    :cond_1
    const-string v0, "Unknown"

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->setScheme(Ljava/lang/String;)V

    .line 111
    :goto_0
    return-void
.end method

.method private setStale(Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;Ljava/lang/String;)V
    .locals 2
    .param p1, "parsedAuthHeader"    # Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;
    .param p2, "headerVal"    # Ljava/lang/String;

    .line 165
    const/4 v0, 0x0

    .line 166
    .local v0, "staleVal":Ljava/lang/String;
    const-string/jumbo v1, "stale[\\s]*="

    invoke-virtual {p0, v1, p2}, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->getSplitHeader(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->paramSplitHeader:Ljava/lang/String;

    .line 167
    iget-object v1, p0, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->paramSplitHeader:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 168
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->getParamValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 170
    :cond_0
    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {p1, v1}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->setStale(Z)V

    .line 171
    return-void
.end method


# virtual methods
.method public parseHeaderValue(Ljava/lang/String;)Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;
    .locals 3
    .param p1, "headerValue"    # Ljava/lang/String;

    .line 78
    const/4 v0, 0x0

    .line 79
    .local v0, "parseAuthHeader":Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;
    const-string v1, "WwwAuthHeaderParser"

    const-string v2, "Parse the Header WwwAuthorizationHeader"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    new-instance v2, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;

    invoke-direct {v2}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;-><init>()V

    move-object v0, v2

    .line 81
    invoke-direct {p0, v0, p1}, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->parse(Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;Ljava/lang/String;)V

    .line 82
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    const-string v2, "Header parsing Completed "

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    return-object v0
.end method

.method public wwwAuthHeaderParse(Ljava/lang/String;)Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;
    .locals 3
    .param p1, "headerVal"    # Ljava/lang/String;

    .line 64
    const/4 v0, 0x0

    .line 65
    .local v0, "parseAuthHeader":Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;
    const-string v1, "WwwAuthHeaderParser"

    const-string v2, "Parse the Header WwwAuthorizationHeader"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    if-nez p1, :cond_0

    .line 67
    const-string v2, "AuthHeader value is Null"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 68
    return-object v0

    .line 70
    :cond_0
    new-instance v2, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;

    invoke-direct {v2}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;-><init>()V

    move-object v0, v2

    .line 71
    invoke-direct {p0, v0, p1}, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->parse(Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;Ljava/lang/String;)V

    .line 72
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    const-string v2, "Header parsing Completed "

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    return-object v0
.end method

.method public wwwAuthHeaderParse(Lorg/apache/http/HttpResponse;)Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;
    .locals 4
    .param p1, "response"    # Lorg/apache/http/HttpResponse;

    .line 45
    const/4 v0, 0x0

    .line 46
    .local v0, "headerVal":Ljava/lang/String;
    const/4 v1, 0x0

    .line 47
    .local v1, "parseAuthHeader":Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;
    const-string v2, "WwwAuthHeaderParser"

    const-string v3, "Parse the Header WwwAuthorizationHeader"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 48
    if-eqz p1, :cond_1

    .line 51
    const-string v3, "WWW-Authenticate"

    invoke-virtual {p0, p1, v3}, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->getHeaderValue(Lorg/apache/http/HttpResponse;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 52
    if-nez v0, :cond_0

    .line 53
    const-string v3, "AuthHeader value is Null"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    return-object v1

    .line 56
    :cond_0
    new-instance v3, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;

    invoke-direct {v3}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;-><init>()V

    move-object v1, v3

    .line 57
    invoke-direct {p0, v1, v0}, Lcom/sec/internal/ims/util/parser/WwwAuthHeaderParser;->parse(Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;Ljava/lang/String;)V

    .line 58
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    const-string v3, "Header parsing Completed "

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    return-object v1

    .line 49
    :cond_1
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "Http response is Null"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method
