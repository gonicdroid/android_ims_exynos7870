.class public Lcom/samsung/android/cmcp2phelper/data/CphMessage;
.super Ljava/lang/Object;
.source "CphMessage.java"


# static fields
.field static final CPH_CMC_DEVICE_ID:Ljava/lang/String; = "cph_cmc_device_id"

.field static final CPH_CMC_LINE_ID:Ljava/lang/String; = "cph_cmc_line_id"

.field static final CPH_CMC_RESP_IP:Ljava/lang/String; = "cph_cmc_resp_ip"

.field static final CPH_CMC_RESP_PORT:Ljava/lang/String; = "cph_cmc_resp_port"

.field static final CPH_CMC_TIME:Ljava/lang/String; = "cph_cmc_time"

.field static final CPH_CMC_VERSION:Ljava/lang/String; = "cph_cmc_version"

.field static final CPH_MESSAGE_TYPE:Ljava/lang/String; = "cph_message_type"

.field public static final LOG_TAG:Ljava/lang/String;


# instance fields
.field mCmcVersion:D

.field mDeviceId:Ljava/lang/String;

.field mLineId:Ljava/lang/String;

.field mMsgType:I

.field mResponderIP:Ljava/lang/String;

.field mResponderPort:I

.field message:Lorg/json/JSONObject;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 15
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mdec/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v1, Lcom/samsung/android/cmcp2phelper/data/CphMessage;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(IDLjava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "messageType"    # I
    .param p2, "cmcVersion"    # D
    .param p4, "deviceId"    # Ljava/lang/String;
    .param p5, "lineId"    # Ljava/lang/String;

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 105
    iput p1, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mMsgType:I

    .line 106
    iput-wide p2, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mCmcVersion:D

    .line 107
    iput-object p4, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mDeviceId:Ljava/lang/String;

    .line 108
    iput-object p5, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mLineId:Ljava/lang/String;

    .line 109
    const-string v0, ""

    iput-object v0, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mResponderIP:Ljava/lang/String;

    .line 110
    const/4 v0, 0x0

    iput v0, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mResponderPort:I

    .line 112
    invoke-direct {p0}, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->makeJsonObject()V

    .line 113
    return-void
.end method

.method public constructor <init>(IDLjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0
    .param p1, "messageType"    # I
    .param p2, "cmcVersion"    # D
    .param p4, "deviceId"    # Ljava/lang/String;
    .param p5, "impu"    # Ljava/lang/String;
    .param p6, "responderIP"    # Ljava/lang/String;
    .param p7, "responderPort"    # I

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 93
    iput p1, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mMsgType:I

    .line 94
    iput-wide p2, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mCmcVersion:D

    .line 95
    iput-object p4, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mDeviceId:Ljava/lang/String;

    .line 96
    iput-object p5, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mLineId:Ljava/lang/String;

    .line 97
    iput-object p6, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mResponderIP:Ljava/lang/String;

    .line 98
    iput p7, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mResponderPort:I

    .line 100
    invoke-direct {p0}, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->makeJsonObject()V

    .line 101
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "deviceId"    # Ljava/lang/String;
    .param p2, "lineId"    # Ljava/lang/String;

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    const/4 v0, 0x2

    iput v0, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mMsgType:I

    .line 82
    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    iput-wide v0, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mCmcVersion:D

    .line 83
    iput-object p1, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mDeviceId:Ljava/lang/String;

    .line 84
    iput-object p2, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mLineId:Ljava/lang/String;

    .line 85
    const-string v0, ""

    iput-object v0, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mResponderIP:Ljava/lang/String;

    .line 86
    const/4 v0, 0x0

    iput v0, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mResponderPort:I

    .line 88
    invoke-direct {p0}, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->makeJsonObject()V

    .line 89
    return-void
.end method

.method public constructor <init>(Ljava/net/DatagramPacket;)V
    .locals 4
    .param p1, "packet"    # Ljava/net/DatagramPacket;

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 125
    :try_start_0
    new-instance v0, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/net/DatagramPacket;->getData()[B

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 126
    .local v0, "recv":Ljava/lang/String;
    sget-object v1, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "new cphMessage : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->message:Lorg/json/JSONObject;

    .line 129
    sget-object v1, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "json cphMessage : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->message:Lorg/json/JSONObject;

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    iget-object v1, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->message:Lorg/json/JSONObject;

    invoke-direct {p0, v1}, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->parseFromJson(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 135
    .end local v0    # "recv":Ljava/lang/String;
    goto :goto_0

    .line 132
    :catch_0
    move-exception v0

    .line 134
    .local v0, "e":Lorg/json/JSONException;
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    .line 136
    .end local v0    # "e":Lorg/json/JSONException;
    :goto_0
    return-void
.end method

.method public constructor <init>(Lorg/json/JSONObject;)V
    .locals 0
    .param p1, "object"    # Lorg/json/JSONObject;

    .line 116
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 117
    iput-object p1, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->message:Lorg/json/JSONObject;

    .line 118
    invoke-direct {p0, p1}, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->parseFromJson(Lorg/json/JSONObject;)V

    .line 119
    return-void
.end method

.method private makeJsonObject()V
    .locals 4

    .line 165
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->message:Lorg/json/JSONObject;

    .line 168
    :try_start_0
    iget-object v0, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->message:Lorg/json/JSONObject;

    const-string v1, "cph_message_type"

    iget v2, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mMsgType:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 169
    iget-object v0, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->message:Lorg/json/JSONObject;

    const-string v1, "cph_cmc_version"

    iget-wide v2, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mCmcVersion:D

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 170
    iget-object v0, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->message:Lorg/json/JSONObject;

    const-string v1, "cph_cmc_device_id"

    iget-object v2, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mDeviceId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 171
    iget-object v0, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->message:Lorg/json/JSONObject;

    const-string v1, "cph_cmc_line_id"

    iget-object v2, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mLineId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 172
    iget-object v0, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mResponderIP:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 173
    iget-object v0, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->message:Lorg/json/JSONObject;

    const-string v1, "cph_cmc_resp_ip"

    iget-object v2, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mResponderIP:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 175
    :cond_0
    iget v0, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mResponderPort:I

    if-eqz v0, :cond_1

    .line 176
    iget-object v0, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->message:Lorg/json/JSONObject;

    const-string v1, "cph_cmc_resp_port"

    iget v2, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mResponderPort:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 182
    :cond_1
    goto :goto_0

    .line 179
    :catch_0
    move-exception v0

    .line 181
    .local v0, "e":Lorg/json/JSONException;
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    .line 183
    .end local v0    # "e":Lorg/json/JSONException;
    :goto_0
    return-void
.end method

.method private parseFromJson(Lorg/json/JSONObject;)V
    .locals 2
    .param p1, "object"    # Lorg/json/JSONObject;

    .line 142
    :try_start_0
    const-string v0, "cph_message_type"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mMsgType:I

    .line 143
    const-string v0, "cph_cmc_version"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mCmcVersion:D

    .line 144
    const-string v0, "cph_cmc_device_id"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mDeviceId:Ljava/lang/String;

    .line 145
    const-string v0, "cph_cmc_line_id"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mLineId:Ljava/lang/String;

    .line 146
    const-string v0, "cph_cmc_resp_ip"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mResponderIP:Ljava/lang/String;

    .line 147
    const-string v0, "cph_cmc_resp_port"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mResponderPort:I
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 152
    goto :goto_0

    .line 149
    :catch_0
    move-exception v0

    .line 151
    .local v0, "e":Lorg/json/JSONException;
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    .line 153
    .end local v0    # "e":Lorg/json/JSONException;
    :goto_0
    return-void
.end method


# virtual methods
.method public getByte()[B
    .locals 2

    .line 157
    iget-object v0, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->message:Lorg/json/JSONObject;

    if-eqz v0, :cond_0

    .line 158
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    return-object v0

    .line 160
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getCmcVersion()D
    .locals 2

    .line 65
    iget-wide v0, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mCmcVersion:D

    return-wide v0
.end method

.method public getDeviceId()Ljava/lang/String;
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mDeviceId:Ljava/lang/String;

    return-object v0
.end method

.method public getLineId()Ljava/lang/String;
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mLineId:Ljava/lang/String;

    return-object v0
.end method

.method public getMsgType()I
    .locals 1

    .line 60
    iget v0, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mMsgType:I

    return v0
.end method

.method public getResponderIP()Ljava/lang/String;
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mResponderIP:Ljava/lang/String;

    return-object v0
.end method

.method public getResponderPort()I
    .locals 1

    .line 55
    iget v0, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->mResponderPort:I

    return v0
.end method

.method public isValid()Z
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->message:Lorg/json/JSONObject;

    if-nez v0, :cond_0

    .line 45
    const/4 v0, 0x0

    return v0

    .line 47
    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public printMessage()V
    .locals 3

    .line 39
    sget-object v0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "print message : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->message:Lorg/json/JSONObject;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 40
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/samsung/android/cmcp2phelper/data/CphMessage;->message:Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
