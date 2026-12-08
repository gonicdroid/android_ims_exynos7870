.class public Lcom/sec/internal/ims/util/headers/AuthorizationHeader;
.super Lcom/sec/internal/ims/util/headers/AuthenticationHeaders;
.source "AuthorizationHeader.java"


# instance fields
.field private algorithm:Ljava/lang/String;

.field private cnonce:Ljava/lang/String;

.field private nonce:Ljava/lang/String;

.field private nonceCount:Ljava/lang/String;

.field private opaque:Ljava/lang/String;

.field private qop:Ljava/lang/String;

.field private realm:Ljava/lang/String;

.field private response:Ljava/lang/String;

.field private uri:Ljava/lang/String;

.field private userName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 54
    invoke-direct {p0}, Lcom/sec/internal/ims/util/headers/AuthenticationHeaders;-><init>()V

    .line 43
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->userName:Ljava/lang/String;

    .line 44
    iput-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->realm:Ljava/lang/String;

    .line 45
    iput-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->nonce:Ljava/lang/String;

    .line 46
    iput-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->algorithm:Ljava/lang/String;

    .line 47
    const-string v1, "/"

    iput-object v1, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->uri:Ljava/lang/String;

    .line 48
    iput-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->qop:Ljava/lang/String;

    .line 49
    iput-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->opaque:Ljava/lang/String;

    .line 50
    iput-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->cnonce:Ljava/lang/String;

    .line 51
    iput-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->nonceCount:Ljava/lang/String;

    .line 52
    iput-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->response:Ljava/lang/String;

    .line 55
    return-void
.end method

.method public static getAuthorizationHeader(Lcom/sec/internal/ims/util/httpclient/DigestAuth;Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;)Ljava/lang/String;
    .locals 6
    .param p0, "digestAuth"    # Lcom/sec/internal/ims/util/httpclient/DigestAuth;
    .param p1, "wwwAuthParsedHeader"    # Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;

    .line 249
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 250
    .local v0, "sb":Ljava/lang/StringBuilder;
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getUsername()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getRealm()Ljava/lang/String;

    move-result-object v2

    .line 251
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getDigestUri()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getNonce()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getResp()Ljava/lang/String;

    move-result-object v5

    .line 250
    invoke-static {v1, v2, v3, v4, v5}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->getAuthorizationHeader(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 252
    const-string v1, ", qop="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getQop()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 253
    const-string v1, ", cnonce=\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getCnonce()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 254
    const-string v1, "\", opaque=\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getOpaque()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 255
    const-string v1, "\", algorithm="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getAlgorithm()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 256
    const-string v1, ", nc="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getNC()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 257
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static getAuthorizationHeader(Lcom/sec/internal/ims/util/httpclient/DigestAuth;Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .param p0, "digestAuth"    # Lcom/sec/internal/ims/util/httpclient/DigestAuth;
    .param p1, "wwwAuthParsedHeader"    # Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;
    .param p2, "auts"    # Ljava/lang/String;

    .line 262
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 263
    .local v0, "sb":Ljava/lang/StringBuilder;
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getUsername()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getRealm()Ljava/lang/String;

    move-result-object v2

    .line 264
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getDigestUri()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getNonce()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getResp()Ljava/lang/String;

    move-result-object v5

    .line 263
    invoke-static {v1, v2, v3, v4, v5}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->getAuthorizationHeader(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 265
    const-string v1, ", qop="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getQop()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 266
    const-string v1, ", cnonce=\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getCnonce()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 267
    const-string v1, "\", opaque=\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getOpaque()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 268
    const-string v1, "\", algorithm="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getAlgorithm()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 269
    const-string v1, ", nc="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getNC()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 270
    const-string v1, ", auts=\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 271
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static getAuthorizationHeader(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "username"    # Ljava/lang/String;
    .param p1, "realm"    # Ljava/lang/String;
    .param p2, "uri"    # Ljava/lang/String;
    .param p3, "nonce"    # Ljava/lang/String;
    .param p4, "response"    # Ljava/lang/String;

    .line 327
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 328
    .local v0, "sb":Ljava/lang/StringBuilder;
    const-string v1, "Digest username=\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 329
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 330
    const-string v1, "\", realm=\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 331
    const-string v1, "\", uri=\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 332
    const-string v1, "\", nonce=\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 333
    const-string v1, "\", response=\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 334
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static getAuthorizationHeader(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;)Ljava/lang/String;
    .locals 11
    .param p0, "username"    # Ljava/lang/String;
    .param p1, "password"    # Ljava/lang/String;
    .param p2, "realm"    # Ljava/lang/String;
    .param p3, "method"    # Ljava/lang/String;
    .param p4, "uri"    # Ljava/lang/String;
    .param p5, "wwwAuthParsedHeader"    # Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;

    .line 276
    invoke-virtual/range {p5 .. p5}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getQop()Ljava/lang/String;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 277
    .local v0, "qop":[Ljava/lang/String;
    new-instance v10, Lcom/sec/internal/ims/util/httpclient/DigestAuth;

    .line 278
    invoke-virtual/range {p5 .. p5}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getNonce()Ljava/lang/String;

    move-result-object v5

    .line 279
    invoke-virtual/range {p5 .. p5}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getAlgorithm()Ljava/lang/String;

    move-result-object v8

    const/4 v1, 0x0

    aget-object v9, v0, v1

    move-object v1, v10

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v6, p3

    move-object v7, p4

    invoke-direct/range {v1 .. v9}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 280
    .local v1, "digestAuth":Lcom/sec/internal/ims/util/httpclient/DigestAuth;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 281
    .local v2, "sb":Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getUsername()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getRealm()Ljava/lang/String;

    move-result-object v4

    .line 282
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getDigestUri()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getNonce()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getResp()Ljava/lang/String;

    move-result-object v7

    .line 281
    invoke-static {v3, v4, v5, v6, v7}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->getAuthorizationHeader(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 283
    const-string v3, ", qop="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getQop()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 284
    const-string v3, ", cnonce=\""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getCnonce()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 285
    const-string v3, "\", opaque=\""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p5 .. p5}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getOpaque()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 286
    const-string v3, "\", algorithm="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getAlgorithm()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 287
    const-string v3, ", nc="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getNC()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 288
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3
.end method

.method public static getAuthorizationHeader(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;Ljava/lang/String;)Ljava/lang/String;
    .locals 12
    .param p0, "username"    # Ljava/lang/String;
    .param p1, "password"    # Ljava/lang/String;
    .param p2, "realm"    # Ljava/lang/String;
    .param p3, "method"    # Ljava/lang/String;
    .param p4, "uri"    # Ljava/lang/String;
    .param p5, "wwwAuthParsedHeader"    # Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;
    .param p6, "entity"    # Ljava/lang/String;

    .line 293
    invoke-virtual/range {p5 .. p5}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getQop()Ljava/lang/String;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 294
    .local v0, "qop":[Ljava/lang/String;
    new-instance v11, Lcom/sec/internal/ims/util/httpclient/DigestAuth;

    .line 295
    invoke-virtual/range {p5 .. p5}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getNonce()Ljava/lang/String;

    move-result-object v5

    .line 296
    invoke-virtual/range {p5 .. p5}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getAlgorithm()Ljava/lang/String;

    move-result-object v8

    const/4 v1, 0x0

    aget-object v9, v0, v1

    move-object v1, v11

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v6, p3

    move-object/from16 v7, p4

    move-object/from16 v10, p6

    invoke-direct/range {v1 .. v10}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 297
    .local v1, "digestAuth":Lcom/sec/internal/ims/util/httpclient/DigestAuth;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 298
    .local v2, "sb":Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getUsername()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getRealm()Ljava/lang/String;

    move-result-object v4

    .line 299
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getDigestUri()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getNonce()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getResp()Ljava/lang/String;

    move-result-object v7

    .line 298
    invoke-static {v3, v4, v5, v6, v7}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->getAuthorizationHeader(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 300
    const-string v3, ", qop="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getQop()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 301
    const-string v3, ", cnonce=\""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getCnonce()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 302
    const-string v3, "\", opaque=\""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p5 .. p5}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getOpaque()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 303
    const-string v3, "\", algorithm="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getAlgorithm()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 304
    const-string v3, ", nc="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getNC()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 305
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3
.end method

.method public static getAuthorizationHeader(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;)Ljava/lang/String;
    .locals 11
    .param p0, "username"    # Ljava/lang/String;
    .param p1, "password"    # Ljava/lang/String;
    .param p2, "realm"    # Ljava/lang/String;
    .param p3, "method"    # Ljava/lang/String;
    .param p4, "uri"    # Ljava/lang/String;
    .param p5, "auts"    # Ljava/lang/String;
    .param p6, "wwwAuthParsedHeader"    # Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;

    .line 310
    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getQop()Ljava/lang/String;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 311
    .local v0, "qop":[Ljava/lang/String;
    new-instance v10, Lcom/sec/internal/ims/util/httpclient/DigestAuth;

    .line 312
    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getNonce()Ljava/lang/String;

    move-result-object v5

    .line 313
    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getAlgorithm()Ljava/lang/String;

    move-result-object v8

    const/4 v1, 0x0

    aget-object v9, v0, v1

    move-object v1, v10

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v6, p3

    move-object v7, p4

    invoke-direct/range {v1 .. v9}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 314
    .local v1, "digestAuth":Lcom/sec/internal/ims/util/httpclient/DigestAuth;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 315
    .local v2, "sb":Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getUsername()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getRealm()Ljava/lang/String;

    move-result-object v4

    .line 316
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getDigestUri()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getNonce()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getResp()Ljava/lang/String;

    move-result-object v7

    .line 315
    invoke-static {v3, v4, v5, v6, v7}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->getAuthorizationHeader(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 317
    const-string v3, ", qop="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getQop()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 318
    const-string v3, ", cnonce=\""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getCnonce()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 319
    const-string v3, "\", opaque=\""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/util/headers/WwwAuthenticateHeader;->getOpaque()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 320
    const-string v3, "\", algorithm="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getAlgorithm()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 321
    const-string v3, ", nc="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getNC()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 322
    const-string v3, ", auts=\""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v3, p5

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\""

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 323
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    return-object v4
.end method

.method private getHeaderValWithQop()Ljava/lang/String;
    .locals 2

    .line 219
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Digest username=\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->userName:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->getParamValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\", realm=\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->realm:Ljava/lang/String;

    .line 220
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->getParamValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\", nonce=\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->nonce:Ljava/lang/String;

    .line 221
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->getParamValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\", uri=\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->uri:Ljava/lang/String;

    .line 222
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->getParamValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\", qop=\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->qop:Ljava/lang/String;

    .line 223
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->getParamValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\", nc="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->nonceCount:Ljava/lang/String;

    .line 224
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->getParamValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", cnonce=\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->cnonce:Ljava/lang/String;

    .line 225
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->getParamValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\", response=\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->response:Ljava/lang/String;

    .line 226
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->getParamValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\", opaque=\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->opaque:Ljava/lang/String;

    .line 227
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->getParamValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\", algorithm="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->algorithm:Ljava/lang/String;

    .line 228
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->getParamValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 219
    return-object v0
.end method

.method private getHeaderValWithoutQopOpaque()Ljava/lang/String;
    .locals 2

    .line 232
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Digest username=\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->userName:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->getParamValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\", realm=\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->realm:Ljava/lang/String;

    .line 233
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->getParamValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\", nonce=\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->nonce:Ljava/lang/String;

    .line 234
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->getParamValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\", uri=\"/\", response=\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->response:Ljava/lang/String;

    .line 236
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->getParamValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 232
    return-object v0
.end method


# virtual methods
.method public getAlgorithm()Ljava/lang/String;
    .locals 1

    .line 103
    iget-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->algorithm:Ljava/lang/String;

    return-object v0
.end method

.method public getAuthorizationHeaderVal(Z)Ljava/lang/String;
    .locals 1
    .param p1, "isQop"    # Z

    .line 240
    if-eqz p1, :cond_0

    .line 241
    invoke-direct {p0}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->getHeaderValWithQop()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 243
    :cond_0
    invoke-direct {p0}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->getHeaderValWithoutQopOpaque()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCnonce()Ljava/lang/String;
    .locals 1

    .line 158
    iget-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->cnonce:Ljava/lang/String;

    return-object v0
.end method

.method public getNonce()Ljava/lang/String;
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->nonce:Ljava/lang/String;

    return-object v0
.end method

.method public getNonceCount()Ljava/lang/String;
    .locals 1

    .line 172
    iget-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->nonceCount:Ljava/lang/String;

    return-object v0
.end method

.method public final getParamValue(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "pValue"    # Ljava/lang/String;

    .line 197
    if-nez p1, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    move-object v0, p1

    :goto_0
    return-object v0
.end method

.method public getQop()Ljava/lang/String;
    .locals 1

    .line 131
    iget-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->qop:Ljava/lang/String;

    return-object v0
.end method

.method public getRealm()Ljava/lang/String;
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->realm:Ljava/lang/String;

    return-object v0
.end method

.method public getResponse()Ljava/lang/String;
    .locals 1

    .line 186
    iget-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->response:Ljava/lang/String;

    return-object v0
.end method

.method public getUri()Ljava/lang/String;
    .locals 1

    .line 117
    iget-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->uri:Ljava/lang/String;

    return-object v0
.end method

.method public getUserName()Ljava/lang/String;
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->userName:Ljava/lang/String;

    return-object v0
.end method

.method public setAlgorithm(Ljava/lang/String;)V
    .locals 0
    .param p1, "algorithm"    # Ljava/lang/String;

    .line 110
    iput-object p1, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->algorithm:Ljava/lang/String;

    .line 111
    return-void
.end method

.method public setCnonce(Ljava/lang/String;)V
    .locals 0
    .param p1, "cnonce"    # Ljava/lang/String;

    .line 165
    iput-object p1, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->cnonce:Ljava/lang/String;

    .line 166
    return-void
.end method

.method public setNonce(Ljava/lang/String;)V
    .locals 0
    .param p1, "nonce"    # Ljava/lang/String;

    .line 96
    iput-object p1, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->nonce:Ljava/lang/String;

    .line 97
    return-void
.end method

.method public setNonceCount(Ljava/lang/String;)V
    .locals 0
    .param p1, "nonceCount"    # Ljava/lang/String;

    .line 179
    iput-object p1, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->nonceCount:Ljava/lang/String;

    .line 180
    return-void
.end method

.method public setOpaque(Ljava/lang/String;)V
    .locals 0
    .param p1, "opaque"    # Ljava/lang/String;

    .line 151
    iput-object p1, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->opaque:Ljava/lang/String;

    .line 152
    return-void
.end method

.method public setQop(Ljava/lang/String;)V
    .locals 0
    .param p1, "qop"    # Ljava/lang/String;

    .line 138
    iput-object p1, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->qop:Ljava/lang/String;

    .line 139
    return-void
.end method

.method public setRealm(Ljava/lang/String;)V
    .locals 0
    .param p1, "realm"    # Ljava/lang/String;

    .line 82
    iput-object p1, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->realm:Ljava/lang/String;

    .line 83
    return-void
.end method

.method public setResponse(Ljava/lang/String;)V
    .locals 0
    .param p1, "response"    # Ljava/lang/String;

    .line 193
    iput-object p1, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->response:Ljava/lang/String;

    .line 194
    return-void
.end method

.method public setUri(Ljava/lang/String;)V
    .locals 0
    .param p1, "uri"    # Ljava/lang/String;

    .line 124
    iput-object p1, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->uri:Ljava/lang/String;

    .line 125
    return-void
.end method

.method public setUserName(Ljava/lang/String;)V
    .locals 0
    .param p1, "userName"    # Ljava/lang/String;

    .line 68
    iput-object p1, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->userName:Ljava/lang/String;

    .line 69
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 206
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AuthorizationHeader [username="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->userName:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->getParamValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", realm="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->realm:Ljava/lang/String;

    .line 207
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->getParamValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", nonce="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->nonce:Ljava/lang/String;

    .line 208
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->getParamValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", algorithm="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->algorithm:Ljava/lang/String;

    .line 209
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->getParamValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", uri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->uri:Ljava/lang/String;

    .line 210
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->getParamValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", qop="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->qop:Ljava/lang/String;

    .line 211
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->getParamValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", opaque="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->opaque:Ljava/lang/String;

    .line 212
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->getParamValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", cnonce="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->cnonce:Ljava/lang/String;

    .line 213
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->getParamValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", nonceCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->nonceCount:Ljava/lang/String;

    .line 214
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->getParamValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", response="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->response:Ljava/lang/String;

    .line 215
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/headers/AuthorizationHeader;->getParamValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 206
    return-object v0
.end method
