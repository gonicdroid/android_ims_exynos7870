.class public Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;
.super Ljava/lang/Object;
.source "AuthorizationHeaderCreater.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "AuthHdrCreater"


# instance fields
.field private algorithm:Ljava/lang/String;

.field private cnonce:Ljava/lang/String;

.field private entityBody:[B

.field private gbaServiceKey:Ljava/lang/String;

.field private httpMethod:Ljava/lang/String;

.field private nonce:Ljava/lang/String;

.field private nonceCount:Ljava/lang/String;

.field private opaque:Ljava/lang/String;

.field private qop:Ljava/lang/String;

.field private realm:Ljava/lang/String;

.field private uri:Ljava/lang/String;

.field private userName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BLjava/lang/String;)V
    .locals 1
    .param p1, "userName"    # Ljava/lang/String;
    .param p2, "algo"    # Ljava/lang/String;
    .param p3, "realm"    # Ljava/lang/String;
    .param p4, "nonce"    # Ljava/lang/String;
    .param p5, "qop"    # Ljava/lang/String;
    .param p6, "opaque"    # Ljava/lang/String;
    .param p7, "uri"    # Ljava/lang/String;
    .param p8, "gbaKey"    # Ljava/lang/String;
    .param p9, "entity"    # [B
    .param p10, "method"    # Ljava/lang/String;

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->algorithm:Ljava/lang/String;

    .line 40
    iput-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->realm:Ljava/lang/String;

    .line 41
    iput-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->nonce:Ljava/lang/String;

    .line 42
    iput-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->qop:Ljava/lang/String;

    .line 43
    iput-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->opaque:Ljava/lang/String;

    .line 44
    iput-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->cnonce:Ljava/lang/String;

    .line 45
    iput-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->nonceCount:Ljava/lang/String;

    .line 46
    iput-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->gbaServiceKey:Ljava/lang/String;

    .line 47
    iput-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->uri:Ljava/lang/String;

    .line 48
    iput-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->httpMethod:Ljava/lang/String;

    .line 49
    iput-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->userName:Ljava/lang/String;

    .line 50
    iput-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->entityBody:[B

    .line 59
    iput-object p1, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->userName:Ljava/lang/String;

    .line 60
    iput-object p2, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->algorithm:Ljava/lang/String;

    .line 61
    iput-object p3, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->realm:Ljava/lang/String;

    .line 62
    iput-object p4, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->nonce:Ljava/lang/String;

    .line 63
    iput-object p5, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->qop:Ljava/lang/String;

    .line 64
    iput-object p6, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->opaque:Ljava/lang/String;

    .line 65
    iput-object p7, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->uri:Ljava/lang/String;

    .line 66
    iput-object p8, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->gbaServiceKey:Ljava/lang/String;

    .line 67
    iput-object p9, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->entityBody:[B

    .line 68
    iput-object p10, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->httpMethod:Ljava/lang/String;

    .line 69
    return-void
.end method

.method private setAlgorithm(Lcom/sec/internal/ims/util/headers/AuthorizationHeader;)V
    .locals 3
    .param p1, "header"    # Lcom/sec/internal/ims/util/headers/AuthorizationHeader;

    .line 120
    const/4 v0, 0x0

    .line 121
    .local v0, "algo":Ljava/lang/String;
    iget-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->algorithm:Ljava/lang/String;

    .line 122
    if-eqz v0, :cond_0

    .line 123
    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->setAlgorithm(Ljava/lang/String;)V

    goto :goto_0

    .line 125
    :cond_0
    const-string v1, "AuthHdrCreater"

    const-string v2, "Algo is null"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    :goto_0
    return-void
.end method

.method private setCnonce(Lcom/sec/internal/ims/util/headers/AuthorizationHeader;)V
    .locals 2
    .param p1, "header"    # Lcom/sec/internal/ims/util/headers/AuthorizationHeader;

    .line 170
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->cnonce:Ljava/lang/String;

    .line 171
    iget-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->cnonce:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->setCnonce(Ljava/lang/String;)V

    .line 172
    return-void
.end method

.method private setDigestResponse(Lcom/sec/internal/ims/util/headers/AuthorizationHeader;Ljava/lang/String;)V
    .locals 4
    .param p1, "header"    # Lcom/sec/internal/ims/util/headers/AuthorizationHeader;
    .param p2, "digestRes"    # Ljava/lang/String;

    .line 201
    const/4 v0, 0x0

    .line 202
    .local v0, "response":Ljava/lang/String;
    move-object v0, p2

    .line 203
    const-string v1, "AuthHdrCreater"

    if-eqz v0, :cond_0

    .line 204
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "GBA Service digest Response is: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->setResponse(Ljava/lang/String;)V

    goto :goto_0

    .line 207
    :cond_0
    const-string v2, "Digest Response is null"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 209
    :goto_0
    return-void
.end method

.method private setNonce(Lcom/sec/internal/ims/util/headers/AuthorizationHeader;)V
    .locals 3
    .param p1, "header"    # Lcom/sec/internal/ims/util/headers/AuthorizationHeader;

    .line 140
    const/4 v0, 0x0

    .line 141
    .local v0, "nonce":Ljava/lang/String;
    iget-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->nonce:Ljava/lang/String;

    .line 142
    if-eqz v0, :cond_0

    .line 143
    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->setNonce(Ljava/lang/String;)V

    goto :goto_0

    .line 145
    :cond_0
    const-string v1, "AuthHdrCreater"

    const-string v2, "Nonce is null"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 147
    :goto_0
    return-void
.end method

.method private setNonceCount(Lcom/sec/internal/ims/util/headers/AuthorizationHeader;)V
    .locals 1
    .param p1, "header"    # Lcom/sec/internal/ims/util/headers/AuthorizationHeader;

    .line 175
    const-string v0, "00000001"

    iput-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->nonceCount:Ljava/lang/String;

    .line 176
    iget-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->nonceCount:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->setNonceCount(Ljava/lang/String;)V

    .line 177
    return-void
.end method

.method private setOpaque(Lcom/sec/internal/ims/util/headers/AuthorizationHeader;)V
    .locals 3
    .param p1, "header"    # Lcom/sec/internal/ims/util/headers/AuthorizationHeader;

    .line 160
    const/4 v0, 0x0

    .line 161
    .local v0, "opaque":Ljava/lang/String;
    iget-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->opaque:Ljava/lang/String;

    .line 162
    if-eqz v0, :cond_0

    .line 163
    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->setOpaque(Ljava/lang/String;)V

    goto :goto_0

    .line 165
    :cond_0
    const-string v1, "AuthHdrCreater"

    const-string v2, "Opaque is null"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 167
    :goto_0
    return-void
.end method

.method private setQop(Lcom/sec/internal/ims/util/headers/AuthorizationHeader;)V
    .locals 3
    .param p1, "header"    # Lcom/sec/internal/ims/util/headers/AuthorizationHeader;

    .line 150
    const/4 v0, 0x0

    .line 151
    .local v0, "qop":Ljava/lang/String;
    iget-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->qop:Ljava/lang/String;

    .line 152
    if-eqz v0, :cond_0

    .line 153
    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->setQop(Ljava/lang/String;)V

    goto :goto_0

    .line 155
    :cond_0
    const-string v1, "AuthHdrCreater"

    const-string v2, "QOP is null"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    :goto_0
    return-void
.end method

.method private setRealm(Lcom/sec/internal/ims/util/headers/AuthorizationHeader;)V
    .locals 3
    .param p1, "header"    # Lcom/sec/internal/ims/util/headers/AuthorizationHeader;

    .line 130
    const/4 v0, 0x0

    .line 131
    .local v0, "realm":Ljava/lang/String;
    iget-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->realm:Ljava/lang/String;

    .line 132
    if-eqz v0, :cond_0

    .line 133
    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->setRealm(Ljava/lang/String;)V

    goto :goto_0

    .line 135
    :cond_0
    const-string v1, "AuthHdrCreater"

    const-string/jumbo v2, "realm is null"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    :goto_0
    return-void
.end method

.method private setResponse(Lcom/sec/internal/ims/util/headers/AuthorizationHeader;)V
    .locals 4
    .param p1, "header"    # Lcom/sec/internal/ims/util/headers/AuthorizationHeader;

    .line 190
    const/4 v0, 0x0

    .line 191
    .local v0, "gbaKey":Ljava/lang/String;
    iget-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->gbaServiceKey:Ljava/lang/String;

    .line 192
    const-string v1, "AuthHdrCreater"

    if-eqz v0, :cond_0

    .line 193
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "GBA Service Response is: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 194
    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->setResponse(Ljava/lang/String;)V

    goto :goto_0

    .line 196
    :cond_0
    const-string v2, "GBA Service Response is null"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    :goto_0
    return-void
.end method

.method private setUri(Lcom/sec/internal/ims/util/headers/AuthorizationHeader;)V
    .locals 3
    .param p1, "header"    # Lcom/sec/internal/ims/util/headers/AuthorizationHeader;

    .line 180
    const/4 v0, 0x0

    .line 181
    .local v0, "uri":Ljava/lang/String;
    iget-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->uri:Ljava/lang/String;

    .line 182
    if-eqz v0, :cond_0

    .line 183
    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->setUri(Ljava/lang/String;)V

    goto :goto_0

    .line 185
    :cond_0
    const-string v1, "AuthHdrCreater"

    const-string v2, "URI is null"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 187
    :goto_0
    return-void
.end method

.method private setUserName(Lcom/sec/internal/ims/util/headers/AuthorizationHeader;)V
    .locals 7
    .param p1, "header"    # Lcom/sec/internal/ims/util/headers/AuthorizationHeader;

    .line 98
    iget-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->userName:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 100
    :try_start_0
    const-string v0, "com.sec.internal.ims.imsservice.ImsServiceStub"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 101
    .local v0, "imsServiceStubClass":Ljava/lang/Class;
    const-string v1, "getGbaService"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 102
    .local v1, "getGbaServiceMethod":Ljava/lang/reflect/Method;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v3

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 103
    .local v3, "gbaServiceObj":Ljava/lang/Object;
    const-string v4, "com.sec.internal.ims.gba.GbaServiceModule"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 104
    .local v4, "gbaServiceModuleClass":Ljava/lang/Class;
    const-string v5, "getIMPI"

    new-array v6, v2, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 105
    .local v5, "method":Ljava/lang/reflect/Method;
    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v5, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iput-object v2, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->userName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    .end local v0    # "imsServiceStubClass":Ljava/lang/Class;
    .end local v1    # "getGbaServiceMethod":Ljava/lang/reflect/Method;
    .end local v3    # "gbaServiceObj":Ljava/lang/Object;
    .end local v4    # "gbaServiceModuleClass":Ljava/lang/Class;
    .end local v5    # "method":Ljava/lang/reflect/Method;
    goto :goto_0

    .line 108
    :catch_0
    move-exception v0

    .line 109
    .local v0, "e":Ljava/lang/ReflectiveOperationException;
    invoke-virtual {v0}, Ljava/lang/ReflectiveOperationException;->printStackTrace()V

    goto :goto_0

    .line 106
    .end local v0    # "e":Ljava/lang/ReflectiveOperationException;
    :catch_1
    move-exception v0

    .line 107
    .restart local v0    # "e":Ljava/lang/ReflectiveOperationException;
    invoke-virtual {v0}, Ljava/lang/ReflectiveOperationException;->printStackTrace()V

    .line 112
    .end local v0    # "e":Ljava/lang/ReflectiveOperationException;
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->userName:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 113
    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->setUserName(Ljava/lang/String;)V

    goto :goto_1

    .line 115
    :cond_1
    const-string v0, "AuthHdrCreater"

    const-string/jumbo v1, "userName is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    :goto_1
    return-void
.end method


# virtual methods
.method public createAuthorizationHeader()Lcom/sec/internal/ims/util/headers/AuthorizationHeader;
    .locals 7

    .line 72
    new-instance v0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;-><init>()V

    .line 73
    .local v0, "authorizationHeader":Lcom/sec/internal/ims/util/headers/AuthorizationHeader;
    const/4 v1, 0x0

    .line 74
    .local v1, "digestResponse":Ljava/lang/String;
    const/4 v2, 0x0

    .line 75
    .local v2, "digestCalculator":Lcom/sec/internal/ims/util/headers/DigestCalculator;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->setUserName(Lcom/sec/internal/ims/util/headers/AuthorizationHeader;)V

    .line 76
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->setAlgorithm(Lcom/sec/internal/ims/util/headers/AuthorizationHeader;)V

    .line 77
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->setCnonce(Lcom/sec/internal/ims/util/headers/AuthorizationHeader;)V

    .line 78
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->setNonce(Lcom/sec/internal/ims/util/headers/AuthorizationHeader;)V

    .line 79
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->setNonceCount(Lcom/sec/internal/ims/util/headers/AuthorizationHeader;)V

    .line 80
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->setOpaque(Lcom/sec/internal/ims/util/headers/AuthorizationHeader;)V

    .line 81
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->setQop(Lcom/sec/internal/ims/util/headers/AuthorizationHeader;)V

    .line 82
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->setRealm(Lcom/sec/internal/ims/util/headers/AuthorizationHeader;)V

    .line 83
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->setResponse(Lcom/sec/internal/ims/util/headers/AuthorizationHeader;)V

    .line 84
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->setUri(Lcom/sec/internal/ims/util/headers/AuthorizationHeader;)V

    .line 86
    new-instance v3, Lcom/sec/internal/ims/util/headers/DigestCalculator;

    iget-object v4, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->httpMethod:Ljava/lang/String;

    .line 88
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->getUri()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->entityBody:[B

    invoke-direct {v3, v0, v4, v5, v6}, Lcom/sec/internal/ims/util/headers/DigestCalculator;-><init>(Lcom/sec/internal/ims/util/headers/AuthorizationHeader;Ljava/lang/String;Ljava/lang/String;[B)V

    move-object v2, v3

    .line 90
    invoke-virtual {v2}, Lcom/sec/internal/ims/util/headers/DigestCalculator;->calculateDigest()Ljava/lang/String;

    move-result-object v1

    .line 91
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Digest Response is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "AuthHdrCreater"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 92
    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/util/headers/AuthorizationHeaderCreater;->setDigestResponse(Lcom/sec/internal/ims/util/headers/AuthorizationHeader;Ljava/lang/String;)V

    .line 93
    return-object v0
.end method
