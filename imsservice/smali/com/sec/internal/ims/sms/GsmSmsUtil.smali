.class public Lcom/sec/internal/ims/sms/GsmSmsUtil;
.super Ljava/lang/Object;
.source "GsmSmsUtil.java"


# static fields
.field public static final BIT_TP_DCS_CLASS2_SIM_MSG:I = 0x2

.field public static final BIT_TP_PID_SIM_DATA_DOWNLOAD:I = 0x3f

.field public static final CONTENT_TYPE_3GPP:Ljava/lang/String; = "application/vnd.3gpp.sms"

.field private static final IPC_ERR_MEM_CAP_EXCEED:I = 0x8016

.field private static final IPC_ERR_SMS_ME_FULL:I = 0x8080

.field private static final IPC_ERR_SMS_SIM_FULL:I = 0x8081

.field private static final LOG_TAG:Ljava/lang/String;

.field public static final MAX_DATA_LEN:I = 0xff

.field private static final NANP_LENGTH:I = 0xa

.field public static final RIL_CODE_RP_ERROR:I = 0x8000

.field public static final RIL_CODE_SMS_OK_:I = 0x0

.field public static final RP_ACK_N_MS:I = 0x3

.field public static final RP_DATA_MS_N:I = 0x0

.field public static final RP_DATA_N_MS:I = 0x1

.field public static final RP_ERROR_N_MS:I = 0x5

.field public static final RP_ERR_INVALID_MSG:I = 0x5f

.field public static final RP_SMMA:I = 0x6

.field public static final TP_PID_SIM_DATA_DOWNLOAD:I = 0x7f


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 17
    const-class v0, Lcom/sec/internal/ims/sms/SmsServiceModule;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/sms/GsmSmsUtil;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static get3gppPduFromTpdu([BILjava/lang/String;Ljava/lang/String;)[B
    .locals 15
    .param p0, "tPdu"    # [B
    .param p1, "msgRef"    # I
    .param p2, "smsc"    # Ljava/lang/String;
    .param p3, "rpOA"    # Ljava/lang/String;

    .line 48
    move-object v1, p0

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    const/16 v2, 0xff

    invoke-direct {v0, v2}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    move-object v2, v0

    .line 49
    .local v2, "baosOut":Ljava/io/ByteArrayOutputStream;
    new-instance v0, Ljava/io/DataOutputStream;

    invoke-direct {v0, v2}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    move-object v3, v0

    .line 50
    .local v3, "dosOut":Ljava/io/DataOutputStream;
    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-direct {v0, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    move-object v4, v0

    .line 51
    .local v4, "baisIn":Ljava/io/ByteArrayInputStream;
    new-instance v0, Ljava/io/DataInputStream;

    invoke-direct {v0, v4}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    move-object v5, v0

    .line 54
    .local v5, "disIn":Ljava/io/DataInputStream;
    const/4 v0, 0x0

    :try_start_0
    aget-byte v6, v1, v0

    .line 55
    .local v6, "scaLen":B
    add-int/lit8 v7, v6, 0x1

    new-array v7, v7, [B

    .line 57
    .local v7, "homeSMSC":[B
    invoke-virtual {v5, v7}, Ljava/io/DataInputStream;->read([B)I

    move-result v8

    .line 58
    .local v8, "len":I
    array-length v9, v7

    if-lt v8, v9, :cond_4

    .line 62
    array-length v9, v1

    add-int/lit8 v10, v6, 0x1

    sub-int/2addr v9, v10

    new-array v9, v9, [B

    .line 64
    .local v9, "pdu":[B
    invoke-virtual {v5, v9}, Ljava/io/DataInputStream;->read([B)I

    move-result v10

    .line 65
    .local v10, "readCount":I
    if-ltz v10, :cond_3

    .line 69
    array-length v11, v9

    int-to-byte v11, v11

    .line 70
    .local v11, "tpdu_len":B
    invoke-virtual {v3, v0}, Ljava/io/DataOutputStream;->write(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 71
    move/from16 v12, p1

    :try_start_1
    invoke-virtual {v3, v12}, Ljava/io/DataOutputStream;->write(I)V

    .line 73
    invoke-static/range {p3 .. p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_0

    .line 74
    invoke-virtual {v3, v0}, Ljava/io/DataOutputStream;->write(I)V

    goto :goto_0

    .line 76
    :cond_0
    invoke-static/range {p3 .. p3}, Landroid/telephony/PhoneNumberUtils;->numberToCalledPartyBCD(Ljava/lang/String;)[B

    move-result-object v0

    .line 77
    .local v0, "rp_oa":[B
    if-eqz v0, :cond_2

    .line 80
    array-length v13, v0

    invoke-virtual {v3, v13}, Ljava/io/DataOutputStream;->write(I)V

    .line 81
    invoke-virtual {v3, v0}, Ljava/io/DataOutputStream;->write([B)V

    .line 84
    .end local v0    # "rp_oa":[B
    :goto_0
    invoke-static/range {p2 .. p2}, Landroid/telephony/PhoneNumberUtils;->numberToCalledPartyBCD(Ljava/lang/String;)[B

    move-result-object v0

    .line 85
    .local v0, "bcdSmsc":[B
    if-eqz v0, :cond_1

    .line 88
    array-length v13, v0

    invoke-virtual {v3, v13}, Ljava/io/DataOutputStream;->write(I)V

    .line 89
    invoke-virtual {v3, v0}, Ljava/io/DataOutputStream;->write([B)V

    .line 90
    invoke-virtual {v3, v11}, Ljava/io/DataOutputStream;->write(I)V

    .line 91
    invoke-virtual {v3, v9}, Ljava/io/DataOutputStream;->write([B)V

    .line 93
    invoke-virtual {v5}, Ljava/io/DataInputStream;->close()V

    .line 94
    invoke-virtual {v3}, Ljava/io/DataOutputStream;->close()V

    .line 96
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v13

    return-object v13

    .line 86
    :cond_1
    new-instance v13, Ljava/lang/RuntimeException;

    const-string/jumbo v14, "smsc is null"

    invoke-direct {v13, v14}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .end local v2    # "baosOut":Ljava/io/ByteArrayOutputStream;
    .end local v3    # "dosOut":Ljava/io/DataOutputStream;
    .end local v4    # "baisIn":Ljava/io/ByteArrayInputStream;
    .end local v5    # "disIn":Ljava/io/DataInputStream;
    .end local p0    # "tPdu":[B
    .end local p1    # "msgRef":I
    .end local p2    # "smsc":Ljava/lang/String;
    .end local p3    # "rpOA":Ljava/lang/String;
    throw v13

    .line 78
    .local v0, "rp_oa":[B
    .restart local v2    # "baosOut":Ljava/io/ByteArrayOutputStream;
    .restart local v3    # "dosOut":Ljava/io/DataOutputStream;
    .restart local v4    # "baisIn":Ljava/io/ByteArrayInputStream;
    .restart local v5    # "disIn":Ljava/io/DataInputStream;
    .restart local p0    # "tPdu":[B
    .restart local p1    # "msgRef":I
    .restart local p2    # "smsc":Ljava/lang/String;
    .restart local p3    # "rpOA":Ljava/lang/String;
    :cond_2
    new-instance v13, Ljava/lang/RuntimeException;

    const-string/jumbo v14, "rp_oa is null"

    invoke-direct {v13, v14}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .end local v2    # "baosOut":Ljava/io/ByteArrayOutputStream;
    .end local v3    # "dosOut":Ljava/io/DataOutputStream;
    .end local v4    # "baisIn":Ljava/io/ByteArrayInputStream;
    .end local v5    # "disIn":Ljava/io/DataInputStream;
    .end local p0    # "tPdu":[B
    .end local p1    # "msgRef":I
    .end local p2    # "smsc":Ljava/lang/String;
    .end local p3    # "rpOA":Ljava/lang/String;
    throw v13

    .line 66
    .end local v0    # "rp_oa":[B
    .end local v11    # "tpdu_len":B
    .restart local v2    # "baosOut":Ljava/io/ByteArrayOutputStream;
    .restart local v3    # "dosOut":Ljava/io/DataOutputStream;
    .restart local v4    # "baisIn":Ljava/io/ByteArrayInputStream;
    .restart local v5    # "disIn":Ljava/io/DataInputStream;
    .restart local p0    # "tPdu":[B
    .restart local p1    # "msgRef":I
    .restart local p2    # "smsc":Ljava/lang/String;
    .restart local p3    # "rpOA":Ljava/lang/String;
    :cond_3
    move/from16 v12, p1

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v11, "Exception : Fail to Read TPDU from PDU"

    invoke-direct {v0, v11}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .end local v2    # "baosOut":Ljava/io/ByteArrayOutputStream;
    .end local v3    # "dosOut":Ljava/io/DataOutputStream;
    .end local v4    # "baisIn":Ljava/io/ByteArrayInputStream;
    .end local v5    # "disIn":Ljava/io/DataInputStream;
    .end local p0    # "tPdu":[B
    .end local p1    # "msgRef":I
    .end local p2    # "smsc":Ljava/lang/String;
    .end local p3    # "rpOA":Ljava/lang/String;
    throw v0

    .line 59
    .end local v9    # "pdu":[B
    .end local v10    # "readCount":I
    .restart local v2    # "baosOut":Ljava/io/ByteArrayOutputStream;
    .restart local v3    # "dosOut":Ljava/io/DataOutputStream;
    .restart local v4    # "baisIn":Ljava/io/ByteArrayInputStream;
    .restart local v5    # "disIn":Ljava/io/DataInputStream;
    .restart local p0    # "tPdu":[B
    .restart local p1    # "msgRef":I
    .restart local p2    # "smsc":Ljava/lang/String;
    .restart local p3    # "rpOA":Ljava/lang/String;
    :cond_4
    move/from16 v12, p1

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v9, "Exception : Fail to Read Sca from PDU"

    invoke-direct {v0, v9}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .end local v2    # "baosOut":Ljava/io/ByteArrayOutputStream;
    .end local v3    # "dosOut":Ljava/io/DataOutputStream;
    .end local v4    # "baisIn":Ljava/io/ByteArrayInputStream;
    .end local v5    # "disIn":Ljava/io/DataInputStream;
    .end local p0    # "tPdu":[B
    .end local p1    # "msgRef":I
    .end local p2    # "smsc":Ljava/lang/String;
    .end local p3    # "rpOA":Ljava/lang/String;
    throw v0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 97
    .end local v6    # "scaLen":B
    .end local v7    # "homeSMSC":[B
    .end local v8    # "len":I
    .restart local v2    # "baosOut":Ljava/io/ByteArrayOutputStream;
    .restart local v3    # "dosOut":Ljava/io/DataOutputStream;
    .restart local v4    # "baisIn":Ljava/io/ByteArrayInputStream;
    .restart local v5    # "disIn":Ljava/io/DataInputStream;
    .restart local p0    # "tPdu":[B
    .restart local p1    # "msgRef":I
    .restart local p2    # "smsc":Ljava/lang/String;
    .restart local p3    # "rpOA":Ljava/lang/String;
    :catch_0
    move-exception v0

    goto :goto_1

    :catch_1
    move-exception v0

    move/from16 v12, p1

    :goto_1
    move-object v6, v0

    .line 99
    .local v6, "e":Ljava/io/IOException;
    :try_start_2
    invoke-virtual {v5}, Ljava/io/DataInputStream;->close()V

    .line 100
    invoke-virtual {v3}, Ljava/io/DataOutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    .line 103
    goto :goto_2

    .line 101
    :catch_2
    move-exception v0

    .line 102
    .local v0, "ex":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 104
    .end local v0    # "ex":Ljava/io/IOException;
    :goto_2
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V

    .line 105
    const/4 v0, 0x0

    return-object v0
.end method

.method public static get3gppRPError(Ljava/lang/String;[B)I
    .locals 3
    .param p0, "contentType"    # Ljava/lang/String;
    .param p1, "data"    # [B

    .line 128
    if-eqz p0, :cond_2

    const-string v0, "application/vnd.3gpp.sms"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    if-eqz p1, :cond_2

    array-length v0, p1

    const/4 v1, 0x4

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 133
    :cond_0
    const/4 v0, 0x5

    const/4 v1, 0x0

    aget-byte v2, p1, v1

    if-ne v0, v2, :cond_1

    .line 134
    const/4 v0, 0x3

    aget-byte v0, p1, v0

    and-int/lit8 v0, v0, 0x7f

    .line 135
    .local v0, "errorCode":I
    return v0

    .line 138
    .end local v0    # "errorCode":I
    :cond_1
    return v1

    .line 131
    :cond_2
    :goto_0
    const/4 v0, -0x1

    return v0
.end method

.method public static get3gppTpduFromPdu([B)[B
    .locals 13
    .param p0, "pdu"    # [B

    .line 172
    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x4

    if-ge v0, v2, :cond_0

    .line 173
    sget-object v0, Lcom/sec/internal/ims/sms/GsmSmsUtil;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Exception: PDU size is less than 4"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 174
    return-object v1

    .line 177
    :cond_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    const/16 v2, 0xff

    invoke-direct {v0, v2}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 178
    .local v0, "baosOut":Ljava/io/ByteArrayOutputStream;
    new-instance v2, Ljava/io/DataOutputStream;

    invoke-direct {v2, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 179
    .local v2, "dosOut":Ljava/io/DataOutputStream;
    new-instance v3, Ljava/io/ByteArrayInputStream;

    invoke-direct {v3, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 180
    .local v3, "baisIn":Ljava/io/ByteArrayInputStream;
    new-instance v4, Ljava/io/DataInputStream;

    invoke-direct {v4, v3}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 182
    .local v4, "disIn":Ljava/io/DataInputStream;
    const/4 v5, 0x0

    .line 184
    .local v5, "len":I
    const/4 v6, 0x3

    const/4 v7, 0x0

    aget-byte v8, p0, v7

    if-ne v6, v8, :cond_3

    .line 190
    :try_start_0
    invoke-virtual {v4}, Ljava/io/DataInputStream;->readByte()B

    move-result v6

    .line 191
    .local v6, "tmpByte":B
    invoke-virtual {v4}, Ljava/io/DataInputStream;->readByte()B

    move-result v7

    move v6, v7

    .line 192
    invoke-virtual {v4}, Ljava/io/DataInputStream;->readByte()B

    move-result v7

    move v6, v7

    .line 193
    invoke-virtual {v4}, Ljava/io/DataInputStream;->readByte()B

    move-result v7

    move v6, v7

    .line 194
    and-int/lit16 v5, v6, 0xff

    .line 195
    invoke-virtual {v4}, Ljava/io/DataInputStream;->available()I

    move-result v7

    if-ge v7, v5, :cond_1

    .line 196
    sget-object v7, Lcom/sec/internal/ims/sms/GsmSmsUtil;->LOG_TAG:Ljava/lang/String;

    const-string v8, "TPDU size is less than RP-User Data"

    invoke-static {v7, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 197
    nop

    .line 215
    nop

    .line 216
    :try_start_1
    invoke-virtual {v4}, Ljava/io/DataInputStream;->close()V

    .line 218
    nop

    .line 219
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 223
    goto :goto_0

    .line 221
    :catch_0
    move-exception v7

    .line 222
    .local v7, "ex":Ljava/io/IOException;
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V

    .line 197
    .end local v7    # "ex":Ljava/io/IOException;
    :goto_0
    return-object v1

    .line 200
    :cond_1
    :try_start_2
    new-array v7, v5, [B

    .line 202
    .local v7, "tb":[B
    invoke-virtual {v4, v7}, Ljava/io/DataInputStream;->read([B)I

    move-result v8

    .line 203
    .local v8, "length":I
    if-ltz v8, :cond_2

    .line 206
    invoke-virtual {v2, v7}, Ljava/io/DataOutputStream;->write([B)V

    .line 208
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 215
    nop

    .line 216
    :try_start_3
    invoke-virtual {v4}, Ljava/io/DataInputStream;->close()V

    .line 218
    nop

    .line 219
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    .line 223
    goto :goto_1

    .line 221
    :catch_1
    move-exception v9

    .line 222
    .local v9, "ex":Ljava/io/IOException;
    invoke-virtual {v9}, Ljava/io/IOException;->printStackTrace()V

    .line 208
    .end local v9    # "ex":Ljava/io/IOException;
    :goto_1
    return-object v1

    .line 204
    :cond_2
    :try_start_4
    new-instance v9, Ljava/lang/RuntimeException;

    const-string v10, "Fail to read TPDU from PDU"

    invoke-direct {v9, v10}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .end local v0    # "baosOut":Ljava/io/ByteArrayOutputStream;
    .end local v2    # "dosOut":Ljava/io/DataOutputStream;
    .end local v3    # "baisIn":Ljava/io/ByteArrayInputStream;
    .end local v4    # "disIn":Ljava/io/DataInputStream;
    .end local v5    # "len":I
    .end local p0    # "pdu":[B
    throw v9
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 214
    .end local v6    # "tmpByte":B
    .end local v7    # "tb":[B
    .end local v8    # "length":I
    .restart local v0    # "baosOut":Ljava/io/ByteArrayOutputStream;
    .restart local v2    # "dosOut":Ljava/io/DataOutputStream;
    .restart local v3    # "baisIn":Ljava/io/ByteArrayInputStream;
    .restart local v4    # "disIn":Ljava/io/DataInputStream;
    .restart local v5    # "len":I
    .restart local p0    # "pdu":[B
    :catchall_0
    move-exception v1

    goto :goto_4

    .line 211
    :catch_2
    move-exception v6

    .line 212
    .local v6, "e":Ljava/io/IOException;
    :try_start_5
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 215
    .end local v6    # "e":Ljava/io/IOException;
    nop

    .line 216
    :try_start_6
    invoke-virtual {v4}, Ljava/io/DataInputStream;->close()V

    .line 218
    nop

    .line 219
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_3

    .line 223
    :goto_2
    goto :goto_3

    .line 221
    :catch_3
    move-exception v6

    .line 222
    .local v6, "ex":Ljava/io/IOException;
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V

    .line 224
    .end local v6    # "ex":Ljava/io/IOException;
    goto :goto_3

    .line 209
    :catch_4
    move-exception v6

    .line 210
    .local v6, "e":Ljava/lang/RuntimeException;
    :try_start_7
    invoke-virtual {v6}, Ljava/lang/RuntimeException;->printStackTrace()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 215
    .end local v6    # "e":Ljava/lang/RuntimeException;
    nop

    .line 216
    :try_start_8
    invoke-virtual {v4}, Ljava/io/DataInputStream;->close()V

    .line 218
    nop

    .line 219
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_3

    goto :goto_2

    .line 223
    :goto_3
    goto/16 :goto_17

    .line 215
    :goto_4
    nop

    .line 216
    :try_start_9
    invoke-virtual {v4}, Ljava/io/DataInputStream;->close()V

    .line 218
    nop

    .line 219
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_5

    .line 223
    goto :goto_5

    .line 221
    :catch_5
    move-exception v6

    .line 222
    .local v6, "ex":Ljava/io/IOException;
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V

    .line 223
    .end local v6    # "ex":Ljava/io/IOException;
    :goto_5
    throw v1

    .line 225
    :cond_3
    aget-byte v6, p0, v7

    const/4 v8, 0x1

    if-ne v8, v6, :cond_c

    .line 236
    :try_start_a
    invoke-virtual {v4}, Ljava/io/DataInputStream;->readByte()B

    move-result v6

    .line 237
    .local v6, "tmpByte":B
    invoke-virtual {v4}, Ljava/io/DataInputStream;->readByte()B

    move-result v9

    move v6, v9

    .line 238
    invoke-virtual {v4}, Ljava/io/DataInputStream;->readByte()B

    move-result v9

    move v6, v9

    .line 239
    and-int/lit16 v5, v6, 0xff

    .line 240
    invoke-virtual {v4}, Ljava/io/DataInputStream;->available()I

    move-result v9

    if-ge v9, v5, :cond_4

    .line 241
    sget-object v7, Lcom/sec/internal/ims/sms/GsmSmsUtil;->LOG_TAG:Ljava/lang/String;

    const-string v8, "RPDU size is wrong. less than RP-OA len"

    invoke-static {v7, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_a} :catch_e
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_c
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    .line 242
    nop

    .line 294
    nop

    .line 295
    :try_start_b
    invoke-virtual {v4}, Ljava/io/DataInputStream;->close()V

    .line 297
    nop

    .line 298
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->close()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_6

    .line 302
    goto :goto_6

    .line 300
    :catch_6
    move-exception v7

    .line 301
    .local v7, "ex":Ljava/io/IOException;
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V

    .line 242
    .end local v7    # "ex":Ljava/io/IOException;
    :goto_6
    return-object v1

    .line 245
    :cond_4
    add-int/lit8 v9, v5, 0x1

    :try_start_c
    new-array v9, v9, [B

    .line 246
    .local v9, "ori_addr":[B
    invoke-virtual {v4, v9, v8, v6}, Ljava/io/DataInputStream;->read([BII)I

    move-result v8

    .line 247
    .local v8, "readCount":I
    if-gez v8, :cond_5

    .line 248
    sget-object v7, Lcom/sec/internal/ims/sms/GsmSmsUtil;->LOG_TAG:Ljava/lang/String;

    const-string v10, "fail to read ori_addr"

    invoke-static {v7, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_c} :catch_e
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_c
    .catchall {:try_start_c .. :try_end_c} :catchall_1

    .line 249
    nop

    .line 294
    nop

    .line 295
    :try_start_d
    invoke-virtual {v4}, Ljava/io/DataInputStream;->close()V

    .line 297
    nop

    .line 298
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->close()V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_7

    .line 302
    goto :goto_7

    .line 300
    :catch_7
    move-exception v7

    .line 301
    .restart local v7    # "ex":Ljava/io/IOException;
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V

    .line 249
    .end local v7    # "ex":Ljava/io/IOException;
    :goto_7
    return-object v1

    .line 252
    :cond_5
    :try_start_e
    aput-byte v6, v9, v7

    .line 253
    invoke-virtual {v4}, Ljava/io/DataInputStream;->available()I

    move-result v7

    if-lez v7, :cond_b

    .line 257
    invoke-virtual {v4}, Ljava/io/DataInputStream;->readByte()B

    move-result v7

    move v6, v7

    .line 258
    and-int/lit16 v5, v6, 0xff

    .line 259
    if-lez v5, :cond_7

    .line 260
    invoke-virtual {v4}, Ljava/io/DataInputStream;->available()I

    move-result v7

    if-ge v7, v5, :cond_6

    .line 261
    sget-object v7, Lcom/sec/internal/ims/sms/GsmSmsUtil;->LOG_TAG:Ljava/lang/String;

    const-string v10, "RPDU size is wrong. less than RP-DA len"

    invoke-static {v7, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_e
    .catch Ljava/lang/RuntimeException; {:try_start_e .. :try_end_e} :catch_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_c
    .catchall {:try_start_e .. :try_end_e} :catchall_1

    .line 262
    nop

    .line 294
    nop

    .line 295
    :try_start_f
    invoke-virtual {v4}, Ljava/io/DataInputStream;->close()V

    .line 297
    nop

    .line 298
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->close()V
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_f} :catch_8

    .line 302
    goto :goto_8

    .line 300
    :catch_8
    move-exception v7

    .line 301
    .restart local v7    # "ex":Ljava/io/IOException;
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V

    .line 262
    .end local v7    # "ex":Ljava/io/IOException;
    :goto_8
    return-object v1

    .line 264
    :cond_6
    :try_start_10
    invoke-virtual {v4, v5}, Ljava/io/DataInputStream;->skipBytes(I)I

    .line 267
    :cond_7
    invoke-virtual {v4}, Ljava/io/DataInputStream;->available()I

    move-result v7

    if-gtz v7, :cond_8

    .line 268
    sget-object v7, Lcom/sec/internal/ims/sms/GsmSmsUtil;->LOG_TAG:Ljava/lang/String;

    const-string v10, "EOF RPDU. before reading RP-User Data Length"

    invoke-static {v7, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_10
    .catch Ljava/lang/RuntimeException; {:try_start_10 .. :try_end_10} :catch_e
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_10} :catch_c
    .catchall {:try_start_10 .. :try_end_10} :catchall_1

    .line 269
    nop

    .line 294
    nop

    .line 295
    :try_start_11
    invoke-virtual {v4}, Ljava/io/DataInputStream;->close()V

    .line 297
    nop

    .line 298
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->close()V
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_11} :catch_9

    .line 302
    goto :goto_9

    .line 300
    :catch_9
    move-exception v7

    .line 301
    .restart local v7    # "ex":Ljava/io/IOException;
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V

    .line 269
    .end local v7    # "ex":Ljava/io/IOException;
    :goto_9
    return-object v1

    .line 272
    :cond_8
    :try_start_12
    invoke-virtual {v4}, Ljava/io/DataInputStream;->readByte()B

    move-result v7

    move v6, v7

    .line 273
    and-int/lit16 v5, v6, 0xff

    .line 274
    invoke-virtual {v4}, Ljava/io/DataInputStream;->available()I

    move-result v7

    if-ge v7, v5, :cond_9

    .line 275
    sget-object v7, Lcom/sec/internal/ims/sms/GsmSmsUtil;->LOG_TAG:Ljava/lang/String;

    const-string v10, "TPDU size is less than RP-User Data Length"

    invoke-static {v7, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_12
    .catch Ljava/lang/RuntimeException; {:try_start_12 .. :try_end_12} :catch_e
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_12} :catch_c
    .catchall {:try_start_12 .. :try_end_12} :catchall_1

    .line 276
    nop

    .line 294
    nop

    .line 295
    :try_start_13
    invoke-virtual {v4}, Ljava/io/DataInputStream;->close()V

    .line 297
    nop

    .line 298
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->close()V
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_13} :catch_a

    .line 302
    goto :goto_a

    .line 300
    :catch_a
    move-exception v7

    .line 301
    .restart local v7    # "ex":Ljava/io/IOException;
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V

    .line 276
    .end local v7    # "ex":Ljava/io/IOException;
    :goto_a
    return-object v1

    .line 279
    :cond_9
    :try_start_14
    new-array v7, v5, [B

    .line 280
    .local v7, "tpdu":[B
    invoke-virtual {v4, v7}, Ljava/io/DataInputStream;->read([B)I

    move-result v10

    .line 281
    .local v10, "count":I
    if-ltz v10, :cond_a

    .line 284
    invoke-virtual {v2, v9}, Ljava/io/DataOutputStream;->write([B)V

    .line 285
    invoke-virtual {v2, v7}, Ljava/io/DataOutputStream;->write([B)V

    .line 287
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1
    :try_end_14
    .catch Ljava/lang/RuntimeException; {:try_start_14 .. :try_end_14} :catch_e
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_14} :catch_c
    .catchall {:try_start_14 .. :try_end_14} :catchall_1

    .line 294
    nop

    .line 295
    :try_start_15
    invoke-virtual {v4}, Ljava/io/DataInputStream;->close()V

    .line 297
    nop

    .line 298
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->close()V
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_15} :catch_b

    .line 302
    goto :goto_b

    .line 300
    :catch_b
    move-exception v11

    .line 301
    .local v11, "ex":Ljava/io/IOException;
    invoke-virtual {v11}, Ljava/io/IOException;->printStackTrace()V

    .line 287
    .end local v11    # "ex":Ljava/io/IOException;
    :goto_b
    return-object v1

    .line 282
    :cond_a
    :try_start_16
    new-instance v11, Ljava/lang/RuntimeException;

    const-string v12, "Exception : fail to read tpdu"

    invoke-direct {v11, v12}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .end local v0    # "baosOut":Ljava/io/ByteArrayOutputStream;
    .end local v2    # "dosOut":Ljava/io/DataOutputStream;
    .end local v3    # "baisIn":Ljava/io/ByteArrayInputStream;
    .end local v4    # "disIn":Ljava/io/DataInputStream;
    .end local v5    # "len":I
    .end local p0    # "pdu":[B
    throw v11

    .line 254
    .end local v7    # "tpdu":[B
    .end local v10    # "count":I
    .restart local v0    # "baosOut":Ljava/io/ByteArrayOutputStream;
    .restart local v2    # "dosOut":Ljava/io/DataOutputStream;
    .restart local v3    # "baisIn":Ljava/io/ByteArrayInputStream;
    .restart local v4    # "disIn":Ljava/io/DataInputStream;
    .restart local v5    # "len":I
    .restart local p0    # "pdu":[B
    :cond_b
    new-instance v7, Ljava/lang/RuntimeException;

    const-string v10, "EOF RPDU. before reading RP-DA len"

    invoke-direct {v7, v10}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .end local v0    # "baosOut":Ljava/io/ByteArrayOutputStream;
    .end local v2    # "dosOut":Ljava/io/DataOutputStream;
    .end local v3    # "baisIn":Ljava/io/ByteArrayInputStream;
    .end local v4    # "disIn":Ljava/io/DataInputStream;
    .end local v5    # "len":I
    .end local p0    # "pdu":[B
    throw v7
    :try_end_16
    .catch Ljava/lang/RuntimeException; {:try_start_16 .. :try_end_16} :catch_e
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_16} :catch_c
    .catchall {:try_start_16 .. :try_end_16} :catchall_1

    .line 293
    .end local v6    # "tmpByte":B
    .end local v8    # "readCount":I
    .end local v9    # "ori_addr":[B
    .restart local v0    # "baosOut":Ljava/io/ByteArrayOutputStream;
    .restart local v2    # "dosOut":Ljava/io/DataOutputStream;
    .restart local v3    # "baisIn":Ljava/io/ByteArrayInputStream;
    .restart local v4    # "disIn":Ljava/io/DataInputStream;
    .restart local v5    # "len":I
    .restart local p0    # "pdu":[B
    :catchall_1
    move-exception v1

    goto :goto_e

    .line 290
    :catch_c
    move-exception v6

    .line 291
    .local v6, "e":Ljava/io/IOException;
    :try_start_17
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_1

    .line 294
    .end local v6    # "e":Ljava/io/IOException;
    nop

    .line 295
    :try_start_18
    invoke-virtual {v4}, Ljava/io/DataInputStream;->close()V

    .line 297
    nop

    .line 298
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->close()V
    :try_end_18
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_18} :catch_d

    .line 302
    :goto_c
    goto :goto_d

    .line 300
    :catch_d
    move-exception v6

    .line 301
    .local v6, "ex":Ljava/io/IOException;
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V

    .line 303
    .end local v6    # "ex":Ljava/io/IOException;
    goto :goto_d

    .line 288
    :catch_e
    move-exception v6

    .line 289
    .local v6, "e":Ljava/lang/RuntimeException;
    :try_start_19
    invoke-virtual {v6}, Ljava/lang/RuntimeException;->printStackTrace()V
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_1

    .line 294
    .end local v6    # "e":Ljava/lang/RuntimeException;
    nop

    .line 295
    :try_start_1a
    invoke-virtual {v4}, Ljava/io/DataInputStream;->close()V

    .line 297
    nop

    .line 298
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->close()V
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_1a .. :try_end_1a} :catch_d

    goto :goto_c

    .line 302
    :goto_d
    goto/16 :goto_17

    .line 294
    :goto_e
    nop

    .line 295
    :try_start_1b
    invoke-virtual {v4}, Ljava/io/DataInputStream;->close()V

    .line 297
    nop

    .line 298
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->close()V
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_1b .. :try_end_1b} :catch_f

    .line 302
    goto :goto_f

    .line 300
    :catch_f
    move-exception v6

    .line 301
    .local v6, "ex":Ljava/io/IOException;
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V

    .line 302
    .end local v6    # "ex":Ljava/io/IOException;
    :goto_f
    throw v1

    .line 304
    :cond_c
    const/4 v6, 0x5

    aget-byte v7, p0, v7

    if-ne v6, v7, :cond_11

    .line 308
    :try_start_1c
    invoke-virtual {v4}, Ljava/io/DataInputStream;->readByte()B

    move-result v6

    .line 309
    .local v6, "tmpByte":B
    invoke-virtual {v4}, Ljava/io/DataInputStream;->readByte()B

    move-result v7

    move v6, v7

    .line 310
    invoke-virtual {v4}, Ljava/io/DataInputStream;->readByte()B

    move-result v7

    move v6, v7

    .line 311
    and-int/lit16 v5, v6, 0xff

    .line 312
    invoke-virtual {v4}, Ljava/io/DataInputStream;->available()I

    move-result v7

    if-ge v7, v5, :cond_d

    .line 313
    sget-object v7, Lcom/sec/internal/ims/sms/GsmSmsUtil;->LOG_TAG:Ljava/lang/String;

    const-string v8, "PDU size is less than RP-Cause length"

    invoke-static {v7, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1c
    .catch Ljava/lang/RuntimeException; {:try_start_1c .. :try_end_1c} :catch_14
    .catch Ljava/io/IOException; {:try_start_1c .. :try_end_1c} :catch_12
    .catchall {:try_start_1c .. :try_end_1c} :catchall_2

    .line 314
    nop

    .line 337
    nop

    .line 338
    :try_start_1d
    invoke-virtual {v4}, Ljava/io/DataInputStream;->close()V

    .line 340
    nop

    .line 341
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->close()V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_1d .. :try_end_1d} :catch_10

    .line 345
    goto :goto_10

    .line 343
    :catch_10
    move-exception v7

    .line 344
    .local v7, "ex":Ljava/io/IOException;
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V

    .line 314
    .end local v7    # "ex":Ljava/io/IOException;
    :goto_10
    return-object v1

    .line 317
    :cond_d
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_11
    if-ge v7, v5, :cond_e

    .line 318
    :try_start_1e
    invoke-virtual {v4}, Ljava/io/DataInputStream;->readByte()B

    move-result v8

    move v6, v8

    .line 317
    add-int/lit8 v7, v7, 0x1

    goto :goto_11

    .line 320
    .end local v7    # "i":I
    :cond_e
    invoke-virtual {v4}, Ljava/io/DataInputStream;->available()I

    move-result v7

    move v5, v7

    .line 321
    if-lez v5, :cond_10

    .line 322
    new-array v7, v5, [B

    .line 323
    .local v7, "tpdu":[B
    invoke-virtual {v4, v7}, Ljava/io/DataInputStream;->read([B)I

    move-result v8

    .line 324
    .restart local v8    # "readCount":I
    if-ltz v8, :cond_f

    .line 327
    invoke-virtual {v2, v7}, Ljava/io/DataOutputStream;->write([B)V

    goto :goto_12

    .line 325
    :cond_f
    new-instance v9, Ljava/lang/RuntimeException;

    const-string v10, "Exception : Reading TPDU from RIL PDU"

    invoke-direct {v9, v10}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .end local v0    # "baosOut":Ljava/io/ByteArrayOutputStream;
    .end local v2    # "dosOut":Ljava/io/DataOutputStream;
    .end local v3    # "baisIn":Ljava/io/ByteArrayInputStream;
    .end local v4    # "disIn":Ljava/io/DataInputStream;
    .end local v5    # "len":I
    .end local p0    # "pdu":[B
    throw v9

    .line 330
    .end local v7    # "tpdu":[B
    .end local v8    # "readCount":I
    .restart local v0    # "baosOut":Ljava/io/ByteArrayOutputStream;
    .restart local v2    # "dosOut":Ljava/io/DataOutputStream;
    .restart local v3    # "baisIn":Ljava/io/ByteArrayInputStream;
    .restart local v4    # "disIn":Ljava/io/DataInputStream;
    .restart local v5    # "len":I
    .restart local p0    # "pdu":[B
    :cond_10
    :goto_12
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1
    :try_end_1e
    .catch Ljava/lang/RuntimeException; {:try_start_1e .. :try_end_1e} :catch_14
    .catch Ljava/io/IOException; {:try_start_1e .. :try_end_1e} :catch_12
    .catchall {:try_start_1e .. :try_end_1e} :catchall_2

    .line 337
    nop

    .line 338
    :try_start_1f
    invoke-virtual {v4}, Ljava/io/DataInputStream;->close()V

    .line 340
    nop

    .line 341
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->close()V
    :try_end_1f
    .catch Ljava/io/IOException; {:try_start_1f .. :try_end_1f} :catch_11

    .line 345
    goto :goto_13

    .line 343
    :catch_11
    move-exception v7

    .line 344
    .local v7, "ex":Ljava/io/IOException;
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V

    .line 330
    .end local v7    # "ex":Ljava/io/IOException;
    :goto_13
    return-object v1

    .line 336
    .end local v6    # "tmpByte":B
    :catchall_2
    move-exception v1

    goto :goto_15

    .line 333
    :catch_12
    move-exception v6

    .line 334
    .local v6, "e":Ljava/io/IOException;
    :try_start_20
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_2

    .line 337
    .end local v6    # "e":Ljava/io/IOException;
    nop

    .line 338
    :try_start_21
    invoke-virtual {v4}, Ljava/io/DataInputStream;->close()V

    .line 340
    nop

    .line 341
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->close()V
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_21 .. :try_end_21} :catch_13

    .line 345
    :goto_14
    goto :goto_17

    .line 343
    :catch_13
    move-exception v6

    .line 344
    .local v6, "ex":Ljava/io/IOException;
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V

    .line 346
    .end local v6    # "ex":Ljava/io/IOException;
    goto :goto_17

    .line 331
    :catch_14
    move-exception v6

    .line 332
    .local v6, "e":Ljava/lang/RuntimeException;
    :try_start_22
    invoke-virtual {v6}, Ljava/lang/RuntimeException;->printStackTrace()V
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_2

    .line 337
    .end local v6    # "e":Ljava/lang/RuntimeException;
    nop

    .line 338
    :try_start_23
    invoke-virtual {v4}, Ljava/io/DataInputStream;->close()V

    .line 340
    nop

    .line 341
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->close()V
    :try_end_23
    .catch Ljava/io/IOException; {:try_start_23 .. :try_end_23} :catch_13

    goto :goto_14

    .line 337
    :goto_15
    nop

    .line 338
    :try_start_24
    invoke-virtual {v4}, Ljava/io/DataInputStream;->close()V

    .line 340
    nop

    .line 341
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->close()V
    :try_end_24
    .catch Ljava/io/IOException; {:try_start_24 .. :try_end_24} :catch_15

    .line 345
    goto :goto_16

    .line 343
    :catch_15
    move-exception v6

    .line 344
    .local v6, "ex":Ljava/io/IOException;
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V

    .line 345
    .end local v6    # "ex":Ljava/io/IOException;
    :goto_16
    throw v1

    .line 348
    :cond_11
    :goto_17
    return-object v1
.end method

.method public static getDeliverReportFromPdu(II[BII)[B
    .locals 10
    .param p0, "phoneId"    # I
    .param p1, "rpRef"    # I
    .param p2, "data"    # [B
    .param p3, "tpPid"    # I
    .param p4, "tpDcs"    # I

    .line 511
    const/4 v0, 0x0

    if-eqz p2, :cond_f

    array-length v1, p2

    const/4 v2, 0x4

    if-ge v1, v2, :cond_0

    goto/16 :goto_4

    .line 515
    :cond_0
    const/4 v1, 0x1

    aget-byte v3, p2, v1

    const/16 v4, 0xff

    and-int/2addr v3, v4

    mul-int/lit16 v3, v3, 0x100

    const/4 v5, 0x0

    aget-byte v6, p2, v5

    and-int/2addr v6, v4

    add-int/2addr v3, v6

    .line 516
    .local v3, "reason":I
    sget-object v6, Lcom/sec/internal/ims/sms/GsmSmsUtil;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "getDeliverReportFromPdu - reason : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 519
    new-instance v6, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v6, v4}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    move-object v4, v6

    .line 520
    .local v4, "baosOut":Ljava/io/ByteArrayOutputStream;
    new-instance v6, Ljava/io/DataOutputStream;

    invoke-direct {v6, v4}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 522
    .local v6, "dosOut":Ljava/io/DataOutputStream;
    const/16 v7, 0x41

    const/4 v8, 0x3

    if-eqz v3, :cond_4

    const v9, 0x8000

    if-ge v3, v9, :cond_1

    goto :goto_0

    .line 571
    :cond_1
    if-le v3, v9, :cond_e

    .line 573
    :try_start_0
    invoke-virtual {v6, v2}, Ljava/io/DataOutputStream;->write(I)V

    .line 574
    int-to-byte v2, p1

    invoke-virtual {v6, v2}, Ljava/io/DataOutputStream;->write(I)V

    .line 575
    invoke-virtual {v6, v1}, Ljava/io/DataOutputStream;->write(I)V

    .line 576
    invoke-static {v3}, Lcom/sec/internal/ims/sms/GsmSmsUtil;->getRPErrCause(I)B

    move-result v1

    invoke-virtual {v6, v1}, Ljava/io/DataOutputStream;->write(I)V

    .line 579
    invoke-static {p0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    .line 580
    .local v1, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->DOCOMO:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_2

    .line 581
    invoke-virtual {v6, v7}, Ljava/io/DataOutputStream;->write(I)V

    .line 582
    invoke-virtual {v6, v8}, Ljava/io/DataOutputStream;->write(I)V

    .line 583
    invoke-virtual {v6, v5}, Ljava/io/DataOutputStream;->write(I)V

    .line 584
    invoke-static {v3}, Lcom/sec/internal/ims/sms/GsmSmsUtil;->getTPErrCause(I)B

    move-result v2

    invoke-virtual {v6, v2}, Ljava/io/DataOutputStream;->write(I)V

    .line 585
    invoke-virtual {v6, v5}, Ljava/io/DataOutputStream;->write(I)V

    goto/16 :goto_2

    .line 586
    :cond_2
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->isEur()Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_2

    .line 589
    :cond_3
    invoke-virtual {v6, v5}, Ljava/io/DataOutputStream;->write(I)V

    goto :goto_2

    .line 524
    .end local v1    # "mno":Lcom/sec/internal/ims/util/Mno;
    :cond_4
    :goto_0
    const/4 v1, 0x2

    invoke-virtual {v6, v1}, Ljava/io/DataOutputStream;->write(I)V

    .line 525
    int-to-byte v1, p1

    invoke-virtual {v6, v1}, Ljava/io/DataOutputStream;->write(I)V

    .line 526
    invoke-virtual {v6, v7}, Ljava/io/DataOutputStream;->write(I)V

    .line 527
    aget-byte v1, p2, v8

    if-lez v1, :cond_5

    array-length v1, p2

    aget-byte v2, p2, v8

    if-lt v1, v2, :cond_5

    .line 529
    sget-object v1, Lcom/sec/internal/ims/sms/GsmSmsUtil;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "write TPDU from TelephonyFrw"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 530
    array-length v1, p2

    sub-int/2addr v1, v8

    invoke-virtual {v6, p2, v8, v1}, Ljava/io/DataOutputStream;->write([BII)V

    goto :goto_2

    .line 533
    :cond_5
    sget-object v1, Lcom/sec/internal/ims/sms/GsmSmsUtil;->LOG_TAG:Ljava/lang/String;

    const-string v2, "getDeliverReportFromPdu normal case "

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 534
    if-eqz v3, :cond_6

    .line 535
    invoke-virtual {v6, v8}, Ljava/io/DataOutputStream;->write(I)V

    goto :goto_1

    .line 537
    :cond_6
    const/4 v1, 0x2

    .line 538
    .local v1, "tpduLen":I
    if-eqz p3, :cond_7

    .line 539
    add-int/lit8 v1, v1, 0x1

    .line 541
    :cond_7
    if-eqz p4, :cond_8

    .line 542
    add-int/lit8 v1, v1, 0x1

    .line 544
    :cond_8
    int-to-byte v2, v1

    invoke-virtual {v6, v2}, Ljava/io/DataOutputStream;->write(I)V

    .line 548
    .end local v1    # "tpduLen":I
    :goto_1
    invoke-virtual {v6, v5}, Ljava/io/DataOutputStream;->write(I)V

    .line 549
    if-eqz v3, :cond_9

    .line 551
    and-int/lit16 v1, v3, 0xff

    invoke-virtual {v6, v1}, Ljava/io/DataOutputStream;->write(I)V

    .line 554
    :cond_9
    const/4 v1, 0x0

    .line 555
    .local v1, "tpPI":B
    if-eqz p3, :cond_a

    .line 556
    or-int/lit8 v2, v1, 0x1

    int-to-byte v1, v2

    .line 558
    :cond_a
    if-eqz p4, :cond_b

    .line 559
    or-int/lit8 v2, v1, 0x2

    int-to-byte v1, v2

    .line 561
    :cond_b
    invoke-virtual {v6, v1}, Ljava/io/DataOutputStream;->write(I)V

    .line 563
    if-eqz p3, :cond_c

    .line 564
    int-to-byte v2, p3

    invoke-virtual {v6, v2}, Ljava/io/DataOutputStream;->write(I)V

    .line 567
    :cond_c
    if-eqz p4, :cond_d

    .line 568
    int-to-byte v2, p4

    invoke-virtual {v6, v2}, Ljava/io/DataOutputStream;->write(I)V

    .line 570
    .end local v1    # "tpPI":B
    :cond_d
    nop

    .line 592
    :cond_e
    :goto_2
    invoke-virtual {v6}, Ljava/io/DataOutputStream;->close()V

    .line 593
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 594
    :catch_0
    move-exception v1

    .line 596
    .local v1, "e":Ljava/io/IOException;
    :try_start_1
    invoke-virtual {v6}, Ljava/io/DataOutputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 599
    goto :goto_3

    .line 597
    :catch_1
    move-exception v2

    .line 598
    .local v2, "ex":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 600
    .end local v2    # "ex":Ljava/io/IOException;
    :goto_3
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .line 602
    .end local v1    # "e":Ljava/io/IOException;
    return-object v0

    .line 512
    .end local v3    # "reason":I
    .end local v4    # "baosOut":Ljava/io/ByteArrayOutputStream;
    .end local v6    # "dosOut":Ljava/io/DataOutputStream;
    :cond_f
    :goto_4
    sget-object v1, Lcom/sec/internal/ims/sms/GsmSmsUtil;->LOG_TAG:Ljava/lang/String;

    const-string v2, "getDeliverReportFromPdu pdu error return"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 513
    return-object v0
.end method

.method private static getRPErrCause(I)B
    .locals 1
    .param p0, "ipcReasonCode"    # I

    .line 606
    sparse-switch p0, :sswitch_data_0

    .line 613
    and-int/lit16 v0, p0, 0xff

    int-to-byte v0, v0

    return v0

    .line 611
    :sswitch_0
    const/16 v0, 0x6f

    return v0

    .line 609
    :sswitch_1
    const/16 v0, 0x16

    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x8016 -> :sswitch_1
        0x8080 -> :sswitch_1
        0x8081 -> :sswitch_0
    .end sparse-switch
.end method

.method public static getRilRPErrCode(I)I
    .locals 1
    .param p0, "rpErr"    # I

    .line 507
    const v0, 0x8000

    add-int/2addr v0, p0

    return v0
.end method

.method public static getRpSMMAPdu(I)[B
    .locals 3
    .param p0, "rpRef"    # I

    .line 399
    const/4 v0, 0x2

    new-array v0, v0, [B

    .line 400
    .local v0, "pdu":[B
    const/4 v1, 0x0

    const/4 v2, 0x6

    aput-byte v2, v0, v1

    .line 401
    and-int/lit16 v1, p0, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x1

    aput-byte v1, v0, v2

    .line 402
    return-object v0
.end method

.method public static getSCAFromPdu([B)Ljava/lang/String;
    .locals 4
    .param p0, "pdu"    # [B

    .line 110
    const-string v0, ""

    if-nez p0, :cond_0

    .line 111
    return-object v0

    .line 114
    :cond_0
    const/4 v1, 0x0

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    .line 115
    .local v1, "len":I
    if-lez v1, :cond_3

    array-length v2, p0

    if-ge v2, v1, :cond_1

    goto :goto_0

    .line 119
    :cond_1
    const/4 v0, 0x1

    invoke-static {p0, v0, v1}, Landroid/telephony/PhoneNumberUtils;->calledPartyBCDToString([BII)Ljava/lang/String;

    move-result-object v0

    .line 120
    .local v0, "sca":Ljava/lang/String;
    if-eqz v0, :cond_2

    .line 124
    return-object v0

    .line 121
    :cond_2
    new-instance v2, Ljava/lang/RuntimeException;

    const-string v3, "[getSCAFromPdu] Exception : sca is null"

    invoke-direct {v2, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 116
    .end local v0    # "sca":Ljava/lang/String;
    :cond_3
    :goto_0
    return-object v0
.end method

.method private static getTPErrCause(I)B
    .locals 1
    .param p0, "ipcReasonCode"    # I

    .line 618
    sparse-switch p0, :sswitch_data_0

    .line 625
    const/4 v0, 0x0

    return v0

    .line 620
    :sswitch_0
    const/16 v0, -0x2d

    return v0

    .line 623
    :sswitch_1
    const/16 v0, -0x30

    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x8016 -> :sswitch_1
        0x8080 -> :sswitch_0
        0x8081 -> :sswitch_1
    .end sparse-switch
.end method

.method public static getTPMRFromPdu([B)I
    .locals 4
    .param p0, "pdu"    # [B

    .line 406
    const/4 v0, -0x1

    if-nez p0, :cond_0

    .line 407
    return v0

    .line 409
    :cond_0
    const/4 v1, 0x0

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    .line 410
    .local v1, "addr_len":I
    array-length v2, p0

    add-int/lit8 v3, v1, 0x2

    if-ge v2, v3, :cond_1

    .line 411
    return v0

    .line 413
    :cond_1
    add-int/lit8 v0, v1, 0x2

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public static getTPPidDcsFromPdu([B)[B
    .locals 13
    .param p0, "tPdu"    # [B

    .line 630
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 631
    return-object v0

    .line 633
    :cond_0
    const/4 v1, 0x2

    new-array v2, v1, [B

    fill-array-data v2, :array_0

    .line 635
    .local v2, "tpPidDcs":[B
    new-instance v3, Ljava/io/ByteArrayInputStream;

    invoke-direct {v3, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 636
    .local v3, "bais":Ljava/io/ByteArrayInputStream;
    new-instance v4, Ljava/io/DataInputStream;

    invoke-direct {v4, v3}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 639
    .local v4, "dis":Ljava/io/DataInputStream;
    :try_start_0
    invoke-virtual {v4}, Ljava/io/DataInputStream;->read()I

    move-result v5

    and-int/lit16 v5, v5, 0xff

    .line 640
    .local v5, "rpOriAddrLen":I
    array-length v6, p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v7, v5, 0x2

    if-ge v6, v7, :cond_1

    .line 641
    nop

    .line 666
    nop

    .line 668
    :try_start_1
    invoke-virtual {v4}, Ljava/io/DataInputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 671
    goto :goto_0

    .line 669
    :catch_0
    move-exception v1

    .line 670
    .local v1, "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .line 641
    .end local v1    # "e":Ljava/io/IOException;
    :goto_0
    return-object v0

    .line 644
    :cond_1
    :try_start_2
    invoke-virtual {v4, v5}, Ljava/io/DataInputStream;->skipBytes(I)I

    .line 646
    const/4 v0, 0x1

    invoke-virtual {v4, v0}, Ljava/io/DataInputStream;->skipBytes(I)I

    .line 648
    invoke-virtual {v4}, Ljava/io/DataInputStream;->read()I

    move-result v6

    .line 649
    .local v6, "len":I
    if-gez v6, :cond_2

    .line 650
    sget-object v7, Lcom/sec/internal/ims/sms/GsmSmsUtil;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v8, "read a byte failed"

    invoke-static {v7, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 652
    :cond_2
    and-int/lit16 v7, v6, 0xff

    .line 653
    .local v7, "tpOriAddrLen":I
    add-int/lit8 v8, v7, 0x1

    div-int/2addr v8, v1

    add-int/2addr v8, v0

    .line 654
    .end local v7    # "tpOriAddrLen":I
    .local v8, "tpOriAddrLen":I
    invoke-virtual {v4}, Ljava/io/DataInputStream;->available()I

    move-result v1
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    add-int/lit8 v7, v8, 0x2

    if-ge v1, v7, :cond_3

    .line 655
    nop

    .line 666
    nop

    .line 668
    :try_start_3
    invoke-virtual {v4}, Ljava/io/DataInputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    .line 671
    goto :goto_1

    .line 669
    :catch_1
    move-exception v0

    .line 670
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 655
    .end local v0    # "e":Ljava/io/IOException;
    :goto_1
    return-object v2

    .line 657
    :cond_3
    int-to-long v9, v8

    :try_start_4
    invoke-virtual {v4, v9, v10}, Ljava/io/DataInputStream;->skip(J)J

    move-result-wide v9

    .line 658
    .local v9, "skipNum":J
    const-wide/16 v11, 0x0

    cmp-long v1, v9, v11

    if-gez v1, :cond_4

    .line 659
    sget-object v1, Lcom/sec/internal/ims/sms/GsmSmsUtil;->LOG_TAG:Ljava/lang/String;

    const-string v7, "failed to skip given length"

    invoke-static {v1, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 661
    :cond_4
    const/4 v1, 0x0

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readByte()B

    move-result v7

    aput-byte v7, v2, v1

    .line 662
    invoke-virtual {v4}, Ljava/io/DataInputStream;->readByte()B

    move-result v1

    aput-byte v1, v2, v0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 666
    .end local v5    # "rpOriAddrLen":I
    .end local v6    # "len":I
    .end local v8    # "tpOriAddrLen":I
    .end local v9    # "skipNum":J
    nop

    .line 668
    :try_start_5
    invoke-virtual {v4}, Ljava/io/DataInputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3

    goto :goto_2

    .line 666
    :catchall_0
    move-exception v0

    goto :goto_4

    .line 663
    :catch_2
    move-exception v0

    .line 664
    .restart local v0    # "e":Ljava/io/IOException;
    :try_start_6
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 666
    .end local v0    # "e":Ljava/io/IOException;
    nop

    .line 668
    :try_start_7
    invoke-virtual {v4}, Ljava/io/DataInputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_3

    .line 671
    :goto_2
    goto :goto_3

    .line 669
    :catch_3
    move-exception v0

    .line 670
    .restart local v0    # "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .end local v0    # "e":Ljava/io/IOException;
    goto :goto_2

    .line 675
    :goto_3
    return-object v2

    .line 668
    :goto_4
    :try_start_8
    invoke-virtual {v4}, Ljava/io/DataInputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_4

    .line 671
    goto :goto_5

    .line 669
    :catch_4
    move-exception v1

    .line 670
    .restart local v1    # "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .line 671
    .end local v1    # "e":Ljava/io/IOException;
    :goto_5
    throw v0

    :array_0
    .array-data 1
        0x0t
        0x0t
    .end array-data
.end method

.method public static isAck(Ljava/lang/String;[B)Z
    .locals 5
    .param p0, "contentType"    # Ljava/lang/String;
    .param p1, "data"    # [B

    .line 142
    const/4 v0, 0x1

    if-nez p0, :cond_0

    if-nez p1, :cond_0

    .line 143
    return v0

    .line 145
    :cond_0
    if-eqz p0, :cond_5

    .line 149
    sget-object v1, Lcom/sec/internal/ims/sms/GsmSmsUtil;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isAck: contentType="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 151
    sget-object v2, Lcom/sec/internal/ims/sms/GsmSmsUtil;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isAck: data[0]="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v4, p1, v1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 154
    :cond_1
    const-string v2, "application/vnd.3gpp.sms"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 158
    if-eqz p1, :cond_2

    const/4 v2, 0x3

    aget-byte v3, p1, v1

    if-ne v2, v3, :cond_2

    .line 159
    return v0

    .line 160
    :cond_2
    if-nez p1, :cond_4

    .line 161
    return v0

    .line 164
    :cond_3
    if-nez p1, :cond_4

    .line 165
    return v0

    .line 168
    :cond_4
    return v1

    .line 146
    :cond_5
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "contentType is null"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static isAdminMsg([B)Z
    .locals 4
    .param p0, "tPdu"    # [B

    .line 739
    invoke-static {p0}, Lcom/sec/internal/ims/sms/GsmSmsUtil;->getTPPidDcsFromPdu([B)[B

    move-result-object v0

    .line 740
    .local v0, "tpPidDcs":[B
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    aget-byte v2, v0, v1

    const/16 v3, 0x7f

    if-ne v2, v3, :cond_0

    .line 741
    const/4 v1, 0x1

    return v1

    .line 743
    :cond_0
    return v1
.end method

.method public static isISODigit(C)Z
    .locals 1
    .param p0, "c"    # C

    .line 684
    const/16 v0, 0x30

    if-lt p0, v0, :cond_0

    const/16 v0, 0x39

    if-gt p0, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isNanp(Ljava/lang/String;)Z
    .locals 5
    .param p0, "dialStr"    # Ljava/lang/String;

    .line 704
    const/4 v0, 0x0

    .line 705
    .local v0, "retVal":Z
    if-eqz p0, :cond_2

    .line 706
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xa

    if-ne v1, v2, :cond_3

    .line 707
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Lcom/sec/internal/ims/sms/GsmSmsUtil;->isTwoToNine(C)Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v1, 0x3

    .line 708
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Lcom/sec/internal/ims/sms/GsmSmsUtil;->isTwoToNine(C)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 709
    const/4 v0, 0x1

    .line 710
    const/4 v1, 0x1

    .local v1, "i":I
    :goto_0
    if-ge v1, v2, :cond_1

    .line 711
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 712
    .local v3, "c":C
    invoke-static {v3}, Lcom/sec/internal/ims/sms/GsmSmsUtil;->isISODigit(C)Z

    move-result v4

    if-nez v4, :cond_0

    .line 713
    const/4 v0, 0x0

    .line 714
    goto :goto_1

    .line 710
    .end local v3    # "c":C
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .end local v1    # "i":I
    :cond_1
    :goto_1
    goto :goto_2

    .line 720
    :cond_2
    sget-object v1, Lcom/sec/internal/ims/sms/GsmSmsUtil;->LOG_TAG:Ljava/lang/String;

    const-string v2, "isNanp: null dialStr passed in"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 722
    :cond_3
    :goto_2
    return v0
.end method

.method public static isRPErrorForRetransmission(I)Z
    .locals 1
    .param p0, "rpErrCause"    # I

    .line 726
    const/16 v0, 0x29

    if-eq p0, v0, :cond_0

    const/16 v0, 0x2a

    if-eq p0, v0, :cond_0

    const/16 v0, 0x2f

    if-eq p0, v0, :cond_0

    const/16 v0, 0x62

    if-eq p0, v0, :cond_0

    const/16 v0, 0x6f

    if-eq p0, v0, :cond_0

    .line 734
    const/4 v0, 0x0

    return v0

    .line 732
    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public static isStatusReport([B)Z
    .locals 4
    .param p0, "pdu"    # [B

    .line 466
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 467
    return v0

    .line 469
    :cond_0
    aget-byte v1, p0, v0

    .line 470
    .local v1, "addr_len":I
    array-length v2, p0

    add-int/lit8 v3, v1, 0x1

    if-ge v2, v3, :cond_1

    .line 471
    return v0

    .line 473
    :cond_1
    add-int/lit8 v2, v1, 0x1

    aget-byte v2, p0, v2

    const/4 v3, 0x2

    and-int/2addr v2, v3

    if-ne v2, v3, :cond_2

    .line 474
    const/4 v0, 0x1

    return v0

    .line 476
    :cond_2
    return v0
.end method

.method private static isTwoToNine(C)Z
    .locals 1
    .param p0, "c"    # C

    .line 691
    const/16 v0, 0x32

    if-lt p0, v0, :cond_0

    const/16 v0, 0x39

    if-gt p0, v0, :cond_0

    .line 692
    const/4 v0, 0x1

    return v0

    .line 694
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static makeRPErrorPdu([B)[B
    .locals 5
    .param p0, "pdu"    # [B

    .line 352
    const/16 v0, 0xff

    .line 353
    .local v0, "rpRef":I
    array-length v1, p0

    const/4 v2, 0x1

    const/16 v3, 0xff

    const/4 v4, 0x2

    if-lt v1, v4, :cond_0

    .line 354
    aget-byte v1, p0, v2

    and-int/lit16 v0, v1, 0xff

    .line 357
    :cond_0
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1, v3}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 358
    .local v1, "baosOut":Ljava/io/ByteArrayOutputStream;
    new-instance v3, Ljava/io/DataOutputStream;

    invoke-direct {v3, v1}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 360
    .local v3, "dosOut":Ljava/io/DataOutputStream;
    const/4 v4, 0x5

    :try_start_0
    invoke-virtual {v3, v4}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 361
    invoke-virtual {v3, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 362
    invoke-virtual {v3, v2}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 363
    const/16 v2, 0x5f

    invoke-virtual {v3, v2}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 364
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 369
    nop

    .line 370
    :try_start_1
    invoke-virtual {v3}, Ljava/io/DataOutputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 374
    goto :goto_0

    .line 372
    :catch_0
    move-exception v4

    .line 373
    .local v4, "ex":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    .line 364
    .end local v4    # "ex":Ljava/io/IOException;
    :goto_0
    return-object v2

    .line 368
    :catchall_0
    move-exception v2

    goto :goto_2

    .line 365
    :catch_1
    move-exception v2

    .line 366
    .local v2, "e":Ljava/io/IOException;
    :try_start_2
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 369
    .end local v2    # "e":Ljava/io/IOException;
    nop

    .line 370
    :try_start_3
    invoke-virtual {v3}, Ljava/io/DataOutputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    .line 374
    goto :goto_1

    .line 372
    :catch_2
    move-exception v2

    .line 373
    .local v2, "ex":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 375
    .end local v2    # "ex":Ljava/io/IOException;
    nop

    .line 376
    :goto_1
    const/4 v2, 0x0

    return-object v2

    .line 369
    :goto_2
    nop

    .line 370
    :try_start_4
    invoke-virtual {v3}, Ljava/io/DataOutputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    .line 374
    goto :goto_3

    .line 372
    :catch_3
    move-exception v4

    .line 373
    .restart local v4    # "ex":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    .line 374
    .end local v4    # "ex":Ljava/io/IOException;
    :goto_3
    throw v2
.end method

.method public static removeDisplayName(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p0, "remoteAddr"    # Ljava/lang/String;

    .line 431
    if-nez p0, :cond_0

    .line 432
    const/4 v0, 0x0

    return-object v0

    .line 434
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 436
    .local v0, "trimmedAddr":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    if-gt v1, v2, :cond_1

    .line 437
    return-object p0

    .line 440
    :cond_1
    const-string/jumbo v1, "sip"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "<sip"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_7

    .line 441
    const-string/jumbo v1, "tel"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "<tel"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    .line 445
    :cond_2
    const-string v1, "\""

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 446
    return-object p0

    .line 449
    :cond_3
    const-string/jumbo v3, "sip:"

    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    if-gez v3, :cond_4

    const-string/jumbo v3, "tel:"

    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    if-gez v3, :cond_4

    .line 450
    return-object p0

    .line 453
    :cond_4
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v1

    .line 454
    .local v1, "index":I
    const/4 v3, -0x1

    if-ne v3, v1, :cond_5

    .line 455
    return-object p0

    .line 457
    :cond_5
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v3, v2

    if-lt v1, v3, :cond_6

    .line 458
    return-object p0

    .line 460
    :cond_6
    add-int/lit8 v2, v1, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 462
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 442
    .end local v1    # "index":I
    :cond_7
    :goto_0
    return-object v0
.end method

.method public static removeSipPrefix(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p0, "addr"    # Ljava/lang/String;

    .line 417
    if-nez p0, :cond_0

    .line 418
    const/4 v0, 0x0

    return-object v0

    .line 420
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x4

    if-gt v0, v1, :cond_1

    .line 421
    return-object p0

    .line 423
    :cond_1
    move-object v0, p0

    .line 424
    .local v0, "trimAddr":Ljava/lang/String;
    const-string/jumbo v2, "sip:"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string/jumbo v2, "tel:"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 425
    :cond_2
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 427
    :cond_3
    return-object v0
.end method

.method public static set3gppTPRD([B)V
    .locals 4
    .param p0, "pdu"    # [B

    .line 481
    array-length v0, p0

    const/4 v1, 0x4

    if-ge v0, v1, :cond_0

    .line 482
    const-string v0, "IMSSMSManager"

    const-string v1, "Exception: PDU size is less than 4"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 483
    return-void

    .line 485
    :cond_0
    const/4 v0, 0x0

    .line 486
    .local v0, "index":I
    const/4 v2, 0x0

    .line 488
    .local v2, "len":I
    const/4 v3, 0x2

    aget-byte v2, p0, v3

    .line 490
    add-int/lit8 v0, v2, 0x3

    .line 491
    array-length v3, p0

    if-ge v3, v0, :cond_1

    .line 492
    return-void

    .line 495
    :cond_1
    aget-byte v2, p0, v0

    .line 496
    add-int/lit8 v3, v0, 0x1

    add-int/2addr v3, v2

    .line 497
    .end local v0    # "index":I
    .local v3, "index":I
    array-length v0, p0

    if-ge v0, v3, :cond_2

    .line 498
    return-void

    .line 501
    :cond_2
    add-int/lit8 v3, v3, 0x1

    .line 503
    aget-byte v0, p0, v3

    or-int/2addr v0, v1

    int-to-byte v0, v0

    aput-byte v0, p0, v3

    .line 504
    return-void
.end method

.method public static trimSipAddr(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p0, "remoteAddr"    # Ljava/lang/String;

    .line 380
    if-nez p0, :cond_0

    .line 381
    const/4 v0, 0x0

    return-object v0

    .line 384
    :cond_0
    move-object v0, p0

    .line 385
    .local v0, "trimAddr":Ljava/lang/String;
    const-string v1, "<"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 386
    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 388
    :cond_1
    const-string v1, ">"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 389
    const/4 v1, 0x0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v2

    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 395
    :cond_2
    return-object v0
.end method
