.class public Lcom/sec/internal/ims/gba/GbaUtility;
.super Ljava/lang/Object;
.source "GbaUtility.java"


# static fields
.field private static final ALGORITHM_HMAC_SHA_256:Ljava/lang/String; = "HmacSHA256"

.field private static final DIGITS:[C

.field private static final TAG:Ljava/lang/String; = "GbaUtility"

.field private static final TRANSFER_BASE:I = 0x100


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 45
    const/16 v0, 0x10

    new-array v0, v0, [C

    fill-array-data v0, :array_0

    sput-object v0, Lcom/sec/internal/ims/gba/GbaUtility;->DIGITS:[C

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
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bytesToHexString([B)Ljava/lang/String;
    .locals 7
    .param p0, "data"    # [B

    .line 274
    if-eqz p0, :cond_1

    .line 278
    array-length v0, p0

    .line 280
    .local v0, "l":I
    shl-int/lit8 v1, v0, 0x1

    new-array v1, v1, [C

    .line 283
    .local v1, "out":[C
    const/4 v2, 0x0

    .local v2, "i":I
    const/4 v3, 0x0

    .local v3, "j":I
    :goto_0
    if-ge v2, v0, :cond_0

    .line 284
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "j":I
    .local v4, "j":I
    sget-object v5, Lcom/sec/internal/ims/gba/GbaUtility;->DIGITS:[C

    aget-byte v6, p0, v2

    and-int/lit16 v6, v6, 0xf0

    ushr-int/lit8 v6, v6, 0x4

    aget-char v6, v5, v6

    aput-char v6, v1, v3

    .line 285
    add-int/lit8 v3, v4, 0x1

    .end local v4    # "j":I
    .restart local v3    # "j":I
    aget-byte v6, p0, v2

    and-int/lit8 v6, v6, 0xf

    aget-char v5, v5, v6

    aput-char v5, v1, v4

    .line 283
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 288
    .end local v2    # "i":I
    .end local v3    # "j":I
    :cond_0
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v1}, Ljava/lang/String;-><init>([C)V

    return-object v2

    .line 275
    .end local v0    # "l":I
    .end local v1    # "out":[C
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Byte data cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static calculate([B[B)[B
    .locals 4
    .param p0, "paramKey"    # [B
    .param p1, "paramS"    # [B

    .line 249
    const-string v0, "GBA ME KEY Algo Calculation encountered an error"

    :try_start_0
    const-string v1, "HmacSHA256"

    invoke-static {v1}, Ljavax/crypto/Mac;->getInstance(Ljava/lang/String;)Ljavax/crypto/Mac;

    move-result-object v1

    .line 250
    .local v1, "mac":Ljavax/crypto/Mac;
    new-instance v2, Ljavax/crypto/spec/SecretKeySpec;

    invoke-virtual {v1}, Ljavax/crypto/Mac;->getAlgorithm()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, p0, v3}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    invoke-virtual {v1, v2}, Ljavax/crypto/Mac;->init(Ljava/security/Key;)V

    .line 251
    invoke-virtual {v1, p1}, Ljavax/crypto/Mac;->update([B)V

    .line 253
    invoke-virtual {v1}, Ljavax/crypto/Mac;->doFinal()[B

    move-result-object v0
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/security/InvalidKeyException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 258
    .end local v1    # "mac":Ljavax/crypto/Mac;
    :catch_0
    move-exception v1

    .line 259
    .local v1, "e":Ljava/security/InvalidKeyException;
    invoke-virtual {v1}, Ljava/security/InvalidKeyException;->printStackTrace()V

    .line 260
    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-direct {v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 254
    .end local v1    # "e":Ljava/security/InvalidKeyException;
    :catch_1
    move-exception v1

    .line 255
    .local v1, "e":Ljava/security/NoSuchAlgorithmException;
    invoke-virtual {v1}, Ljava/security/NoSuchAlgorithmException;->printStackTrace()V

    .line 256
    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-direct {v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private static calculateKs([B[B)[B
    .locals 3
    .param p0, "ck"    # [B
    .param p1, "ik"    # [B

    .line 199
    array-length v0, p0

    array-length v1, p1

    add-int/2addr v0, v1

    .line 201
    .local v0, "ksLen":I
    new-instance v1, Lcom/sec/internal/ims/gba/ByteWritter;

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/gba/ByteWritter;-><init>(I)V

    .line 203
    .local v1, "byteArrayWriter":Lcom/sec/internal/ims/gba/ByteWritter;
    invoke-virtual {v1, p0}, Lcom/sec/internal/ims/gba/ByteWritter;->write([B)V

    .line 204
    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/gba/ByteWritter;->write([B)V

    .line 206
    invoke-virtual {v1}, Lcom/sec/internal/ims/gba/ByteWritter;->getResult()[B

    move-result-object v2

    return-object v2
.end method

.method private static calculateNafId([B[B)[B
    .locals 3
    .param p0, "fqdn"    # [B
    .param p1, "uaSecurityProtocolId"    # [B

    .line 187
    array-length v0, p0

    array-length v1, p1

    add-int/2addr v0, v1

    .line 189
    .local v0, "len":I
    new-instance v1, Lcom/sec/internal/ims/gba/ByteWritter;

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/gba/ByteWritter;-><init>(I)V

    .line 191
    .local v1, "byteArrayWriter":Lcom/sec/internal/ims/gba/ByteWritter;
    invoke-virtual {v1, p0}, Lcom/sec/internal/ims/gba/ByteWritter;->write([B)V

    .line 192
    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/gba/ByteWritter;->write([B)V

    .line 194
    invoke-virtual {v1}, Lcom/sec/internal/ims/gba/ByteWritter;->getResult()[B

    move-result-object v2

    return-object v2
.end method

.method private static calculateS([B[B[B[B[B[B[B[B[B)[B
    .locals 3
    .param p0, "Fc"    # [B
    .param p1, "p0"    # [B
    .param p2, "l0"    # [B
    .param p3, "p1"    # [B
    .param p4, "l1"    # [B
    .param p5, "p2"    # [B
    .param p6, "l2"    # [B
    .param p7, "p3"    # [B
    .param p8, "l3"    # [B

    .line 213
    const/4 v0, 0x0

    .line 214
    .local v0, "sLen":I
    array-length v1, p0

    add-int/2addr v0, v1

    .line 216
    array-length v1, p1

    add-int/2addr v0, v1

    .line 217
    array-length v1, p2

    add-int/2addr v0, v1

    .line 219
    array-length v1, p3

    add-int/2addr v0, v1

    .line 220
    array-length v1, p4

    add-int/2addr v0, v1

    .line 222
    array-length v1, p5

    add-int/2addr v0, v1

    .line 223
    array-length v1, p6

    add-int/2addr v0, v1

    .line 225
    array-length v1, p7

    add-int/2addr v0, v1

    .line 226
    array-length v1, p8

    add-int/2addr v0, v1

    .line 228
    new-instance v1, Lcom/sec/internal/ims/gba/ByteWritter;

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/gba/ByteWritter;-><init>(I)V

    .line 229
    .local v1, "byteArrayWriter":Lcom/sec/internal/ims/gba/ByteWritter;
    invoke-virtual {v1, p0}, Lcom/sec/internal/ims/gba/ByteWritter;->write([B)V

    .line 231
    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/gba/ByteWritter;->write([B)V

    .line 232
    invoke-virtual {v1, p2}, Lcom/sec/internal/ims/gba/ByteWritter;->write([B)V

    .line 234
    invoke-virtual {v1, p3}, Lcom/sec/internal/ims/gba/ByteWritter;->write([B)V

    .line 235
    invoke-virtual {v1, p4}, Lcom/sec/internal/ims/gba/ByteWritter;->write([B)V

    .line 237
    invoke-virtual {v1, p5}, Lcom/sec/internal/ims/gba/ByteWritter;->write([B)V

    .line 238
    invoke-virtual {v1, p6}, Lcom/sec/internal/ims/gba/ByteWritter;->write([B)V

    .line 240
    invoke-virtual {v1, p7}, Lcom/sec/internal/ims/gba/ByteWritter;->write([B)V

    .line 241
    invoke-virtual {v1, p8}, Lcom/sec/internal/ims/gba/ByteWritter;->write([B)V

    .line 243
    invoke-virtual {v1}, Lcom/sec/internal/ims/gba/ByteWritter;->getResult()[B

    move-result-object v2

    return-object v2
.end method

.method public static convertHexToString(Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .param p0, "hex"    # Ljava/lang/String;

    .line 317
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 318
    .local v0, "sb":Ljava/lang/StringBuilder;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 320
    .local v1, "temp":Ljava/lang/StringBuilder;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-ge v2, v3, :cond_0

    .line 321
    add-int/lit8 v3, v2, 0x2

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 322
    .local v3, "output":Ljava/lang/String;
    const/16 v4, 0x10

    invoke-static {v3, v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v4

    .line 323
    .local v4, "decimal":I
    int-to-char v5, v4

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 324
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 320
    .end local v3    # "output":Ljava/lang/String;
    .end local v4    # "decimal":I
    add-int/lit8 v2, v2, 0x2

    goto :goto_0

    .line 326
    .end local v2    # "i":I
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method private static getByteArrayForLength(I)[B
    .locals 3
    .param p0, "value"    # I

    .line 53
    const/4 v0, 0x2

    new-array v0, v0, [B

    .line 54
    .local v0, "content":[B
    rem-int/lit16 v1, p0, 0x100

    int-to-byte v1, v1

    const/4 v2, 0x1

    aput-byte v1, v0, v2

    .line 55
    div-int/lit16 v1, p0, 0x100

    int-to-byte v1, v1

    const/4 v2, 0x0

    aput-byte v1, v0, v2

    .line 56
    return-object v0
.end method

.method private static hexCharToInt(C)I
    .locals 3
    .param p0, "c"    # C

    .line 330
    const/16 v0, 0x30

    if-lt p0, v0, :cond_0

    const/16 v0, 0x39

    if-gt p0, v0, :cond_0

    .line 331
    add-int/lit8 v0, p0, -0x30

    return v0

    .line 333
    :cond_0
    const/16 v0, 0x41

    if-lt p0, v0, :cond_1

    const/16 v0, 0x46

    if-gt p0, v0, :cond_1

    .line 334
    add-int/lit8 v0, p0, -0x41

    add-int/lit8 v0, v0, 0xa

    return v0

    .line 336
    :cond_1
    const/16 v0, 0x61

    if-lt p0, v0, :cond_2

    const/16 v0, 0x66

    if-gt p0, v0, :cond_2

    .line 337
    add-int/lit8 v0, p0, -0x61

    add-int/lit8 v0, v0, 0xa

    return v0

    .line 340
    :cond_2
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "invalid hex char \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, "\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static hexStringToBytes(Ljava/lang/String;)[B
    .locals 6
    .param p0, "s"    # Ljava/lang/String;

    .line 300
    if-nez p0, :cond_0

    .line 301
    const/4 v0, 0x0

    return-object v0

    .line 303
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 304
    .local v0, "sz":I
    rem-int/lit8 v1, v0, 0x2

    if-nez v1, :cond_2

    .line 307
    div-int/lit8 v1, v0, 0x2

    new-array v1, v1, [B

    .line 308
    .local v1, "ret":[B
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v0, :cond_1

    .line 309
    div-int/lit8 v3, v2, 0x2

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Lcom/sec/internal/ims/gba/GbaUtility;->hexCharToInt(C)I

    move-result v4

    shl-int/lit8 v4, v4, 0x4

    add-int/lit8 v5, v2, 0x1

    .line 310
    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Lcom/sec/internal/ims/gba/GbaUtility;->hexCharToInt(C)I

    move-result v5

    or-int/2addr v4, v5

    int-to-byte v4, v4

    aput-byte v4, v1, v3

    .line 308
    add-int/lit8 v2, v2, 0x2

    goto :goto_0

    .line 312
    .end local v2    # "i":I
    :cond_1
    return-object v1

    .line 305
    .end local v1    # "ret":[B
    :cond_2
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "String length shall be even"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static declared-synchronized igenerateGbaMEKey([B[B[B[B[B[BLjava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;
    .locals 30
    .param p0, "gbaType"    # [B
    .param p1, "ck"    # [B
    .param p2, "ik"    # [B
    .param p3, "rand"    # [B
    .param p4, "impi"    # [B
    .param p5, "fqdn"    # [B
    .param p6, "lifeTime"    # Ljava/lang/String;
    .param p7, "btid"    # Ljava/lang/String;
    .param p8, "isTLS"    # Z

    move-object/from16 v1, p5

    const-class v2, Lcom/sec/internal/ims/gba/GbaUtility;

    monitor-enter v2

    .line 63
    if-eqz p0, :cond_5

    if-eqz p1, :cond_5

    if-eqz p2, :cond_5

    if-eqz p3, :cond_5

    if-eqz p4, :cond_5

    if-eqz v1, :cond_5

    .line 69
    const/4 v3, 0x0

    .line 71
    .local v3, "base64EncodedGbaKey":Ljava/lang/String;
    :try_start_0
    const-string v0, "GbaUtility"

    const-string v4, "igenerateGbaMEKey printing input parameters from STACK"

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    const-string v0, "GbaUtility"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "gbatype = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p0 .. p0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    const-string v0, "GbaUtility"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ck = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p1 .. p1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    const-string v0, "GbaUtility"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ik = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p2 .. p2}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 76
    const-string v0, "GbaUtility"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "rand = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p3 .. p3}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    const-string v0, "GbaUtility"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "impi = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p4 .. p4}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    const-string v0, "GbaUtility"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "fqdn for nafid = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p5 .. p5}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    const-string v0, "GbaUtility"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "lifetime = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v5, p6

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    const-string v0, "GbaUtility"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "btid = "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v6, p7

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    const/4 v4, 0x1

    new-array v7, v4, [B

    const/4 v8, 0x0

    aput-byte v4, v7, v8

    .line 86
    .local v7, "fc":[B
    const/4 v9, 0x5

    new-array v0, v9, [B

    aput-byte v4, v0, v8

    aput-byte v8, v0, v4

    const/4 v14, 0x2

    aput-byte v8, v0, v14

    const/4 v10, 0x3

    aput-byte v8, v0, v10

    const/4 v11, 0x4

    aput-byte v14, v0, v11
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v12, v0

    .line 91
    .local v12, "UaSecurityProtocolId":[B
    if-eqz p8, :cond_0

    .line 93
    :try_start_1
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/HttpController;->ConvertCipherSuite()[B

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 98
    .local v0, "mCipherSuite":[B
    goto :goto_0

    .line 94
    .end local v0    # "mCipherSuite":[B
    :catch_0
    move-exception v0

    move-object v13, v0

    move-object v0, v13

    .line 95
    .local v0, "e":Ljava/lang/IndexOutOfBoundsException;
    :try_start_2
    new-array v13, v14, [B

    .line 96
    .local v13, "mCipherSuite":[B
    aput-byte v8, v13, v8

    .line 97
    const/16 v15, 0x2f

    aput-byte v15, v13, v4

    .line 98
    .end local v0    # "e":Ljava/lang/IndexOutOfBoundsException;
    move-object v0, v13

    goto :goto_0

    .line 100
    .end local v13    # "mCipherSuite":[B
    :cond_0
    new-array v0, v14, [B

    .line 103
    .local v0, "mCipherSuite":[B
    :goto_0
    new-array v13, v9, [B

    aput-byte v4, v13, v8

    aput-byte v8, v13, v4

    aput-byte v4, v13, v14

    aget-byte v15, v0, v8

    aput-byte v15, v13, v10

    aget-byte v15, v0, v4

    aput-byte v15, v13, v11

    move-object v15, v13

    .line 108
    .local v15, "UaSecurityProtocolId_tls":[B
    const/4 v13, 0x6

    new-array v13, v13, [B

    const/16 v16, 0x67

    aput-byte v16, v13, v8

    const/16 v8, 0x62

    aput-byte v8, v13, v4

    const/16 v4, 0x61

    aput-byte v4, v13, v14

    const/16 v4, 0x2d

    aput-byte v4, v13, v10

    const/16 v4, 0x6d

    aput-byte v4, v13, v11

    const/16 v4, 0x65

    aput-byte v4, v13, v9

    move-object v4, v13

    .line 111
    .local v4, "p0":[B
    array-length v8, v4

    invoke-static {v8}, Lcom/sec/internal/ims/gba/GbaUtility;->getByteArrayForLength(I)[B

    move-result-object v9

    .line 114
    .local v9, "l0":[B
    move-object/from16 v10, p3

    .line 115
    .local v10, "p1":[B
    array-length v8, v10

    invoke-static {v8}, Lcom/sec/internal/ims/gba/GbaUtility;->getByteArrayForLength(I)[B

    move-result-object v11

    .line 118
    .local v11, "l1":[B
    move-object/from16 v8, p4

    .line 119
    .local v8, "p2":[B
    array-length v13, v8

    invoke-static {v13}, Lcom/sec/internal/ims/gba/GbaUtility;->getByteArrayForLength(I)[B

    move-result-object v13

    .line 122
    .local v13, "l2":[B
    invoke-static {v1, v12}, Lcom/sec/internal/ims/gba/GbaUtility;->calculateNafId([B[B)[B

    move-result-object v16

    move-object/from16 v25, v16

    .line 123
    .local v25, "p3":[B
    move-object/from16 v26, v0

    move-object/from16 v0, v25

    .end local v25    # "p3":[B
    .local v0, "p3":[B
    .local v26, "mCipherSuite":[B
    array-length v14, v0

    invoke-static {v14}, Lcom/sec/internal/ims/gba/GbaUtility;->getByteArrayForLength(I)[B

    move-result-object v14

    move-object/from16 v25, v3

    move-object v3, v15

    .end local v15    # "UaSecurityProtocolId_tls":[B
    .local v3, "UaSecurityProtocolId_tls":[B
    .local v25, "base64EncodedGbaKey":Ljava/lang/String;
    move-object v15, v14

    .line 124
    .local v15, "l3":[B
    invoke-static {v1, v3}, Lcom/sec/internal/ims/gba/GbaUtility;->calculateNafId([B[B)[B

    move-result-object v14

    .line 125
    .local v14, "p3_tls":[B
    array-length v1, v14

    invoke-static {v1}, Lcom/sec/internal/ims/gba/GbaUtility;->getByteArrayForLength(I)[B

    move-result-object v24

    .line 127
    .local v24, "l3_tls":[B
    const-string v1, "GbaUtility"

    move-object/from16 v27, v3

    .end local v3    # "UaSecurityProtocolId_tls":[B
    .local v27, "UaSecurityProtocolId_tls":[B
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "gba-me = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Lcom/sec/internal/ims/gba/GbaUtility;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    const-string v1, "GbaUtility"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "gba-me len = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v9}, Lcom/sec/internal/ims/gba/GbaUtility;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    const-string v1, "GbaUtility"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "rand = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v10}, Lcom/sec/internal/ims/gba/GbaUtility;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    const-string v1, "GbaUtility"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "rand len = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v11}, Lcom/sec/internal/ims/gba/GbaUtility;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 133
    const-string v1, "GbaUtility"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "impi = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v8}, Lcom/sec/internal/ims/gba/GbaUtility;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    const-string v1, "GbaUtility"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "impi len = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v13}, Lcom/sec/internal/ims/gba/GbaUtility;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    if-eqz p8, :cond_1

    .line 137
    const-string v1, "GbaUtility"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "naf id = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v14}, Lcom/sec/internal/ims/gba/GbaUtility;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    const-string v1, "GbaUtility"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "naf id len = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {v24 .. v24}, Lcom/sec/internal/ims/gba/GbaUtility;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 140
    :cond_1
    const-string v1, "GbaUtility"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "naf id = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/sec/internal/ims/gba/GbaUtility;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 141
    const-string v1, "GbaUtility"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "naf id len = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v15}, Lcom/sec/internal/ims/gba/GbaUtility;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    :goto_1
    const-string v1, "GbaUtility"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ck = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/gba/GbaUtility;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 145
    const-string v1, "GbaUtility"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ik = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p2 .. p2}, Lcom/sec/internal/ims/gba/GbaUtility;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 147
    const-string v1, "GbaUtility"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "fc = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v7}, Lcom/sec/internal/ims/gba/GbaUtility;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 149
    invoke-static/range {p1 .. p2}, Lcom/sec/internal/ims/gba/GbaUtility;->calculateKs([B[B)[B

    move-result-object v1

    .line 150
    .local v1, "ks":[B
    const-string v3, "GbaUtility"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ks = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " \nin hex = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 151
    invoke-static {v1}, Lcom/sec/internal/ims/gba/GbaUtility;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 150
    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    move-object v3, v8

    .end local v8    # "p2":[B
    .local v3, "p2":[B
    move-object v8, v4

    move-object v5, v10

    .end local v10    # "p1":[B
    .local v5, "p1":[B
    move-object v6, v12

    .end local v12    # "UaSecurityProtocolId":[B
    .local v6, "UaSecurityProtocolId":[B
    move-object v12, v3

    move-object/from16 v29, v6

    move-object/from16 v28, v14

    const/4 v6, 0x2

    .end local v6    # "UaSecurityProtocolId":[B
    .end local v14    # "p3_tls":[B
    .local v28, "p3_tls":[B
    .local v29, "UaSecurityProtocolId":[B
    move-object v14, v0

    invoke-static/range {v7 .. v15}, Lcom/sec/internal/ims/gba/GbaUtility;->calculateS([B[B[B[B[B[B[B[B[B)[B

    move-result-object v8

    .line 154
    .local v8, "s":[B
    move-object/from16 v16, v7

    move-object/from16 v17, v4

    move-object/from16 v18, v9

    move-object/from16 v19, v5

    move-object/from16 v20, v11

    move-object/from16 v21, v3

    move-object/from16 v22, v13

    move-object/from16 v23, v28

    invoke-static/range {v16 .. v24}, Lcom/sec/internal/ims/gba/GbaUtility;->calculateS([B[B[B[B[B[B[B[B[B)[B

    move-result-object v10

    .line 155
    .local v10, "s_tls":[B
    if-eqz p8, :cond_2

    .line 156
    const-string v12, "GbaUtility"

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "s_tls = "

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v10}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " \nin hex = "

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 157
    invoke-static {v10}, Lcom/sec/internal/ims/gba/GbaUtility;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 156
    invoke-static {v12, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 159
    :cond_2
    const-string v6, "GbaUtility"

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v14, "s = "

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v8}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, " \nin hex = "

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 160
    invoke-static {v8}, Lcom/sec/internal/ims/gba/GbaUtility;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 159
    invoke-static {v6, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    :goto_2
    invoke-static {v1, v8}, Lcom/sec/internal/ims/gba/GbaUtility;->calculate([B[B)[B

    move-result-object v6

    .line 164
    .local v6, "kdfResult":[B
    invoke-static {v1, v10}, Lcom/sec/internal/ims/gba/GbaUtility;->calculate([B[B)[B

    move-result-object v12

    .line 166
    .local v12, "kdfResult_tls":[B
    if-eqz p8, :cond_3

    .line 167
    const-string v14, "GbaUtility"

    move-object/from16 v17, v0

    .end local v0    # "p3":[B
    .local v17, "p3":[B
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v18, v1

    .end local v1    # "ks":[B
    .local v18, "ks":[B
    const-string v1, "kdfResult_tls = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v12}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \nin hex = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 168
    invoke-static {v12}, Lcom/sec/internal/ims/gba/GbaUtility;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 167
    invoke-static {v14, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 170
    .end local v17    # "p3":[B
    .end local v18    # "ks":[B
    .restart local v0    # "p3":[B
    .restart local v1    # "ks":[B
    :cond_3
    move-object/from16 v17, v0

    move-object/from16 v18, v1

    .end local v0    # "p3":[B
    .end local v1    # "ks":[B
    .restart local v17    # "p3":[B
    .restart local v18    # "ks":[B
    const-string v0, "GbaUtility"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "kdfResult = "

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v6}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, " \nin hex = "

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 171
    invoke-static {v6}, Lcom/sec/internal/ims/gba/GbaUtility;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 170
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 173
    :goto_3
    if-eqz p8, :cond_4

    .line 174
    const/4 v1, 0x2

    invoke-static {v12, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v0

    .end local v25    # "base64EncodedGbaKey":Ljava/lang/String;
    .local v0, "base64EncodedGbaKey":Ljava/lang/String;
    goto :goto_4

    .line 176
    .end local v0    # "base64EncodedGbaKey":Ljava/lang/String;
    .restart local v25    # "base64EncodedGbaKey":Ljava/lang/String;
    :cond_4
    const/4 v1, 0x2

    invoke-static {v6, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v0

    .line 179
    .end local v25    # "base64EncodedGbaKey":Ljava/lang/String;
    .restart local v0    # "base64EncodedGbaKey":Ljava/lang/String;
    :goto_4
    const-string v1, "GbaUtility"

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v3

    .end local v3    # "p2":[B
    .local v16, "p2":[B
    const-string/jumbo v3, "returning base64EncodedGbaKey [ "

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " ]"

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 181
    monitor-exit v2

    return-object v0

    .line 65
    .end local v0    # "base64EncodedGbaKey":Ljava/lang/String;
    .end local v4    # "p0":[B
    .end local v5    # "p1":[B
    .end local v6    # "kdfResult":[B
    .end local v7    # "fc":[B
    .end local v8    # "s":[B
    .end local v9    # "l0":[B
    .end local v10    # "s_tls":[B
    .end local v11    # "l1":[B
    .end local v12    # "kdfResult_tls":[B
    .end local v13    # "l2":[B
    .end local v15    # "l3":[B
    .end local v16    # "p2":[B
    .end local v17    # "p3":[B
    .end local v18    # "ks":[B
    .end local v24    # "l3_tls":[B
    .end local v26    # "mCipherSuite":[B
    .end local v27    # "UaSecurityProtocolId_tls":[B
    .end local v28    # "p3_tls":[B
    .end local v29    # "UaSecurityProtocolId":[B
    :cond_5
    :try_start_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "GBA ME KEY Calculation - input cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 62
    .end local p0    # "gbaType":[B
    .end local p1    # "ck":[B
    .end local p2    # "ik":[B
    .end local p3    # "rand":[B
    .end local p4    # "impi":[B
    .end local p5    # "fqdn":[B
    .end local p6    # "lifeTime":Ljava/lang/String;
    .end local p7    # "btid":Ljava/lang/String;
    .end local p8    # "isTLS":Z
    :catchall_0
    move-exception v0

    monitor-exit v2

    throw v0
.end method
