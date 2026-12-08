.class public Lcom/sec/internal/ims/entitlement/util/BlowFishHelper;
.super Ljava/lang/Object;
.source "BlowFishHelper.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 17
    const-class v0, Lcom/sec/internal/ims/entitlement/util/BlowFishHelper;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/util/BlowFishHelper;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static decrypt(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 9
    .param p0, "base64EncryptedText"    # Ljava/lang/String;
    .param p1, "key"    # Ljava/lang/String;

    .line 53
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_7

    .line 57
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v0, v1}, Landroid/util/Base64;->decode([BI)[B

    move-result-object v0

    .line 58
    .local v0, "encryptedText":[B
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    .line 59
    .local v2, "keyData":[B
    new-instance v3, Ljavax/crypto/spec/SecretKeySpec;

    const-string v4, "Blowfish"

    invoke-direct {v3, v2, v4}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    .line 60
    .local v3, "secretKeySpec":Ljavax/crypto/spec/SecretKeySpec;
    const/4 v5, 0x0

    .line 62
    .local v5, "decryptedValue":Ljava/lang/String;
    :try_start_0
    invoke-static {v4}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v4

    .line 63
    .local v4, "cipher":Ljavax/crypto/Cipher;
    invoke-virtual {v4, v1, v3}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    .line 64
    invoke-virtual {v4, v0}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object v1

    .line 65
    .local v1, "decrypted":[B
    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, v1}, Ljava/lang/String;-><init>([B)V

    move-object v5, v6

    .line 66
    sget-object v6, Lcom/sec/internal/ims/entitlement/util/BlowFishHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "blow fish decrypt: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljavax/crypto/IllegalBlockSizeException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljavax/crypto/BadPaddingException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/security/InvalidKeyException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljavax/crypto/NoSuchPaddingException; {:try_start_0 .. :try_end_0} :catch_0

    .line 82
    nop

    .end local v1    # "decrypted":[B
    .end local v4    # "cipher":Ljavax/crypto/Cipher;
    goto :goto_6

    .line 79
    :catch_0
    move-exception v1

    goto :goto_0

    .line 76
    :catch_1
    move-exception v1

    goto :goto_1

    .line 73
    :catch_2
    move-exception v1

    goto :goto_2

    .line 70
    :catch_3
    move-exception v1

    goto :goto_3

    .line 67
    :catch_4
    move-exception v1

    goto :goto_4

    .line 80
    .local v1, "e":Ljavax/crypto/NoSuchPaddingException;
    :goto_0
    sget-object v4, Lcom/sec/internal/ims/entitlement/util/BlowFishHelper;->LOG_TAG:Ljava/lang/String;

    const-string v6, "No Such Padding Exception"

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 81
    invoke-virtual {v1}, Ljavax/crypto/NoSuchPaddingException;->printStackTrace()V

    goto :goto_6

    .line 77
    .local v1, "e":Ljava/security/NoSuchAlgorithmException;
    :goto_1
    sget-object v4, Lcom/sec/internal/ims/entitlement/util/BlowFishHelper;->LOG_TAG:Ljava/lang/String;

    const-string v6, "No Such Algorithm Exception"

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    invoke-virtual {v1}, Ljava/security/NoSuchAlgorithmException;->printStackTrace()V

    .end local v1    # "e":Ljava/security/NoSuchAlgorithmException;
    goto :goto_5

    .line 74
    .local v1, "e":Ljava/security/InvalidKeyException;
    :goto_2
    sget-object v4, Lcom/sec/internal/ims/entitlement/util/BlowFishHelper;->LOG_TAG:Ljava/lang/String;

    const-string v6, "Invalid Key Exception"

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    invoke-virtual {v1}, Ljava/security/InvalidKeyException;->printStackTrace()V

    .end local v1    # "e":Ljava/security/InvalidKeyException;
    goto :goto_5

    .line 71
    .local v1, "e":Ljavax/crypto/BadPaddingException;
    :goto_3
    sget-object v4, Lcom/sec/internal/ims/entitlement/util/BlowFishHelper;->LOG_TAG:Ljava/lang/String;

    const-string v6, "Bad Padding Exception"

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    invoke-virtual {v1}, Ljavax/crypto/BadPaddingException;->printStackTrace()V

    .end local v1    # "e":Ljavax/crypto/BadPaddingException;
    goto :goto_5

    .line 68
    .local v1, "e":Ljavax/crypto/IllegalBlockSizeException;
    :goto_4
    sget-object v4, Lcom/sec/internal/ims/entitlement/util/BlowFishHelper;->LOG_TAG:Ljava/lang/String;

    const-string v6, "Illegal Block Size Exception"

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 69
    invoke-virtual {v1}, Ljavax/crypto/IllegalBlockSizeException;->printStackTrace()V

    .line 82
    .end local v1    # "e":Ljavax/crypto/IllegalBlockSizeException;
    :goto_5
    nop

    .line 83
    :goto_6
    return-object v5

    .line 54
    .end local v0    # "encryptedText":[B
    .end local v2    # "keyData":[B
    .end local v3    # "secretKeySpec":Ljavax/crypto/spec/SecretKeySpec;
    .end local v5    # "decryptedValue":Ljava/lang/String;
    :cond_1
    :goto_7
    sget-object v0, Lcom/sec/internal/ims/entitlement/util/BlowFishHelper;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Parameter for blow_fish_decrypt is null"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 55
    const/4 v0, 0x0

    return-object v0
.end method

.method public static encrypt(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 8
    .param p0, "plainText"    # Ljava/lang/String;
    .param p1, "key"    # Ljava/lang/String;

    .line 20
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_7

    .line 24
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    .line 25
    .local v0, "keyData":[B
    new-instance v1, Ljavax/crypto/spec/SecretKeySpec;

    const-string v2, "Blowfish"

    invoke-direct {v1, v0, v2}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    .line 26
    .local v1, "secretKeySpec":Ljavax/crypto/spec/SecretKeySpec;
    const/4 v3, 0x0

    .line 28
    .local v3, "encryptedValue":Ljava/lang/String;
    :try_start_0
    invoke-static {v2}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v2

    .line 29
    .local v2, "cipher":Ljavax/crypto/Cipher;
    const/4 v4, 0x1

    invoke-virtual {v2, v4, v1}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    .line 30
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    invoke-virtual {v2, v4}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object v4

    .line 31
    .local v4, "encrypted":[B
    const/4 v5, 0x2

    invoke-static {v4, v5}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v5

    move-object v3, v5

    .line 32
    sget-object v5, Lcom/sec/internal/ims/entitlement/util/BlowFishHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "blow fish encrypt: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljavax/crypto/IllegalBlockSizeException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljavax/crypto/BadPaddingException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/security/InvalidKeyException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljavax/crypto/NoSuchPaddingException; {:try_start_0 .. :try_end_0} :catch_0

    .line 48
    nop

    .end local v2    # "cipher":Ljavax/crypto/Cipher;
    .end local v4    # "encrypted":[B
    goto :goto_6

    .line 45
    :catch_0
    move-exception v2

    goto :goto_0

    .line 42
    :catch_1
    move-exception v2

    goto :goto_1

    .line 39
    :catch_2
    move-exception v2

    goto :goto_2

    .line 36
    :catch_3
    move-exception v2

    goto :goto_3

    .line 33
    :catch_4
    move-exception v2

    goto :goto_4

    .line 46
    .local v2, "e":Ljavax/crypto/NoSuchPaddingException;
    :goto_0
    sget-object v4, Lcom/sec/internal/ims/entitlement/util/BlowFishHelper;->LOG_TAG:Ljava/lang/String;

    const-string v5, "No Such Padding Exception"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 47
    invoke-virtual {v2}, Ljavax/crypto/NoSuchPaddingException;->printStackTrace()V

    goto :goto_6

    .line 43
    .local v2, "e":Ljava/security/NoSuchAlgorithmException;
    :goto_1
    sget-object v4, Lcom/sec/internal/ims/entitlement/util/BlowFishHelper;->LOG_TAG:Ljava/lang/String;

    const-string v5, "No Such Algorithm Exception"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 44
    invoke-virtual {v2}, Ljava/security/NoSuchAlgorithmException;->printStackTrace()V

    .end local v2    # "e":Ljava/security/NoSuchAlgorithmException;
    goto :goto_5

    .line 40
    .local v2, "e":Ljava/security/InvalidKeyException;
    :goto_2
    sget-object v4, Lcom/sec/internal/ims/entitlement/util/BlowFishHelper;->LOG_TAG:Ljava/lang/String;

    const-string v5, "Invalid Key Exception"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 41
    invoke-virtual {v2}, Ljava/security/InvalidKeyException;->printStackTrace()V

    .end local v2    # "e":Ljava/security/InvalidKeyException;
    goto :goto_5

    .line 37
    .local v2, "e":Ljavax/crypto/BadPaddingException;
    :goto_3
    sget-object v4, Lcom/sec/internal/ims/entitlement/util/BlowFishHelper;->LOG_TAG:Ljava/lang/String;

    const-string v5, "Bad Padding Exception"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 38
    invoke-virtual {v2}, Ljavax/crypto/BadPaddingException;->printStackTrace()V

    .end local v2    # "e":Ljavax/crypto/BadPaddingException;
    goto :goto_5

    .line 34
    .local v2, "e":Ljavax/crypto/IllegalBlockSizeException;
    :goto_4
    sget-object v4, Lcom/sec/internal/ims/entitlement/util/BlowFishHelper;->LOG_TAG:Ljava/lang/String;

    const-string v5, "Illegal Block Size Exception"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 35
    invoke-virtual {v2}, Ljavax/crypto/IllegalBlockSizeException;->printStackTrace()V

    .line 48
    .end local v2    # "e":Ljavax/crypto/IllegalBlockSizeException;
    :goto_5
    nop

    .line 49
    :goto_6
    return-object v3

    .line 21
    .end local v0    # "keyData":[B
    .end local v1    # "secretKeySpec":Ljavax/crypto/spec/SecretKeySpec;
    .end local v3    # "encryptedValue":Ljava/lang/String;
    :cond_1
    :goto_7
    sget-object v0, Lcom/sec/internal/ims/entitlement/util/BlowFishHelper;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Parameter for blow_fish_encrypt is null"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    const/4 v0, 0x0

    return-object v0
.end method
