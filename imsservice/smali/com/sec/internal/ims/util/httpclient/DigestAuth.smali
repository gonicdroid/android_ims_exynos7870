.class public Lcom/sec/internal/ims/util/httpclient/DigestAuth;
.super Ljava/lang/Object;
.source "DigestAuth.java"


# static fields
.field private static final AKAV1_MD5:Ljava/lang/String; = "AKAv1-MD5"

.field private static final AUTH:Ljava/lang/String; = "auth"

.field private static final AUTH_INT:Ljava/lang/String; = "auth-int"

.field private static final HEXADECIMAL:[C

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final MD5:Ljava/lang/String; = "MD5"

.field private static final MD5_SESSION:Ljava/lang/String; = "MD5-sess"


# instance fields
.field private mAlgorithm:Ljava/lang/String;

.field private mCnonce:Ljava/lang/String;

.field private mDigestURI:Ljava/lang/String;

.field private mEntity:Ljava/lang/String;

.field private mMethod:Ljava/lang/String;

.field private mNC:I

.field private mNonce:Ljava/lang/String;

.field private mPassword:Ljava/lang/String;

.field private mQOP:Ljava/lang/String;

.field private mRealm:Ljava/lang/String;

.field private mUsername:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 13
    const-class v0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->LOG_TAG:Ljava/lang/String;

    .line 39
    const/16 v0, 0x10

    new-array v0, v0, [C

    fill-array-data v0, :array_0

    sput-object v0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->HEXADECIMAL:[C

    return-void

    :array_0
    .array-data 2
        0x30s
        0x31s
        0x32s
        0x33s
        0x34s
        0x35s
        0x36s
        0x37s
        0x38s
        0x39s
        0x61s
        0x62s
        0x63s
        0x64s
        0x65s
        0x66s
    .end array-data
.end method

.method public constructor <init>()V
    .locals 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mNC:I

    .line 46
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "userName"    # Ljava/lang/String;
    .param p2, "passwd"    # Ljava/lang/String;
    .param p3, "realm"    # Ljava/lang/String;
    .param p4, "nonce"    # Ljava/lang/String;
    .param p5, "method"    # Ljava/lang/String;
    .param p6, "digestURI"    # Ljava/lang/String;
    .param p7, "algorithm"    # Ljava/lang/String;
    .param p8, "qop"    # Ljava/lang/String;

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mNC:I

    .line 51
    iput-object p1, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mUsername:Ljava/lang/String;

    .line 52
    iput-object p2, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mPassword:Ljava/lang/String;

    .line 53
    iput-object p3, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mRealm:Ljava/lang/String;

    .line 54
    iput-object p4, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mNonce:Ljava/lang/String;

    .line 55
    iput-object p5, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mMethod:Ljava/lang/String;

    .line 56
    iput-object p6, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mDigestURI:Ljava/lang/String;

    .line 57
    iput-object p7, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mAlgorithm:Ljava/lang/String;

    .line 58
    iput-object p8, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mQOP:Ljava/lang/String;

    .line 59
    const-string v0, ""

    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mEntity:Ljava/lang/String;

    .line 60
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "userName"    # Ljava/lang/String;
    .param p2, "passwd"    # Ljava/lang/String;
    .param p3, "realm"    # Ljava/lang/String;
    .param p4, "nonce"    # Ljava/lang/String;
    .param p5, "method"    # Ljava/lang/String;
    .param p6, "digestURI"    # Ljava/lang/String;
    .param p7, "algorithm"    # Ljava/lang/String;
    .param p8, "qop"    # Ljava/lang/String;
    .param p9, "body"    # Ljava/lang/String;

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mNC:I

    .line 65
    iput-object p1, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mUsername:Ljava/lang/String;

    .line 66
    iput-object p2, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mPassword:Ljava/lang/String;

    .line 67
    iput-object p3, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mRealm:Ljava/lang/String;

    .line 68
    iput-object p4, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mNonce:Ljava/lang/String;

    .line 69
    iput-object p5, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mMethod:Ljava/lang/String;

    .line 70
    iput-object p6, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mDigestURI:Ljava/lang/String;

    .line 71
    iput-object p7, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mAlgorithm:Ljava/lang/String;

    .line 72
    iput-object p8, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mQOP:Ljava/lang/String;

    .line 73
    iput-object p9, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mEntity:Ljava/lang/String;

    .line 74
    return-void
.end method

.method private calcResponseForMD5()Ljava/lang/String;
    .locals 6

    .line 202
    sget-object v0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->LOG_TAG:Ljava/lang/String;

    const-string v1, "calcResponseForMD5()"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 205
    :try_start_0
    const-string v0, "MD5"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    .line 209
    .local v0, "digester":Ljava/security/MessageDigest;
    nop

    .line 211
    iget v1, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mNC:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mNC:I

    .line 212
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->createCnonce()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mCnonce:Ljava/lang/String;

    .line 214
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 215
    .local v1, "sb":Ljava/lang/StringBuilder;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getHexHA1(Ljava/security/MessageDigest;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 216
    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 217
    iget-object v3, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mNonce:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 218
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 219
    iget-object v3, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mQOP:Ljava/lang/String;

    const-string v4, "auth"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    iget-object v3, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mQOP:Ljava/lang/String;

    const-string v4, "auth-int"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 220
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getNC()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 221
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 222
    iget-object v3, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mCnonce:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 223
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 224
    iget-object v3, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mQOP:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 225
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 227
    :cond_1
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getHexHA2(Ljava/security/MessageDigest;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 228
    sget-object v2, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "calcResponseForMD5(): contents: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 230
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v2

    invoke-static {v2}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->encode([B)Ljava/lang/String;

    move-result-object v2

    .line 231
    .local v2, "result":Ljava/lang/String;
    sget-object v3, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getEntityHash(): HEX RESP: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 232
    return-object v2

    .line 206
    .end local v0    # "digester":Ljava/security/MessageDigest;
    .end local v1    # "sb":Ljava/lang/StringBuilder;
    .end local v2    # "result":Ljava/lang/String;
    :catch_0
    move-exception v0

    .line 207
    .local v0, "e":Ljava/security/NoSuchAlgorithmException;
    invoke-virtual {v0}, Ljava/security/NoSuchAlgorithmException;->printStackTrace()V

    .line 208
    const-string v1, ""

    return-object v1
.end method

.method public static createCnonce()Ljava/lang/String;
    .locals 6

    .line 110
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    .line 111
    .local v0, "rnd":Ljava/security/SecureRandom;
    const/16 v1, 0x8

    new-array v1, v1, [B

    .line 112
    .local v1, "tmp":[B
    invoke-virtual {v0, v1}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 113
    invoke-static {v1}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->encode([B)Ljava/lang/String;

    move-result-object v2

    .line 114
    .local v2, "cnonce":Ljava/lang/String;
    sget-object v3, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "createCnonce(): "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    return-object v2
.end method

.method public static encode([B)Ljava/lang/String;
    .locals 8
    .param p0, "binaryData"    # [B

    .line 126
    array-length v0, p0

    .line 127
    .local v0, "n":I
    mul-int/lit8 v1, v0, 0x2

    new-array v1, v1, [C

    .line 128
    .local v1, "buffer":[C
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v0, :cond_0

    .line 129
    aget-byte v3, p0, v2

    and-int/lit8 v3, v3, 0xf

    .line 130
    .local v3, "low":I
    aget-byte v4, p0, v2

    and-int/lit16 v4, v4, 0xf0

    shr-int/lit8 v4, v4, 0x4

    .line 131
    .local v4, "high":I
    mul-int/lit8 v5, v2, 0x2

    sget-object v6, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->HEXADECIMAL:[C

    aget-char v7, v6, v4

    aput-char v7, v1, v5

    .line 132
    mul-int/lit8 v5, v2, 0x2

    add-int/lit8 v5, v5, 0x1

    aget-char v6, v6, v3

    aput-char v6, v1, v5

    .line 128
    .end local v3    # "low":I
    .end local v4    # "high":I
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 135
    .end local v2    # "i":I
    :cond_0
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v1}, Ljava/lang/String;-><init>([C)V

    return-object v2
.end method

.method private getEntityHash(Ljava/security/MessageDigest;)Ljava/lang/String;
    .locals 4
    .param p1, "digester"    # Ljava/security/MessageDigest;

    .line 272
    sget-object v0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getEntityHash(): contents: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mEntity:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 274
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mEntity:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->encode([B)Ljava/lang/String;

    move-result-object v0

    .line 275
    .local v0, "result":Ljava/lang/String;
    sget-object v1, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getEntityHash(): HEX entityHash: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 276
    return-object v0
.end method

.method private getHexHA1(Ljava/security/MessageDigest;)Ljava/lang/String;
    .locals 5
    .param p1, "digester"    # Ljava/security/MessageDigest;

    .line 236
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 237
    .local v0, "sb":Ljava/lang/StringBuilder;
    iget-object v1, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mUsername:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 238
    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 239
    iget-object v2, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mRealm:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 240
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 241
    iget-object v2, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mPassword:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 242
    iget-object v2, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mAlgorithm:Ljava/lang/String;

    const-string v3, "MD5-sess"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 243
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 244
    iget-object v2, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mNonce:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 245
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 246
    iget-object v1, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mCnonce:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 248
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getHexHA1(): contents: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 250
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CP1252"

    invoke-static {v2}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->encode([B)Ljava/lang/String;

    move-result-object v1

    .line 251
    .local v1, "result":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getHexHA1(): HEX HA1: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 252
    return-object v1
.end method

.method private getHexHA2(Ljava/security/MessageDigest;)Ljava/lang/String;
    .locals 5
    .param p1, "digester"    # Ljava/security/MessageDigest;

    .line 256
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 257
    .local v0, "sb":Ljava/lang/StringBuilder;
    iget-object v1, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mMethod:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 258
    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 259
    iget-object v2, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mDigestURI:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 260
    iget-object v2, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mQOP:Ljava/lang/String;

    const-string v3, "auth-int"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 261
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 262
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->getEntityHash(Ljava/security/MessageDigest;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 264
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getHexHA2(): contents: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 266
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->encode([B)Ljava/lang/String;

    move-result-object v1

    .line 267
    .local v1, "result":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getHexHA2(): HEX HA2: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 268
    return-object v1
.end method


# virtual methods
.method public getAlgorithm()Ljava/lang/String;
    .locals 1

    .line 180
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mAlgorithm:Ljava/lang/String;

    return-object v0
.end method

.method public getCnonce()Ljava/lang/String;
    .locals 3

    .line 150
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mQOP:Ljava/lang/String;

    const-string v1, "auth"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mQOP:Ljava/lang/String;

    const-string v1, "auth-int"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 151
    sget-object v0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "not auth: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mQOP:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 152
    const-string v0, ""

    return-object v0

    .line 155
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mCnonce:Ljava/lang/String;

    return-object v0
.end method

.method public getDigestUri()Ljava/lang/String;
    .locals 1

    .line 185
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mDigestURI:Ljava/lang/String;

    return-object v0
.end method

.method public getEntity()Ljava/lang/String;
    .locals 1

    .line 198
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mEntity:Ljava/lang/String;

    return-object v0
.end method

.method public getNC()Ljava/lang/String;
    .locals 5

    .line 140
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 141
    .local v0, "sb":Ljava/lang/StringBuilder;
    new-instance v1, Ljava/util/Formatter;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v0, v2}, Ljava/util/Formatter;-><init>(Ljava/lang/Appendable;Ljava/util/Locale;)V

    .line 142
    .local v1, "formatter":Ljava/util/Formatter;
    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    iget v3, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mNC:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "%08x"

    invoke-virtual {v1, v3, v2}, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;

    .line 143
    invoke-virtual {v1}, Ljava/util/Formatter;->close()V

    .line 144
    sget-object v2, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getNC(): "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 145
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method public getNonce()Ljava/lang/String;
    .locals 1

    .line 170
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mNonce:Ljava/lang/String;

    return-object v0
.end method

.method public getQop()Ljava/lang/String;
    .locals 1

    .line 175
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mQOP:Ljava/lang/String;

    return-object v0
.end method

.method public getRealm()Ljava/lang/String;
    .locals 1

    .line 165
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mRealm:Ljava/lang/String;

    return-object v0
.end method

.method public getResp()Ljava/lang/String;
    .locals 2

    .line 190
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mAlgorithm:Ljava/lang/String;

    const-string v1, "MD5"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mAlgorithm:Ljava/lang/String;

    const-string v1, "MD5-sess"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mAlgorithm:Ljava/lang/String;

    const-string v1, "AKAv1-MD5"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 193
    :cond_0
    const/4 v0, 0x0

    return-object v0

    .line 191
    :cond_1
    :goto_0
    invoke-direct {p0}, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->calcResponseForMD5()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getUsername()Ljava/lang/String;
    .locals 1

    .line 160
    iget-object v0, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mUsername:Ljava/lang/String;

    return-object v0
.end method

.method public setDigestAuth(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "userName"    # Ljava/lang/String;
    .param p2, "passwd"    # Ljava/lang/String;
    .param p3, "realm"    # Ljava/lang/String;
    .param p4, "nonce"    # Ljava/lang/String;
    .param p5, "method"    # Ljava/lang/String;
    .param p6, "digestURI"    # Ljava/lang/String;
    .param p7, "algorithm"    # Ljava/lang/String;
    .param p8, "qop"    # Ljava/lang/String;

    .line 79
    iput-object p1, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mUsername:Ljava/lang/String;

    .line 80
    iput-object p2, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mPassword:Ljava/lang/String;

    .line 81
    iput-object p3, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mRealm:Ljava/lang/String;

    .line 82
    iput-object p4, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mNonce:Ljava/lang/String;

    .line 83
    iput-object p5, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mMethod:Ljava/lang/String;

    .line 84
    iput-object p6, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mDigestURI:Ljava/lang/String;

    .line 85
    iput-object p7, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mAlgorithm:Ljava/lang/String;

    .line 86
    iput-object p8, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mQOP:Ljava/lang/String;

    .line 87
    const-string v0, ""

    iput-object v0, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mEntity:Ljava/lang/String;

    .line 88
    return-void
.end method

.method public setDigestAuth(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "userName"    # Ljava/lang/String;
    .param p2, "passwd"    # Ljava/lang/String;
    .param p3, "realm"    # Ljava/lang/String;
    .param p4, "nonce"    # Ljava/lang/String;
    .param p5, "method"    # Ljava/lang/String;
    .param p6, "digestURI"    # Ljava/lang/String;
    .param p7, "algorithm"    # Ljava/lang/String;
    .param p8, "qop"    # Ljava/lang/String;
    .param p9, "body"    # Ljava/lang/String;

    .line 93
    iput-object p1, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mUsername:Ljava/lang/String;

    .line 94
    iput-object p2, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mPassword:Ljava/lang/String;

    .line 95
    iput-object p3, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mRealm:Ljava/lang/String;

    .line 96
    iput-object p4, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mNonce:Ljava/lang/String;

    .line 97
    iput-object p5, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mMethod:Ljava/lang/String;

    .line 98
    iput-object p6, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mDigestURI:Ljava/lang/String;

    .line 99
    iput-object p7, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mAlgorithm:Ljava/lang/String;

    .line 100
    iput-object p8, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mQOP:Ljava/lang/String;

    .line 101
    iput-object p9, p0, Lcom/sec/internal/ims/util/httpclient/DigestAuth;->mEntity:Ljava/lang/String;

    .line 102
    return-void
.end method
