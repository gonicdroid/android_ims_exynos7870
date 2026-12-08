.class public Lcom/sec/internal/ims/aec/util/AkaEapAuthHelper;
.super Ljava/lang/Object;
.source "AkaEapAuthHelper.java"


# static fields
.field private static final AT_MAC_HEADER:Ljava/lang/String; = "0B050000"

.field private static final AT_MAC_WITH_ZEROED_VALUE:Ljava/lang/String; = "00000000000000000000000000000000"

.field private static final AT_RES_HEADER:Ljava/lang/String; = "03030040"

.field private static final EAP_AUTN_HEADER_LENGTH:I = 0x8

.field private static final EAP_AUTN_LENGTH:I = 0x20

.field private static final EAP_FRAME_HEADER_CODE:Ljava/lang/String; = "02"

.field private static final EAP_FRAME_HEADER_ELSE:Ljava/lang/String; = "002817010000"

.field private static final EAP_FRAME_SYNC_FAIL_HEADER:Ljava/lang/String; = "02010018170400000404"

.field private static final EAP_RAND_LENGTH:I = 0x20

.field private static final END_INDEX_IDENTIFIER_IN_AKA_CHALLENGE:I = 0x4

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final NONCE_SEPARATOR:Ljava/lang/String; = "10"

.field private static final START_INDEX_AUTN_IN_AKA_CHALLENGE:I = 0x40

.field private static final START_INDEX_IDENTIFIER_IN_AKA_CHALLENGE:I = 0x2

.field private static final START_INDEX_RAND_IN_AKA_CHALLENGE:I = 0x18


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 17
    const-class v0, Lcom/sec/internal/ims/aec/util/AkaEapAuthHelper;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/aec/util/AkaEapAuthHelper;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static buildAtResFrame(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p0, "isimResponse"    # Ljava/lang/String;

    .line 152
    invoke-static {p0}, Lcom/sec/internal/ims/config/util/TelephonySupport;->buildAkaResponse(Ljava/lang/String;)Lcom/sec/internal/ims/config/util/AkaResponse;

    move-result-object v0

    .line 153
    .local v0, "akaResp":Lcom/sec/internal/ims/config/util/AkaResponse;
    if-nez v0, :cond_0

    .line 154
    sget-object v1, Lcom/sec/internal/ims/aec/util/AkaEapAuthHelper;->LOG_TAG:Ljava/lang/String;

    const-string v2, "buildAtResFrame: No aka Response"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/aec/util/AECLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 155
    const/4 v1, 0x0

    return-object v1

    .line 158
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/aec/util/AkaEapAuthHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "buildAtResFrame: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/util/AkaResponse;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/aec/util/AECLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 159
    invoke-virtual {v0}, Lcom/sec/internal/ims/config/util/AkaResponse;->getRes()[B

    move-result-object v1

    if-nez v1, :cond_1

    .line 160
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "02010018170400000404"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 161
    invoke-virtual {v0}, Lcom/sec/internal/ims/config/util/AkaResponse;->getAuts()[B

    move-result-object v2

    .line 160
    invoke-static {v2}, Lcom/sec/internal/ims/config/util/TelephonySupport;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 162
    .local v1, "atAuts":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/aec/util/AkaEapAuthHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "buildAtResFrame: AT_AUTS Frame "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 163
    return-object v1

    .line 165
    .end local v1    # "atAuts":Ljava/lang/String;
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "03030040"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/util/AkaResponse;->getRes()[B

    move-result-object v2

    invoke-static {v2}, Lcom/sec/internal/ims/config/util/TelephonySupport;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 166
    .local v1, "atRes":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/aec/util/AkaEapAuthHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "buildAtResFrame: AT_RES Frame "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 167
    return-object v1
.end method

.method private static buildFinalEapFrame(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 10
    .param p0, "isimResponse"    # Ljava/lang/String;
    .param p1, "imsiEap"    # Ljava/lang/String;
    .param p2, "identifier"    # Ljava/lang/String;

    .line 105
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 106
    sget-object v1, Lcom/sec/internal/ims/aec/util/AkaEapAuthHelper;->LOG_TAG:Ljava/lang/String;

    const-string v2, "buildFinalEapFrame: cannot build final frame"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/aec/util/AECLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 107
    return-object v0

    .line 110
    :cond_0
    invoke-static {p0}, Lcom/sec/internal/ims/aec/util/AkaEapAuthHelper;->buildAtResFrame(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 111
    .local v1, "atResFrame":Ljava/lang/String;
    if-eqz v1, :cond_1

    const-string v2, "02010018170400000404"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 112
    sget-object v0, Lcom/sec/internal/ims/aec/util/AkaEapAuthHelper;->LOG_TAG:Ljava/lang/String;

    const-string v2, "buildFinalEapFrame: EAP-Response/AKA-Synchronization-Failure"

    invoke-static {v0, v2}, Lcom/sec/internal/ims/aec/util/AECLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 113
    return-object v1

    .line 116
    :cond_1
    invoke-static {p0, p1}, Lcom/sec/internal/ims/aec/util/AkaEapAuthHelper;->buildK_AutnForAtMac(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 117
    .local v2, "kAutn":Ljava/lang/String;
    if-nez v2, :cond_2

    .line 118
    sget-object v3, Lcom/sec/internal/ims/aec/util/AkaEapAuthHelper;->LOG_TAG:Ljava/lang/String;

    const-string v4, "buildFinalEapFrame: K_AUT is null"

    invoke-static {v3, v4}, Lcom/sec/internal/ims/aec/util/AECLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 119
    return-object v0

    .line 121
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/aec/util/AkaEapAuthHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "buildFinalEapFrame: K_AUT "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "02"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "002817010000"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 124
    .local v0, "eap_frame_header":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "0B050000"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "00000000000000000000000000000000"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 127
    .local v3, "eapFrameWithZeroedMac":Ljava/lang/String;
    sget-object v5, Lcom/sec/internal/ims/aec/util/AkaEapAuthHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "buildFinalEapFrame: resultWithZeroedMac "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/aec/util/AECLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    const-string v5, ""

    .line 131
    .local v5, "atMacValue":Ljava/lang/String;
    nop

    .line 132
    :try_start_0
    invoke-static {v3}, Lcom/sec/internal/ims/config/util/TelephonySupport;->hexStringToBytes(Ljava/lang/String;)[B

    move-result-object v6

    .line 133
    invoke-static {v2}, Lcom/sec/internal/ims/config/util/TelephonySupport;->hexStringToBytes(Ljava/lang/String;)[B

    move-result-object v7

    .line 131
    invoke-static {v6, v7}, Lcom/sec/internal/ims/config/util/HmacSha1Signature;->calculateRFC2104HMAC([B[B)Ljava/lang/String;

    move-result-object v6

    move-object v5, v6

    .line 134
    sget-object v6, Lcom/sec/internal/ims/aec/util/AkaEapAuthHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "buildFinalEapFrame: AT_MAC "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/sec/internal/ims/aec/util/AECLog;->s(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/security/InvalidKeyException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/security/SignatureException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    .line 137
    goto :goto_0

    .line 135
    :catch_0
    move-exception v6

    .line 136
    .local v6, "e":Ljava/security/GeneralSecurityException;
    sget-object v7, Lcom/sec/internal/ims/aec/util/AkaEapAuthHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "buildFinalEapFrame: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/security/GeneralSecurityException;->getMessage()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/sec/internal/ims/aec/util/AECLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 140
    .end local v6    # "e":Ljava/security/GeneralSecurityException;
    :goto_0
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 141
    .local v4, "eapFinalFrame":Ljava/lang/String;
    sget-object v6, Lcom/sec/internal/ims/aec/util/AkaEapAuthHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "buildFinalEapFrame: EAP finalFrame "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/sec/internal/ims/aec/util/AECLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    return-object v4
.end method

.method private static buildK_AutnForAtMac(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 8
    .param p0, "isimResponse"    # Ljava/lang/String;
    .param p1, "imsiEap"    # Ljava/lang/String;

    .line 178
    invoke-static {p1, p0}, Lcom/sec/internal/ims/config/util/TelephonySupport;->buildMasterKey(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object v0

    .line 180
    .local v0, "masterKeyBytes":[B
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 181
    sget-object v2, Lcom/sec/internal/ims/aec/util/AkaEapAuthHelper;->LOG_TAG:Ljava/lang/String;

    const-string v3, "buildK_AutnForAtMac: key null, vail"

    invoke-static {v2, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 182
    return-object v1

    .line 185
    :cond_0
    new-instance v2, Lcom/sec/internal/ims/config/util/SHA1;

    invoke-direct {v2}, Lcom/sec/internal/ims/config/util/SHA1;-><init>()V

    .line 186
    .local v2, "sha1":Lcom/sec/internal/ims/config/util/SHA1;
    const/16 v3, 0x14

    new-array v3, v3, [B

    .line 187
    .local v3, "masterKeyBytesWithSha1":[B
    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/config/util/SHA1;->update([B)V

    .line 188
    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/config/util/SHA1;->digest([B)V

    .line 189
    sget-object v4, Lcom/sec/internal/ims/aec/util/AkaEapAuthHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "buildK_AutnForAtMac: Master Key "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 190
    invoke-static {v3}, Lcom/sec/internal/ims/config/util/TelephonySupport;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 189
    invoke-static {v4, v5}, Lcom/sec/internal/ims/aec/util/AECLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 192
    const/16 v4, 0xa0

    new-array v4, v4, [B

    .line 193
    .local v4, "out":[B
    invoke-static {v3, v4}, Lcom/sec/internal/ims/config/util/Fips186_2;->fips186_2_prf2([B[B)I

    .line 195
    sget-object v5, Lcom/sec/internal/ims/aec/util/AkaEapAuthHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "buildK_AutnForAtMac: PRF OUTPUT with master key "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 196
    invoke-static {v4}, Lcom/sec/internal/ims/config/util/TelephonySupport;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 195
    invoke-static {v5, v6}, Lcom/sec/internal/ims/aec/util/AECLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 199
    invoke-static {v4}, Lcom/sec/internal/ims/config/util/TelephonySupport;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v5

    .line 200
    .local v5, "msk":Ljava/lang/String;
    if-eqz v5, :cond_1

    const/16 v1, 0x20

    const/16 v6, 0x40

    invoke-virtual {v5, v1, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    :cond_1
    return-object v1
.end method

.method public static decodeChallenge(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p0, "akaChallenge"    # Ljava/lang/String;

    .line 50
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v0, v1}, Landroid/util/Base64;->decode([BI)[B

    move-result-object v0

    .line 51
    .local v0, "challengeByte":[B
    invoke-static {v0}, Lcom/sec/internal/ims/config/util/TelephonySupport;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static generateChallengeResponse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 8
    .param p0, "akaChallenge"    # Ljava/lang/String;
    .param p1, "isimResponse"    # Ljava/lang/String;
    .param p2, "imsiEap"    # Ljava/lang/String;

    .line 63
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    .line 64
    const/16 v1, 0x18

    const/16 v2, 0x38

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 66
    const/16 v1, 0x40

    const/16 v3, 0x60

    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v0, v3

    .line 68
    const/4 v1, 0x2

    const/4 v4, 0x4

    invoke-virtual {p0, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v0, v1

    .line 71
    .local v0, "parts":[Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "10"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v6, v0, v2

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v5, v0, v3

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 73
    .local v4, "nonce":Ljava/lang/String;
    sget-object v5, Lcom/sec/internal/ims/aec/util/AkaEapAuthHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "generateChallengeResponse: _org "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/aec/util/AECLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    sget-object v5, Lcom/sec/internal/ims/aec/util/AkaEapAuthHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "generateChallengeResponse: _all "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/aec/util/AECLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    sget-object v5, Lcom/sec/internal/ims/aec/util/AkaEapAuthHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "generateChallengeResponse: rand "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v2, v0, v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Lcom/sec/internal/ims/aec/util/AECLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 76
    sget-object v2, Lcom/sec/internal/ims/aec/util/AkaEapAuthHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "generateChallengeResponse: autn "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v3, v0, v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    aget-object v2, v0, v1

    invoke-static {p1, p2, v2}, Lcom/sec/internal/ims/aec/util/AkaEapAuthHelper;->buildFinalEapFrame(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 79
    .local v2, "eapFinalFrame":Ljava/lang/String;
    if-nez v2, :cond_0

    .line 80
    sget-object v1, Lcom/sec/internal/ims/aec/util/AkaEapAuthHelper;->LOG_TAG:Ljava/lang/String;

    const-string v3, "generateChallengeResponse: eapFinalFrame is null"

    invoke-static {v1, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    const/4 v1, 0x0

    return-object v1

    .line 84
    :cond_0
    nop

    .line 85
    invoke-static {v2}, Lcom/sec/internal/ims/config/util/TelephonySupport;->hexStringToBytes(Ljava/lang/String;)[B

    move-result-object v3

    .line 84
    invoke-static {v3, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static getNonce(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p0, "akaChallenge"    # Ljava/lang/String;

    .line 89
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    .line 90
    const/16 v1, 0x18

    const/16 v2, 0x38

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 92
    const/16 v1, 0x40

    const/16 v3, 0x60

    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v0, v3

    .line 95
    .local v0, "parts":[Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "10"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v2, v0, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v2, v0, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method
