.class public Lcom/sec/internal/ims/volte2/SsacManager;
.super Landroid/os/Handler;
.source "SsacManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/volte2/SsacManager$SSACController;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "SsacManager"

.field private static final UNAVAILABE_FACTOR:I = 0x64


# instance fields
.field mIsAlwaysBarred:[Z

.field private final mModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

.field mVideo:Lcom/sec/internal/ims/volte2/SsacManager$SSACController;

.field mVoice:Lcom/sec/internal/ims/volte2/SsacManager$SSACController;

.field needReRegiAfterCall:[Z


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/volte2/VolteServiceModule;I)V
    .locals 2
    .param p1, "module"    # Lcom/sec/internal/ims/volte2/VolteServiceModule;
    .param p2, "phoneCount"    # I

    .line 43
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 44
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/SsacManager;->mModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 46
    new-array v0, p2, [Z

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/SsacManager;->needReRegiAfterCall:[Z

    .line 47
    new-array v0, p2, [Z

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/SsacManager;->mIsAlwaysBarred:[Z

    .line 48
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/SsacManager;->needReRegiAfterCall:[Z

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([ZZ)V

    .line 49
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/SsacManager;->mIsAlwaysBarred:[Z

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([ZZ)V

    .line 51
    new-instance v0, Lcom/sec/internal/ims/volte2/SsacManager$SSACController;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p0, p2}, Lcom/sec/internal/ims/volte2/SsacManager$SSACController;-><init>(ILcom/sec/internal/ims/volte2/SsacManager;I)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/SsacManager;->mVoice:Lcom/sec/internal/ims/volte2/SsacManager$SSACController;

    .line 52
    new-instance v0, Lcom/sec/internal/ims/volte2/SsacManager$SSACController;

    const/4 v1, 0x2

    invoke-direct {v0, v1, p0, p2}, Lcom/sec/internal/ims/volte2/SsacManager$SSACController;-><init>(ILcom/sec/internal/ims/volte2/SsacManager;I)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/SsacManager;->mVideo:Lcom/sec/internal/ims/volte2/SsacManager$SSACController;

    .line 53
    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/volte2/SsacManager;)Lcom/sec/internal/ims/volte2/VolteServiceModule;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/SsacManager;

    .line 30
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/SsacManager;->mModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    return-object v0
.end method

.method private reRegisterBySSAC(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 66
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "reRegisterBySSAC["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "] : updateRegistrationBySSAC ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/SsacManager;->mIsAlwaysBarred:[Z

    aget-boolean v1, v1, p1

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SsacManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    .line 68
    .local v0, "regiMgr":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/SsacManager;->mIsAlwaysBarred:[Z

    aget-boolean v1, v1, p1

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->updateRegistrationBySSAC(IZ)V

    .line 69
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 123
    iget v0, p1, Landroid/os/Message;->what:I

    if-nez v0, :cond_0

    .line 124
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 125
    .local v0, "phoneId":I
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/SsacManager;->needReRegiAfterCall:[Z

    aget-boolean v2, v1, v0

    if-eqz v2, :cond_0

    .line 126
    const/4 v2, 0x0

    aput-boolean v2, v1, v0

    .line 127
    const-string v1, "SsacManager"

    const-string v2, "Call Ended. Now update Registration By SSAC."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/volte2/SsacManager;->reRegisterBySSAC(I)V

    .line 131
    .end local v0    # "phoneId":I
    :cond_0
    return-void
.end method

.method public isCallBarred(II)Z
    .locals 1
    .param p1, "phoneId"    # I
    .param p2, "callType"    # I

    .line 56
    invoke-static {p2}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isE911Call(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 57
    const/4 v0, 0x0

    return v0

    .line 58
    :cond_0
    invoke-static {p2}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 59
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/SsacManager;->mVideo:Lcom/sec/internal/ims/volte2/SsacManager$SSACController;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/volte2/SsacManager$SSACController;->isCallBarred(I)Z

    move-result v0

    return v0

    .line 61
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/SsacManager;->mVoice:Lcom/sec/internal/ims/volte2/SsacManager$SSACController;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/volte2/SsacManager$SSACController;->isCallBarred(I)Z

    move-result v0

    return v0
.end method

.method public updateSSACInfo(IIIII)V
    .locals 8
    .param p1, "phoneId"    # I
    .param p2, "voiceFactor"    # I
    .param p3, "voiceTime"    # I
    .param p4, "videoFactor"    # I
    .param p5, "videoTime"    # I

    .line 72
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "updateSSACInfo["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "] : Voice("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ") Video("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SsacManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    const/16 v0, 0x64

    if-ne p2, v0, :cond_1

    .line 80
    if-eq p4, v0, :cond_0

    .line 81
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/SsacManager;->mVideo:Lcom/sec/internal/ims/volte2/SsacManager$SSACController;

    invoke-virtual {v0, p1, p4, p5}, Lcom/sec/internal/ims/volte2/SsacManager$SSACController;->updateSSACInfo(III)V

    .line 82
    const-string v0, "Update Video SSAC Info."

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    :cond_0
    const-string v0, "Voice factor 100 is unavailable value."

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    return-void

    .line 88
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/SsacManager;->mModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getImsRegistration(I)Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    .line 90
    .local v0, "reg":Lcom/sec/ims/ImsRegistration;
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/SsacManager;->mVoice:Lcom/sec/internal/ims/volte2/SsacManager$SSACController;

    invoke-virtual {v2, p1, p2, p3}, Lcom/sec/internal/ims/volte2/SsacManager$SSACController;->updateSSACInfo(III)V

    .line 91
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/SsacManager;->mVideo:Lcom/sec/internal/ims/volte2/SsacManager$SSACController;

    invoke-virtual {v2, p1, p4, p5}, Lcom/sec/internal/ims/volte2/SsacManager$SSACController;->updateSSACInfo(III)V

    .line 92
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v2

    .line 94
    .local v2, "regiMgr":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    const/4 v3, 0x1

    if-nez v0, :cond_2

    if-nez p2, :cond_2

    .line 97
    const-string/jumbo v4, "set regiMgr.setSSACPolicy as false."

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/SsacManager;->mIsAlwaysBarred:[Z

    aput-boolean v3, v1, p1

    .line 99
    const/4 v1, 0x0

    invoke-virtual {v2, p1, v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->setSSACPolicy(IZ)V

    .line 100
    return-void

    .line 103
    :cond_2
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v4

    .line 104
    .local v4, "mno":Lcom/sec/internal/ims/util/Mno;
    if-eqz v0, :cond_3

    .line 105
    invoke-virtual {v0}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v4

    .line 107
    :cond_3
    sget-object v5, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v5, :cond_5

    .line 108
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/SsacManager;->mVoice:Lcom/sec/internal/ims/volte2/SsacManager$SSACController;

    invoke-virtual {v5, p1}, Lcom/sec/internal/ims/volte2/SsacManager$SSACController;->isAlwaysBarred(I)Z

    move-result v5

    .line 109
    .local v5, "isAlwaysBarredNow":Z
    iget-object v6, p0, Lcom/sec/internal/ims/volte2/SsacManager;->mIsAlwaysBarred:[Z

    aget-boolean v7, v6, p1

    if-eq v7, v5, :cond_5

    .line 110
    aput-boolean v5, v6, p1

    .line 111
    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getTelephonyCallStatus(I)I

    move-result v6

    if-nez v6, :cond_4

    .line 112
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/SsacManager;->reRegisterBySSAC(I)V

    goto :goto_0

    .line 114
    :cond_4
    const-string v6, "A call is exist now. update Regi after this call terminated."

    invoke-static {v1, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 115
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/SsacManager;->needReRegiAfterCall:[Z

    aput-boolean v3, v1, p1

    .line 119
    .end local v5    # "isAlwaysBarredNow":Z
    :cond_5
    :goto_0
    return-void
.end method
