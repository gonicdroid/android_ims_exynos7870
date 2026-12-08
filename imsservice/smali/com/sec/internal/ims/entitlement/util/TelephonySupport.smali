.class public Lcom/sec/internal/ims/entitlement/util/TelephonySupport;
.super Ljava/lang/Object;
.source "TelephonySupport.java"


# static fields
.field private static final DIGITS:[C

.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 8
    const-class v0, Lcom/sec/internal/ims/entitlement/util/TelephonySupport;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/util/TelephonySupport;->LOG_TAG:Ljava/lang/String;

    .line 13
    const/16 v0, 0x10

    new-array v0, v0, [C

    fill-array-data v0, :array_0

    sput-object v0, Lcom/sec/internal/ims/entitlement/util/TelephonySupport;->DIGITS:[C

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

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    return-void
.end method

.method public static buildAkaResponse(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/util/AkaResponse;
    .locals 10
    .param p0, "strResult"    # Ljava/lang/String;

    .line 77
    const/4 v0, 0x0

    .line 78
    .local v0, "res":[B
    const/4 v1, 0x0

    .line 79
    .local v1, "Ck":[B
    const/4 v2, 0x0

    .line 81
    .local v2, "Ik":[B
    const/4 v3, 0x0

    .line 82
    .local v3, "auts":[B
    invoke-static {p0}, Lcom/sec/internal/ims/entitlement/util/TelephonySupport;->hexStringToBytes(Ljava/lang/String;)[B

    move-result-object v4

    .line 83
    .local v4, "result":[B
    if-eqz v4, :cond_5

    .line 85
    const/4 v5, 0x0

    :try_start_0
    aget-byte v6, v4, v5

    const/16 v7, -0x25

    const/4 v8, 0x1

    const/4 v9, 0x2

    if-ne v6, v7, :cond_3

    .line 86
    sget-object v6, Lcom/sec/internal/ims/entitlement/util/TelephonySupport;->LOG_TAG:Ljava/lang/String;

    const-string v7, "calculateAkaResponse: in"

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    aget-byte v6, v4, v8

    .line 105
    .local v6, "reslen":I
    if-lez v6, :cond_0

    .line 106
    new-array v7, v6, [B

    move-object v0, v7

    .line 107
    invoke-static {v4, v9, v0, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 110
    :cond_0
    add-int/lit8 v7, v6, 0x2

    aget-byte v7, v4, v7

    .line 111
    .local v7, "cklen":I
    if-lez v7, :cond_1

    .line 112
    new-array v8, v7, [B

    move-object v1, v8

    .line 113
    add-int/lit8 v8, v6, 0x3

    invoke-static {v4, v8, v1, v5, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 115
    :cond_1
    add-int/lit8 v8, v6, 0x3

    add-int/2addr v8, v7

    aget-byte v8, v4, v8

    .line 116
    .local v8, "iklen":I
    if-lez v8, :cond_2

    .line 117
    new-array v9, v8, [B

    move-object v2, v9

    .line 118
    add-int/lit8 v9, v6, 0x4

    add-int/2addr v9, v7

    invoke-static {v4, v9, v2, v5, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 120
    .end local v6    # "reslen":I
    .end local v7    # "cklen":I
    .end local v8    # "iklen":I
    :cond_2
    goto :goto_0

    :cond_3
    aget-byte v6, v4, v5

    const/16 v7, -0x24

    if-ne v6, v7, :cond_2

    .line 136
    aget-byte v6, v4, v8

    .line 137
    .local v6, "autslen":I
    if-lez v6, :cond_4

    .line 138
    new-array v7, v6, [B

    move-object v3, v7

    .line 139
    invoke-static {v4, v9, v3, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 145
    .end local v6    # "autslen":I
    :cond_4
    :goto_0
    goto :goto_1

    .line 142
    :catch_0
    move-exception v5

    .line 143
    .local v5, "e2":Ljava/lang/Exception;
    invoke-virtual {v5}, Ljava/lang/Exception;->printStackTrace()V

    .line 144
    sget-object v6, Lcom/sec/internal/ims/entitlement/util/TelephonySupport;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "error2:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    .end local v5    # "e2":Ljava/lang/Exception;
    :cond_5
    :goto_1
    if-nez v0, :cond_6

    if-nez v3, :cond_6

    const/4 v5, 0x0

    goto :goto_2

    :cond_6
    new-instance v5, Lcom/sec/internal/ims/entitlement/util/AkaResponse;

    invoke-direct {v5, v1, v2, v3, v0}, Lcom/sec/internal/ims/entitlement/util/AkaResponse;-><init>([B[B[B[B)V

    :goto_2
    return-object v5
.end method

.method public static buildMasterKey(Ljava/lang/String;Ljava/lang/String;)[B
    .locals 8
    .param p0, "strIdentity"    # Ljava/lang/String;
    .param p1, "result"    # Ljava/lang/String;

    .line 152
    invoke-static {p1}, Lcom/sec/internal/ims/entitlement/util/TelephonySupport;->buildAkaResponse(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/util/AkaResponse;

    move-result-object v0

    .line 153
    .local v0, "akaResponse":Lcom/sec/internal/ims/entitlement/util/AkaResponse;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 154
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    .line 155
    .local v2, "identity":[B
    invoke-virtual {v0}, Lcom/sec/internal/ims/entitlement/util/AkaResponse;->getIk()[B

    move-result-object v3

    .line 156
    .local v3, "ik":[B
    sget-object v4, Lcom/sec/internal/ims/entitlement/util/TelephonySupport;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "IK :"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Lcom/sec/internal/ims/entitlement/util/TelephonySupport;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 157
    invoke-virtual {v0}, Lcom/sec/internal/ims/entitlement/util/AkaResponse;->getCk()[B

    move-result-object v4

    .line 158
    .local v4, "ck":[B
    sget-object v5, Lcom/sec/internal/ims/entitlement/util/TelephonySupport;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "CK :"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Lcom/sec/internal/ims/entitlement/util/TelephonySupport;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 159
    if-eqz v3, :cond_2

    if-nez v4, :cond_1

    goto :goto_0

    .line 162
    :cond_1
    array-length v1, v2

    array-length v5, v3

    add-int/2addr v1, v5

    array-length v5, v4

    add-int/2addr v1, v5

    .line 163
    .local v1, "ksLen":I
    new-instance v5, Lcom/sec/internal/ims/entitlement/util/ByteArrayWriter;

    invoke-direct {v5, v1}, Lcom/sec/internal/ims/entitlement/util/ByteArrayWriter;-><init>(I)V

    .line 164
    .local v5, "byteArrayWriter":Lcom/sec/internal/ims/entitlement/util/ByteArrayWriter;
    invoke-virtual {v5, v2}, Lcom/sec/internal/ims/entitlement/util/ByteArrayWriter;->write([B)V

    .line 165
    invoke-virtual {v5, v3}, Lcom/sec/internal/ims/entitlement/util/ByteArrayWriter;->write([B)V

    .line 166
    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/entitlement/util/ByteArrayWriter;->write([B)V

    .line 167
    invoke-virtual {v5}, Lcom/sec/internal/ims/entitlement/util/ByteArrayWriter;->getResult()[B

    move-result-object v6

    return-object v6

    .line 160
    .end local v1    # "ksLen":I
    .end local v5    # "byteArrayWriter":Lcom/sec/internal/ims/entitlement/util/ByteArrayWriter;
    :cond_2
    :goto_0
    return-object v1
.end method

.method public static bytesToHexString([B)Ljava/lang/String;
    .locals 7
    .param p0, "data"    # [B

    .line 53
    if-nez p0, :cond_0

    .line 54
    sget-object v0, Lcom/sec/internal/ims/entitlement/util/TelephonySupport;->LOG_TAG:Ljava/lang/String;

    const-string v1, "bytesToHexString: data is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 55
    const/4 v0, 0x0

    return-object v0

    .line 58
    :cond_0
    array-length v0, p0

    .line 59
    .local v0, "l":I
    shl-int/lit8 v1, v0, 0x1

    new-array v1, v1, [C

    .line 61
    .local v1, "out":[C
    const/4 v2, 0x0

    .local v2, "i":I
    const/4 v3, 0x0

    .local v3, "j":I
    :goto_0
    if-ge v2, v0, :cond_1

    .line 62
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "j":I
    .local v4, "j":I
    sget-object v5, Lcom/sec/internal/ims/entitlement/util/TelephonySupport;->DIGITS:[C

    aget-byte v6, p0, v2

    and-int/lit16 v6, v6, 0xf0

    ushr-int/lit8 v6, v6, 0x4

    aget-char v6, v5, v6

    aput-char v6, v1, v3

    .line 63
    add-int/lit8 v3, v4, 0x1

    .end local v4    # "j":I
    .restart local v3    # "j":I
    aget-byte v6, p0, v2

    and-int/lit8 v6, v6, 0xf

    aget-char v5, v5, v6

    aput-char v5, v1, v4

    .line 61
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 66
    .end local v2    # "i":I
    .end local v3    # "j":I
    :cond_1
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v1}, Ljava/lang/String;-><init>([C)V

    return-object v2
.end method

.method private static hexCharToInt(C)I
    .locals 3
    .param p0, "c"    # C

    .line 36
    const/16 v0, 0x30

    if-lt p0, v0, :cond_0

    const/16 v0, 0x39

    if-gt p0, v0, :cond_0

    .line 37
    add-int/lit8 v0, p0, -0x30

    return v0

    .line 38
    :cond_0
    const/16 v0, 0x41

    if-lt p0, v0, :cond_1

    const/16 v0, 0x46

    if-gt p0, v0, :cond_1

    .line 39
    add-int/lit8 v0, p0, -0x41

    add-int/lit8 v0, v0, 0xa

    return v0

    .line 40
    :cond_1
    const/16 v0, 0x61

    if-lt p0, v0, :cond_2

    const/16 v0, 0x66

    if-gt p0, v0, :cond_2

    .line 41
    add-int/lit8 v0, p0, -0x61

    add-int/lit8 v0, v0, 0xa

    return v0

    .line 43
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

    .line 23
    if-nez p0, :cond_0

    .line 24
    const/4 v0, 0x0

    return-object v0

    .line 26
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 27
    .local v0, "sz":I
    div-int/lit8 v1, v0, 0x2

    new-array v1, v1, [B

    .line 28
    .local v1, "ret":[B
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v0, :cond_1

    .line 29
    div-int/lit8 v3, v2, 0x2

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Lcom/sec/internal/ims/entitlement/util/TelephonySupport;->hexCharToInt(C)I

    move-result v4

    shl-int/lit8 v4, v4, 0x4

    add-int/lit8 v5, v2, 0x1

    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Lcom/sec/internal/ims/entitlement/util/TelephonySupport;->hexCharToInt(C)I

    move-result v5

    or-int/2addr v4, v5

    int-to-byte v4, v4

    aput-byte v4, v1, v3

    .line 28
    add-int/lit8 v2, v2, 0x2

    goto :goto_0

    .line 32
    .end local v2    # "i":I
    :cond_1
    return-object v1
.end method
