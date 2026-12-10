.class final Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;
.super Lcom/android/ims/internal/IImsCallSession$Stub;
.source "SecCompatImsService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->wrapCallSession(Lcom/android/ims/internal/IImsCallSession;)Lcom/android/ims/internal/IImsCallSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$base:Lcom/android/ims/internal/IImsCallSession;


# direct methods
.method constructor <init>(Lcom/android/ims/internal/IImsCallSession;)V
    .registers 2

    .line 1009
    iput-object p1, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->val$base:Lcom/android/ims/internal/IImsCallSession;

    invoke-direct {p0}, Lcom/android/ims/internal/IImsCallSession$Stub;-><init>()V

    return-void
.end method

.method static synthetic lambda$accept$5(Lcom/android/ims/internal/IImsCallSession;ILandroid/telephony/ims/ImsStreamMediaProfile;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1076
    invoke-interface {p0, p1, p2}, Lcom/android/ims/internal/IImsCallSession;->accept(ILandroid/telephony/ims/ImsStreamMediaProfile;)V

    return-void
.end method

.method static synthetic lambda$deflect$6(Lcom/android/ims/internal/IImsCallSession;Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1081
    invoke-interface {p0, p1}, Lcom/android/ims/internal/IImsCallSession;->deflect(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$extendToConference$12(Lcom/android/ims/internal/IImsCallSession;[Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1117
    invoke-interface {p0, p1}, Lcom/android/ims/internal/IImsCallSession;->extendToConference([Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$getProperty$0(Lcom/android/ims/internal/IImsCallSession;Ljava/lang/String;)Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1037
    invoke-interface {p0, p1}, Lcom/android/ims/internal/IImsCallSession;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$hold$9(Lcom/android/ims/internal/IImsCallSession;Landroid/telephony/ims/ImsStreamMediaProfile;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1096
    invoke-interface {p0, p1}, Lcom/android/ims/internal/IImsCallSession;->hold(Landroid/telephony/ims/ImsStreamMediaProfile;)V

    return-void
.end method

.method static synthetic lambda$inviteParticipants$13(Lcom/android/ims/internal/IImsCallSession;[Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1122
    invoke-interface {p0, p1}, Lcom/android/ims/internal/IImsCallSession;->inviteParticipants([Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$reject$7(Lcom/android/ims/internal/IImsCallSession;I)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1086
    invoke-interface {p0, p1}, Lcom/android/ims/internal/IImsCallSession;->reject(I)V

    return-void
.end method

.method static synthetic lambda$removeParticipants$14(Lcom/android/ims/internal/IImsCallSession;[Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1127
    invoke-interface {p0, p1}, Lcom/android/ims/internal/IImsCallSession;->removeParticipants([Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$resume$10(Lcom/android/ims/internal/IImsCallSession;Landroid/telephony/ims/ImsStreamMediaProfile;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1101
    invoke-interface {p0, p1}, Lcom/android/ims/internal/IImsCallSession;->resume(Landroid/telephony/ims/ImsStreamMediaProfile;)V

    return-void
.end method

.method static synthetic lambda$sendDtmf$15(Lcom/android/ims/internal/IImsCallSession;CLandroid/os/Message;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1132
    invoke-interface {p0, p1, p2}, Lcom/android/ims/internal/IImsCallSession;->sendDtmf(CLandroid/os/Message;)V

    return-void
.end method

.method static synthetic lambda$sendRttMessage$20(Lcom/android/ims/internal/IImsCallSession;Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1173
    invoke-interface {p0, p1}, Lcom/android/ims/internal/IImsCallSession;->sendRttMessage(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$sendRttModifyRequest$18(Lcom/android/ims/internal/IImsCallSession;Landroid/telephony/ims/ImsCallProfile;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1163
    invoke-interface {p0, p1}, Lcom/android/ims/internal/IImsCallSession;->sendRttModifyRequest(Landroid/telephony/ims/ImsCallProfile;)V

    return-void
.end method

.method static synthetic lambda$sendRttModifyResponse$19(Lcom/android/ims/internal/IImsCallSession;Z)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1168
    invoke-interface {p0, p1}, Lcom/android/ims/internal/IImsCallSession;->sendRttModifyResponse(Z)V

    return-void
.end method

.method static synthetic lambda$sendUssd$17(Lcom/android/ims/internal/IImsCallSession;Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1147
    invoke-interface {p0, p1}, Lcom/android/ims/internal/IImsCallSession;->sendUssd(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$setListener$1(Lcom/android/ims/internal/IImsCallSession;Landroid/telephony/ims/aidl/IImsCallSessionListener;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1054
    invoke-interface {p0, p1}, Lcom/android/ims/internal/IImsCallSession;->setListener(Landroid/telephony/ims/aidl/IImsCallSessionListener;)V

    return-void
.end method

.method static synthetic lambda$setMute$2(Lcom/android/ims/internal/IImsCallSession;Z)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1059
    invoke-interface {p0, p1}, Lcom/android/ims/internal/IImsCallSession;->setMute(Z)V

    return-void
.end method

.method static synthetic lambda$start$3(Lcom/android/ims/internal/IImsCallSession;Ljava/lang/String;Landroid/telephony/ims/ImsCallProfile;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1064
    invoke-interface {p0, p1, p2}, Lcom/android/ims/internal/IImsCallSession;->start(Ljava/lang/String;Landroid/telephony/ims/ImsCallProfile;)V

    return-void
.end method

.method static synthetic lambda$startConference$4(Lcom/android/ims/internal/IImsCallSession;[Ljava/lang/String;Landroid/telephony/ims/ImsCallProfile;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1070
    invoke-interface {p0, p1, p2}, Lcom/android/ims/internal/IImsCallSession;->startConference([Ljava/lang/String;Landroid/telephony/ims/ImsCallProfile;)V

    return-void
.end method

.method static synthetic lambda$startDtmf$16(Lcom/android/ims/internal/IImsCallSession;C)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1137
    invoke-interface {p0, p1}, Lcom/android/ims/internal/IImsCallSession;->startDtmf(C)V

    return-void
.end method

.method static synthetic lambda$terminate$8(Lcom/android/ims/internal/IImsCallSession;I)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1091
    invoke-interface {p0, p1}, Lcom/android/ims/internal/IImsCallSession;->terminate(I)V

    return-void
.end method

.method static synthetic lambda$update$11(Lcom/android/ims/internal/IImsCallSession;ILandroid/telephony/ims/ImsStreamMediaProfile;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1112
    invoke-interface {p0, p1, p2}, Lcom/android/ims/internal/IImsCallSession;->update(ILandroid/telephony/ims/ImsStreamMediaProfile;)V

    return-void
.end method


# virtual methods
.method public accept(ILandroid/telephony/ims/ImsStreamMediaProfile;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1076
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$h1mm85Z1a_ktb8Ag7s0accnKegw;

    invoke-direct {v1, v0, p1, p2}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$h1mm85Z1a_ktb8Ag7s0accnKegw;-><init>(Lcom/android/ims/internal/IImsCallSession;ILandroid/telephony/ims/ImsStreamMediaProfile;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$1100(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V

    .line 1077
    return-void
.end method

.method public close()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1012
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->val$base:Lcom/android/ims/internal/IImsCallSession;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lcom/google/ims/-$$Lambda$YuMNEB4zeyUX1MrGpdba2mvFDSk;

    invoke-direct {v1, v0}, Lcom/google/ims/-$$Lambda$YuMNEB4zeyUX1MrGpdba2mvFDSk;-><init>(Lcom/android/ims/internal/IImsCallSession;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$1100(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V

    .line 1013
    return-void
.end method

.method public deflect(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1081
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$nH-uhSEsMGCCStY30VEPVDu9d_E;

    invoke-direct {v1, v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$nH-uhSEsMGCCStY30VEPVDu9d_E;-><init>(Lcom/android/ims/internal/IImsCallSession;Ljava/lang/String;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$1100(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V

    .line 1082
    return-void
.end method

.method public extendToConference([Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1117
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$5bcfG4XyNomOx7O11hYL7UAIhg4;

    invoke-direct {v1, v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$5bcfG4XyNomOx7O11hYL7UAIhg4;-><init>(Lcom/android/ims/internal/IImsCallSession;[Ljava/lang/String;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$1100(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V

    .line 1118
    return-void
.end method

.method public getCallId()Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1017
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->val$base:Lcom/android/ims/internal/IImsCallSession;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lcom/google/ims/-$$Lambda$cBmKJHf3lKLiDd64xjJlOSPa1Lg;

    invoke-direct {v1, v0}, Lcom/google/ims/-$$Lambda$cBmKJHf3lKLiDd64xjJlOSPa1Lg;-><init>(Lcom/android/ims/internal/IImsCallSession;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->withClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionCall;)Ljava/lang/Object;
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$1200(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionCall;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getCallProfile()Landroid/telephony/ims/ImsCallProfile;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1022
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->val$base:Lcom/android/ims/internal/IImsCallSession;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lcom/google/ims/-$$Lambda$QrUlNkgyI0p3O1ywU6YSF61zASU;

    invoke-direct {v1, v0}, Lcom/google/ims/-$$Lambda$QrUlNkgyI0p3O1ywU6YSF61zASU;-><init>(Lcom/android/ims/internal/IImsCallSession;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->withClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionCall;)Ljava/lang/Object;
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$1200(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionCall;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/ims/ImsCallProfile;

    return-object v0
.end method

.method public getLocalCallProfile()Landroid/telephony/ims/ImsCallProfile;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1027
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->val$base:Lcom/android/ims/internal/IImsCallSession;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lcom/google/ims/-$$Lambda$ZhDlBaIdYZIXcMWO3e_3fNhiKcs;

    invoke-direct {v1, v0}, Lcom/google/ims/-$$Lambda$ZhDlBaIdYZIXcMWO3e_3fNhiKcs;-><init>(Lcom/android/ims/internal/IImsCallSession;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->withClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionCall;)Ljava/lang/Object;
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$1200(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionCall;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/ims/ImsCallProfile;

    return-object v0
.end method

.method public getProperty(Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1037
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$hAKjRyI98Xky7DjD2glM1n2JiyE;

    invoke-direct {v1, v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$hAKjRyI98Xky7DjD2glM1n2JiyE;-><init>(Lcom/android/ims/internal/IImsCallSession;Ljava/lang/String;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->withClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionCall;)Ljava/lang/Object;
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$1200(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionCall;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public getRemoteCallProfile()Landroid/telephony/ims/ImsCallProfile;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1032
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->val$base:Lcom/android/ims/internal/IImsCallSession;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lcom/google/ims/-$$Lambda$lcn5PFX93nBWZvePchEBA9mfBHM;

    invoke-direct {v1, v0}, Lcom/google/ims/-$$Lambda$lcn5PFX93nBWZvePchEBA9mfBHM;-><init>(Lcom/android/ims/internal/IImsCallSession;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->withClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionCall;)Ljava/lang/Object;
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$1200(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionCall;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/ims/ImsCallProfile;

    return-object v0
.end method

.method public getState()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1042
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->val$base:Lcom/android/ims/internal/IImsCallSession;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lcom/google/ims/-$$Lambda$QhICC8kB2HvlKC_3WChbd9muRVs;

    invoke-direct {v1, v0}, Lcom/google/ims/-$$Lambda$QhICC8kB2HvlKC_3WChbd9muRVs;-><init>(Lcom/android/ims/internal/IImsCallSession;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->withClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionCall;)Ljava/lang/Object;
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$1200(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionCall;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getVideoCallProvider()Lcom/android/ims/internal/IImsVideoCallProvider;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1152
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->val$base:Lcom/android/ims/internal/IImsCallSession;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lcom/google/ims/-$$Lambda$g7Cew1f6AcwbrHki_jFg3lv0BFg;

    invoke-direct {v1, v0}, Lcom/google/ims/-$$Lambda$g7Cew1f6AcwbrHki_jFg3lv0BFg;-><init>(Lcom/android/ims/internal/IImsCallSession;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->withClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionCall;)Ljava/lang/Object;
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$1200(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionCall;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/internal/IImsVideoCallProvider;

    return-object v0
.end method

.method public hold(Landroid/telephony/ims/ImsStreamMediaProfile;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1096
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$kADRPIv6NLImxU0GBgWrSSOTv0c;

    invoke-direct {v1, v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$kADRPIv6NLImxU0GBgWrSSOTv0c;-><init>(Lcom/android/ims/internal/IImsCallSession;Landroid/telephony/ims/ImsStreamMediaProfile;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$1100(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V

    .line 1097
    return-void
.end method

.method public inviteParticipants([Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1122
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$b1Nel-RZEXx-lTD7KwmOC69rZ48;

    invoke-direct {v1, v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$b1Nel-RZEXx-lTD7KwmOC69rZ48;-><init>(Lcom/android/ims/internal/IImsCallSession;[Ljava/lang/String;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$1100(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V

    .line 1123
    return-void
.end method

.method public isInCall()Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1047
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->val$base:Lcom/android/ims/internal/IImsCallSession;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lcom/google/ims/-$$Lambda$F5AmA4pfDvyiyfF1W-1-uHbSs8o;

    invoke-direct {v1, v0}, Lcom/google/ims/-$$Lambda$F5AmA4pfDvyiyfF1W-1-uHbSs8o;-><init>(Lcom/android/ims/internal/IImsCallSession;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->withClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionCall;)Ljava/lang/Object;
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$1200(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionCall;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public isMultiparty()Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1157
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->val$base:Lcom/android/ims/internal/IImsCallSession;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lcom/google/ims/-$$Lambda$1q7-g69EWmGWP6-6tud9aAgYL0E;

    invoke-direct {v1, v0}, Lcom/google/ims/-$$Lambda$1q7-g69EWmGWP6-6tud9aAgYL0E;-><init>(Lcom/android/ims/internal/IImsCallSession;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->withClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionCall;)Ljava/lang/Object;
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$1200(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionCall;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public merge()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1106
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->val$base:Lcom/android/ims/internal/IImsCallSession;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lcom/google/ims/-$$Lambda$offNQaRJHG1JrN_rIfUekaxU6qE;

    invoke-direct {v1, v0}, Lcom/google/ims/-$$Lambda$offNQaRJHG1JrN_rIfUekaxU6qE;-><init>(Lcom/android/ims/internal/IImsCallSession;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$1100(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V

    .line 1107
    return-void
.end method

.method public reject(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1086
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$VLAXoAphsz_NQBFuFgrLSP2Xoe8;

    invoke-direct {v1, v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$VLAXoAphsz_NQBFuFgrLSP2Xoe8;-><init>(Lcom/android/ims/internal/IImsCallSession;I)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$1100(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V

    .line 1087
    return-void
.end method

.method public removeParticipants([Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1127
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$-CgqrHv5NAmorlQbXvtWc8nVZyQ;

    invoke-direct {v1, v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$-CgqrHv5NAmorlQbXvtWc8nVZyQ;-><init>(Lcom/android/ims/internal/IImsCallSession;[Ljava/lang/String;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$1100(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V

    .line 1128
    return-void
.end method

.method public resume(Landroid/telephony/ims/ImsStreamMediaProfile;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1101
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$gvyIrRFzznuw51G2x-Tm19VzLFU;

    invoke-direct {v1, v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$gvyIrRFzznuw51G2x-Tm19VzLFU;-><init>(Lcom/android/ims/internal/IImsCallSession;Landroid/telephony/ims/ImsStreamMediaProfile;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$1100(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V

    .line 1102
    return-void
.end method

.method public sendDtmf(CLandroid/os/Message;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1132
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$Wz4_mvv4dRh4Wi1zKDJZNo86VS4;

    invoke-direct {v1, v0, p1, p2}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$Wz4_mvv4dRh4Wi1zKDJZNo86VS4;-><init>(Lcom/android/ims/internal/IImsCallSession;CLandroid/os/Message;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$1100(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V

    .line 1133
    return-void
.end method

.method public sendRttMessage(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1173
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$IfIT7QgGD8rL2rs6BqnUmy6uLTU;

    invoke-direct {v1, v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$IfIT7QgGD8rL2rs6BqnUmy6uLTU;-><init>(Lcom/android/ims/internal/IImsCallSession;Ljava/lang/String;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$1100(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V

    .line 1174
    return-void
.end method

.method public sendRttModifyRequest(Landroid/telephony/ims/ImsCallProfile;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1163
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$t7XLeMk6bmOM1_B6AL2zbVpUrWM;

    invoke-direct {v1, v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$t7XLeMk6bmOM1_B6AL2zbVpUrWM;-><init>(Lcom/android/ims/internal/IImsCallSession;Landroid/telephony/ims/ImsCallProfile;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$1100(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V

    .line 1164
    return-void
.end method

.method public sendRttModifyResponse(Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1168
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$7EwBdqxzcqk0mjZlXeNAJrduiks;

    invoke-direct {v1, v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$7EwBdqxzcqk0mjZlXeNAJrduiks;-><init>(Lcom/android/ims/internal/IImsCallSession;Z)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$1100(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V

    .line 1169
    return-void
.end method

.method public sendUssd(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1147
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$gAZ7TuO5wUvc1csBV2Kefh_aNzc;

    invoke-direct {v1, v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$gAZ7TuO5wUvc1csBV2Kefh_aNzc;-><init>(Lcom/android/ims/internal/IImsCallSession;Ljava/lang/String;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$1100(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V

    .line 1148
    return-void
.end method

.method public setListener(Landroid/telephony/ims/aidl/IImsCallSessionListener;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1054
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$f50TyXonr-eGw7heFoFt6NFX3jU;

    invoke-direct {v1, v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$f50TyXonr-eGw7heFoFt6NFX3jU;-><init>(Lcom/android/ims/internal/IImsCallSession;Landroid/telephony/ims/aidl/IImsCallSessionListener;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$1100(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V

    .line 1055
    return-void
.end method

.method public setMute(Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1059
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$Ece2vQt8bRFEznMMwMIlJh4sInw;

    invoke-direct {v1, v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$Ece2vQt8bRFEznMMwMIlJh4sInw;-><init>(Lcom/android/ims/internal/IImsCallSession;Z)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$1100(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V

    .line 1060
    return-void
.end method

.method public start(Ljava/lang/String;Landroid/telephony/ims/ImsCallProfile;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1064
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$o7-cMu9yVHt1FDRbhgRzaTciOWQ;

    invoke-direct {v1, v0, p1, p2}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$o7-cMu9yVHt1FDRbhgRzaTciOWQ;-><init>(Lcom/android/ims/internal/IImsCallSession;Ljava/lang/String;Landroid/telephony/ims/ImsCallProfile;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$1100(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V

    .line 1065
    return-void
.end method

.method public startConference([Ljava/lang/String;Landroid/telephony/ims/ImsCallProfile;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1070
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$v8Bx4NWFQqJyMqGgth8IIdyuZPY;

    invoke-direct {v1, v0, p1, p2}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$v8Bx4NWFQqJyMqGgth8IIdyuZPY;-><init>(Lcom/android/ims/internal/IImsCallSession;[Ljava/lang/String;Landroid/telephony/ims/ImsCallProfile;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$1100(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V

    .line 1071
    return-void
.end method

.method public startDtmf(C)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1137
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$wtMt2o99aRK7-qKUo3lzkc0BGmY;

    invoke-direct {v1, v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$wtMt2o99aRK7-qKUo3lzkc0BGmY;-><init>(Lcom/android/ims/internal/IImsCallSession;C)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$1100(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V

    .line 1138
    return-void
.end method

.method public stopDtmf()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1142
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->val$base:Lcom/android/ims/internal/IImsCallSession;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lcom/google/ims/-$$Lambda$XcGODXp-fqujWZpJzmVSYEjrQCs;

    invoke-direct {v1, v0}, Lcom/google/ims/-$$Lambda$XcGODXp-fqujWZpJzmVSYEjrQCs;-><init>(Lcom/android/ims/internal/IImsCallSession;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$1100(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V

    .line 1143
    return-void
.end method

.method public terminate(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1091
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$xMwK5Ip78EhLh50pYPm3am7MOng;

    invoke-direct {v1, v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$xMwK5Ip78EhLh50pYPm3am7MOng;-><init>(Lcom/android/ims/internal/IImsCallSession;I)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$1100(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V

    .line 1092
    return-void
.end method

.method public update(ILandroid/telephony/ims/ImsStreamMediaProfile;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1112
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$J2LtGM-rC0GzKqPZZWL1nutsBk8;

    invoke-direct {v1, v0, p1, p2}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$J2LtGM-rC0GzKqPZZWL1nutsBk8;-><init>(Lcom/android/ims/internal/IImsCallSession;ILandroid/telephony/ims/ImsStreamMediaProfile;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$1100(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V

    .line 1113
    return-void
.end method
