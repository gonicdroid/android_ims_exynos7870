.class public Lcom/sec/internal/ims/sms/CdmaSmsUtil;
.super Ljava/lang/Object;
.source "CdmaSmsUtil.java"


# static fields
.field public static final CONTENT_TYPE_3GPP2:Ljava/lang/String; = "application/vnd.3gpp2.sms"

.field private static final LOG_TAG:Ljava/lang/String;

.field public static final PARAM_ID_BEARER_DATA:I = 0x8

.field public static final PARAM_ID_BEARER_REPLY_OPTION:I = 0x6

.field public static final PARAM_ID_ORIGINATING_ADDRESS:I = 0x2

.field public static final PARAM_ID_SERVICE_CATEGORY:I = 0x1

.field public static final PARAM_ID_TELESERVICE:I = 0x0

.field public static final SMS_MSG_TYPE_PP:I = 0x0

.field public static final TELESERVICE_WAP:I = 0x1004


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 10
    const-class v0, Lcom/sec/internal/ims/sms/SmsServiceModule;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/sms/CdmaSmsUtil;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isAdminMsg([B)Z
    .locals 7
    .param p0, "tPdu"    # [B

    .line 252
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    array-length v1, p0

    const/4 v2, 0x5

    if-ge v1, v2, :cond_0

    goto :goto_5

    .line 257
    :cond_0
    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 258
    .local v1, "baisIn":Ljava/io/ByteArrayInputStream;
    new-instance v2, Ljava/io/DataInputStream;

    invoke-direct {v2, v1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 261
    .local v2, "disIn":Ljava/io/DataInputStream;
    :try_start_0
    invoke-virtual {v2}, Ljava/io/DataInputStream;->readByte()B

    move-result v3

    .line 262
    .local v3, "msgType":I
    invoke-virtual {v2}, Ljava/io/DataInputStream;->readByte()B

    move-result v4

    .line 263
    .local v4, "paramId":I
    if-nez v3, :cond_1

    if-nez v4, :cond_1

    .line 264
    invoke-virtual {v2}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v5

    shl-int/lit8 v5, v5, 0x8

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v6
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/2addr v5, v6

    .line 265
    .local v5, "teleservice":I
    const/16 v6, 0x1004

    if-ne v5, v6, :cond_1

    .line 266
    const/4 v0, 0x1

    .line 273
    nop

    .line 274
    :try_start_1
    invoke-virtual {v2}, Ljava/io/DataInputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 278
    goto :goto_0

    .line 276
    :catch_0
    move-exception v6

    .line 277
    .local v6, "ex":Ljava/io/IOException;
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V

    .line 266
    .end local v6    # "ex":Ljava/io/IOException;
    :goto_0
    return v0

    .line 273
    .end local v3    # "msgType":I
    .end local v4    # "paramId":I
    .end local v5    # "teleservice":I
    :cond_1
    nop

    .line 274
    :try_start_2
    invoke-virtual {v2}, Ljava/io/DataInputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_1

    .line 272
    :catchall_0
    move-exception v0

    goto :goto_3

    .line 269
    :catch_1
    move-exception v3

    .line 270
    .local v3, "e":Ljava/io/IOException;
    :try_start_3
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 273
    .end local v3    # "e":Ljava/io/IOException;
    nop

    .line 274
    :try_start_4
    invoke-virtual {v2}, Ljava/io/DataInputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    .line 278
    :goto_1
    goto :goto_2

    .line 276
    :catch_2
    move-exception v3

    .line 277
    .local v3, "ex":Ljava/io/IOException;
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V

    .line 279
    .end local v3    # "ex":Ljava/io/IOException;
    nop

    .line 281
    :goto_2
    return v0

    .line 273
    :goto_3
    nop

    .line 274
    :try_start_5
    invoke-virtual {v2}, Ljava/io/DataInputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3

    .line 278
    goto :goto_4

    .line 276
    :catch_3
    move-exception v3

    .line 277
    .restart local v3    # "ex":Ljava/io/IOException;
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V

    .line 278
    .end local v3    # "ex":Ljava/io/IOException;
    :goto_4
    throw v0

    .line 253
    .end local v1    # "baisIn":Ljava/io/ByteArrayInputStream;
    .end local v2    # "disIn":Ljava/io/DataInputStream;
    :cond_2
    :goto_5
    sget-object v1, Lcom/sec/internal/ims/sms/CdmaSmsUtil;->LOG_TAG:Ljava/lang/String;

    const-string v2, "isAdminMsg() pdu is null or length is shortter than 5"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 254
    return v0
.end method

.method public static isValid3GPP2PDU([B)Z
    .locals 12
    .param p0, "tPdu"    # [B

    .line 30
    const/4 v0, 0x0

    if-eqz p0, :cond_10

    array-length v1, p0

    const/4 v2, 0x6

    if-ge v1, v2, :cond_0

    goto/16 :goto_11

    .line 35
    :cond_0
    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 36
    .local v1, "baisIn":Ljava/io/ByteArrayInputStream;
    new-instance v3, Ljava/io/DataInputStream;

    invoke-direct {v3, v1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 38
    .local v3, "disIn":Ljava/io/DataInputStream;
    const/4 v4, 0x0

    .line 41
    .local v4, "verifiedParamId":I
    :cond_1
    const/4 v5, 0x1

    :try_start_0
    invoke-virtual {v3}, Ljava/io/DataInputStream;->available()I

    move-result v6

    if-lez v6, :cond_e

    .line 43
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readByte()B

    move-result v6

    .line 44
    .local v6, "paramId":I
    invoke-virtual {v3}, Ljava/io/DataInputStream;->available()I

    move-result v7

    if-gtz v7, :cond_2

    .line 45
    sget-object v2, Lcom/sec/internal/ims/sms/CdmaSmsUtil;->LOG_TAG:Ljava/lang/String;

    const-string v7, "isValid3GPP2PDU() no data after paramId"

    invoke-static {v2, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_e
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 46
    nop

    .line 121
    nop

    .line 122
    :try_start_1
    invoke-virtual {v3}, Ljava/io/DataInputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 126
    goto :goto_0

    .line 124
    :catch_0
    move-exception v2

    .line 125
    .local v2, "ex":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 46
    .end local v2    # "ex":Ljava/io/IOException;
    :goto_0
    return v0

    .line 48
    :cond_2
    :try_start_2
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readByte()B

    move-result v7

    and-int/lit16 v7, v7, 0xff

    .line 50
    .local v7, "len":I
    const-wide/16 v8, 0x0

    if-eqz v6, :cond_b

    if-eq v6, v5, :cond_9

    const/4 v10, 0x2

    if-eq v6, v10, :cond_7

    if-eq v6, v2, :cond_5

    const/16 v10, 0x8

    if-eq v6, v10, :cond_3

    .line 113
    sget-object v2, Lcom/sec/internal/ims/sms/CdmaSmsUtil;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "isValid3GPP2PDU() Invalid paramID ["

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, "]"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v2, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_e
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 114
    nop

    .line 121
    nop

    .line 122
    :try_start_3
    invoke-virtual {v3}, Ljava/io/DataInputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    .line 126
    goto :goto_1

    .line 124
    :catch_1
    move-exception v2

    .line 125
    .restart local v2    # "ex":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 114
    .end local v2    # "ex":Ljava/io/IOException;
    :goto_1
    return v0

    .line 102
    :cond_3
    :try_start_4
    invoke-virtual {v3}, Ljava/io/DataInputStream;->available()I

    move-result v10

    if-ge v10, v7, :cond_4

    .line 103
    sget-object v2, Lcom/sec/internal/ims/sms/CdmaSmsUtil;->LOG_TAG:Ljava/lang/String;

    const-string v8, "isValid3GPP2PDU() wrong after PARAM_ID_BEARER_DATA"

    invoke-static {v2, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_e
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 104
    nop

    .line 121
    nop

    .line 122
    :try_start_5
    invoke-virtual {v3}, Ljava/io/DataInputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_2

    .line 126
    goto :goto_2

    .line 124
    :catch_2
    move-exception v2

    .line 125
    .restart local v2    # "ex":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 104
    .end local v2    # "ex":Ljava/io/IOException;
    :goto_2
    return v0

    .line 106
    :cond_4
    or-int/lit8 v4, v4, 0x8

    .line 107
    int-to-long v10, v7

    :try_start_6
    invoke-virtual {v3, v10, v11}, Ljava/io/DataInputStream;->skip(J)J

    move-result-wide v10
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_e
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 108
    .local v10, "skipCount":J
    cmp-long v5, v10, v8

    if-gez v5, :cond_1

    .line 109
    nop

    .line 121
    nop

    .line 122
    :try_start_7
    invoke-virtual {v3}, Ljava/io/DataInputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_3

    .line 126
    goto :goto_3

    .line 124
    :catch_3
    move-exception v2

    .line 125
    .restart local v2    # "ex":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 109
    .end local v2    # "ex":Ljava/io/IOException;
    :goto_3
    return v0

    .line 91
    .end local v10    # "skipCount":J
    :cond_5
    :try_start_8
    invoke-virtual {v3}, Ljava/io/DataInputStream;->available()I

    move-result v10

    if-ge v10, v7, :cond_6

    .line 92
    sget-object v2, Lcom/sec/internal/ims/sms/CdmaSmsUtil;->LOG_TAG:Ljava/lang/String;

    const-string v8, "isValid3GPP2PDU() wrong after PARAM_ID_BEARER_REPLY_OPTION"

    invoke-static {v2, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_e
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 94
    nop

    .line 121
    nop

    .line 122
    :try_start_9
    invoke-virtual {v3}, Ljava/io/DataInputStream;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_4

    .line 126
    goto :goto_4

    .line 124
    :catch_4
    move-exception v2

    .line 125
    .restart local v2    # "ex":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 94
    .end local v2    # "ex":Ljava/io/IOException;
    :goto_4
    return v0

    .line 96
    :cond_6
    int-to-long v10, v7

    :try_start_a
    invoke-virtual {v3, v10, v11}, Ljava/io/DataInputStream;->skip(J)J

    move-result-wide v10
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_e
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    .line 97
    .local v10, "length":J
    cmp-long v5, v10, v8

    if-gez v5, :cond_1

    .line 98
    nop

    .line 121
    nop

    .line 122
    :try_start_b
    invoke-virtual {v3}, Ljava/io/DataInputStream;->close()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_5

    .line 126
    goto :goto_5

    .line 124
    :catch_5
    move-exception v2

    .line 125
    .restart local v2    # "ex":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 98
    .end local v2    # "ex":Ljava/io/IOException;
    :goto_5
    return v0

    .line 79
    .end local v10    # "length":J
    :cond_7
    :try_start_c
    invoke-virtual {v3}, Ljava/io/DataInputStream;->available()I

    move-result v10

    if-ge v10, v7, :cond_8

    .line 80
    sget-object v2, Lcom/sec/internal/ims/sms/CdmaSmsUtil;->LOG_TAG:Ljava/lang/String;

    const-string v8, "isValid3GPP2PDU() wrong after PARAM_ID_ORIGINATING_ADDRESS"

    invoke-static {v2, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_e
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    .line 82
    nop

    .line 121
    nop

    .line 122
    :try_start_d
    invoke-virtual {v3}, Ljava/io/DataInputStream;->close()V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_6

    .line 126
    goto :goto_6

    .line 124
    :catch_6
    move-exception v2

    .line 125
    .restart local v2    # "ex":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 82
    .end local v2    # "ex":Ljava/io/IOException;
    :goto_6
    return v0

    .line 84
    :cond_8
    or-int/lit8 v4, v4, 0x2

    .line 85
    int-to-long v10, v7

    :try_start_e
    invoke-virtual {v3, v10, v11}, Ljava/io/DataInputStream;->skip(J)J

    move-result-wide v10
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_e
    .catchall {:try_start_e .. :try_end_e} :catchall_0

    .line 86
    .local v10, "skipCount":J
    cmp-long v5, v10, v8

    if-gez v5, :cond_1

    .line 87
    nop

    .line 121
    nop

    .line 122
    :try_start_f
    invoke-virtual {v3}, Ljava/io/DataInputStream;->close()V
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_f} :catch_7

    .line 126
    goto :goto_7

    .line 124
    :catch_7
    move-exception v2

    .line 125
    .restart local v2    # "ex":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 87
    .end local v2    # "ex":Ljava/io/IOException;
    :goto_7
    return v0

    .line 68
    .end local v10    # "skipCount":J
    :cond_9
    :try_start_10
    invoke-virtual {v3}, Ljava/io/DataInputStream;->available()I

    move-result v10

    if-ge v10, v7, :cond_a

    .line 69
    sget-object v2, Lcom/sec/internal/ims/sms/CdmaSmsUtil;->LOG_TAG:Ljava/lang/String;

    const-string v8, "isValid3GPP2PDU() wrong after PARAM_ID_SERVICE_CATEGORY"

    invoke-static {v2, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_10} :catch_e
    .catchall {:try_start_10 .. :try_end_10} :catchall_0

    .line 71
    nop

    .line 121
    nop

    .line 122
    :try_start_11
    invoke-virtual {v3}, Ljava/io/DataInputStream;->close()V
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_11} :catch_8

    .line 126
    goto :goto_8

    .line 124
    :catch_8
    move-exception v2

    .line 125
    .restart local v2    # "ex":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 71
    .end local v2    # "ex":Ljava/io/IOException;
    :goto_8
    return v0

    .line 73
    :cond_a
    int-to-long v10, v7

    :try_start_12
    invoke-virtual {v3, v10, v11}, Ljava/io/DataInputStream;->skip(J)J

    move-result-wide v10
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_12} :catch_e
    .catchall {:try_start_12 .. :try_end_12} :catchall_0

    .line 74
    .restart local v10    # "skipCount":J
    cmp-long v5, v10, v8

    if-gez v5, :cond_1

    .line 75
    nop

    .line 121
    nop

    .line 122
    :try_start_13
    invoke-virtual {v3}, Ljava/io/DataInputStream;->close()V
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_13} :catch_9

    .line 126
    goto :goto_9

    .line 124
    :catch_9
    move-exception v2

    .line 125
    .restart local v2    # "ex":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 75
    .end local v2    # "ex":Ljava/io/IOException;
    :goto_9
    return v0

    .line 52
    .end local v10    # "skipCount":J
    :cond_b
    :try_start_14
    invoke-virtual {v3}, Ljava/io/DataInputStream;->available()I

    move-result v10
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_14} :catch_e
    .catchall {:try_start_14 .. :try_end_14} :catchall_0

    const-string v11, "isValid3GPP2PDU() wrong after PARAM_ID_TELESERVICE"

    if-gtz v10, :cond_c

    .line 53
    :try_start_15
    sget-object v2, Lcom/sec/internal/ims/sms/CdmaSmsUtil;->LOG_TAG:Ljava/lang/String;

    invoke-static {v2, v11}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_15} :catch_e
    .catchall {:try_start_15 .. :try_end_15} :catchall_0

    .line 54
    nop

    .line 121
    nop

    .line 122
    :try_start_16
    invoke-virtual {v3}, Ljava/io/DataInputStream;->close()V
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_16} :catch_a

    .line 126
    goto :goto_a

    .line 124
    :catch_a
    move-exception v2

    .line 125
    .restart local v2    # "ex":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 54
    .end local v2    # "ex":Ljava/io/IOException;
    :goto_a
    return v0

    .line 56
    :cond_c
    :try_start_17
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readByte()B

    move-result v10

    and-int/lit16 v7, v10, 0xff

    .line 57
    invoke-virtual {v3}, Ljava/io/DataInputStream;->available()I

    move-result v10

    if-gt v10, v7, :cond_d

    .line 58
    sget-object v2, Lcom/sec/internal/ims/sms/CdmaSmsUtil;->LOG_TAG:Ljava/lang/String;

    invoke-static {v2, v11}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_17} :catch_e
    .catchall {:try_start_17 .. :try_end_17} :catchall_0

    .line 59
    nop

    .line 121
    nop

    .line 122
    :try_start_18
    invoke-virtual {v3}, Ljava/io/DataInputStream;->close()V
    :try_end_18
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_18} :catch_b

    .line 126
    goto :goto_b

    .line 124
    :catch_b
    move-exception v2

    .line 125
    .restart local v2    # "ex":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 59
    .end local v2    # "ex":Ljava/io/IOException;
    :goto_b
    return v0

    .line 61
    :cond_d
    or-int/lit8 v4, v4, 0x1

    .line 62
    int-to-long v10, v7

    :try_start_19
    invoke-virtual {v3, v10, v11}, Ljava/io/DataInputStream;->skip(J)J

    move-result-wide v10
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_19 .. :try_end_19} :catch_e
    .catchall {:try_start_19 .. :try_end_19} :catchall_0

    .line 63
    .restart local v10    # "skipCount":J
    cmp-long v5, v10, v8

    if-gez v5, :cond_1

    .line 64
    nop

    .line 121
    nop

    .line 122
    :try_start_1a
    invoke-virtual {v3}, Ljava/io/DataInputStream;->close()V
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_1a .. :try_end_1a} :catch_c

    .line 126
    goto :goto_c

    .line 124
    :catch_c
    move-exception v2

    .line 125
    .restart local v2    # "ex":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 64
    .end local v2    # "ex":Ljava/io/IOException;
    :goto_c
    return v0

    .line 121
    .end local v6    # "paramId":I
    .end local v7    # "len":I
    .end local v10    # "skipCount":J
    :cond_e
    nop

    .line 122
    :try_start_1b
    invoke-virtual {v3}, Ljava/io/DataInputStream;->close()V
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_1b .. :try_end_1b} :catch_d

    .line 126
    :goto_d
    goto :goto_e

    .line 124
    :catch_d
    move-exception v2

    .line 125
    .restart local v2    # "ex":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 127
    .end local v2    # "ex":Ljava/io/IOException;
    goto :goto_e

    .line 120
    :catchall_0
    move-exception v0

    goto :goto_f

    .line 117
    :catch_e
    move-exception v2

    .line 118
    .local v2, "e":Ljava/io/IOException;
    :try_start_1c
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_0

    .line 121
    .end local v2    # "e":Ljava/io/IOException;
    nop

    .line 122
    :try_start_1d
    invoke-virtual {v3}, Ljava/io/DataInputStream;->close()V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_1d .. :try_end_1d} :catch_d

    goto :goto_d

    .line 128
    :goto_e
    const/16 v2, 0xb

    if-ne v4, v2, :cond_f

    .line 129
    return v5

    .line 131
    :cond_f
    sget-object v2, Lcom/sec/internal/ims/sms/CdmaSmsUtil;->LOG_TAG:Ljava/lang/String;

    const-string v5, "isValid3GPP2PDU() PDU doesn\'t have mandatory paramId"

    invoke-static {v2, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    return v0

    .line 121
    :goto_f
    nop

    .line 122
    :try_start_1e
    invoke-virtual {v3}, Ljava/io/DataInputStream;->close()V
    :try_end_1e
    .catch Ljava/io/IOException; {:try_start_1e .. :try_end_1e} :catch_f

    .line 126
    goto :goto_10

    .line 124
    :catch_f
    move-exception v2

    .line 125
    .local v2, "ex":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 126
    .end local v2    # "ex":Ljava/io/IOException;
    :goto_10
    throw v0

    .line 31
    .end local v1    # "baisIn":Ljava/io/ByteArrayInputStream;
    .end local v3    # "disIn":Ljava/io/DataInputStream;
    .end local v4    # "verifiedParamId":I
    :cond_10
    :goto_11
    sget-object v1, Lcom/sec/internal/ims/sms/CdmaSmsUtil;->LOG_TAG:Ljava/lang/String;

    const-string v2, "isValid3GPP2PDU() pdu is null or length is shortter than 6"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 32
    return v0
.end method
