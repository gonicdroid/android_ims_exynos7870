.class public Lcom/sec/internal/ims/gba/GbaServiceModule;
.super Landroid/os/Handler;
.source "GbaServiceModule.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/gba/GbaServiceModule$GbaData;,
        Lcom/sec/internal/ims/gba/GbaServiceModule$GbaCallback;
    }
.end annotation


# static fields
.field private static final GBA_ME:Ljava/lang/String; = "gba-me"

.field public static final GBA_UICC:Ljava/lang/String; = "gba-u"

.field private static final IMS_AUTH_NO_ERR_STRING:Ljava/lang/String; = "db"

.field private static final IMS_AUTH_SYNC_FAIL:Ljava/lang/String; = "dc"

.field private static final IMS_DOMAIN_TEMPLATE:Ljava/lang/String; = "mnc<MNC>.mcc<MCC>.pub.3gppnetwork.org"

.field private static final LOG_TAG:Ljava/lang/String;

.field private static gbaKey:[B

.field private static isGbaUiccSupported:Z

.field private static resLen:I


# instance fields
.field private final UaSecurityProtocolId:[B

.field private mContext:Landroid/content/Context;

.field private mGba:Lcom/sec/internal/ims/gba/Gba;

.field public mGbaCallbacks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/gba/GbaServiceModule$GbaCallback;",
            ">;"
        }
    .end annotation
.end field

.field private mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

.field private simResponse:[B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 43
    const-class v0, Lcom/sec/internal/ims/gba/GbaServiceModule;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    .line 51
    const/4 v0, 0x0

    sput v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->resLen:I

    .line 55
    const/4 v1, 0x0

    sput-object v1, Lcom/sec/internal/ims/gba/GbaServiceModule;->gbaKey:[B

    .line 56
    sput-boolean v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->isGbaUiccSupported:Z

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;)V
    .locals 1
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;

    .line 67
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 59
    const/4 v0, 0x5

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/sec/internal/ims/gba/GbaServiceModule;->UaSecurityProtocolId:[B

    .line 64
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mGbaCallbacks:Ljava/util/List;

    .line 68
    iput-object p2, p0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mContext:Landroid/content/Context;

    .line 70
    iget-object v0, p0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/ims/util/os/TelephonyManagerWrapper;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/os/ITelephonyManager;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    .line 71
    invoke-virtual {p0}, Lcom/sec/internal/ims/gba/GbaServiceModule;->initGbaAccessibleObj()Z

    .line 72
    return-void

    :array_0
    .array-data 1
        0x1t
        0x0t
        0x1t
        0x0t
        0x2ft
    .end array-data
.end method

.method public static bytesToHexString([B)Ljava/lang/String;
    .locals 5
    .param p0, "bytes"    # [B

    .line 209
    if-nez p0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 210
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 212
    .local v0, "ret":Ljava/lang/StringBuilder;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 214
    aget-byte v2, p0, v1

    shr-int/lit8 v2, v2, 0x4

    and-int/lit8 v2, v2, 0xf

    .line 215
    .local v2, "b":I
    const-string v3, "0123456789ABCDEF"

    invoke-virtual {v3, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 216
    aget-byte v4, p0, v1

    and-int/lit8 v2, v4, 0xf

    .line 217
    invoke-virtual {v3, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 212
    .end local v2    # "b":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 219
    .end local v1    # "i":I
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private generateGbaKey([B[B[BLjava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/gba/GbaServiceModule$GbaData;ZI)Ljava/lang/String;
    .locals 23
    .param p1, "gbaType"    # [B
    .param p2, "nafId"    # [B
    .param p3, "rand"    # [B
    .param p4, "btid"    # Ljava/lang/String;
    .param p5, "lifetime"    # Ljava/lang/String;
    .param p6, "keys"    # Lcom/sec/internal/ims/gba/GbaServiceModule$GbaData;
    .param p7, "isTLS"    # Z
    .param p8, "phoneId"    # I

    .line 490
    move-object/from16 v1, p0

    move-object/from16 v11, p1

    move-object/from16 v12, p2

    move-object/from16 v13, p3

    sget-object v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "GBA: generateGbaKey()"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 492
    iget-object v0, v1, Lcom/sec/internal/ims/gba/GbaServiceModule;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    if-nez v0, :cond_0

    .line 493
    sget-object v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "mTelephonyManager is null"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 494
    const/4 v0, 0x0

    return-object v0

    .line 497
    :cond_0
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, v11}, Ljava/lang/String;-><init>([B)V

    move-object v14, v0

    .line 499
    .local v14, "gba":Ljava/lang/String;
    sget-object v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "generateGbaKey(): gbaType: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v11}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 500
    sget-object v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "generateGbaKey(): nafId: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v12}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 502
    const/4 v15, 0x0

    .line 504
    .local v15, "base64response":Ljava/lang/String;
    const-string v0, "gba-u"

    invoke-virtual {v0, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_5

    .line 505
    move-object/from16 v10, p4

    move-object/from16 v9, p5

    invoke-virtual {v1, v13, v10, v9}, Lcom/sec/internal/ims/gba/GbaServiceModule;->storeGbaBootstrapParams([BLjava/lang/String;Ljava/lang/String;)V

    .line 507
    const/4 v0, 0x0

    .line 508
    .local v0, "bNafid":[B
    const/4 v3, 0x0

    .line 509
    .local v3, "gbaValue":[B
    const/4 v4, 0x0

    .line 510
    .local v4, "response":Ljava/lang/String;
    const/4 v5, 0x5

    const/4 v7, 0x0

    if-eqz p7, :cond_1

    .line 511
    :try_start_0
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/HttpController;->ConvertCipherSuite()[B

    move-result-object v8

    .line 512
    .local v8, "mCipherSuite":[B
    new-array v6, v5, [B

    aput-byte v2, v6, v7

    aput-byte v7, v6, v2

    const/16 v16, 0x2

    aput-byte v2, v6, v16

    const/16 v17, 0x3

    aget-byte v18, v8, v7

    aput-byte v18, v6, v17

    const/16 v17, 0x4

    aget-byte v2, v8, v2

    aput-byte v2, v6, v17

    move-object v2, v6

    .line 514
    .local v2, "UaSecurityProtocolId_tls":[B
    array-length v6, v12

    array-length v5, v2

    add-int/2addr v6, v5

    new-array v5, v6, [B

    move-object v0, v5

    .line 515
    array-length v5, v12

    invoke-static {v12, v7, v0, v7, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 516
    array-length v5, v12

    array-length v6, v2

    invoke-static {v2, v7, v0, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 517
    .end local v2    # "UaSecurityProtocolId_tls":[B
    .end local v8    # "mCipherSuite":[B
    move-object/from16 v18, v0

    goto :goto_0

    .line 518
    :cond_1
    array-length v2, v12

    iget-object v5, v1, Lcom/sec/internal/ims/gba/GbaServiceModule;->UaSecurityProtocolId:[B

    array-length v5, v5

    add-int/2addr v2, v5

    new-array v2, v2, [B

    move-object v0, v2

    .line 520
    array-length v2, v12

    invoke-static {v12, v7, v0, v7, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 521
    iget-object v2, v1, Lcom/sec/internal/ims/gba/GbaServiceModule;->UaSecurityProtocolId:[B

    array-length v5, v12

    iget-object v6, v1, Lcom/sec/internal/ims/gba/GbaServiceModule;->UaSecurityProtocolId:[B

    array-length v6, v6

    invoke-static {v2, v7, v0, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object/from16 v18, v0

    .line 524
    .end local v0    # "bNafid":[B
    .local v18, "bNafid":[B
    :goto_0
    invoke-static/range {v18 .. v18}, Lcom/sec/internal/ims/gba/GbaServiceModule;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v0

    move-object v8, v0

    .line 526
    .local v8, "challenge":Ljava/lang/String;
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, 0x2

    div-int/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    move-object v7, v0

    .line 527
    .local v7, "chalLen":Ljava/lang/String;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DE"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v6, v0

    .line 528
    .local v6, "chalData":Ljava/lang/String;
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, 0x2

    div-int/2addr v0, v2

    move v5, v0

    .line 529
    .local v5, "chalDataLen":I
    iget-object v0, v1, Lcom/sec/internal/ims/gba/GbaServiceModule;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    const/4 v2, 0x5

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getAidForAppType(I)Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    .line 530
    .local v2, "aid":Ljava/lang/String;
    sget-object v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    move-object/from16 v16, v3

    .end local v3    # "gbaValue":[B
    .local v16, "gbaValue":[B
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v17, v4

    .end local v4    # "response":Ljava/lang/String;
    .local v17, "response":Ljava/lang/String;
    const-string v4, "aid:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 532
    invoke-virtual {v1, v2, v6, v5}, Lcom/sec/internal/ims/gba/GbaServiceModule;->transmitLogicChannel(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    move-object v4, v0

    .line 533
    .end local v17    # "response":Ljava/lang/String;
    .restart local v4    # "response":Ljava/lang/String;
    sget-object v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v17, v2

    .end local v2    # "aid":Ljava/lang/String;
    .local v17, "aid":Ljava/lang/String;
    const-string v2, "generateGbaKey(): response: "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_1

    .line 534
    if-eqz v4, :cond_2

    .line 536
    :try_start_1
    invoke-virtual {v4}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    invoke-static {v0}, Lorg/apache/commons/codec/binary/Hex;->decodeHex([C)[B

    move-result-object v0
    :try_end_1
    .catch Lorg/apache/commons/codec/DecoderException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1

    move-object v3, v0

    .line 539
    .end local v16    # "gbaValue":[B
    .restart local v3    # "gbaValue":[B
    goto :goto_1

    .line 537
    .end local v3    # "gbaValue":[B
    .restart local v16    # "gbaValue":[B
    :catch_0
    move-exception v0

    .line 538
    .local v0, "e":Lorg/apache/commons/codec/DecoderException;
    :try_start_2
    sget-object v2, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "DecoderException thrown "

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 542
    .end local v0    # "e":Lorg/apache/commons/codec/DecoderException;
    :cond_2
    move-object/from16 v0, v16

    .end local v16    # "gbaValue":[B
    .local v0, "gbaValue":[B
    :goto_1
    if-eqz v0, :cond_3

    .line 543
    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/gba/GbaServiceModule;->parseResKeyFromIsimResponse([B)Ljava/lang/String;

    move-result-object v2

    move-object v15, v2

    .line 545
    :cond_3
    iget-object v2, v1, Lcom/sec/internal/ims/gba/GbaServiceModule;->mGba:Lcom/sec/internal/ims/gba/Gba;

    if-eqz v2, :cond_4

    if-eqz v15, :cond_4

    .line 546
    iget-object v2, v1, Lcom/sec/internal/ims/gba/GbaServiceModule;->mGba:Lcom/sec/internal/ims/gba/Gba;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v15, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v16

    move-object/from16 v3, p1

    move-object/from16 v19, v4

    .end local v4    # "response":Ljava/lang/String;
    .local v19, "response":Ljava/lang/String;
    move-object/from16 v4, p2

    move/from16 v20, v5

    .end local v5    # "chalDataLen":I
    .local v20, "chalDataLen":I
    move-object/from16 v5, v16

    move-object/from16 v16, v6

    .end local v6    # "chalData":Ljava/lang/String;
    .local v16, "chalData":Ljava/lang/String;
    move-object/from16 v6, p5

    move-object/from16 v21, v7

    .end local v7    # "chalLen":Ljava/lang/String;
    .local v21, "chalLen":Ljava/lang/String;
    move-object/from16 v7, p4

    move-object/from16 v22, v8

    .end local v8    # "challenge":Ljava/lang/String;
    .local v22, "challenge":Ljava/lang/String;
    move/from16 v8, p8

    invoke-virtual/range {v2 .. v8}, Lcom/sec/internal/ims/gba/Gba;->storeGbaKey([B[B[BLjava/lang/String;Ljava/lang/String;I)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_2

    .line 545
    .end local v16    # "chalData":Ljava/lang/String;
    .end local v19    # "response":Ljava/lang/String;
    .end local v20    # "chalDataLen":I
    .end local v21    # "chalLen":Ljava/lang/String;
    .end local v22    # "challenge":Ljava/lang/String;
    .restart local v4    # "response":Ljava/lang/String;
    .restart local v5    # "chalDataLen":I
    .restart local v6    # "chalData":Ljava/lang/String;
    .restart local v7    # "chalLen":Ljava/lang/String;
    .restart local v8    # "challenge":Ljava/lang/String;
    :cond_4
    move-object/from16 v19, v4

    move/from16 v20, v5

    move-object/from16 v16, v6

    move-object/from16 v21, v7

    move-object/from16 v22, v8

    .end local v4    # "response":Ljava/lang/String;
    .end local v5    # "chalDataLen":I
    .end local v6    # "chalData":Ljava/lang/String;
    .end local v7    # "chalLen":Ljava/lang/String;
    .end local v8    # "challenge":Ljava/lang/String;
    .restart local v16    # "chalData":Ljava/lang/String;
    .restart local v19    # "response":Ljava/lang/String;
    .restart local v20    # "chalDataLen":I
    .restart local v21    # "chalLen":Ljava/lang/String;
    .restart local v22    # "challenge":Ljava/lang/String;
    goto :goto_2

    .line 549
    .end local v0    # "gbaValue":[B
    .end local v16    # "chalData":Ljava/lang/String;
    .end local v17    # "aid":Ljava/lang/String;
    .end local v18    # "bNafid":[B
    .end local v19    # "response":Ljava/lang/String;
    .end local v20    # "chalDataLen":I
    .end local v21    # "chalLen":Ljava/lang/String;
    .end local v22    # "challenge":Ljava/lang/String;
    :catch_1
    move-exception v0

    .line 550
    .local v0, "e":Landroid/os/RemoteException;
    sget-object v2, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "generateGbaKey(): RemoteException thrown"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 551
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_2
    goto :goto_3

    .line 554
    :cond_5
    move-object/from16 v10, p4

    move-object/from16 v9, p5

    const/16 v0, 0x11

    invoke-static {v13, v2, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    .line 555
    .local v0, "bRand":[B
    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/gba/GbaServiceModule$GbaData;->getPhoneId()I

    move-result v2

    invoke-static {v2}, Lcom/sec/internal/ims/ss/UtUtils;->getimpi(I)Ljava/lang/String;

    move-result-object v8

    .line 556
    .local v8, "impi":Ljava/lang/String;
    nop

    .line 557
    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/gba/GbaServiceModule$GbaData;->getCipkey()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/internal/ims/gba/GbaUtility;->hexStringToBytes(Ljava/lang/String;)[B

    move-result-object v3

    invoke-virtual/range {p6 .. p6}, Lcom/sec/internal/ims/gba/GbaServiceModule$GbaData;->getIntkey()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/internal/ims/gba/GbaUtility;->hexStringToBytes(Ljava/lang/String;)[B

    move-result-object v4

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 558
    invoke-virtual {v8, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v6

    .line 556
    move-object/from16 v2, p1

    move-object v5, v0

    move-object/from16 v7, p2

    move-object/from16 v16, v8

    .end local v8    # "impi":Ljava/lang/String;
    .local v16, "impi":Ljava/lang/String;
    move-object/from16 v8, p5

    move-object/from16 v9, p4

    move/from16 v10, p7

    invoke-static/range {v2 .. v10}, Lcom/sec/internal/ims/gba/GbaUtility;->igenerateGbaMEKey([B[B[B[B[B[BLjava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v15

    .line 561
    iget-object v2, v1, Lcom/sec/internal/ims/gba/GbaServiceModule;->mGba:Lcom/sec/internal/ims/gba/Gba;

    if-eqz v2, :cond_6

    .line 562
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v15, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v6, p5

    move-object/from16 v7, p4

    move/from16 v8, p8

    invoke-virtual/range {v2 .. v8}, Lcom/sec/internal/ims/gba/Gba;->storeGbaKey([B[B[BLjava/lang/String;Ljava/lang/String;I)V

    .line 567
    .end local v0    # "bRand":[B
    .end local v16    # "impi":Ljava/lang/String;
    :cond_6
    :goto_3
    return-object v15
.end method

.method private getIsimResponse(Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .param p1, "challenge"    # Ljava/lang/String;

    .line 652
    sget-object v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "GBA: getISIMResponse(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 653
    iget-object v0, p0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    if-nez v0, :cond_0

    .line 654
    const/4 v0, 0x0

    return-object v0

    .line 657
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DD"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "00"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 658
    .local v0, "ChalData":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    .line 660
    .local v1, "ChalDataLen":I
    const-string v2, ""

    .line 663
    .local v2, "response":Ljava/lang/String;
    :try_start_0
    iget-object v3, p0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    const/4 v4, 0x5

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getAidForAppType(I)Ljava/lang/String;

    move-result-object v3

    .line 664
    .local v3, "aid":Ljava/lang/String;
    sget-object v4, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "aid:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 665
    add-int/lit8 v4, v1, -0x1

    invoke-virtual {p0, v3, v0, v4}, Lcom/sec/internal/ims/gba/GbaServiceModule;->transmitLogicChannel(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    move-object v2, v4

    .line 666
    sget-object v4, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getIsimResponse response "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 669
    nop

    .end local v3    # "aid":Ljava/lang/String;
    goto :goto_0

    .line 667
    :catch_0
    move-exception v3

    .line 668
    .local v3, "e":Landroid/os/RemoteException;
    sget-object v4, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v5, "RemoteException thrown "

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 671
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_0
    return-object v2
.end method

.method private getOpPackageName()Ljava/lang/String;
    .locals 4

    .line 679
    iget-object v0, p0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    .line 681
    :try_start_0
    const-class v0, Landroid/content/Context;

    const-string v1, "getOpPackageName"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 682
    .local v0, "method":Ljava/lang/reflect/Method;
    iget-object v1, p0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mContext:Landroid/content/Context;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/sec/ims/extensions/ReflectionUtils;->invoke2(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    .line 683
    .end local v0    # "method":Ljava/lang/reflect/Method;
    :catch_0
    move-exception v0

    .line 684
    .local v0, "e":Ljava/lang/NoSuchMethodException;
    invoke-virtual {v0}, Ljava/lang/NoSuchMethodException;->printStackTrace()V

    .line 687
    .end local v0    # "e":Ljava/lang/NoSuchMethodException;
    :cond_0
    invoke-static {}, Landroid/app/ActivityThread;->currentOpPackageName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static hexCharToInt(C)I
    .locals 3
    .param p0, "c"    # C

    .line 243
    const/16 v0, 0x30

    if-lt p0, v0, :cond_0

    const/16 v0, 0x39

    if-gt p0, v0, :cond_0

    add-int/lit8 v0, p0, -0x30

    return v0

    .line 244
    :cond_0
    const/16 v0, 0x41

    if-lt p0, v0, :cond_1

    const/16 v0, 0x46

    if-gt p0, v0, :cond_1

    add-int/lit8 v0, p0, -0x41

    add-int/lit8 v0, v0, 0xa

    return v0

    .line 245
    :cond_1
    const/16 v0, 0x61

    if-lt p0, v0, :cond_2

    const/16 v0, 0x66

    if-gt p0, v0, :cond_2

    add-int/lit8 v0, p0, -0x61

    add-int/lit8 v0, v0, 0xa

    return v0

    .line 247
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

    .line 232
    if-nez p0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 233
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 234
    .local v0, "sz":I
    div-int/lit8 v1, v0, 0x2

    new-array v1, v1, [B

    .line 235
    .local v1, "ret":[B
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v0, :cond_1

    .line 236
    div-int/lit8 v3, v2, 0x2

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Lcom/sec/internal/ims/gba/GbaServiceModule;->hexCharToInt(C)I

    move-result v4

    shl-int/lit8 v4, v4, 0x4

    add-int/lit8 v5, v2, 0x1

    .line 237
    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Lcom/sec/internal/ims/gba/GbaServiceModule;->hexCharToInt(C)I

    move-result v5

    or-int/2addr v4, v5

    int-to-byte v4, v4

    aput-byte v4, v1, v3

    .line 235
    add-int/lit8 v2, v2, 0x2

    goto :goto_0

    .line 239
    .end local v2    # "i":I
    :cond_1
    return-object v1
.end method

.method private iccCloseLogicalChannel(II)Z
    .locals 3
    .param p1, "subId"    # I
    .param p2, "channel"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 713
    nop

    .line 714
    const-string/jumbo v0, "phone"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 713
    invoke-static {v0}, Lcom/android/internal/telephony/ITelephony$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/internal/telephony/ITelephony;

    move-result-object v0

    .line 715
    .local v0, "telephonyService":Lcom/android/internal/telephony/ITelephony;
    if-nez v0, :cond_0

    .line 716
    sget-object v1, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Unable to find ITelephony interface."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 717
    const/4 v1, 0x0

    return v1

    .line 719
    :cond_0
    invoke-interface {v0, p1, p2}, Lcom/android/internal/telephony/ITelephony;->iccCloseLogicalChannel(II)Z

    move-result v1

    return v1
.end method

.method private iccOpenLogicalChannelAndGetChannel(ILjava/lang/String;)I
    .locals 3
    .param p1, "subId"    # I
    .param p2, "AID"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 691
    nop

    .line 692
    const-string/jumbo v0, "phone"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 691
    invoke-static {v0}, Lcom/android/internal/telephony/ITelephony$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/internal/telephony/ITelephony;

    move-result-object v0

    .line 693
    .local v0, "telephonyService":Lcom/android/internal/telephony/ITelephony;
    if-nez v0, :cond_0

    .line 694
    sget-object v1, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Unable to find ITelephony interface."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 695
    const/4 v1, -0x1

    return v1

    .line 697
    :cond_0
    invoke-direct {p0}, Lcom/sec/internal/ims/gba/GbaServiceModule;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x4

    invoke-interface {v0, p1, v1, p2, v2}, Lcom/android/internal/telephony/ITelephony;->iccOpenLogicalChannel(ILjava/lang/String;Ljava/lang/String;I)Landroid/telephony/IccOpenLogicalChannelResponse;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/IccOpenLogicalChannelResponse;->getChannel()I

    move-result v1

    return v1
.end method

.method private iccTransmitApduLogicalChannel(IIIIIIILjava/lang/String;)Ljava/lang/String;
    .locals 10
    .param p1, "subId"    # I
    .param p2, "channel"    # I
    .param p3, "cla"    # I
    .param p4, "instruction"    # I
    .param p5, "p1"    # I
    .param p6, "p2"    # I
    .param p7, "p3"    # I
    .param p8, "data"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 702
    nop

    .line 703
    const-string/jumbo v0, "phone"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 702
    invoke-static {v0}, Lcom/android/internal/telephony/ITelephony$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/internal/telephony/ITelephony;

    move-result-object v0

    .line 704
    .local v0, "telephonyService":Lcom/android/internal/telephony/ITelephony;
    if-nez v0, :cond_0

    .line 705
    sget-object v1, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Unable to find ITelephony interface."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 706
    const/4 v1, 0x0

    return-object v1

    .line 708
    :cond_0
    move-object v1, v0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    invoke-interface/range {v1 .. v9}, Lcom/android/internal/telephony/ITelephony;->iccTransmitApduLogicalChannel(IIIIIIILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private static splitRandAutn(Ljava/lang/String;)[Ljava/lang/String;
    .locals 9
    .param p0, "nonce"    # Ljava/lang/String;

    .line 466
    sget-object v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "nonce: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " length: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 467
    nop

    .line 468
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    .line 467
    const/4 v1, 0x2

    invoke-static {v0, v1}, Landroid/util/Base64;->decode([BI)[B

    move-result-object v0

    .line 471
    .local v0, "challenge":[B
    invoke-static {v0}, Lcom/sec/internal/ims/gba/GbaServiceModule;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v3

    .line 472
    .local v3, "akaChallenge":Ljava/lang/String;
    sget-object v4, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Decoded AKA Challenge: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 473
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v4, 0x40

    if-ge v2, v4, :cond_0

    .line 474
    sget-object v1, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Wrong AKA Challenge format"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 475
    const-string v1, ""

    filled-new-array {v1, v1}, [Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 478
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "10"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v6, 0x20

    const/4 v7, 0x0

    invoke-virtual {v3, v7, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 479
    .local v2, "rand":Ljava/lang/String;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 481
    .local v4, "autn":Ljava/lang/String;
    sget-object v5, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "rand: "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 482
    sget-object v5, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "autn: "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 484
    new-array v1, v1, [Ljava/lang/String;

    aput-object v2, v1, v7

    const/4 v5, 0x1

    aput-object v4, v1, v5

    return-object v1
.end method


# virtual methods
.method public getBtidAndGbaKey(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;Ljava/lang/String;Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;Lcom/sec/internal/ims/gba/GbaServiceModule$GbaCallback;)V
    .locals 30
    .param p1, "requestParams"    # Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    .param p2, "fqdn"    # Ljava/lang/String;
    .param p3, "result"    # Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    .param p4, "callback"    # Lcom/sec/internal/ims/gba/GbaServiceModule$GbaCallback;

    .line 319
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    sget-object v4, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v5, "GBA: getBtidAndGbaKey()"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 320
    if-nez v3, :cond_0

    .line 321
    sget-object v4, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v5, "GBA: getBtidAndGbaKey(): callback is null"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 322
    return-void

    .line 325
    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getPhoneId()I

    move-result v4

    .line 327
    .local v4, "phoneId":I
    const-string v5, "@"

    invoke-virtual {v1, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 329
    .local v6, "realms":[Ljava/lang/String;
    const/4 v7, 0x1

    aget-object v8, v6, v7

    const-string v9, ";"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    const/4 v10, 0x0

    if-eqz v8, :cond_1

    .line 331
    aget-object v8, v6, v7

    invoke-virtual {v8, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 332
    .local v8, "token":[Ljava/lang/String;
    aget-object v9, v8, v10

    sget-object v11, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v9, v11}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v8

    .line 333
    .local v8, "nafId":[B
    goto :goto_0

    .line 334
    .end local v8    # "nafId":[B
    :cond_1
    aget-object v8, v6, v7

    sget-object v9, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v8, v9}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v8

    .line 339
    .restart local v8    # "nafId":[B
    :goto_0
    iget-object v9, v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    const/4 v11, 0x0

    if-nez v9, :cond_2

    .line 340
    sget-object v5, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v7, "GBA: getBtidAndGbaKey(): Fail to obtain TelephonyManager!"

    invoke-static {v5, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 341
    invoke-interface {v3, v11, v11, v10, v2}, Lcom/sec/internal/ims/gba/GbaServiceModule$GbaCallback;->onComplete(Ljava/lang/String;Ljava/lang/String;ZLcom/sec/internal/ims/util/httpclient/HttpResponseParams;)V

    .line 342
    iget-object v5, v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mContext:Landroid/content/Context;

    invoke-static {v5}, Lcom/sec/internal/ims/util/os/TelephonyManagerWrapper;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/os/ITelephonyManager;

    move-result-object v5

    iput-object v5, v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    .line 343
    return-void

    .line 346
    :cond_2
    invoke-static {v4}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v9

    .line 347
    .local v9, "subId":I
    iget-object v12, v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v12, v9}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isGbaSupported(I)Z

    move-result v21

    .line 348
    .local v21, "isGbaSupported":Z
    const-string/jumbo v12, "uicc"

    invoke-virtual {v1, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_3

    if-eqz v21, :cond_3

    goto :goto_1

    :cond_3
    move v7, v10

    .line 350
    .local v7, "isGbaU":Z
    :goto_1
    if-eqz v7, :cond_4

    .line 351
    sget-object v12, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    const-string v13, "gba-u"

    invoke-virtual {v13, v12}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v12

    move-object v15, v12

    .local v12, "gbaType":[B
    goto :goto_2

    .line 353
    .end local v12    # "gbaType":[B
    :cond_4
    sget-object v12, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    const-string v13, "gba-me"

    invoke-virtual {v13, v12}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v12

    move-object v15, v12

    .line 357
    .local v15, "gbaType":[B
    :goto_2
    if-eqz v8, :cond_16

    if-nez v15, :cond_5

    move-object v5, v11

    move-object/from16 v29, v15

    goto/16 :goto_9

    .line 363
    :cond_5
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getIpVersion()I

    move-result v12

    const/4 v13, 0x3

    const-string v14, "Expired"

    const-string v10, "B-TID"

    if-ne v12, v13, :cond_8

    .line 364
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->getDns()Lcom/squareup/okhttp/Dns;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/util/httpclient/DnsController;

    .line 365
    .local v12, "dns":Lcom/sec/internal/ims/util/httpclient/DnsController;
    invoke-virtual {v12}, Lcom/sec/internal/ims/util/httpclient/DnsController;->getRetryCounter()I

    move-result v13

    if-nez v13, :cond_7

    .line 366
    iget-object v13, v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mGba:Lcom/sec/internal/ims/gba/Gba;

    invoke-virtual {v13, v8, v15, v4}, Lcom/sec/internal/ims/gba/Gba;->getGbaValue([B[BI)Lcom/sec/internal/ims/gba/GbaValue;

    move-result-object v13

    .line 367
    .local v13, "gbaValue":Lcom/sec/internal/ims/gba/GbaValue;
    if-eqz v13, :cond_7

    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getDataString()Ljava/lang/String;

    move-result-object v17

    if-eqz v17, :cond_6

    .line 368
    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getDataString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_7

    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getDataString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_7

    .line 369
    :cond_6
    invoke-virtual {v13}, Lcom/sec/internal/ims/gba/GbaValue;->getBtid()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v13}, Lcom/sec/internal/ims/gba/GbaValue;->getValue()[B

    move-result-object v10

    invoke-static {v10}, Lcom/sec/internal/ims/gba/GbaServiceModule;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/sec/internal/ims/gba/GbaUtility;->convertHexToString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v3, v5, v10, v7, v2}, Lcom/sec/internal/ims/gba/GbaServiceModule$GbaCallback;->onComplete(Ljava/lang/String;Ljava/lang/String;ZLcom/sec/internal/ims/util/httpclient/HttpResponseParams;)V

    .line 370
    return-void

    .line 373
    .end local v12    # "dns":Lcom/sec/internal/ims/util/httpclient/DnsController;
    .end local v13    # "gbaValue":Lcom/sec/internal/ims/gba/GbaValue;
    :cond_7
    goto :goto_3

    .line 374
    :cond_8
    iget-object v11, v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mGba:Lcom/sec/internal/ims/gba/Gba;

    invoke-virtual {v11, v8, v15, v4}, Lcom/sec/internal/ims/gba/Gba;->getGbaValue([B[BI)Lcom/sec/internal/ims/gba/GbaValue;

    move-result-object v11

    .line 375
    .local v11, "gbaValue":Lcom/sec/internal/ims/gba/GbaValue;
    if-eqz v11, :cond_a

    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getDataString()Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_9

    .line 376
    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getDataString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_a

    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getDataString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_a

    .line 377
    :cond_9
    invoke-virtual {v11}, Lcom/sec/internal/ims/gba/GbaValue;->getBtid()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v11}, Lcom/sec/internal/ims/gba/GbaValue;->getValue()[B

    move-result-object v10

    invoke-static {v10}, Lcom/sec/internal/ims/gba/GbaServiceModule;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/sec/internal/ims/gba/GbaUtility;->convertHexToString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v3, v5, v10, v7, v2}, Lcom/sec/internal/ims/gba/GbaServiceModule$GbaCallback;->onComplete(Ljava/lang/String;Ljava/lang/String;ZLcom/sec/internal/ims/util/httpclient/HttpResponseParams;)V

    .line 378
    return-void

    .line 382
    .end local v11    # "gbaValue":Lcom/sec/internal/ims/gba/GbaValue;
    :cond_a
    :goto_3
    sget-object v10, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v11, "GBA: NO GBA information, need send BSF request"

    invoke-static {v10, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 384
    iget-object v10, v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mGbaCallbacks:Ljava/util/List;

    invoke-interface {v10, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 388
    iget-object v10, v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mContext:Landroid/content/Context;

    invoke-static {v10, v4}, Lcom/sec/internal/ims/ss/UtUtils;->getBSFDomain(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v10

    .line 389
    .local v10, "bsfServer":Ljava/lang/String;
    sget-object v11, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "GBA: bsfServer: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 391
    iget-object v11, v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mContext:Landroid/content/Context;

    const/4 v12, -0x1

    .line 392
    const-string v13, "bsf_port"

    invoke-static {v11, v4, v13, v12}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getInt(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v22

    .line 393
    .local v22, "bsfPort":I
    if-eqz v10, :cond_15

    if-gez v22, :cond_b

    move-object/from16 v29, v15

    goto/16 :goto_8

    .line 399
    :cond_b
    iget-object v11, v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v11, v9}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getSubscriberId(I)Ljava/lang/String;

    move-result-object v14

    .line 400
    .local v14, "imsi":Ljava/lang/String;
    iget-object v11, v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v11, v9}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getDeviceId(I)Ljava/lang/String;

    move-result-object v23

    .line 401
    .local v23, "imei":Ljava/lang/String;
    iget-object v11, v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v11, v9}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getIsimDomain(I)Ljava/lang/String;

    move-result-object v11

    .line 402
    .local v11, "imDomain":Ljava/lang/String;
    iget-object v12, v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v12, v9}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getIsimDomain(I)Ljava/lang/String;

    move-result-object v12

    .line 404
    .local v12, "realm":Ljava/lang/String;
    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v24

    .line 405
    .local v24, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v13

    .line 406
    .local v13, "mno":Lcom/sec/internal/ims/util/Mno;
    if-nez v24, :cond_c

    const/16 v16, 0x0

    goto :goto_4

    :cond_c
    invoke-virtual/range {v24 .. v24}, Lcom/sec/internal/ims/imsservice/SimManager;->hasIsim()Z

    move-result v16

    :goto_4
    move/from16 v25, v16

    .line 407
    .local v25, "hasIsim":Z
    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v16

    if-nez v16, :cond_d

    if-nez v25, :cond_e

    .line 408
    :cond_d
    invoke-static {v4}, Lcom/sec/internal/ims/ss/UtUtils;->getDomainfromImpi(I)Ljava/lang/String;

    move-result-object v11

    .line 416
    :cond_e
    if-eqz v25, :cond_f

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->SKY:Lcom/sec/internal/ims/util/Mno;

    if-eq v13, v0, :cond_10

    :cond_f
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->ALTICE:Lcom/sec/internal/ims/util/Mno;

    if-ne v13, v0, :cond_11

    .line 417
    :cond_10
    invoke-static {v4}, Lcom/sec/internal/ims/ss/UtUtils;->getimpi(I)Ljava/lang/String;

    move-result-object v0

    .local v0, "username":Ljava/lang/String;
    goto :goto_5

    .line 419
    .end local v0    # "username":Ljava/lang/String;
    :cond_11
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 422
    .restart local v0    # "username":Ljava/lang/String;
    :goto_5
    invoke-static {v4}, Lcom/sec/internal/ims/ss/UtUtils;->isRealmFromUsername(I)Z

    move-result v5

    if-eqz v5, :cond_12

    .line 423
    move-object v5, v11

    .end local v12    # "realm":Ljava/lang/String;
    .local v5, "realm":Ljava/lang/String;
    goto :goto_7

    .line 424
    .end local v5    # "realm":Ljava/lang/String;
    .restart local v12    # "realm":Ljava/lang/String;
    :cond_12
    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_14

    const-string v5, "bsf"

    invoke-virtual {v12, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_13

    goto :goto_6

    :cond_13
    move-object v5, v12

    goto :goto_7

    .line 425
    :cond_14
    :goto_6
    move-object v5, v10

    .line 428
    .end local v12    # "realm":Ljava/lang/String;
    .restart local v5    # "realm":Ljava/lang/String;
    :goto_7
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->getInstance()Lcom/sec/internal/ims/util/httpclient/GbaHttpController;

    move-result-object v12

    move-object/from16 v26, v11

    .end local v11    # "imDomain":Ljava/lang/String;
    .local v26, "imDomain":Ljava/lang/String;
    move-object v11, v12

    move-object v12, v10

    move-object/from16 v27, v13

    .end local v13    # "mno":Lcom/sec/internal/ims/util/Mno;
    .local v27, "mno":Lcom/sec/internal/ims/util/Mno;
    move/from16 v13, v22

    move-object/from16 v28, v14

    .end local v14    # "imsi":Ljava/lang/String;
    .local v28, "imsi":Ljava/lang/String;
    move-object v14, v0

    move-object/from16 v29, v15

    .end local v15    # "gbaType":[B
    .local v29, "gbaType":[B
    move-object/from16 v15, v23

    move-object/from16 v16, v5

    move-object/from16 v17, v29

    move-object/from16 v18, v8

    move/from16 v19, v7

    move-object/from16 v20, p1

    invoke-virtual/range {v11 .. v20}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->sendBsfRequest(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;[B[BZLcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    .line 429
    return-void

    .line 393
    .end local v0    # "username":Ljava/lang/String;
    .end local v5    # "realm":Ljava/lang/String;
    .end local v23    # "imei":Ljava/lang/String;
    .end local v24    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .end local v25    # "hasIsim":Z
    .end local v26    # "imDomain":Ljava/lang/String;
    .end local v27    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v28    # "imsi":Ljava/lang/String;
    .end local v29    # "gbaType":[B
    .restart local v15    # "gbaType":[B
    :cond_15
    move-object/from16 v29, v15

    .line 394
    .end local v15    # "gbaType":[B
    .restart local v29    # "gbaType":[B
    :goto_8
    sget-object v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v5, "GBA: get the globalSettings failed"

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 395
    const/4 v0, 0x0

    const/4 v5, 0x0

    invoke-interface {v3, v5, v5, v0, v2}, Lcom/sec/internal/ims/gba/GbaServiceModule$GbaCallback;->onComplete(Ljava/lang/String;Ljava/lang/String;ZLcom/sec/internal/ims/util/httpclient/HttpResponseParams;)V

    .line 396
    return-void

    .line 357
    .end local v10    # "bsfServer":Ljava/lang/String;
    .end local v22    # "bsfPort":I
    .end local v29    # "gbaType":[B
    .restart local v15    # "gbaType":[B
    :cond_16
    move-object v5, v11

    move-object/from16 v29, v15

    .line 358
    .end local v15    # "gbaType":[B
    .restart local v29    # "gbaType":[B
    :goto_9
    sget-object v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v10, "GBA: getGbaKey failed: Input parameters null "

    invoke-static {v0, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 359
    invoke-interface {v3, v5, v5, v7, v2}, Lcom/sec/internal/ims/gba/GbaServiceModule$GbaCallback;->onComplete(Ljava/lang/String;Ljava/lang/String;ZLcom/sec/internal/ims/util/httpclient/HttpResponseParams;)V

    .line 360
    return-void
.end method

.method public getBtidFromSim()Ljava/lang/String;
    .locals 4

    .line 186
    const/4 v0, 0x0

    .line 187
    .local v0, "btid":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v1}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getBtid()Ljava/lang/String;

    move-result-object v0

    .line 188
    sget-object v1, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getBtid "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 189
    return-object v0
.end method

.method public getIMEI()Ljava/lang/String;
    .locals 2

    .line 274
    sget-object v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getIMEI "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 276
    iget-object v0, p0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    if-nez v0, :cond_0

    .line 277
    const/4 v0, 0x0

    return-object v0

    .line 282
    :cond_0
    invoke-interface {v0}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    .line 284
    .local v0, "imei":Ljava/lang/String;
    return-object v0
.end method

.method public getIMPI()Ljava/lang/String;
    .locals 7

    .line 251
    sget-object v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getIMPI "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 253
    iget-object v0, p0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    if-nez v0, :cond_0

    .line 254
    const/4 v0, 0x0

    return-object v0

    .line 258
    :cond_0
    invoke-interface {v0}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getIsimImpi()Ljava/lang/String;

    move-result-object v0

    .line 259
    .local v0, "impi":Ljava/lang/String;
    if-nez v0, :cond_1

    .line 262
    iget-object v1, p0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v1}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getSubscriberId()Ljava/lang/String;

    move-result-object v1

    .line 263
    .local v1, "imsi":Ljava/lang/String;
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x6

    if-lt v2, v3, :cond_1

    .line 264
    const/4 v2, 0x0

    const/4 v4, 0x3

    invoke-virtual {v1, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 265
    .local v2, "mcc":Ljava/lang/String;
    invoke-virtual {v1, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 266
    .local v3, "mnc":Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "@"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "mnc<MNC>.mcc<MCC>.pub.3gppnetwork.org"

    const-string v6, "<MNC>"

    invoke-virtual {v5, v6, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "<MCC>"

    invoke-virtual {v5, v6, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 270
    .end local v1    # "imsi":Ljava/lang/String;
    .end local v2    # "mcc":Ljava/lang/String;
    .end local v3    # "mnc":Ljava/lang/String;
    :cond_1
    return-object v0
.end method

.method public getKeyLifetime()Ljava/lang/String;
    .locals 4

    .line 194
    const/4 v0, 0x0

    .line 195
    .local v0, "keyLifeTime":Ljava/lang/String;
    sget-object v1, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "GBASrv: getKeyLifetime "

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 196
    iget-object v1, p0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v1}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getKeyLifetime()Ljava/lang/String;

    move-result-object v0

    .line 197
    sget-object v1, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getKeyLifetime "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    return-object v0
.end method

.method public getNafExternalKeyBase64Decoded([B[B)Ljava/lang/String;
    .locals 10
    .param p1, "gbaType"    # [B
    .param p2, "nafId"    # [B

    .line 108
    sget-object v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getNafExternalKeyBase64Decoded "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    iget-object v0, p0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    if-nez v0, :cond_0

    .line 110
    sget-object v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "mTelephonyManager is null"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    const/4 v0, 0x0

    return-object v0

    .line 113
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getNafExternalKeyBase64Decoded gbaType "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/sec/internal/ims/gba/GbaServiceModule;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    sget-object v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getNafExternalKeyBase64Decoded nafId :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/sec/internal/ims/gba/GbaServiceModule;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 115
    const/4 v0, 0x0

    .line 116
    .local v0, "response":Ljava/lang/String;
    const/4 v1, 0x0

    .line 118
    .local v1, "base64response":Ljava/lang/String;
    invoke-static {p2}, Lcom/sec/internal/ims/gba/GbaServiceModule;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v2

    .line 119
    .local v2, "Challenge":Ljava/lang/String;
    if-eqz v2, :cond_1

    .line 121
    :try_start_0
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    .line 122
    .local v3, "chalLen":Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "DE"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 123
    .local v4, "ChalData":Ljava/lang/String;
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    .line 124
    .local v5, "ChalDataLen":I
    iget-object v6, p0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    const/4 v7, 0x5

    invoke-interface {v6, v7}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getAidForAppType(I)Ljava/lang/String;

    move-result-object v6

    .line 125
    .local v6, "aid":Ljava/lang/String;
    sget-object v7, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "aid:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    invoke-virtual {p0, v6, v4, v5}, Lcom/sec/internal/ims/gba/GbaServiceModule;->transmitLogicChannel(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v7
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v7

    .line 131
    .end local v3    # "chalLen":Ljava/lang/String;
    .end local v4    # "ChalData":Ljava/lang/String;
    .end local v5    # "ChalDataLen":I
    .end local v6    # "aid":Ljava/lang/String;
    goto :goto_0

    .line 129
    :catch_0
    move-exception v3

    .line 130
    .local v3, "e":Landroid/os/RemoteException;
    sget-object v4, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v5, "RemoteException thrown "

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    .end local v3    # "e":Landroid/os/RemoteException;
    :cond_1
    :goto_0
    if-eqz v0, :cond_2

    .line 136
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v3

    invoke-static {v3}, Lorg/apache/commons/codec/binary/Hex;->decodeHex([C)[B

    move-result-object v3

    sput-object v3, Lcom/sec/internal/ims/gba/GbaServiceModule;->gbaKey:[B
    :try_end_1
    .catch Lorg/apache/commons/codec/DecoderException; {:try_start_1 .. :try_end_1} :catch_1

    .line 139
    goto :goto_1

    .line 137
    :catch_1
    move-exception v3

    .line 138
    .local v3, "e":Lorg/apache/commons/codec/DecoderException;
    sget-object v4, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v5, "DecoderException thrown "

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    .end local v3    # "e":Lorg/apache/commons/codec/DecoderException;
    :cond_2
    :goto_1
    sget-object v3, Lcom/sec/internal/ims/gba/GbaServiceModule;->gbaKey:[B

    if-eqz v3, :cond_3

    .line 147
    sget-object v3, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getNafExternalKeyBase64Decoded string : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Lcom/sec/internal/ims/gba/GbaServiceModule;->gbaKey:[B

    invoke-static {v5}, Lcom/sec/internal/ims/gba/GbaServiceModule;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    sget-object v3, Lcom/sec/internal/ims/gba/GbaServiceModule;->gbaKey:[B

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/gba/GbaServiceModule;->parseResKeyFromIsimResponse([B)Ljava/lang/String;

    move-result-object v1

    .line 151
    :cond_3
    iget-object v3, p0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mGba:Lcom/sec/internal/ims/gba/Gba;

    if-eqz v3, :cond_4

    .line 152
    sget-object v6, Lcom/sec/internal/ims/gba/GbaServiceModule;->gbaKey:[B

    invoke-virtual {p0}, Lcom/sec/internal/ims/gba/GbaServiceModule;->getKeyLifetime()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0}, Lcom/sec/internal/ims/gba/GbaServiceModule;->getBtidFromSim()Ljava/lang/String;

    move-result-object v8

    move-object v4, p1

    move-object v5, p2

    invoke-virtual/range {v3 .. v8}, Lcom/sec/internal/ims/gba/Gba;->storeGbaKey([B[B[BLjava/lang/String;Ljava/lang/String;)V

    .line 155
    :cond_4
    return-object v1
.end method

.method public getPassword(Ljava/lang/String;ZI)Lcom/sec/internal/ims/gba/GbaServiceModule$GbaData;
    .locals 19
    .param p1, "nonce"    # Ljava/lang/String;
    .param p2, "isGbaUiccSupported"    # Z
    .param p3, "phoneId"    # I

    .line 572
    sget-object v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "GBA: getPassword(): nonce: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 573
    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/gba/GbaServiceModule;->splitRandAutn(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 574
    .local v1, "randAutn":[Ljava/lang/String;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    aget-object v3, v1, v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x1

    aget-object v3, v1, v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 577
    .local v3, "challenge":Ljava/lang/String;
    const/4 v4, 0x0

    if-eqz p2, :cond_0

    .line 578
    move-object/from16 v5, p0

    invoke-direct {v5, v3}, Lcom/sec/internal/ims/gba/GbaServiceModule;->getIsimResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v6, v0

    .local v0, "isimRes":Ljava/lang/String;
    goto :goto_1

    .line 580
    .end local v0    # "isimRes":Ljava/lang/String;
    :cond_0
    move-object/from16 v5, p0

    invoke-static/range {p3 .. p3}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 581
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-nez v0, :cond_1

    move-object v6, v4

    goto :goto_0

    :cond_1
    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/imsservice/SimManager;->getIsimAuthentication(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :goto_0
    move-object v0, v6

    .line 584
    .end local v0    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .local v6, "isimRes":Ljava/lang/String;
    :goto_1
    if-nez v6, :cond_2

    .line 585
    sget-object v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v7, "getPassword(): getIsimResponse is null."

    invoke-static {v0, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 586
    return-object v4

    .line 589
    :cond_2
    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v7, "dc"

    invoke-virtual {v0, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 590
    new-instance v0, Lcom/sec/internal/ims/gba/GbaServiceModule$GbaData;

    const-string v4, ""

    invoke-direct {v0, v6, v4, v4}, Lcom/sec/internal/ims/gba/GbaServiceModule$GbaData;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    .line 593
    :cond_3
    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v7, "db"

    invoke-virtual {v0, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 594
    sget-object v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "getPassword(): wrong IsimResponse: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 595
    return-object v4

    .line 598
    :cond_4
    const/4 v7, 0x0

    .line 600
    .local v7, "simResponse":[B
    :try_start_0
    invoke-static {v6}, Lcom/sec/internal/ims/gba/GbaServiceModule;->hexStringToBytes(Ljava/lang/String;)[B

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v7, v0

    .line 603
    goto :goto_2

    .line 601
    :catch_0
    move-exception v0

    move-object v8, v0

    move-object v0, v8

    .line 602
    .local v0, "e":Ljava/lang/RuntimeException;
    sget-object v8, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v9, "DecoderException thrown"

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 605
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :goto_2
    if-nez v7, :cond_5

    .line 606
    sget-object v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v8, "getPassword(): hexStringToBytes is null."

    invoke-static {v0, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 607
    return-object v4

    .line 609
    :cond_5
    const/4 v0, 0x1

    .line 610
    .local v0, "i":I
    add-int/lit8 v4, v0, 0x1

    .end local v0    # "i":I
    .local v4, "i":I
    aget-byte v0, v7, v0

    .line 611
    .local v0, "resLen":I
    sget-object v8, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "getPassword(): resLen = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 612
    new-instance v8, Ljava/lang/String;

    add-int v9, v4, v0

    invoke-static {v7, v4, v9}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v9

    .line 613
    const-string v10, "CP1252"

    invoke-static {v10}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v10

    invoke-direct {v8, v9, v10}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 614
    .local v8, "password":Ljava/lang/String;
    add-int/2addr v4, v0

    .line 615
    sget-object v9, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "getPassword(): password = "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 616
    const/4 v9, 0x0

    .line 617
    .local v9, "encrKey":Ljava/lang/String;
    const/4 v10, 0x0

    .line 618
    .local v10, "authKey":Ljava/lang/String;
    if-nez p2, :cond_7

    .line 619
    add-int/lit8 v11, v4, 0x1

    .end local v4    # "i":I
    .local v11, "i":I
    aget-byte v4, v7, v4

    .line 620
    .local v4, "encrLen":I
    sget-object v12, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "getEncrKey() : EncrLen = "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 623
    mul-int/lit8 v12, v0, 0x2

    add-int/lit8 v12, v12, 0x4

    add-int/lit8 v12, v12, 0x2

    .line 624
    .local v12, "start_in":I
    mul-int/lit8 v13, v4, 0x2

    add-int/2addr v13, v12

    .line 626
    .local v13, "end_in":I
    invoke-virtual {v6, v12, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    .line 627
    sget-object v14, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v16, v0

    .end local v0    # "resLen":I
    .local v16, "resLen":I
    const-string v0, "encrKey : start_in = "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " end_in = "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v17, v1

    .end local v1    # "randAutn":[Ljava/lang/String;
    .local v17, "randAutn":[Ljava/lang/String;
    const-string v1, " encrKey = "

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v14, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 630
    add-int v1, v11, v4

    .line 632
    .end local v11    # "i":I
    .local v1, "i":I
    aget-byte v11, v7, v1

    .line 633
    .local v11, "authLen":I
    if-gez v11, :cond_6

    .line 634
    rsub-int v11, v11, 0x100

    .line 635
    :cond_6
    sget-object v14, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v18, v1

    .end local v1    # "i":I
    .local v18, "i":I
    const-string v1, "getauthKey() : AuthLen = "

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v14, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 637
    add-int/lit8 v1, v13, 0x2

    .line 638
    .end local v12    # "start_in":I
    .local v1, "start_in":I
    mul-int/lit8 v12, v11, 0x2

    add-int/2addr v12, v1

    .line 639
    .end local v13    # "end_in":I
    .local v12, "end_in":I
    invoke-virtual {v6, v1, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    .line 640
    sget-object v13, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "authKey : start_in = "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " authKey = "

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 618
    .end local v11    # "authLen":I
    .end local v12    # "end_in":I
    .end local v16    # "resLen":I
    .end local v17    # "randAutn":[Ljava/lang/String;
    .end local v18    # "i":I
    .restart local v0    # "resLen":I
    .local v1, "randAutn":[Ljava/lang/String;
    .local v4, "i":I
    :cond_7
    move/from16 v16, v0

    move-object/from16 v17, v1

    .end local v0    # "resLen":I
    .end local v1    # "randAutn":[Ljava/lang/String;
    .restart local v16    # "resLen":I
    .restart local v17    # "randAutn":[Ljava/lang/String;
    move/from16 v18, v4

    .line 645
    .end local v4    # "i":I
    .restart local v18    # "i":I
    :goto_3
    new-instance v0, Lcom/sec/internal/ims/gba/GbaServiceModule$GbaData;

    invoke-direct {v0, v8, v9, v10}, Lcom/sec/internal/ims/gba/GbaServiceModule$GbaData;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 646
    .local v0, "data":Lcom/sec/internal/ims/gba/GbaServiceModule$GbaData;
    move/from16 v1, p3

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/gba/GbaServiceModule$GbaData;->setPhoneId(I)V

    .line 648
    return-object v0
.end method

.method public initGbaAccessibleObj()Z
    .locals 3

    .line 289
    sget-object v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "initGbaAccessibleObj "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 293
    new-instance v0, Lcom/sec/internal/ims/gba/Gba;

    invoke-direct {v0}, Lcom/sec/internal/ims/gba/Gba;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mGba:Lcom/sec/internal/ims/gba/Gba;

    .line 295
    iget-object v0, p0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isGbaSupported()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 296
    sget-object v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "GBA not supported mTelephonyManager /need to support GBA-ME"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 297
    const/4 v0, 0x0

    sput-boolean v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->isGbaUiccSupported:Z

    goto :goto_0

    .line 299
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "GBA supports UICC gba"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 300
    sput-boolean v1, Lcom/sec/internal/ims/gba/GbaServiceModule;->isGbaUiccSupported:Z

    .line 303
    :goto_0
    return v1
.end method

.method public isGbaUiccSupported()Z
    .locals 3

    .line 307
    iget-object v0, p0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isGbaSupported()Z

    move-result v0

    sput-boolean v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->isGbaUiccSupported:Z

    .line 308
    sget-object v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isGbaUiccSupported from Telephony"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v2, Lcom/sec/internal/ims/gba/GbaServiceModule;->isGbaUiccSupported:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 309
    sget-boolean v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->isGbaUiccSupported:Z

    return v0
.end method

.method public parseResKeyFromIsimResponse([B)Ljava/lang/String;
    .locals 8
    .param p1, "result"    # [B

    .line 159
    const/4 v0, 0x0

    .line 160
    .local v0, "responsekey":[B
    invoke-static {p1}, Lcom/sec/internal/ims/gba/GbaServiceModule;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v1

    .line 161
    .local v1, "response":Ljava/lang/String;
    if-eqz v1, :cond_2

    .line 162
    sget-object v2, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "AkaResponse for GBA as received from sim: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 164
    .local v2, "authErrorCheck":Ljava/lang/String;
    const-string v4, "db"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    const/4 v5, 0x2

    if-eqz v4, :cond_1

    .line 165
    const/4 v4, 0x4

    invoke-virtual {v1, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    const/16 v6, 0x10

    invoke-static {v4, v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v4

    sput v4, Lcom/sec/internal/ims/gba/GbaServiceModule;->resLen:I

    .line 166
    sget-object v4, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "res len"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v7, Lcom/sec/internal/ims/gba/GbaServiceModule;->resLen:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 167
    sget v4, Lcom/sec/internal/ims/gba/GbaServiceModule;->resLen:I

    if-lez v4, :cond_0

    goto :goto_0

    .line 168
    :cond_0
    new-instance v3, Ljava/lang/IllegalArgumentException;

    const-string v4, "Illegal response recieved from iSim"

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 172
    :cond_1
    :goto_0
    sget v4, Lcom/sec/internal/ims/gba/GbaServiceModule;->resLen:I

    new-array v0, v4, [B

    .line 173
    invoke-static {p1, v5, v0, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 174
    sget-object v3, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "AkaResponse for GBA to be sent: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/sec/internal/ims/gba/GbaServiceModule;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 175
    new-instance v3, Ljava/lang/String;

    invoke-static {v0}, Lorg/apache/commons/codec/binary/Base64;->encodeBase64([B)[B

    move-result-object v4

    .line 176
    const-string v5, "CP1252"

    invoke-static {v5}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 177
    .local v3, "passwordStr":Ljava/lang/String;
    sget-object v4, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "base 64 decodede passd: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 178
    return-object v3

    .line 180
    .end local v2    # "authErrorCheck":Ljava/lang/String;
    .end local v3    # "passwordStr":Ljava/lang/String;
    :cond_2
    const/4 v2, 0x0

    return-object v2
.end method

.method public resetGbaKey(Ljava/lang/String;I)V
    .locals 7
    .param p1, "fqdn"    # Ljava/lang/String;
    .param p2, "phoneId"    # I

    .line 432
    const-string v0, "@"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 434
    .local v0, "realms":[Ljava/lang/String;
    const/4 v1, 0x1

    aget-object v2, v0, v1

    const-string v3, ";"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v4, 0x0

    if-eqz v2, :cond_0

    .line 436
    aget-object v2, v0, v1

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 437
    .local v2, "token":[Ljava/lang/String;
    aget-object v3, v2, v4

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v3, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    .line 438
    .local v2, "nafId":[B
    goto :goto_0

    .line 439
    .end local v2    # "nafId":[B
    :cond_0
    aget-object v2, v0, v1

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    .line 442
    .restart local v2    # "nafId":[B
    :goto_0
    invoke-static {p2}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v3

    .line 443
    .local v3, "subId":I
    iget-object v5, p0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v5, v3}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isGbaSupported(I)Z

    move-result v5

    .line 444
    .local v5, "isGbaSupported":Z
    const-string/jumbo v6, "uicc"

    invoke-virtual {p1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_1

    if-eqz v5, :cond_1

    goto :goto_1

    :cond_1
    move v1, v4

    .line 446
    .local v1, "isGbaU":Z
    :goto_1
    if-eqz v1, :cond_2

    .line 447
    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    const-string v6, "gba-u"

    invoke-virtual {v6, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    .local v4, "gbaType":[B
    goto :goto_2

    .line 449
    .end local v4    # "gbaType":[B
    :cond_2
    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    const-string v6, "gba-me"

    invoke-virtual {v6, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    .line 451
    .restart local v4    # "gbaType":[B
    :goto_2
    iget-object v6, p0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mGba:Lcom/sec/internal/ims/gba/Gba;

    invoke-virtual {v6, v2, v4, p2}, Lcom/sec/internal/ims/gba/Gba;->removeGbaKey([B[BI)V

    .line 452
    return-void
.end method

.method public storeGbaBootstrapParams([BLjava/lang/String;Ljava/lang/String;)V
    .locals 4
    .param p1, "rand"    # [B
    .param p2, "btid"    # Ljava/lang/String;
    .param p3, "keyLifetime"    # Ljava/lang/String;

    .line 77
    sget-object v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "storeGbaBootstrapParams "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    iget-object v0, p0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    if-nez v0, :cond_0

    .line 79
    sget-object v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "mTelephonyManager is null"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    return-void

    .line 82
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "storeGbaBootstrapParams rand :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/sec/internal/ims/gba/GbaServiceModule;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    sget-object v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "storeGbaBootstrapParams btid :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    sget-object v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "storeGbaBootstrapParams keyLifetime :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 86
    const/4 v0, 0x1

    const/16 v1, 0x11

    invoke-static {p1, v0, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    .line 87
    .local v0, "bRand":[B
    sget-object v1, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "storeGbaBootstrapParams modified rand :"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/sec/internal/ims/gba/GbaServiceModule;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    iget-object v1, p0, Lcom/sec/internal/ims/gba/GbaServiceModule;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v1, v0, p2, p3}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->setGbaBootstrappingParams([BLjava/lang/String;Ljava/lang/String;)V

    .line 89
    sget-object v1, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "storeGbaBootstrapParams done"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    return-void
.end method

.method public storeGbaDataAndGenerateKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[B[BLcom/sec/internal/ims/gba/GbaServiceModule$GbaData;ZI)Ljava/lang/String;
    .locals 11
    .param p1, "btid"    # Ljava/lang/String;
    .param p2, "lifetime"    # Ljava/lang/String;
    .param p3, "nonce"    # Ljava/lang/String;
    .param p4, "gbaType"    # [B
    .param p5, "nafId"    # [B
    .param p6, "keys"    # Lcom/sec/internal/ims/gba/GbaServiceModule$GbaData;
    .param p7, "isTLS"    # Z
    .param p8, "phoneId"    # I

    .line 456
    sget-object v0, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "GBA: storeGbaDataAndGenerateKey()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 457
    invoke-static {p3}, Lcom/sec/internal/ims/gba/GbaServiceModule;->splitRandAutn(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 458
    .local v0, "randAutn":[Ljava/lang/String;
    const/4 v1, 0x0

    aget-object v1, v0, v1

    invoke-static {v1}, Lcom/sec/internal/ims/gba/GbaServiceModule;->hexStringToBytes(Ljava/lang/String;)[B

    move-result-object v1

    .line 459
    .local v1, "rand":[B
    move-object v2, p0

    move-object v3, p4

    move-object/from16 v4, p5

    move-object v5, v1

    move-object v6, p1

    move-object v7, p2

    move-object/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p8

    invoke-direct/range {v2 .. v10}, Lcom/sec/internal/ims/gba/GbaServiceModule;->generateGbaKey([B[B[BLjava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/gba/GbaServiceModule$GbaData;ZI)Ljava/lang/String;

    move-result-object v2

    .line 460
    .local v2, "gbaKey":Ljava/lang/String;
    sget-object v3, Lcom/sec/internal/ims/gba/GbaServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "storeGbaDataAndGenerateKey(): base64 gbaKey: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 462
    return-object v2
.end method

.method public transmitLogicChannel(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    .locals 12
    .param p1, "aid"    # Ljava/lang/String;
    .param p2, "ChalData"    # Ljava/lang/String;
    .param p3, "ChalDataLen"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 94
    const/4 v0, 0x0

    .line 95
    .local v0, "response":Ljava/lang/String;
    const/4 v1, -0x1

    .line 96
    .local v1, "channel":I
    invoke-static {}, Lcom/sec/ims/extensions/Extensions$SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v11

    .line 97
    .local v11, "subId":I
    invoke-direct {p0, v11, p1}, Lcom/sec/internal/ims/gba/GbaServiceModule;->iccOpenLogicalChannelAndGetChannel(ILjava/lang/String;)I

    move-result v1

    .line 99
    const/4 v5, 0x2

    const/16 v6, 0x88

    const/4 v7, 0x0

    const/16 v8, 0x84

    move-object v2, p0

    move v3, v11

    move v4, v1

    move v9, p3

    move-object v10, p2

    invoke-direct/range {v2 .. v10}, Lcom/sec/internal/ims/gba/GbaServiceModule;->iccTransmitApduLogicalChannel(IIIIIIILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 101
    invoke-direct {p0, v11, v1}, Lcom/sec/internal/ims/gba/GbaServiceModule;->iccCloseLogicalChannel(II)Z

    .line 103
    return-object v0
.end method
