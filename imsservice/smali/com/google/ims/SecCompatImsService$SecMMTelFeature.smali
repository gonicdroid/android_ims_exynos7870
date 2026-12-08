.class final Lcom/google/ims/SecCompatImsService$SecMMTelFeature;
.super Landroid/telephony/ims/compat/feature/MMTelFeature;
.source "SecCompatImsService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/ims/SecCompatImsService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SecMMTelFeature"
.end annotation


# instance fields
.field private mSessionId:I

.field private final mSlotId:I


# direct methods
.method constructor <init>(I)V
    .registers 3

    .line 53
    invoke-direct {p0}, Landroid/telephony/ims/compat/feature/MMTelFeature;-><init>()V

    .line 51
    const/4 v0, 0x1

    iput v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSessionId:I

    .line 54
    iput p1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I

    .line 55
    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->setFeatureState(I)V

    .line 56
    return-void
.end method

.method private callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "TT;",
            "Lcom/google/ims/SecCompatImsService$RemoteCall<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 64
    invoke-direct {p0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->getIms()Lcom/android/ims/internal/IImsService;

    move-result-object v0

    .line 65
    if-nez v0, :cond_7

    return-object p2

    .line 66
    :cond_7
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 68
    :try_start_b
    invoke-interface {p3, v0}, Lcom/google/ims/SecCompatImsService$RemoteCall;->run(Lcom/android/ims/internal/IImsService;)Ljava/lang/Object;

    move-result-object p1
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_f} :catch_15
    .catchall {:try_start_b .. :try_end_f} :catchall_13

    .line 73
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 68
    return-object p1

    .line 73
    :catchall_13
    move-exception p1

    goto :goto_31

    .line 69
    :catch_15
    move-exception p3

    .line 70
    :try_start_16
    const-string v0, "SecCompatImsService"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " failed"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2c
    .catchall {:try_start_16 .. :try_end_2c} :catchall_13

    .line 71
    nop

    .line 73
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 71
    return-object p2

    .line 73
    :goto_31
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 74
    throw p1
.end method

.method private getIms()Lcom/android/ims/internal/IImsService;
    .registers 2

    .line 59
    const-string v0, "ims6"

    invoke-static {v0}, Landroid/os/ServiceManager;->checkService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 60
    if-eqz v0, :cond_d

    invoke-static {v0}, Lcom/android/ims/internal/IImsService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/ims/internal/IImsService;

    move-result-object v0

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    return-object v0
.end method

.method static synthetic lambda$createCallProfile$0(IIILcom/android/ims/internal/IImsService;)Landroid/telephony/ims/ImsCallProfile;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 125
    invoke-interface {p3, p0, p1, p2}, Lcom/android/ims/internal/IImsService;->createCallProfile(III)Landroid/telephony/ims/ImsCallProfile;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$createCallSession$0(ILandroid/telephony/ims/ImsCallProfile;Lcom/android/ims/internal/IImsCallSessionListener;Lcom/android/ims/internal/IImsService;)Lcom/android/ims/internal/IImsCallSession;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 132
    invoke-interface {p3, p0, p1, p2}, Lcom/android/ims/internal/IImsService;->createCallSession(ILandroid/telephony/ims/ImsCallProfile;Lcom/android/ims/internal/IImsCallSessionListener;)Lcom/android/ims/internal/IImsCallSession;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$endSession$0(ILcom/android/ims/internal/IImsService;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 102
    invoke-interface {p1, p0}, Lcom/android/ims/internal/IImsService;->close(I)V

    return-void
.end method

.method static synthetic lambda$getPendingCallSession$0(ILjava/lang/String;Lcom/android/ims/internal/IImsService;)Lcom/android/ims/internal/IImsCallSession;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 138
    invoke-interface {p2, p0, p1}, Lcom/android/ims/internal/IImsService;->getPendingCallSession(ILjava/lang/String;)Lcom/android/ims/internal/IImsCallSession;

    move-result-object p0

    return-object p0
.end method

.method private runIms(Ljava/lang/String;Lcom/google/ims/SecCompatImsService$RemoteAction;)V
    .registers 7

    .line 78
    invoke-direct {p0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->getIms()Lcom/android/ims/internal/IImsService;

    move-result-object v0

    .line 79
    if-nez v0, :cond_7

    return-void

    .line 80
    :cond_7
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 82
    :try_start_b
    invoke-interface {p2, v0}, Lcom/google/ims/SecCompatImsService$RemoteAction;->run(Lcom/android/ims/internal/IImsService;)V
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_e} :catch_14
    .catchall {:try_start_b .. :try_end_e} :catchall_12

    .line 86
    :goto_e
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 87
    goto :goto_2c

    .line 86
    :catchall_12
    move-exception p1

    goto :goto_2d

    .line 83
    :catch_14
    move-exception p2

    .line 84
    :try_start_15
    const-string v0, "SecCompatImsService"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " failed"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2b
    .catchall {:try_start_15 .. :try_end_2b} :catchall_12

    goto :goto_e

    .line 88
    :goto_2c
    return-void

    .line 86
    :goto_2d
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 87
    throw p1
.end method


# virtual methods
.method public addRegistrationListener(Lcom/android/ims/internal/IImsRegistrationListener;)V
    .registers 3

    .line 118
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$aqMKsf58FZyVxPli-kGrcU5Ptvc;

    invoke-direct {v0, p0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$aqMKsf58FZyVxPli-kGrcU5Ptvc;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;Lcom/android/ims/internal/IImsRegistrationListener;)V

    const-string p1, "addRegistrationListener"

    invoke-direct {p0, p1, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runIms(Ljava/lang/String;Lcom/google/ims/SecCompatImsService$RemoteAction;)V

    .line 120
    return-void
.end method

.method public createCallProfile(III)Landroid/telephony/ims/ImsCallProfile;
    .registers 5

    .line 124
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$gWBtcwbnxYZiyfB6G8ELmnNYeDo;

    invoke-direct {v0, p1, p2, p3}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$gWBtcwbnxYZiyfB6G8ELmnNYeDo;-><init>(III)V

    const-string p1, "createCallProfile"

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telephony/ims/ImsCallProfile;

    return-object p1
.end method

.method public createCallSession(ILandroid/telephony/ims/ImsCallProfile;Lcom/android/ims/internal/IImsCallSessionListener;)Lcom/android/ims/internal/IImsCallSession;
    .registers 5

    .line 131
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$vsEVWxPPHu8TgHGUAbbz5XDfdDI;

    invoke-direct {v0, p1, p2, p3}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$vsEVWxPPHu8TgHGUAbbz5XDfdDI;-><init>(ILandroid/telephony/ims/ImsCallProfile;Lcom/android/ims/internal/IImsCallSessionListener;)V

    const-string p1, "createCallSession"

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/ims/internal/IImsCallSession;

    return-object p1
.end method

.method public endSession(I)V
    .registers 3

    .line 102
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$oftKvIcjWZntmo4tBPPUUb7HMXE;

    invoke-direct {v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$oftKvIcjWZntmo4tBPPUUb7HMXE;-><init>(I)V

    const-string p1, "endSession"

    invoke-direct {p0, p1, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runIms(Ljava/lang/String;Lcom/google/ims/SecCompatImsService$RemoteAction;)V

    .line 103
    return-void
.end method

.method public getConfigInterface()Lcom/android/ims/internal/IImsConfig;
    .registers 4

    .line 143
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$l7WeHRhn1MtcQWzwU4OsvSIK1mc;

    invoke-direct {v0, p0}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$l7WeHRhn1MtcQWzwU4OsvSIK1mc;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)V

    const-string v1, "getConfigInterface"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/internal/IImsConfig;

    return-object v0
.end method

.method public getPendingCallSession(ILjava/lang/String;)Lcom/android/ims/internal/IImsCallSession;
    .registers 4

    .line 137
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$mbfDsvbTM0m6zJebSVNuGMOQWho;

    invoke-direct {v0, p1, p2}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$mbfDsvbTM0m6zJebSVNuGMOQWho;-><init>(ILjava/lang/String;)V

    const-string p1, "getPendingCallSession"

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/ims/internal/IImsCallSession;

    return-object p1
.end method

.method public isConnected(II)Z
    .registers 5

    .line 107
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$LQ6pnQofmofV4tJ8ecQhOWovF5g;

    invoke-direct {v1, p0, p1, p2}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$LQ6pnQofmofV4tJ8ecQhOWovF5g;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;II)V

    const-string p1, "isConnected"

    invoke-direct {p0, p1, v0, v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1
.end method

.method public isOpened()Z
    .registers 4

    .line 113
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1ISp6lZV7JAze-ktk8fvK5jIgcY;

    invoke-direct {v1, p0}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1ISp6lZV7JAze-ktk8fvK5jIgcY;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)V

    const-string v2, "isOpened"

    invoke-direct {p0, v2, v0, v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public synthetic lambda$addRegistrationListener$0$SecCompatImsService$SecMMTelFeature(Lcom/android/ims/internal/IImsRegistrationListener;Lcom/android/ims/internal/IImsService;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 119
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I

    const/4 v1, 0x1

    invoke-interface {p2, v0, v1, p1}, Lcom/android/ims/internal/IImsService;->addRegistrationListener(IILcom/android/ims/internal/IImsRegistrationListener;)V

    return-void
.end method

.method public synthetic lambda$getConfigInterface$0$SecCompatImsService$SecMMTelFeature(Lcom/android/ims/internal/IImsService;)Lcom/android/ims/internal/IImsConfig;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 143
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I

    invoke-interface {p1, v0}, Lcom/android/ims/internal/IImsService;->getConfigInterface(I)Lcom/android/ims/internal/IImsConfig;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$isConnected$0$SecCompatImsService$SecMMTelFeature(IILcom/android/ims/internal/IImsService;)Ljava/lang/Boolean;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 108
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSessionId:I

    invoke-interface {p3, v0, p1, p2}, Lcom/android/ims/internal/IImsService;->isConnected(III)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$isOpened$0$SecCompatImsService$SecMMTelFeature(Lcom/android/ims/internal/IImsService;)Ljava/lang/Boolean;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 113
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSessionId:I

    invoke-interface {p1, v0}, Lcom/android/ims/internal/IImsService;->isOpened(I)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$setUiTTYMode$0$SecCompatImsService$SecMMTelFeature(ILandroid/os/Message;Lcom/android/ims/internal/IImsService;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 158
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSessionId:I

    invoke-interface {p3, v0, p1, p2}, Lcom/android/ims/internal/IImsService;->setUiTTYMode(IILandroid/os/Message;)V

    return-void
.end method

.method public synthetic lambda$startSession$0$SecCompatImsService$SecMMTelFeature(Landroid/app/PendingIntent;Lcom/android/ims/internal/IImsRegistrationListener;Lcom/android/ims/internal/IImsService;)Ljava/lang/Integer;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 93
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I

    const/4 v1, 0x1

    invoke-interface {p3, v0, v1, p1, p2}, Lcom/android/ims/internal/IImsService;->open(IILandroid/app/PendingIntent;Lcom/android/ims/internal/IImsRegistrationListener;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$turnOffIms$0$SecCompatImsService$SecMMTelFeature(Lcom/android/ims/internal/IImsService;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 153
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I

    invoke-interface {p1, v0}, Lcom/android/ims/internal/IImsService;->turnOffIms(I)V

    return-void
.end method

.method public synthetic lambda$turnOnIms$0$SecCompatImsService$SecMMTelFeature(Lcom/android/ims/internal/IImsService;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 148
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I

    invoke-interface {p1, v0}, Lcom/android/ims/internal/IImsService;->turnOnIms(I)V

    return-void
.end method

.method public setUiTTYMode(ILandroid/os/Message;)V
    .registers 4

    .line 158
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$WXH9EHDQoFkkwNERl0Sh0x1wcsM;

    invoke-direct {v0, p0, p1, p2}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$WXH9EHDQoFkkwNERl0Sh0x1wcsM;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;ILandroid/os/Message;)V

    const-string p1, "setUiTTYMode"

    invoke-direct {p0, p1, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runIms(Ljava/lang/String;Lcom/google/ims/SecCompatImsService$RemoteAction;)V

    .line 159
    return-void
.end method

.method public startSession(Landroid/app/PendingIntent;Lcom/android/ims/internal/IImsRegistrationListener;)I
    .registers 5

    .line 92
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$6ZyWTbAFfuHEjp8SwnNGoxwDNTg;

    invoke-direct {v1, p0, p1, p2}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$6ZyWTbAFfuHEjp8SwnNGoxwDNTg;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;Landroid/app/PendingIntent;Lcom/android/ims/internal/IImsRegistrationListener;)V

    const-string p1, "startSession"

    invoke-direct {p0, p1, v0, v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 94
    if-lez p1, :cond_1a

    .line 95
    iput p1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSessionId:I

    .line 97
    :cond_1a
    return p1
.end method

.method public turnOffIms()V
    .registers 3

    .line 153
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$95RUrkqauVQANf6D2FTffKYq9wc;

    invoke-direct {v0, p0}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$95RUrkqauVQANf6D2FTffKYq9wc;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)V

    const-string v1, "turnOffIms"

    invoke-direct {p0, v1, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runIms(Ljava/lang/String;Lcom/google/ims/SecCompatImsService$RemoteAction;)V

    .line 154
    return-void
.end method

.method public turnOnIms()V
    .registers 3

    .line 148
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1iu9tCzBYPK7_D3bz8p__sHZDKU;

    invoke-direct {v0, p0}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1iu9tCzBYPK7_D3bz8p__sHZDKU;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)V

    const-string v1, "turnOnIms"

    invoke-direct {p0, v1, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runIms(Ljava/lang/String;Lcom/google/ims/SecCompatImsService$RemoteAction;)V

    .line 149
    return-void
.end method
