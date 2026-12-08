.class public Lcom/sec/internal/ims/volte2/util/ImsCallUtil;
.super Ljava/lang/Object;
.source "ImsCallUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/volte2/util/ImsCallUtil$ComposerData;,
        Lcom/sec/internal/ims/volte2/util/ImsCallUtil$NOTIFY_CALL_END_MODE;
    }
.end annotation


# static fields
.field public static final ECC_SERVICE_URN_DEFAULT:Ljava/lang/String; = "urn:service:sos"

.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 25
    const-class v0, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static convertCallEndReasonToFramework(II)I
    .locals 3
    .param p0, "endCallMode"    # I
    .param p1, "reason"    # I

    .line 64
    const/16 v0, 0xc8

    const/16 v1, 0xb

    const/4 v2, 0x2

    if-ne p0, v2, :cond_3

    .line 65
    const/4 v2, 0x7

    if-eq p1, v2, :cond_2

    if-eq p1, v1, :cond_1

    const/16 v1, 0xd

    if-eq p1, v1, :cond_0

    .line 73
    return v0

    .line 71
    :cond_0
    const/16 v0, 0x70a

    return v0

    .line 69
    :cond_1
    const/16 v0, 0x1e6

    return v0

    .line 67
    :cond_2
    const/16 v0, 0x454

    return v0

    .line 76
    :cond_3
    const/4 v2, 0x4

    if-eq p1, v2, :cond_c

    if-eq p1, v1, :cond_b

    const/16 v1, 0xc

    if-eq p1, v1, :cond_a

    const/16 v1, 0xe

    if-eq p1, v1, :cond_9

    const/16 v1, 0xf

    if-eq p1, v1, :cond_8

    const/16 v1, 0x14

    if-eq p1, v1, :cond_7

    const/16 v1, 0x15

    if-eq p1, v1, :cond_6

    const/16 v1, 0x1a

    if-eq p1, v1, :cond_5

    const/16 v1, 0x1b

    if-eq p1, v1, :cond_4

    .line 96
    return v0

    .line 90
    :cond_4
    const/16 v0, 0x1778

    return v0

    .line 92
    :cond_5
    const/16 v0, 0x1779

    return v0

    .line 94
    :cond_6
    const/16 v0, 0x6a7

    return v0

    .line 88
    :cond_7
    const/16 v0, 0x1777

    return v0

    .line 84
    :cond_8
    const/16 v0, 0x6a5

    return v0

    .line 82
    :cond_9
    const/16 v0, 0x45b

    return v0

    .line 80
    :cond_a
    const/16 v0, 0x9c7

    return v0

    .line 86
    :cond_b
    const/16 v0, 0x4b1

    return v0

    .line 78
    :cond_c
    const/16 v0, 0x453

    return v0
.end method

.method public static convertDeregiReason(I)I
    .locals 1
    .param p0, "reason"    # I

    .line 54
    const/16 v0, 0x21

    if-eq p0, v0, :cond_0

    .line 59
    const/16 v0, 0xe

    return v0

    .line 56
    :cond_0
    const/16 v0, 0xa

    return v0
.end method

.method public static convertSpecialChar(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p0, "uri"    # Ljava/lang/String;

    .line 181
    const-string v0, "%23"

    .line 184
    .local v0, "ESC_SEQUENCE_POUND":Ljava/lang/String;
    const-string v1, "#"

    .line 186
    .local v1, "POUND":Ljava/lang/String;
    if-eqz p0, :cond_1

    .line 187
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 189
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 191
    :cond_0
    return-object p0

    .line 193
    :cond_1
    const/4 v2, 0x0

    return-object v2
.end method

.method public static getRemoteCallerId(Lcom/sec/ims/util/NameAddr;Lcom/sec/internal/ims/util/Mno;)Ljava/lang/String;
    .locals 4
    .param p0, "addr"    # Lcom/sec/ims/util/NameAddr;
    .param p1, "mno"    # Lcom/sec/internal/ims/util/Mno;

    .line 223
    const/4 v0, 0x0

    .line 225
    .local v0, "callerId":Ljava/lang/String;
    if-eqz p0, :cond_4

    .line 226
    invoke-virtual {p0}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    .line 227
    .local v1, "uri":Lcom/sec/ims/util/ImsUri;
    if-eqz p1, :cond_2

    .line 228
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-eq p1, v2, :cond_1

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->CTC:Lcom/sec/internal/ims/util/Mno;

    if-eq p1, v2, :cond_1

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->CTCMO:Lcom/sec/internal/ims/util/Mno;

    if-eq p1, v2, :cond_1

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->MDMN:Lcom/sec/internal/ims/util/Mno;

    if-eq p1, v2, :cond_1

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->RAKUTEN_JAPAN:Lcom/sec/internal/ims/util/Mno;

    if-ne p1, v2, :cond_0

    goto :goto_0

    .line 232
    :cond_0
    if-eqz v1, :cond_2

    .line 233
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne p1, v2, :cond_2

    .line 234
    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->removeUriPlusPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 231
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/sec/ims/util/NameAddr;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    .line 239
    :cond_2
    :goto_1
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 240
    if-eqz v1, :cond_4

    .line 241
    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->getUriType()Lcom/sec/ims/util/ImsUri$UriType;

    move-result-object v2

    sget-object v3, Lcom/sec/ims/util/ImsUri$UriType;->URN:Lcom/sec/ims/util/ImsUri$UriType;

    if-ne v2, v3, :cond_3

    .line 243
    sget-object v2, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->LOG_TAG:Ljava/lang/String;

    const-string v3, "getRemoteCallerId: dialing number for Urn from display name"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    invoke-virtual {p0}, Lcom/sec/ims/util/NameAddr;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    .line 246
    :cond_3
    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v0

    .line 247
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TELKOM_SOUTHAFRICA:Lcom/sec/internal/ims/util/Mno;

    if-ne p1, v2, :cond_4

    .line 248
    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->getPhoneContext()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_4

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->getUriType()Lcom/sec/ims/util/ImsUri$UriType;

    move-result-object v2

    sget-object v3, Lcom/sec/ims/util/ImsUri$UriType;->TEL_URI:Lcom/sec/ims/util/ImsUri$UriType;

    if-ne v2, v3, :cond_4

    .line 249
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->getPhoneContext()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 257
    .end local v1    # "uri":Lcom/sec/ims/util/ImsUri;
    :cond_4
    :goto_2
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 258
    sget-object v1, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->LOG_TAG:Ljava/lang/String;

    const-string v2, "getRemoteCallerId: indefinite."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    const-string v0, "anonymous"

    .line 261
    :cond_5
    sget-object v1, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getRemoteCallerId: callerId = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 262
    invoke-static {v0}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->convertSpecialChar(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static isCSFBbySIPErrorCode(I)Z
    .locals 3
    .param p0, "errorCode"    # I

    .line 270
    sget-object v0, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isCSFBbySIPErrorCode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 271
    sparse-switch p0, :sswitch_data_0

    .line 291
    const/4 v0, 0x0

    return v0

    .line 289
    :sswitch_0
    const/4 v0, 0x1

    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x17c -> :sswitch_0
        0x190 -> :sswitch_0
        0x193 -> :sswitch_0
        0x194 -> :sswitch_0
        0x195 -> :sswitch_0
        0x196 -> :sswitch_0
        0x198 -> :sswitch_0
        0x19f -> :sswitch_0
        0x1e0 -> :sswitch_0
        0x1e4 -> :sswitch_0
        0x1e8 -> :sswitch_0
        0x1f4 -> :sswitch_0
        0x1f7 -> :sswitch_0
        0x25b -> :sswitch_0
        0x25c -> :sswitch_0
        0x25e -> :sswitch_0
        0x458 -> :sswitch_0
    .end sparse-switch
.end method

.method public static isCameraUsingCall(I)Z
    .locals 1
    .param p0, "callType"    # I

    .line 140
    invoke-static {p0}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    if-eq p0, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isE911Call(I)Z
    .locals 1
    .param p0, "callType"    # I

    .line 296
    const/4 v0, 0x7

    if-eq p0, v0, :cond_0

    const/16 v0, 0x8

    if-eq p0, v0, :cond_0

    const/16 v0, 0xd

    if-eq p0, v0, :cond_0

    const/16 v0, 0x12

    if-eq p0, v0, :cond_0

    const/16 v0, 0x13

    if-eq p0, v0, :cond_0

    .line 304
    const/4 v0, 0x0

    return v0

    .line 302
    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public static isImsForbiddenError(Lcom/sec/ims/util/SipError;)Z
    .locals 3
    .param p0, "error"    # Lcom/sec/ims/util/SipError;

    .line 112
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 113
    return v0

    .line 115
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/util/SipErrorBase;->FORBIDDEN:Lcom/sec/ims/util/SipError;

    invoke-virtual {v1}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v1

    invoke-virtual {p0}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v2

    if-ne v1, v2, :cond_1

    .line 116
    invoke-virtual {p0}, Lcom/sec/ims/util/SipError;->getReason()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 117
    invoke-virtual {p0}, Lcom/sec/ims/util/SipError;->getReason()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Forbidden"

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 118
    invoke-virtual {p0}, Lcom/sec/ims/util/SipError;->getReason()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Registered"

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    nop

    .line 115
    :goto_0
    return v0
.end method

.method public static isImsOutageError(Lcom/sec/ims/util/SipError;)Z
    .locals 3
    .param p0, "error"    # Lcom/sec/ims/util/SipError;

    .line 102
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 103
    return v0

    .line 105
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/util/SipErrorVzw;->IMS_OUTAGE:Lcom/sec/ims/util/SipError;

    invoke-virtual {v1}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v1

    invoke-virtual {p0}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v2

    if-ne v1, v2, :cond_1

    .line 106
    invoke-virtual {p0}, Lcom/sec/ims/util/SipError;->getReason()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 107
    invoke-virtual {p0}, Lcom/sec/ims/util/SipError;->getReason()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Outage"

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    nop

    .line 105
    :goto_0
    return v0
.end method

.method public static isOneWayVideoCall(I)Z
    .locals 1
    .param p0, "callType"    # I

    .line 352
    const/4 v0, 0x4

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-ne p0, v0, :cond_0

    goto :goto_0

    .line 356
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 354
    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public static isRttCall(I)Z
    .locals 1
    .param p0, "callType"    # I

    .line 156
    packed-switch p0, :pswitch_data_0

    .line 165
    const/4 v0, 0x0

    return v0

    .line 163
    :pswitch_0
    const/4 v0, 0x1

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0xe
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public static isRttEmergencyCall(I)Z
    .locals 1
    .param p0, "callType"    # I

    .line 170
    const/16 v0, 0x12

    if-eq p0, v0, :cond_0

    const/16 v0, 0x13

    if-eq p0, v0, :cond_0

    .line 175
    const/4 v0, 0x0

    return v0

    .line 173
    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public static isSamsungFmcConnected()Z
    .locals 5

    .line 360
    const-string v0, "isSamsungFmcConnected - "

    const/4 v1, 0x0

    .line 362
    .local v1, "ret":Z
    :try_start_0
    const-string/jumbo v2, "voip"

    invoke-static {v2}, Landroid/os/ServiceManager;->checkService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/os/IVoIPInterface$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/IVoIPInterface;

    move-result-object v2

    .line 363
    .local v2, "voipCall":Landroid/os/IVoIPInterface;
    if-eqz v2, :cond_0

    .line 364
    invoke-interface {v2}, Landroid/os/IVoIPInterface;->isVoIPActivated()Z

    move-result v3

    move v1, v3

    .line 366
    :cond_0
    sget-object v3, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 369
    nop

    .end local v2    # "voipCall":Landroid/os/IVoIPInterface;
    goto :goto_0

    .line 367
    :catch_0
    move-exception v2

    .line 368
    .local v2, "e":Ljava/lang/Exception;
    sget-object v3, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 370
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_0
    return v1
.end method

.method public static isSilentRedialEnabled(Landroid/content/Context;I)Z
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "phoneId"    # I

    .line 266
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string/jumbo v1, "silent_redial"

    invoke-static {p0, v1, v0, p1}, Lcom/sec/internal/ims/config/DmConfigHelper;->readBool(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Boolean;I)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public static isTimerVzwExpiredError(Lcom/sec/ims/util/SipError;)Z
    .locals 2
    .param p0, "error"    # Lcom/sec/ims/util/SipError;

    .line 123
    invoke-virtual {p0}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v0

    const/16 v1, 0x9c5

    if-ne v1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isTtyCall(I)Z
    .locals 1
    .param p0, "callType"    # I

    .line 145
    packed-switch p0, :pswitch_data_0

    .line 151
    const/4 v0, 0x0

    return v0

    .line 149
    :pswitch_0
    const/4 v0, 0x1

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x9
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public static isUpgradeCall(II)Z
    .locals 6
    .param p0, "oldCallType"    # I
    .param p1, "newCallType"    # I

    .line 309
    const/4 v0, 0x3

    const/4 v1, 0x4

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eq p0, v3, :cond_a

    const/16 v5, 0x9

    if-eq p0, v5, :cond_a

    const/16 v5, 0xa

    if-eq p0, v5, :cond_a

    const/16 v5, 0xb

    if-ne p0, v5, :cond_0

    goto :goto_0

    .line 320
    :cond_0
    if-ne p0, v2, :cond_1

    .line 321
    return v4

    .line 322
    :cond_1
    if-ne p0, v1, :cond_3

    .line 323
    if-ne p1, v2, :cond_2

    .line 324
    return v3

    .line 327
    :cond_2
    return v4

    .line 328
    :cond_3
    if-ne p0, v0, :cond_5

    .line 329
    if-ne p1, v2, :cond_4

    .line 330
    return v3

    .line 333
    :cond_4
    return v4

    .line 334
    :cond_5
    const/4 v0, 0x7

    if-ne p0, v0, :cond_7

    .line 335
    const/16 v0, 0x8

    if-ne p1, v0, :cond_6

    .line 336
    return v3

    .line 339
    :cond_6
    return v4

    .line 340
    :cond_7
    const/4 v0, 0x5

    if-ne p0, v0, :cond_9

    .line 341
    const/4 v0, 0x6

    if-ne p1, v0, :cond_8

    .line 342
    return v3

    .line 345
    :cond_8
    return v4

    .line 348
    :cond_9
    return v4

    .line 313
    :cond_a
    :goto_0
    if-eq p1, v2, :cond_c

    if-eq p1, v1, :cond_c

    if-ne p1, v0, :cond_b

    goto :goto_1

    .line 319
    :cond_b
    return v4

    .line 316
    :cond_c
    :goto_1
    return v3
.end method

.method public static isVideoCall(I)Z
    .locals 1
    .param p0, "callType"    # I

    .line 127
    const/4 v0, 0x2

    if-eq p0, v0, :cond_0

    const/4 v0, 0x3

    if-eq p0, v0, :cond_0

    const/4 v0, 0x4

    if-eq p0, v0, :cond_0

    const/4 v0, 0x6

    if-eq p0, v0, :cond_0

    const/16 v0, 0x8

    if-eq p0, v0, :cond_0

    .line 135
    const/4 v0, 0x0

    return v0

    .line 133
    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public static removeUriPlusPrefix(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p0, "uri"    # Ljava/lang/String;

    .line 197
    move-object v0, p0

    .line 198
    .local v0, "trimUri":Ljava/lang/String;
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x3

    if-lt v1, v2, :cond_0

    const-string v1, "+1"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 199
    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 201
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/util/os/Debug;->isProductShip()I

    move-result v1

    if-nez v1, :cond_1

    .line 202
    sget-object v1, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "removeUriPlusPrefix : ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "] -> : ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 204
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "removeUriPlusPrefix : [ xxxxxxxxxxx ] -> : [ xxxxxxxxxxx ]"

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 206
    :goto_0
    return-object v0
.end method

.method public static removeUriPlusPrefix(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p0, "uri"    # Ljava/lang/String;
    .param p1, "prefix"    # Ljava/lang/String;
    .param p2, "replace"    # Ljava/lang/String;

    .line 210
    move-object v0, p0

    .line 211
    .local v0, "trimUri":Ljava/lang/String;
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    if-lt v1, v2, :cond_0

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 212
    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 214
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/util/os/Debug;->isProductShip()I

    move-result v1

    if-nez v1, :cond_1

    .line 215
    sget-object v1, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "removeUriPlusPrefix : ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "] -> : ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 217
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "removeUriPlusPrefix : [ xxxxxxxxxxx ] -> : [ xxxxxxxxxxx ]"

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 219
    :goto_0
    return-object v0
.end method
