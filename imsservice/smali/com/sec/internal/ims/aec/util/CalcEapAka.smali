.class public Lcom/sec/internal/ims/aec/util/CalcEapAka;
.super Landroid/os/Handler;
.source "CalcEapAka.java"


# static fields
.field private static final HANDLE_REQUEST_SIM_AUTHENTICATION:I = 0x0

.field private static final HANDLE_RESPONSE_SIM_AUTHENTICATION:I = 0x1

.field public static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final mImsi:Ljava/lang/String;

.field private final mPhoneId:I

.field private mReplyTo:Landroid/os/Message;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 12
    const-class v0, Lcom/sec/internal/ims/aec/util/CalcEapAka;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/aec/util/CalcEapAka;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;)V
    .locals 0
    .param p1, "phoneId"    # I
    .param p2, "imsi"    # Ljava/lang/String;

    .line 23
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 24
    iput p1, p0, Lcom/sec/internal/ims/aec/util/CalcEapAka;->mPhoneId:I

    .line 25
    iput-object p2, p0, Lcom/sec/internal/ims/aec/util/CalcEapAka;->mImsi:Ljava/lang/String;

    .line 26
    return-void
.end method

.method private getRealm(Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .param p1, "operator"    # Ljava/lang/String;

    .line 91
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 92
    const-string v0, ""

    .local v0, "mcc":Ljava/lang/String;
    const-string v1, ""

    .line 93
    .local v1, "mnc":Ljava/lang/String;
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x5

    const/4 v5, 0x3

    if-ne v2, v4, :cond_0

    .line 94
    invoke-virtual {p1, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 95
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "0"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 96
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v4, 0x6

    if-ne v2, v4, :cond_1

    .line 97
    invoke-virtual {p1, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 98
    invoke-virtual {p1, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 100
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/aec/util/CalcEapAka;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getRealm: operator wrong "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget v4, p0, Lcom/sec/internal/ims/aec/util/CalcEapAka;->mPhoneId:I

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 103
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "nai.epc.mnc"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 104
    .local v2, "realm":Ljava/lang/StringBuilder;
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".mcc"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".3gppnetwork.org"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 106
    sget-object v3, Lcom/sec/internal/ims/aec/util/CalcEapAka;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getRealm: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget v5, p0, Lcom/sec/internal/ims/aec/util/CalcEapAka;->mPhoneId:I

    invoke-static {v3, v4, v5}, Lcom/sec/internal/ims/aec/util/AECLog;->s(Ljava/lang/String;Ljava/lang/String;I)V

    .line 108
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 110
    .end local v0    # "mcc":Ljava/lang/String;
    .end local v1    # "mnc":Ljava/lang/String;
    .end local v2    # "realm":Ljava/lang/StringBuilder;
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/aec/util/CalcEapAka;->LOG_TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/aec/util/CalcEapAka;->mPhoneId:I

    const-string v2, "getRealm: operator null"

    invoke-static {v0, v2, v1}, Lcom/sec/internal/ims/aec/util/AECLog;->e(Ljava/lang/String;Ljava/lang/String;I)V

    .line 111
    const/4 v0, 0x0

    return-object v0
.end method

.method private msgToString(I)Ljava/lang/String;
    .locals 1
    .param p1, "msg"    # I

    .line 131
    if-eqz p1, :cond_1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    .line 139
    const-string v0, "UNKNOWN"

    .local v0, "ret":Ljava/lang/String;
    goto :goto_0

    .line 136
    .end local v0    # "ret":Ljava/lang/String;
    :cond_0
    const-string v0, "HANDLE_RESPONSE_SIM_AUTHENTICATION"

    .line 137
    .restart local v0    # "ret":Ljava/lang/String;
    goto :goto_0

    .line 133
    .end local v0    # "ret":Ljava/lang/String;
    :cond_1
    const-string v0, "HANDLE_REQUEST_SIM_AUTHENTICATION"

    .line 134
    .restart local v0    # "ret":Ljava/lang/String;
    nop

    .line 141
    :goto_0
    return-object v0
.end method

.method private processSimAuthResponse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "akaChallenge"    # Ljava/lang/String;
    .param p2, "simResponse"    # Ljava/lang/String;
    .param p3, "imsiEap"    # Ljava/lang/String;

    .line 68
    sget-object v0, Lcom/sec/internal/ims/aec/util/CalcEapAka;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "processSimAuthResponse: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/sec/internal/ims/aec/util/CalcEapAka;->mPhoneId:I

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/aec/util/AECLog;->s(Ljava/lang/String;Ljava/lang/String;I)V

    .line 69
    iget-object v0, p0, Lcom/sec/internal/ims/aec/util/CalcEapAka;->mReplyTo:Landroid/os/Message;

    invoke-static {p1, p2, p3}, Lcom/sec/internal/ims/aec/util/AkaEapAuthHelper;->generateChallengeResponse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 70
    iget-object v0, p0, Lcom/sec/internal/ims/aec/util/CalcEapAka;->mReplyTo:Landroid/os/Message;

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 71
    return-void
.end method

.method private requestSimAuthentication(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .param p1, "nonce"    # Ljava/lang/String;
    .param p2, "akaChallenge"    # Ljava/lang/String;

    .line 55
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/aec/util/CalcEapAka;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 56
    .local v0, "msg":Landroid/os/Message;
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 57
    .local v1, "dataMap":Landroid/os/Bundle;
    const-string v2, "akaChallenge"

    invoke-virtual {v1, v2, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/util/CalcEapAka;->getImsiEap()Ljava/lang/String;

    move-result-object v2

    const-string v3, "imsiEap"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    invoke-virtual {v0, v1}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 61
    iget v2, p0, Lcom/sec/internal/ims/aec/util/CalcEapAka;->mPhoneId:I

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v2

    .line 62
    .local v2, "simMgr":Lcom/sec/internal/ims/imsservice/SimManager;
    if-eqz v2, :cond_0

    .line 63
    invoke-virtual {v2, p1, v0}, Lcom/sec/internal/ims/imsservice/SimManager;->requestIsimAuthentication(Ljava/lang/String;Landroid/os/Message;)V

    .line 65
    :cond_0
    return-void
.end method


# virtual methods
.method public decodeChallenge(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "akaChallenge"    # Ljava/lang/String;

    .line 74
    invoke-static {p1}, Lcom/sec/internal/ims/aec/util/AkaEapAuthHelper;->decodeChallenge(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getImsi()Ljava/lang/String;
    .locals 1

    .line 87
    iget-object v0, p0, Lcom/sec/internal/ims/aec/util/CalcEapAka;->mImsi:Ljava/lang/String;

    return-object v0
.end method

.method public getImsiEap()Ljava/lang/String;
    .locals 5

    .line 116
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 118
    .local v0, "imsiEap":Ljava/lang/StringBuilder;
    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/util/CalcEapAka;->getSimOperator()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/aec/util/CalcEapAka;->getRealm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 120
    .local v1, "realm":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/util/CalcEapAka;->getImsi()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 121
    const-string v2, "0"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/util/CalcEapAka;->getImsi()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "@"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 124
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/aec/util/CalcEapAka;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getImsiEap: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget v4, p0, Lcom/sec/internal/ims/aec/util/CalcEapAka;->mPhoneId:I

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/aec/util/AECLog;->s(Ljava/lang/String;Ljava/lang/String;I)V

    .line 126
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method public getSimOperator()Ljava/lang/String;
    .locals 2

    .line 78
    iget v0, p0, Lcom/sec/internal/ims/aec/util/CalcEapAka;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 79
    .local v0, "simMgr":Lcom/sec/internal/ims/imsservice/SimManager;
    if-eqz v0, :cond_0

    .line 80
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimOperator()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 82
    :cond_0
    const/4 v1, 0x0

    return-object v1
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 30
    sget-object v0, Lcom/sec/internal/ims/aec/util/CalcEapAka;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "message: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/aec/util/CalcEapAka;->msgToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/sec/internal/ims/aec/util/CalcEapAka;->mPhoneId:I

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 31
    iget v0, p1, Landroid/os/Message;->what:I

    const-string v1, "akaChallenge"

    if-eqz v0, :cond_1

    const/4 v2, 0x1

    if-eq v0, v2, :cond_0

    goto :goto_0

    .line 36
    :cond_0
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    const-string v3, "imsiEap"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v0, v1, v2}, Lcom/sec/internal/ims/aec/util/CalcEapAka;->processSimAuthResponse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 37
    goto :goto_0

    .line 33
    :cond_1
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    const-string v2, "nonce"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/aec/util/CalcEapAka;->requestSimAuthentication(Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    nop

    .line 41
    :goto_0
    return-void
.end method

.method public requestEapChallengeResp(Landroid/os/Message;Ljava/lang/String;)V
    .locals 4
    .param p1, "replyTo"    # Landroid/os/Message;
    .param p2, "akaChallenge"    # Ljava/lang/String;

    .line 44
    iput-object p1, p0, Lcom/sec/internal/ims/aec/util/CalcEapAka;->mReplyTo:Landroid/os/Message;

    .line 45
    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/util/CalcEapAka;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    .line 46
    .local v0, "msg":Landroid/os/Message;
    const/4 v1, 0x0

    iput v1, v0, Landroid/os/Message;->what:I

    .line 47
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 48
    .local v1, "bundle":Landroid/os/Bundle;
    invoke-static {p2}, Lcom/sec/internal/ims/aec/util/AkaEapAuthHelper;->getNonce(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "nonce"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    const-string v2, "akaChallenge"

    invoke-virtual {v1, v2, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    invoke-virtual {v0, v1}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 51
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/aec/util/CalcEapAka;->sendMessage(Landroid/os/Message;)Z

    .line 52
    return-void
.end method
