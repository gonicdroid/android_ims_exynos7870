.class final Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;
.super Lcom/android/ims/internal/IImsCallSession$Stub;
.source "SecCompatImsService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->wrapCallSession(Lcom/android/ims/internal/IImsCallSession;)Lcom/android/ims/internal/IImsCallSession;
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

    .line 392
    iput-object p1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->val$base:Lcom/android/ims/internal/IImsCallSession;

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

    .line 459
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

    .line 464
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

    .line 500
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

    .line 420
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

    .line 479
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

    .line 505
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

    .line 469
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

    .line 510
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

    .line 484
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

    .line 515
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

    .line 556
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

    .line 546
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

    .line 551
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

    .line 530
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

    .line 437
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

    .line 442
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

    .line 447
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

    .line 453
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

    .line 520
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

    .line 474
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

    .line 495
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

    .line 459
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$64nPU3m2vtuK0B2v9ugbNBNfGlE;

    invoke-direct {v1, v0, p1, p2}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$64nPU3m2vtuK0B2v9ugbNBNfGlE;-><init>(Lcom/android/ims/internal/IImsCallSession;ILandroid/telephony/ims/ImsStreamMediaProfile;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$700(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V

    .line 460
    return-void
.end method

.method public close()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 395
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->val$base:Lcom/android/ims/internal/IImsCallSession;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lcom/google/ims/-$$Lambda$BqpCExMIVTdv1Nacn2TwwfTSVqk;

    invoke-direct {v1, v0}, Lcom/google/ims/-$$Lambda$BqpCExMIVTdv1Nacn2TwwfTSVqk;-><init>(Lcom/android/ims/internal/IImsCallSession;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$700(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V

    .line 396
    return-void
.end method

.method public deflect(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 464
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$V1FQIJ6b7IKgWM-q4gjqlNTicwk;

    invoke-direct {v1, v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$V1FQIJ6b7IKgWM-q4gjqlNTicwk;-><init>(Lcom/android/ims/internal/IImsCallSession;Ljava/lang/String;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$700(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V

    .line 465
    return-void
.end method

.method public extendToConference([Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 500
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$ileYZvcP3gky_svIrEwcOYfZyUc;

    invoke-direct {v1, v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$ileYZvcP3gky_svIrEwcOYfZyUc;-><init>(Lcom/android/ims/internal/IImsCallSession;[Ljava/lang/String;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$700(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V

    .line 501
    return-void
.end method

.method public getCallId()Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 400
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->val$base:Lcom/android/ims/internal/IImsCallSession;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lcom/google/ims/-$$Lambda$fwjBqRXPpVMGmh42DtsqkezJWh4;

    invoke-direct {v1, v0}, Lcom/google/ims/-$$Lambda$fwjBqRXPpVMGmh42DtsqkezJWh4;-><init>(Lcom/android/ims/internal/IImsCallSession;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->withClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionCall;)Ljava/lang/Object;
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$800(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionCall;)Ljava/lang/Object;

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

    .line 405
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->val$base:Lcom/android/ims/internal/IImsCallSession;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lcom/google/ims/-$$Lambda$BDNIjGsKskQNmdxEMG27-wh-_ok;

    invoke-direct {v1, v0}, Lcom/google/ims/-$$Lambda$BDNIjGsKskQNmdxEMG27-wh-_ok;-><init>(Lcom/android/ims/internal/IImsCallSession;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->withClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionCall;)Ljava/lang/Object;
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$800(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionCall;)Ljava/lang/Object;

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

    .line 410
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->val$base:Lcom/android/ims/internal/IImsCallSession;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lcom/google/ims/-$$Lambda$SnhG6UmoI2pqW0xIaggYksStVDE;

    invoke-direct {v1, v0}, Lcom/google/ims/-$$Lambda$SnhG6UmoI2pqW0xIaggYksStVDE;-><init>(Lcom/android/ims/internal/IImsCallSession;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->withClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionCall;)Ljava/lang/Object;
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$800(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionCall;)Ljava/lang/Object;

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

    .line 420
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$EuwvJ0xwmZefPtuiJAfZQGInlOA;

    invoke-direct {v1, v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$EuwvJ0xwmZefPtuiJAfZQGInlOA;-><init>(Lcom/android/ims/internal/IImsCallSession;Ljava/lang/String;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->withClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionCall;)Ljava/lang/Object;
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$800(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionCall;)Ljava/lang/Object;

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

    .line 415
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->val$base:Lcom/android/ims/internal/IImsCallSession;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lcom/google/ims/-$$Lambda$mthg0mPyKeZugMeIgZO80D7x0Pk;

    invoke-direct {v1, v0}, Lcom/google/ims/-$$Lambda$mthg0mPyKeZugMeIgZO80D7x0Pk;-><init>(Lcom/android/ims/internal/IImsCallSession;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->withClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionCall;)Ljava/lang/Object;
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$800(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionCall;)Ljava/lang/Object;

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

    .line 425
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->val$base:Lcom/android/ims/internal/IImsCallSession;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lcom/google/ims/-$$Lambda$eWfs-RhV6oSLplcb7_WCz7Psy8A;

    invoke-direct {v1, v0}, Lcom/google/ims/-$$Lambda$eWfs-RhV6oSLplcb7_WCz7Psy8A;-><init>(Lcom/android/ims/internal/IImsCallSession;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->withClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionCall;)Ljava/lang/Object;
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$800(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionCall;)Ljava/lang/Object;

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

    .line 535
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->val$base:Lcom/android/ims/internal/IImsCallSession;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lcom/google/ims/-$$Lambda$i9Ctl1uprrzjAHi6YwXtI2_z0vU;

    invoke-direct {v1, v0}, Lcom/google/ims/-$$Lambda$i9Ctl1uprrzjAHi6YwXtI2_z0vU;-><init>(Lcom/android/ims/internal/IImsCallSession;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->withClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionCall;)Ljava/lang/Object;
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$800(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionCall;)Ljava/lang/Object;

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

    .line 479
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$51TLvQMTFAliPVrkv-bP3izgD7Q;

    invoke-direct {v1, v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$51TLvQMTFAliPVrkv-bP3izgD7Q;-><init>(Lcom/android/ims/internal/IImsCallSession;Landroid/telephony/ims/ImsStreamMediaProfile;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$700(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V

    .line 480
    return-void
.end method

.method public inviteParticipants([Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 505
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$IE8iDSCJJ3xHTUEAVm-xTnW9Pxo;

    invoke-direct {v1, v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$IE8iDSCJJ3xHTUEAVm-xTnW9Pxo;-><init>(Lcom/android/ims/internal/IImsCallSession;[Ljava/lang/String;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$700(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V

    .line 506
    return-void
.end method

.method public isInCall()Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 430
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->val$base:Lcom/android/ims/internal/IImsCallSession;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lcom/google/ims/-$$Lambda$jxB6Al10HEuUp9GltNtfl8_wAr8;

    invoke-direct {v1, v0}, Lcom/google/ims/-$$Lambda$jxB6Al10HEuUp9GltNtfl8_wAr8;-><init>(Lcom/android/ims/internal/IImsCallSession;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->withClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionCall;)Ljava/lang/Object;
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$800(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionCall;)Ljava/lang/Object;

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

    .line 540
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->val$base:Lcom/android/ims/internal/IImsCallSession;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lcom/google/ims/-$$Lambda$WGHEUZVLHIza6D6tWScIVk2v2Zs;

    invoke-direct {v1, v0}, Lcom/google/ims/-$$Lambda$WGHEUZVLHIza6D6tWScIVk2v2Zs;-><init>(Lcom/android/ims/internal/IImsCallSession;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->withClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionCall;)Ljava/lang/Object;
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$800(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionCall;)Ljava/lang/Object;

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

    .line 489
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->val$base:Lcom/android/ims/internal/IImsCallSession;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lcom/google/ims/-$$Lambda$qs-xIxL6MI5564MCrxOH9BIVqrw;

    invoke-direct {v1, v0}, Lcom/google/ims/-$$Lambda$qs-xIxL6MI5564MCrxOH9BIVqrw;-><init>(Lcom/android/ims/internal/IImsCallSession;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$700(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V

    .line 490
    return-void
.end method

.method public reject(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 469
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$fBeDaoMUTcRyxBuDrfIkEq2MRzM;

    invoke-direct {v1, v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$fBeDaoMUTcRyxBuDrfIkEq2MRzM;-><init>(Lcom/android/ims/internal/IImsCallSession;I)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$700(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V

    .line 470
    return-void
.end method

.method public removeParticipants([Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 510
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$NumuZUsGD79qoQWbcL8MczP3s5E;

    invoke-direct {v1, v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$NumuZUsGD79qoQWbcL8MczP3s5E;-><init>(Lcom/android/ims/internal/IImsCallSession;[Ljava/lang/String;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$700(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V

    .line 511
    return-void
.end method

.method public resume(Landroid/telephony/ims/ImsStreamMediaProfile;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 484
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$YbxPaqEefuHhZWZYnL7jXphLhB0;

    invoke-direct {v1, v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$YbxPaqEefuHhZWZYnL7jXphLhB0;-><init>(Lcom/android/ims/internal/IImsCallSession;Landroid/telephony/ims/ImsStreamMediaProfile;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$700(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V

    .line 485
    return-void
.end method

.method public sendDtmf(CLandroid/os/Message;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 515
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$6edQqgfyvPWprQFbUPnmCoE9JZM;

    invoke-direct {v1, v0, p1, p2}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$6edQqgfyvPWprQFbUPnmCoE9JZM;-><init>(Lcom/android/ims/internal/IImsCallSession;CLandroid/os/Message;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$700(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V

    .line 516
    return-void
.end method

.method public sendRttMessage(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 556
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$RdBIVV_lvSTo1ZVbJA-CTDdukDk;

    invoke-direct {v1, v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$RdBIVV_lvSTo1ZVbJA-CTDdukDk;-><init>(Lcom/android/ims/internal/IImsCallSession;Ljava/lang/String;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$700(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V

    .line 557
    return-void
.end method

.method public sendRttModifyRequest(Landroid/telephony/ims/ImsCallProfile;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 546
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$B7kGwKz8eS8m09UhmLq7XFyBw-I;

    invoke-direct {v1, v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$B7kGwKz8eS8m09UhmLq7XFyBw-I;-><init>(Lcom/android/ims/internal/IImsCallSession;Landroid/telephony/ims/ImsCallProfile;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$700(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V

    .line 547
    return-void
.end method

.method public sendRttModifyResponse(Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 551
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$ZP4U2DtrBTvrEPHAmWkHb2nOgzQ;

    invoke-direct {v1, v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$ZP4U2DtrBTvrEPHAmWkHb2nOgzQ;-><init>(Lcom/android/ims/internal/IImsCallSession;Z)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$700(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V

    .line 552
    return-void
.end method

.method public sendUssd(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 530
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$m0j7fJUNVGRE93Z8ZnHw3d9EJII;

    invoke-direct {v1, v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$m0j7fJUNVGRE93Z8ZnHw3d9EJII;-><init>(Lcom/android/ims/internal/IImsCallSession;Ljava/lang/String;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$700(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V

    .line 531
    return-void
.end method

.method public setListener(Landroid/telephony/ims/aidl/IImsCallSessionListener;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 437
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$QMJz5OrWdBlTEBvm7M7tieJYKmM;

    invoke-direct {v1, v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$QMJz5OrWdBlTEBvm7M7tieJYKmM;-><init>(Lcom/android/ims/internal/IImsCallSession;Landroid/telephony/ims/aidl/IImsCallSessionListener;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$700(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V

    .line 438
    return-void
.end method

.method public setMute(Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 442
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$IaYtyN9OqXXPdJbHTKK_xfhWJN0;

    invoke-direct {v1, v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$IaYtyN9OqXXPdJbHTKK_xfhWJN0;-><init>(Lcom/android/ims/internal/IImsCallSession;Z)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$700(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V

    .line 443
    return-void
.end method

.method public start(Ljava/lang/String;Landroid/telephony/ims/ImsCallProfile;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 447
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$2BdyiYUi7z3pR8mmT1wzoilWG3E;

    invoke-direct {v1, v0, p1, p2}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$2BdyiYUi7z3pR8mmT1wzoilWG3E;-><init>(Lcom/android/ims/internal/IImsCallSession;Ljava/lang/String;Landroid/telephony/ims/ImsCallProfile;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$700(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V

    .line 448
    return-void
.end method

.method public startConference([Ljava/lang/String;Landroid/telephony/ims/ImsCallProfile;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 453
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$1_AqGGksX_Y0ozupUPMbwmvgp4Q;

    invoke-direct {v1, v0, p1, p2}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$1_AqGGksX_Y0ozupUPMbwmvgp4Q;-><init>(Lcom/android/ims/internal/IImsCallSession;[Ljava/lang/String;Landroid/telephony/ims/ImsCallProfile;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$700(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V

    .line 454
    return-void
.end method

.method public startDtmf(C)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 520
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$W3fOgiVrahKbJy-E5PrmjG46A4A;

    invoke-direct {v1, v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$W3fOgiVrahKbJy-E5PrmjG46A4A;-><init>(Lcom/android/ims/internal/IImsCallSession;C)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$700(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V

    .line 521
    return-void
.end method

.method public stopDtmf()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 525
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->val$base:Lcom/android/ims/internal/IImsCallSession;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lcom/google/ims/-$$Lambda$UVNcclqlm32ZULOUzLvy5AXadzg;

    invoke-direct {v1, v0}, Lcom/google/ims/-$$Lambda$UVNcclqlm32ZULOUzLvy5AXadzg;-><init>(Lcom/android/ims/internal/IImsCallSession;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$700(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V

    .line 526
    return-void
.end method

.method public terminate(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 474
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$7-EAP9V2Fa8PqiJCP8uKCoo9Qz0;

    invoke-direct {v1, v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$7-EAP9V2Fa8PqiJCP8uKCoo9Qz0;-><init>(Lcom/android/ims/internal/IImsCallSession;I)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$700(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V

    .line 475
    return-void
.end method

.method public update(ILandroid/telephony/ims/ImsStreamMediaProfile;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 495
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->val$base:Lcom/android/ims/internal/IImsCallSession;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$I8QQ5f24SbIWCsuniIqXxzM47k8;

    invoke-direct {v1, v0, p1, p2}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$I8QQ5f24SbIWCsuniIqXxzM47k8;-><init>(Lcom/android/ims/internal/IImsCallSession;ILandroid/telephony/ims/ImsStreamMediaProfile;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$700(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V

    .line 496
    return-void
.end method
