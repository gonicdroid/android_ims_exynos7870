.class public Lcom/sec/internal/ims/util/parser/AuthInfoHeaderParser;
.super Lcom/sec/internal/ims/util/parser/HttpHeaderParser;
.source "AuthInfoHeaderParser.java"


# static fields
.field private static final REGEX_CNONCE:Ljava/lang/String; = "cnonce[\\s]*="

.field private static final REGEX_NEXTNONCE:Ljava/lang/String; = "nextnonce[\\s]*="

.field private static final REGEX_NONCECOUNT:Ljava/lang/String; = "nc[\\s]*="

.field private static final REGEX_RSPAUTH:Ljava/lang/String; = "rspauth[\\s]*="

.field private static final TAG:Ljava/lang/String; = "AuthInfoHeaderParser"


# instance fields
.field private paramSplitHeader:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 38
    invoke-direct {p0}, Lcom/sec/internal/ims/util/parser/HttpHeaderParser;-><init>()V

    .line 29
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/util/parser/AuthInfoHeaderParser;->paramSplitHeader:Ljava/lang/String;

    .line 39
    return-void
.end method

.method private parse(Lcom/sec/internal/ims/util/headers/AuthenticationInfoHeader;Ljava/lang/String;)V
    .locals 2
    .param p1, "parseAuthInfoHeader"    # Lcom/sec/internal/ims/util/headers/AuthenticationInfoHeader;
    .param p2, "headerValue"    # Ljava/lang/String;

    .line 67
    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 68
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/util/parser/AuthInfoHeaderParser;->setQop(Lcom/sec/internal/ims/util/headers/AuthenticationInfoHeader;Ljava/lang/String;)V

    .line 69
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/util/parser/AuthInfoHeaderParser;->setRspAuth(Lcom/sec/internal/ims/util/headers/AuthenticationInfoHeader;Ljava/lang/String;)V

    .line 70
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/util/parser/AuthInfoHeaderParser;->setCNonce(Lcom/sec/internal/ims/util/headers/AuthenticationInfoHeader;Ljava/lang/String;)V

    .line 71
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/util/parser/AuthInfoHeaderParser;->setNonceCount(Lcom/sec/internal/ims/util/headers/AuthenticationInfoHeader;Ljava/lang/String;)V

    .line 72
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/util/parser/AuthInfoHeaderParser;->setNextNonce(Lcom/sec/internal/ims/util/headers/AuthenticationInfoHeader;Ljava/lang/String;)V

    .line 73
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/headers/AuthenticationInfoHeader;->toString()Ljava/lang/String;

    .line 77
    return-void

    .line 75
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Authentication-Info Header Value is Null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private setCNonce(Lcom/sec/internal/ims/util/headers/AuthenticationInfoHeader;Ljava/lang/String;)V
    .locals 2
    .param p1, "parsedAuthInfoHeader"    # Lcom/sec/internal/ims/util/headers/AuthenticationInfoHeader;
    .param p2, "headerVal"    # Ljava/lang/String;

    .line 95
    const/4 v0, 0x0

    .line 96
    .local v0, "cNonceVal":Ljava/lang/String;
    const-string v1, "cnonce[\\s]*="

    invoke-virtual {p0, v1, p2}, Lcom/sec/internal/ims/util/parser/AuthInfoHeaderParser;->getSplitHeader(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/util/parser/AuthInfoHeaderParser;->paramSplitHeader:Ljava/lang/String;

    .line 97
    iget-object v1, p0, Lcom/sec/internal/ims/util/parser/AuthInfoHeaderParser;->paramSplitHeader:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 98
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/parser/AuthInfoHeaderParser;->getParamValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 100
    :cond_0
    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/util/headers/AuthenticationInfoHeader;->setCnonce(Ljava/lang/String;)V

    .line 101
    return-void
.end method

.method private setNextNonce(Lcom/sec/internal/ims/util/headers/AuthenticationInfoHeader;Ljava/lang/String;)V
    .locals 2
    .param p1, "parsedAuthInfoHeader"    # Lcom/sec/internal/ims/util/headers/AuthenticationInfoHeader;
    .param p2, "headerVal"    # Ljava/lang/String;

    .line 111
    const/4 v0, 0x0

    .line 112
    .local v0, "nextNonceVal":Ljava/lang/String;
    const-string v1, "nextnonce[\\s]*="

    invoke-virtual {p0, v1, p2}, Lcom/sec/internal/ims/util/parser/AuthInfoHeaderParser;->getSplitHeader(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/util/parser/AuthInfoHeaderParser;->paramSplitHeader:Ljava/lang/String;

    .line 113
    iget-object v1, p0, Lcom/sec/internal/ims/util/parser/AuthInfoHeaderParser;->paramSplitHeader:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 114
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/parser/AuthInfoHeaderParser;->getParamValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 116
    :cond_0
    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/util/headers/AuthenticationInfoHeader;->setNextNonce(Ljava/lang/String;)V

    .line 117
    return-void
.end method

.method private setNonceCount(Lcom/sec/internal/ims/util/headers/AuthenticationInfoHeader;Ljava/lang/String;)V
    .locals 2
    .param p1, "parsedAuthInfoHeader"    # Lcom/sec/internal/ims/util/headers/AuthenticationInfoHeader;
    .param p2, "headerVal"    # Ljava/lang/String;

    .line 103
    const/4 v0, 0x0

    .line 104
    .local v0, "nonceCountVal":Ljava/lang/String;
    const-string v1, "nc[\\s]*="

    invoke-virtual {p0, v1, p2}, Lcom/sec/internal/ims/util/parser/AuthInfoHeaderParser;->getSplitHeader(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/util/parser/AuthInfoHeaderParser;->paramSplitHeader:Ljava/lang/String;

    .line 105
    iget-object v1, p0, Lcom/sec/internal/ims/util/parser/AuthInfoHeaderParser;->paramSplitHeader:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 106
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/parser/AuthInfoHeaderParser;->getParamValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 108
    :cond_0
    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/util/headers/AuthenticationInfoHeader;->setCnonce(Ljava/lang/String;)V

    .line 109
    return-void
.end method

.method private setQop(Lcom/sec/internal/ims/util/headers/AuthenticationInfoHeader;Ljava/lang/String;)V
    .locals 2
    .param p1, "parsedAuthInfoHeader"    # Lcom/sec/internal/ims/util/headers/AuthenticationInfoHeader;
    .param p2, "headerVal"    # Ljava/lang/String;

    .line 79
    const/4 v0, 0x0

    .line 80
    .local v0, "qopVal":Ljava/lang/String;
    const-string/jumbo v1, "qop[\\s]*="

    invoke-virtual {p0, v1, p2}, Lcom/sec/internal/ims/util/parser/AuthInfoHeaderParser;->getSplitHeader(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/util/parser/AuthInfoHeaderParser;->paramSplitHeader:Ljava/lang/String;

    .line 81
    iget-object v1, p0, Lcom/sec/internal/ims/util/parser/AuthInfoHeaderParser;->paramSplitHeader:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 82
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/parser/AuthInfoHeaderParser;->getParamValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 84
    :cond_0
    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/util/headers/AuthenticationInfoHeader;->setQop(Ljava/lang/String;)V

    .line 85
    return-void
.end method

.method private setRspAuth(Lcom/sec/internal/ims/util/headers/AuthenticationInfoHeader;Ljava/lang/String;)V
    .locals 2
    .param p1, "parsedAuthInfoHeader"    # Lcom/sec/internal/ims/util/headers/AuthenticationInfoHeader;
    .param p2, "headerVal"    # Ljava/lang/String;

    .line 87
    const/4 v0, 0x0

    .line 88
    .local v0, "rspAuthVal":Ljava/lang/String;
    const-string/jumbo v1, "rspauth[\\s]*="

    invoke-virtual {p0, v1, p2}, Lcom/sec/internal/ims/util/parser/AuthInfoHeaderParser;->getSplitHeader(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/util/parser/AuthInfoHeaderParser;->paramSplitHeader:Ljava/lang/String;

    .line 89
    iget-object v1, p0, Lcom/sec/internal/ims/util/parser/AuthInfoHeaderParser;->paramSplitHeader:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 90
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/parser/AuthInfoHeaderParser;->getParamValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 92
    :cond_0
    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/util/headers/AuthenticationInfoHeader;->setRspauth(Ljava/lang/String;)V

    .line 93
    return-void
.end method


# virtual methods
.method public parseHeaderValue(Ljava/lang/String;)Lcom/sec/internal/ims/util/headers/AuthenticationInfoHeader;
    .locals 3
    .param p1, "headerValue"    # Ljava/lang/String;

    .line 41
    const/4 v0, 0x0

    .line 42
    .local v0, "parseAuthHeader":Lcom/sec/internal/ims/util/headers/AuthenticationInfoHeader;
    const-string v1, "AuthInfoHeaderParser"

    const-string v2, "Parse the Header AuthenticationInfoHeader"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 43
    new-instance v2, Lcom/sec/internal/ims/util/headers/AuthenticationInfoHeader;

    invoke-direct {v2}, Lcom/sec/internal/ims/util/headers/AuthenticationInfoHeader;-><init>()V

    move-object v0, v2

    .line 44
    invoke-direct {p0, v0, p1}, Lcom/sec/internal/ims/util/parser/AuthInfoHeaderParser;->parse(Lcom/sec/internal/ims/util/headers/AuthenticationInfoHeader;Ljava/lang/String;)V

    .line 45
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/headers/AuthenticationInfoHeader;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    const-string v2, "Header parsing Completed "

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 47
    return-object v0
.end method
