.class public Lcom/sec/internal/ims/net/NetworkEvent;
.super Ljava/lang/Object;
.source "NetworkEvent.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/net/NetworkEvent$VopsState;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "NetworkEvent"


# instance fields
.field public csOutOfService:Z

.field public isDataRoaming:Z

.field public isDataStateConnected:Z

.field public isEpdgAvailable:Z

.field public isEpdgConnected:Z

.field public isPsOnlyReg:Z

.field public isVoiceRoaming:Z

.field public isVopsUpdated:Z

.field public isWifiConnected:Z

.field public network:I

.field public operatorNumeric:Ljava/lang/String;

.field public outOfService:Z

.field public voiceNetwork:I

.field public voiceOverPs:Lcom/sec/internal/ims/util/VoPsIndication;


# direct methods
.method public constructor <init>(IIZZZZLcom/sec/internal/ims/util/VoPsIndication;ZZZLjava/lang/String;ZZ)V
    .locals 0
    .param p1, "network"    # I
    .param p2, "voiceNetwork"    # I
    .param p3, "oos"    # Z
    .param p4, "csOos"    # Z
    .param p5, "dataRoaming"    # Z
    .param p6, "voiceRoaming"    # Z
    .param p7, "vops"    # Lcom/sec/internal/ims/util/VoPsIndication;
    .param p8, "wifi"    # Z
    .param p9, "epdgConn"    # Z
    .param p10, "epdgAvail"    # Z
    .param p11, "operatornumeric"    # Ljava/lang/String;
    .param p12, "psOnlyReg"    # Z
    .param p13, "dataStateConnected"    # Z

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    iput p1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    .line 73
    iput p2, p0, Lcom/sec/internal/ims/net/NetworkEvent;->voiceNetwork:I

    .line 74
    iput-boolean p3, p0, Lcom/sec/internal/ims/net/NetworkEvent;->outOfService:Z

    .line 75
    iput-boolean p5, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isDataRoaming:Z

    .line 76
    iput-boolean p6, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isVoiceRoaming:Z

    .line 77
    iput-object p7, p0, Lcom/sec/internal/ims/net/NetworkEvent;->voiceOverPs:Lcom/sec/internal/ims/util/VoPsIndication;

    .line 78
    iput-boolean p4, p0, Lcom/sec/internal/ims/net/NetworkEvent;->csOutOfService:Z

    .line 79
    iput-boolean p8, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isWifiConnected:Z

    .line 80
    iput-boolean p9, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isEpdgConnected:Z

    .line 81
    iput-boolean p10, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isEpdgAvailable:Z

    .line 82
    iput-object p11, p0, Lcom/sec/internal/ims/net/NetworkEvent;->operatorNumeric:Ljava/lang/String;

    .line 83
    iput-boolean p12, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isPsOnlyReg:Z

    .line 84
    iput-boolean p13, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isDataStateConnected:Z

    .line 85
    return-void
.end method

.method public constructor <init>(IZZZZLcom/sec/internal/ims/util/VoPsIndication;ZZLjava/lang/String;)V
    .locals 14
    .param p1, "network"    # I
    .param p2, "oos"    # Z
    .param p3, "csOos"    # Z
    .param p4, "dataRoaming"    # Z
    .param p5, "voiceRoaming"    # Z
    .param p6, "vops"    # Lcom/sec/internal/ims/util/VoPsIndication;
    .param p7, "wifi"    # Z
    .param p8, "epdg"    # Z
    .param p9, "operatornumeric"    # Ljava/lang/String;

    .line 96
    const/4 v9, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    move/from16 v10, p8

    move-object/from16 v11, p9

    invoke-direct/range {v0 .. v13}, Lcom/sec/internal/ims/net/NetworkEvent;-><init>(IIZZZZLcom/sec/internal/ims/util/VoPsIndication;ZZZLjava/lang/String;ZZ)V

    .line 98
    return-void
.end method

.method public constructor <init>(Lcom/sec/internal/ims/net/NetworkEvent;)V
    .locals 1
    .param p1, "event"    # Lcom/sec/internal/ims/net/NetworkEvent;

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iget v0, p1, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    iput v0, p0, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    .line 53
    iget v0, p1, Lcom/sec/internal/ims/net/NetworkEvent;->voiceNetwork:I

    iput v0, p0, Lcom/sec/internal/ims/net/NetworkEvent;->voiceNetwork:I

    .line 54
    iget-object v0, p1, Lcom/sec/internal/ims/net/NetworkEvent;->voiceOverPs:Lcom/sec/internal/ims/util/VoPsIndication;

    iput-object v0, p0, Lcom/sec/internal/ims/net/NetworkEvent;->voiceOverPs:Lcom/sec/internal/ims/util/VoPsIndication;

    .line 55
    iget-boolean v0, p1, Lcom/sec/internal/ims/net/NetworkEvent;->outOfService:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/net/NetworkEvent;->outOfService:Z

    .line 56
    iget-boolean v0, p1, Lcom/sec/internal/ims/net/NetworkEvent;->csOutOfService:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/net/NetworkEvent;->csOutOfService:Z

    .line 57
    iget-boolean v0, p1, Lcom/sec/internal/ims/net/NetworkEvent;->isDataRoaming:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isDataRoaming:Z

    .line 58
    iget-boolean v0, p1, Lcom/sec/internal/ims/net/NetworkEvent;->isDataStateConnected:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isDataStateConnected:Z

    .line 59
    iget-boolean v0, p1, Lcom/sec/internal/ims/net/NetworkEvent;->isVoiceRoaming:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isVoiceRoaming:Z

    .line 60
    iget-boolean v0, p1, Lcom/sec/internal/ims/net/NetworkEvent;->isWifiConnected:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isWifiConnected:Z

    .line 61
    iget-boolean v0, p1, Lcom/sec/internal/ims/net/NetworkEvent;->isEpdgConnected:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isEpdgConnected:Z

    .line 62
    iget-boolean v0, p1, Lcom/sec/internal/ims/net/NetworkEvent;->isEpdgAvailable:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isEpdgAvailable:Z

    .line 63
    iget-object v0, p1, Lcom/sec/internal/ims/net/NetworkEvent;->operatorNumeric:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/net/NetworkEvent;->operatorNumeric:Ljava/lang/String;

    .line 64
    iget-boolean v0, p1, Lcom/sec/internal/ims/net/NetworkEvent;->isPsOnlyReg:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isPsOnlyReg:Z

    .line 65
    iget-boolean v0, p1, Lcom/sec/internal/ims/net/NetworkEvent;->isVopsUpdated:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isVopsUpdated:Z

    .line 66
    return-void
.end method

.method private blurNetworkType(I)I
    .locals 1
    .param p1, "network"    # I

    .line 257
    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    const/16 v0, 0xf

    if-eq p1, v0, :cond_0

    const/16 v0, 0x10

    if-eq p1, v0, :cond_1

    packed-switch p1, :pswitch_data_0

    .line 269
    return p1

    .line 267
    :cond_0
    :pswitch_0
    sget v0, Lcom/sec/ims/extensions/TelephonyManagerExt;->NETWORK_CLASS_3_G:I

    return v0

    .line 261
    :cond_1
    sget v0, Lcom/sec/ims/extensions/TelephonyManagerExt;->NETWORK_CLASS_2_G:I

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x8
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private equalsInternal(Ljava/lang/Object;Z)Z
    .locals 5
    .param p1, "obj"    # Ljava/lang/Object;
    .param p2, "ignoreEpdg"    # Z

    .line 117
    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    .line 118
    return v0

    .line 120
    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    .line 121
    return v1

    .line 123
    :cond_1
    instance-of v2, p1, Lcom/sec/internal/ims/net/NetworkEvent;

    if-nez v2, :cond_2

    .line 124
    return v1

    .line 126
    :cond_2
    move-object v2, p1

    check-cast v2, Lcom/sec/internal/ims/net/NetworkEvent;

    .line 127
    .local v2, "other":Lcom/sec/internal/ims/net/NetworkEvent;
    iget v3, p0, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/net/NetworkEvent;->blurNetworkType(I)I

    move-result v3

    iget v4, v2, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    invoke-direct {p0, v4}, Lcom/sec/internal/ims/net/NetworkEvent;->blurNetworkType(I)I

    move-result v4

    if-eq v3, v4, :cond_3

    .line 128
    return v1

    .line 130
    :cond_3
    iget v3, p0, Lcom/sec/internal/ims/net/NetworkEvent;->voiceNetwork:I

    iget v4, v2, Lcom/sec/internal/ims/net/NetworkEvent;->voiceNetwork:I

    if-eq v3, v4, :cond_4

    .line 131
    return v1

    .line 133
    :cond_4
    iget-boolean v3, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isDataRoaming:Z

    iget-boolean v4, v2, Lcom/sec/internal/ims/net/NetworkEvent;->isDataRoaming:Z

    if-eq v3, v4, :cond_5

    .line 134
    return v1

    .line 136
    :cond_5
    iget-boolean v3, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isVoiceRoaming:Z

    iget-boolean v4, v2, Lcom/sec/internal/ims/net/NetworkEvent;->isVoiceRoaming:Z

    if-eq v3, v4, :cond_6

    .line 137
    return v1

    .line 139
    :cond_6
    iget-boolean v3, p0, Lcom/sec/internal/ims/net/NetworkEvent;->outOfService:Z

    iget-boolean v4, v2, Lcom/sec/internal/ims/net/NetworkEvent;->outOfService:Z

    if-eq v3, v4, :cond_7

    .line 140
    return v1

    .line 142
    :cond_7
    iget-object v3, p0, Lcom/sec/internal/ims/net/NetworkEvent;->voiceOverPs:Lcom/sec/internal/ims/util/VoPsIndication;

    iget-object v4, v2, Lcom/sec/internal/ims/net/NetworkEvent;->voiceOverPs:Lcom/sec/internal/ims/util/VoPsIndication;

    if-eq v3, v4, :cond_8

    .line 143
    return v1

    .line 145
    :cond_8
    iget-boolean v3, p0, Lcom/sec/internal/ims/net/NetworkEvent;->csOutOfService:Z

    iget-boolean v4, v2, Lcom/sec/internal/ims/net/NetworkEvent;->csOutOfService:Z

    if-eq v3, v4, :cond_9

    .line 146
    return v1

    .line 148
    :cond_9
    iget-boolean v3, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isWifiConnected:Z

    iget-boolean v4, v2, Lcom/sec/internal/ims/net/NetworkEvent;->isWifiConnected:Z

    if-eq v3, v4, :cond_a

    .line 149
    return v1

    .line 151
    :cond_a
    if-nez p2, :cond_c

    .line 152
    iget-boolean v3, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isEpdgConnected:Z

    iget-boolean v4, v2, Lcom/sec/internal/ims/net/NetworkEvent;->isEpdgConnected:Z

    if-eq v3, v4, :cond_b

    .line 153
    return v1

    .line 155
    :cond_b
    iget-boolean v3, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isEpdgAvailable:Z

    iget-boolean v4, v2, Lcom/sec/internal/ims/net/NetworkEvent;->isEpdgAvailable:Z

    if-eq v3, v4, :cond_c

    .line 156
    return v1

    .line 159
    :cond_c
    iget-boolean v3, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isPsOnlyReg:Z

    iget-boolean v4, v2, Lcom/sec/internal/ims/net/NetworkEvent;->isPsOnlyReg:Z

    if-eq v3, v4, :cond_d

    .line 160
    return v1

    .line 162
    :cond_d
    iget-object v3, p0, Lcom/sec/internal/ims/net/NetworkEvent;->operatorNumeric:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_e

    iget-object v3, p0, Lcom/sec/internal/ims/net/NetworkEvent;->operatorNumeric:Ljava/lang/String;

    iget-object v4, v2, Lcom/sec/internal/ims/net/NetworkEvent;->operatorNumeric:Ljava/lang/String;

    .line 163
    invoke-static {v3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_e

    .line 164
    return v1

    .line 166
    :cond_e
    iget-boolean v3, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isDataStateConnected:Z

    iget-boolean v4, v2, Lcom/sec/internal/ims/net/NetworkEvent;->isDataStateConnected:Z

    if-ne v3, v4, :cond_f

    goto :goto_0

    :cond_f
    move v0, v1

    :goto_0
    return v0
.end method


# virtual methods
.method public changedEvent(Lcom/sec/internal/ims/net/NetworkEvent;)Ljava/lang/String;
    .locals 5
    .param p1, "newEvent"    # Lcom/sec/internal/ims/net/NetworkEvent;

    .line 170
    const-string v0, "Changed Event: "

    .line 171
    .local v0, "ret":Ljava/lang/String;
    iget-boolean v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isDataRoaming:Z

    iget-boolean v2, p1, Lcom/sec/internal/ims/net/NetworkEvent;->isDataRoaming:Z

    const-string v3, "=>"

    const-string v4, "), "

    if-eq v1, v2, :cond_0

    .line 172
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "DataRoaming("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isDataRoaming:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p1, Lcom/sec/internal/ims/net/NetworkEvent;->isDataRoaming:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 174
    :cond_0
    iget-boolean v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isVoiceRoaming:Z

    iget-boolean v2, p1, Lcom/sec/internal/ims/net/NetworkEvent;->isVoiceRoaming:Z

    if-eq v1, v2, :cond_1

    .line 175
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "VoiceRoaming("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isVoiceRoaming:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p1, Lcom/sec/internal/ims/net/NetworkEvent;->isVoiceRoaming:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 177
    :cond_1
    iget v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/net/NetworkEvent;->blurNetworkType(I)I

    move-result v1

    iget v2, p1, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/net/NetworkEvent;->blurNetworkType(I)I

    move-result v2

    if-eq v1, v2, :cond_2

    .line 178
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "Network type("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 180
    :cond_2
    iget v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->voiceNetwork:I

    iget v2, p1, Lcom/sec/internal/ims/net/NetworkEvent;->voiceNetwork:I

    if-eq v1, v2, :cond_3

    .line 181
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "Voice network("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/net/NetworkEvent;->voiceNetwork:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Lcom/sec/internal/ims/net/NetworkEvent;->voiceNetwork:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 183
    :cond_3
    iget-boolean v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->outOfService:Z

    iget-boolean v2, p1, Lcom/sec/internal/ims/net/NetworkEvent;->outOfService:Z

    if-eq v1, v2, :cond_4

    .line 184
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "OoS("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/net/NetworkEvent;->outOfService:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p1, Lcom/sec/internal/ims/net/NetworkEvent;->outOfService:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 186
    :cond_4
    iget-object v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->voiceOverPs:Lcom/sec/internal/ims/util/VoPsIndication;

    iget-object v2, p1, Lcom/sec/internal/ims/net/NetworkEvent;->voiceOverPs:Lcom/sec/internal/ims/util/VoPsIndication;

    if-eq v1, v2, :cond_5

    .line 187
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "VoPS("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/net/NetworkEvent;->voiceOverPs:Lcom/sec/internal/ims/util/VoPsIndication;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lcom/sec/internal/ims/net/NetworkEvent;->voiceOverPs:Lcom/sec/internal/ims/util/VoPsIndication;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 189
    :cond_5
    iget-boolean v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->csOutOfService:Z

    iget-boolean v2, p1, Lcom/sec/internal/ims/net/NetworkEvent;->csOutOfService:Z

    if-eq v1, v2, :cond_6

    .line 190
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "CS_OoS("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/net/NetworkEvent;->csOutOfService:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p1, Lcom/sec/internal/ims/net/NetworkEvent;->csOutOfService:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 192
    :cond_6
    iget-boolean v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isWifiConnected:Z

    iget-boolean v2, p1, Lcom/sec/internal/ims/net/NetworkEvent;->isWifiConnected:Z

    if-eq v1, v2, :cond_7

    .line 193
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "isWifiConnected("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isWifiConnected:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, "=> "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p1, Lcom/sec/internal/ims/net/NetworkEvent;->isWifiConnected:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 195
    :cond_7
    iget-boolean v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isPsOnlyReg:Z

    iget-boolean v2, p1, Lcom/sec/internal/ims/net/NetworkEvent;->isPsOnlyReg:Z

    if-eq v1, v2, :cond_8

    .line 196
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "isPsOnlyReg("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isPsOnlyReg:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p1, Lcom/sec/internal/ims/net/NetworkEvent;->isPsOnlyReg:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 198
    :cond_8
    iget-boolean v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isDataStateConnected:Z

    iget-boolean v2, p1, Lcom/sec/internal/ims/net/NetworkEvent;->isDataStateConnected:Z

    if-eq v1, v2, :cond_9

    .line 199
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "isDataConnected("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isDataStateConnected:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p1, Lcom/sec/internal/ims/net/NetworkEvent;->isDataStateConnected:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 202
    :cond_9
    iget-object v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->operatorNumeric:Ljava/lang/String;

    iget-object v2, p1, Lcom/sec/internal/ims/net/NetworkEvent;->operatorNumeric:Ljava/lang/String;

    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_a

    .line 203
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "Operator("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/net/NetworkEvent;->operatorNumeric:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lcom/sec/internal/ims/net/NetworkEvent;->operatorNumeric:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 205
    :cond_a
    const-string v1, ", $"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1
    .param p1, "obj"    # Ljava/lang/Object;

    .line 109
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/net/NetworkEvent;->equalsInternal(Ljava/lang/Object;Z)Z

    move-result v0

    return v0
.end method

.method public equalsIgnoreEpdg(Ljava/lang/Object;)Z
    .locals 1
    .param p1, "obj"    # Ljava/lang/Object;

    .line 113
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/net/NetworkEvent;->equalsInternal(Ljava/lang/Object;Z)Z

    move-result v0

    return v0
.end method

.method public hashCode()I
    .locals 3

    .line 102
    const/16 v0, 0xe

    new-array v0, v0, [Ljava/lang/Object;

    iget v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->voiceNetwork:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->voiceOverPs:Lcom/sec/internal/ims/util/VoPsIndication;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    iget-boolean v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->outOfService:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    iget-boolean v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isDataRoaming:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    iget-boolean v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isDataStateConnected:Z

    .line 103
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x5

    aput-object v1, v0, v2

    iget-boolean v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isVoiceRoaming:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x6

    aput-object v1, v0, v2

    iget-boolean v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->csOutOfService:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x7

    aput-object v1, v0, v2

    iget-boolean v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isWifiConnected:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/16 v2, 0x8

    aput-object v1, v0, v2

    iget-boolean v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isEpdgConnected:Z

    .line 104
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/16 v2, 0x9

    aput-object v1, v0, v2

    iget-boolean v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isEpdgAvailable:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/16 v2, 0xa

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->operatorNumeric:Ljava/lang/String;

    const/16 v2, 0xb

    aput-object v1, v0, v2

    iget-boolean v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isPsOnlyReg:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/16 v2, 0xc

    aput-object v1, v0, v2

    iget-boolean v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isVopsUpdated:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/16 v2, 0xd

    aput-object v1, v0, v2

    .line 102
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public isEpdgHOEvent(Lcom/sec/internal/ims/net/NetworkEvent;)Z
    .locals 6
    .param p1, "old"    # Lcom/sec/internal/ims/net/NetworkEvent;

    .line 235
    iget v0, p0, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    const/16 v1, 0xe

    const/16 v2, 0x12

    const/16 v3, 0xd

    const/4 v4, 0x1

    const-string v5, "NetworkEvent"

    if-eq v0, v3, :cond_0

    if-ne v0, v1, :cond_1

    :cond_0
    iget v0, p1, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    if-ne v0, v2, :cond_1

    iget-boolean v0, p1, Lcom/sec/internal/ims/net/NetworkEvent;->isEpdgConnected:Z

    if-eqz v0, :cond_1

    .line 239
    const-string v0, "isEpdgHOEvent: From IWLAN to LTE."

    invoke-static {v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 240
    return v4

    .line 241
    :cond_1
    iget v0, p0, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    if-ne v0, v2, :cond_3

    iget v0, p1, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    if-eq v0, v3, :cond_2

    if-ne v0, v1, :cond_3

    .line 244
    :cond_2
    const-string v0, "isEpdgHOEvent: From LTE to IWLAN."

    invoke-static {v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 245
    return v4

    .line 248
    :cond_3
    iget v0, p0, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    iget v1, p1, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    if-ne v0, v1, :cond_4

    iget-boolean v0, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isWifiConnected:Z

    iget-boolean v1, p1, Lcom/sec/internal/ims/net/NetworkEvent;->isWifiConnected:Z

    if-eq v0, v1, :cond_4

    .line 249
    const-string v0, "isEpdgHOEvent: Only wifi connection is changed."

    invoke-static {v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 250
    return v4

    .line 253
    :cond_4
    const/4 v0, 0x0

    return v0
.end method

.method public isVopsUpdated(Lcom/sec/internal/ims/net/NetworkEvent;)Lcom/sec/internal/ims/net/NetworkEvent$VopsState;
    .locals 3
    .param p1, "old"    # Lcom/sec/internal/ims/net/NetworkEvent;

    .line 220
    iget v0, p0, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    const/16 v1, 0xd

    if-ne v0, v1, :cond_1

    iget v0, p1, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/net/NetworkEvent;->voiceOverPs:Lcom/sec/internal/ims/util/VoPsIndication;

    iget-object v1, p1, Lcom/sec/internal/ims/net/NetworkEvent;->voiceOverPs:Lcom/sec/internal/ims/util/VoPsIndication;

    if-eq v0, v1, :cond_1

    sget-object v1, Lcom/sec/internal/ims/util/VoPsIndication;->UNKNOWN:Lcom/sec/internal/ims/util/VoPsIndication;

    if-eq v0, v1, :cond_1

    .line 225
    iget-object v0, p0, Lcom/sec/internal/ims/net/NetworkEvent;->voiceOverPs:Lcom/sec/internal/ims/util/VoPsIndication;

    sget-object v1, Lcom/sec/internal/ims/util/VoPsIndication;->SUPPORTED:Lcom/sec/internal/ims/util/VoPsIndication;

    if-ne v0, v1, :cond_0

    sget-object v0, Lcom/sec/internal/ims/net/NetworkEvent$VopsState;->ENABLED:Lcom/sec/internal/ims/net/NetworkEvent$VopsState;

    goto :goto_0

    .line 226
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/net/NetworkEvent$VopsState;->DISABLED:Lcom/sec/internal/ims/net/NetworkEvent$VopsState;

    :goto_0
    nop

    .line 227
    .local v0, "enabled":Lcom/sec/internal/ims/net/NetworkEvent$VopsState;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "VoPS changed. enabled = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "NetworkEvent"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    return-object v0

    .line 231
    .end local v0    # "enabled":Lcom/sec/internal/ims/net/NetworkEvent$VopsState;
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/net/NetworkEvent$VopsState;->KEEP:Lcom/sec/internal/ims/net/NetworkEvent$VopsState;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 210
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "NetworkEvent [network="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", voiceNetwork="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->voiceNetwork:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", voiceOverPs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->voiceOverPs:Lcom/sec/internal/ims/util/VoPsIndication;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", outOfService="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->outOfService:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isDataRoaming="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isDataRoaming:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isVoiceRoaming="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isVoiceRoaming:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", csOutOfService="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->csOutOfService:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isWifiConnected="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isWifiConnected:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isEpdgConnected="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isEpdgConnected:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isEpdgAvailable="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isEpdgAvailable:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", operatorNumeric="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->operatorNumeric:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", isPsOnlyReg="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isPsOnlyReg:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isDataConnected="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/net/NetworkEvent;->isDataStateConnected:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
