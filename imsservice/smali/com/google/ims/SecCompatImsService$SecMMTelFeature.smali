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
.field private final mContext:Landroid/content/Context;

.field private mSessionId:I

.field private final mSlotId:I


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .registers 4

    .line 63
    invoke-direct {p0}, Landroid/telephony/ims/compat/feature/MMTelFeature;-><init>()V

    .line 61
    const/4 v0, 0x1

    iput v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSessionId:I

    .line 64
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mContext:Landroid/content/Context;

    .line 65
    iput p2, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I

    .line 66
    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->setFeatureState(I)V

    .line 67
    return-void
.end method

.method static synthetic access$000(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)I
    .registers 1

    .line 58
    iget p0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I

    return p0
.end method

.method static synthetic access$100(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)Landroid/content/Context;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mContext:Landroid/content/Context;

    return-object p0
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

    .line 75
    invoke-direct {p0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->getIms()Lcom/android/ims/internal/IImsService;

    move-result-object v0

    .line 76
    if-nez v0, :cond_7

    return-object p2

    .line 77
    :cond_7
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 79
    :try_start_b
    invoke-interface {p3, v0}, Lcom/google/ims/SecCompatImsService$RemoteCall;->run(Lcom/android/ims/internal/IImsService;)Ljava/lang/Object;

    move-result-object p1
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_f} :catch_15
    .catchall {:try_start_b .. :try_end_f} :catchall_13

    .line 84
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 79
    return-object p1

    .line 84
    :catchall_13
    move-exception p1

    goto :goto_31

    .line 80
    :catch_15
    move-exception p3

    .line 81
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

    .line 82
    nop

    .line 84
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 82
    return-object p2

    .line 84
    :goto_31
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p1
.end method

.method private getIms()Lcom/android/ims/internal/IImsService;
    .registers 2

    .line 70
    const-string v0, "ims6"

    invoke-static {v0}, Landroid/os/ServiceManager;->checkService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 71
    if-eqz v0, :cond_d

    invoke-static {v0}, Lcom/android/ims/internal/IImsService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/ims/internal/IImsService;

    move-result-object v0

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    return-object v0
.end method

.method static synthetic lambda$createCallProfile$5(IIILcom/android/ims/internal/IImsService;)Landroid/telephony/ims/ImsCallProfile;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 136
    invoke-interface {p3, p0, p1, p2}, Lcom/android/ims/internal/IImsService;->createCallProfile(III)Landroid/telephony/ims/ImsCallProfile;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$createCallSession$6(ILandroid/telephony/ims/ImsCallProfile;Lcom/android/ims/internal/IImsCallSessionListener;Lcom/android/ims/internal/IImsService;)Lcom/android/ims/internal/IImsCallSession;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 143
    invoke-interface {p3, p0, p1, p2}, Lcom/android/ims/internal/IImsService;->createCallSession(ILandroid/telephony/ims/ImsCallProfile;Lcom/android/ims/internal/IImsCallSessionListener;)Lcom/android/ims/internal/IImsCallSession;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$endSession$1(ILcom/android/ims/internal/IImsService;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 113
    invoke-interface {p1, p0}, Lcom/android/ims/internal/IImsService;->close(I)V

    return-void
.end method

.method static synthetic lambda$getPendingCallSession$7(ILjava/lang/String;Lcom/android/ims/internal/IImsService;)Lcom/android/ims/internal/IImsCallSession;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 149
    invoke-interface {p2, p0, p1}, Lcom/android/ims/internal/IImsService;->getPendingCallSession(ILjava/lang/String;)Lcom/android/ims/internal/IImsCallSession;

    move-result-object p0

    return-object p0
.end method

.method private runIms(Ljava/lang/String;Lcom/google/ims/SecCompatImsService$RemoteAction;)V
    .registers 7

    .line 89
    invoke-direct {p0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->getIms()Lcom/android/ims/internal/IImsService;

    move-result-object v0

    .line 90
    if-nez v0, :cond_7

    return-void

    .line 91
    :cond_7
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 93
    :try_start_b
    invoke-interface {p2, v0}, Lcom/google/ims/SecCompatImsService$RemoteAction;->run(Lcom/android/ims/internal/IImsService;)V
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_e} :catch_14
    .catchall {:try_start_b .. :try_end_e} :catchall_12

    .line 97
    :goto_e
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 98
    goto :goto_2c

    .line 97
    :catchall_12
    move-exception p1

    goto :goto_2d

    .line 94
    :catch_14
    move-exception p2

    .line 95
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

    .line 99
    :goto_2c
    return-void

    .line 97
    :goto_2d
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p1
.end method


# virtual methods
.method public addRegistrationListener(Lcom/android/ims/internal/IImsRegistrationListener;)V
    .registers 3

    .line 129
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$KihOZMamSixXVXq-yJyisTSPxw0;

    invoke-direct {v0, p0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$KihOZMamSixXVXq-yJyisTSPxw0;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;Lcom/android/ims/internal/IImsRegistrationListener;)V

    const-string p1, "addRegistrationListener"

    invoke-direct {p0, p1, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runIms(Ljava/lang/String;Lcom/google/ims/SecCompatImsService$RemoteAction;)V

    .line 131
    return-void
.end method

.method public createCallProfile(III)Landroid/telephony/ims/ImsCallProfile;
    .registers 5

    .line 135
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2SLhCQZUUb11uRp0JpTyYD_MPw4;

    invoke-direct {v0, p1, p2, p3}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2SLhCQZUUb11uRp0JpTyYD_MPw4;-><init>(III)V

    const-string p1, "createCallProfile"

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telephony/ims/ImsCallProfile;

    return-object p1
.end method

.method public createCallSession(ILandroid/telephony/ims/ImsCallProfile;Lcom/android/ims/internal/IImsCallSessionListener;)Lcom/android/ims/internal/IImsCallSession;
    .registers 5

    .line 142
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$9_7P1YzP44g25HvNZ8WEa9Crbmc;

    invoke-direct {v0, p1, p2, p3}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$9_7P1YzP44g25HvNZ8WEa9Crbmc;-><init>(ILandroid/telephony/ims/ImsCallProfile;Lcom/android/ims/internal/IImsCallSessionListener;)V

    const-string p1, "createCallSession"

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/ims/internal/IImsCallSession;

    return-object p1
.end method

.method public endSession(I)V
    .registers 3

    .line 113
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$iB-gYGLgKEtmSKKPm5rLd6ZFVx0;

    invoke-direct {v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$iB-gYGLgKEtmSKKPm5rLd6ZFVx0;-><init>(I)V

    const-string p1, "endSession"

    invoke-direct {p0, p1, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runIms(Ljava/lang/String;Lcom/google/ims/SecCompatImsService$RemoteAction;)V

    .line 114
    return-void
.end method

.method public getConfigInterface()Lcom/android/ims/internal/IImsConfig;
    .registers 4

    .line 166
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2htX_Nshi-5pyHQrj94s2nmqblw;

    invoke-direct {v0, p0}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2htX_Nshi-5pyHQrj94s2nmqblw;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)V

    const/4 v1, 0x0

    const-string v2, "getConfigInterface"

    invoke-direct {p0, v2, v1, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/internal/IImsConfig;

    .line 168
    if-nez v0, :cond_11

    .line 169
    return-object v1

    .line 171
    :cond_11
    new-instance v1, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;

    invoke-direct {v1, p0, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;Lcom/android/ims/internal/IImsConfig;)V

    return-object v1
.end method

.method public getEcbmInterface()Landroid/telephony/ims/stub/ImsEcbmImplBase;
    .registers 4

    .line 290
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$8IiAogePd1_C_Iu7hiNTTXuJy4w;

    invoke-direct {v0, p0}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$8IiAogePd1_C_Iu7hiNTTXuJy4w;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)V

    const-string v1, "getEcbmInterface"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/internal/IImsEcbm;

    .line 292
    new-instance v1, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$3;

    invoke-direct {v1, p0, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$3;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;Lcom/android/ims/internal/IImsEcbm;)V

    return-object v1
.end method

.method public getMultiEndpointInterface()Landroid/telephony/ims/stub/ImsMultiEndpointImplBase;
    .registers 4

    .line 307
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$BfkiXLhvmCKkePshtdBGIXzikUk;

    invoke-direct {v0, p0}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$BfkiXLhvmCKkePshtdBGIXzikUk;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)V

    const-string v1, "getMultiEndpointInterface"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/internal/IImsMultiEndpoint;

    .line 309
    new-instance v1, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$4;

    invoke-direct {v1, p0, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$4;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;Lcom/android/ims/internal/IImsMultiEndpoint;)V

    return-object v1
.end method

.method public getPendingCallSession(ILjava/lang/String;)Lcom/android/ims/internal/IImsCallSession;
    .registers 4

    .line 148
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$0A7EzbE2FlMkA-nvCRSg2JWGYa4;

    invoke-direct {v0, p1, p2}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$0A7EzbE2FlMkA-nvCRSg2JWGYa4;-><init>(ILjava/lang/String;)V

    const-string p1, "getPendingCallSession"

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/ims/internal/IImsCallSession;

    return-object p1
.end method

.method public getUtInterface()Landroid/telephony/ims/stub/ImsUtImplBase;
    .registers 4

    .line 154
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$UAZKBPUBBqeCdgnzgq_c6Q4MoNE;

    invoke-direct {v0, p0}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$UAZKBPUBBqeCdgnzgq_c6Q4MoNE;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)V

    const-string v1, "getUtInterface"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/internal/IImsUt;

    .line 156
    new-instance v1, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;

    invoke-direct {v1, p0, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;Lcom/android/ims/internal/IImsUt;)V

    return-object v1
.end method

.method public isConnected(II)Z
    .registers 5

    .line 118
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$iRCYot3oLCoaSpJB4vovkBiNAC8;

    invoke-direct {v1, p0, p1, p2}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$iRCYot3oLCoaSpJB4vovkBiNAC8;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;II)V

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

    .line 124
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$0MdAhRjaTZC9LTmrJO-9mjNwMYc;

    invoke-direct {v1, p0}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$0MdAhRjaTZC9LTmrJO-9mjNwMYc;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)V

    const-string v2, "isOpened"

    invoke-direct {p0, v2, v0, v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public synthetic lambda$addRegistrationListener$4$SecCompatImsService$SecMMTelFeature(Lcom/android/ims/internal/IImsRegistrationListener;Lcom/android/ims/internal/IImsService;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 130
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I

    const/4 v1, 0x1

    invoke-interface {p2, v0, v1, p1}, Lcom/android/ims/internal/IImsService;->addRegistrationListener(IILcom/android/ims/internal/IImsRegistrationListener;)V

    return-void
.end method

.method public synthetic lambda$getConfigInterface$9$SecCompatImsService$SecMMTelFeature(Lcom/android/ims/internal/IImsService;)Lcom/android/ims/internal/IImsConfig;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 167
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I

    invoke-interface {p1, v0}, Lcom/android/ims/internal/IImsService;->getConfigInterface(I)Lcom/android/ims/internal/IImsConfig;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$getEcbmInterface$12$SecCompatImsService$SecMMTelFeature(Lcom/android/ims/internal/IImsService;)Lcom/android/ims/internal/IImsEcbm;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 291
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSessionId:I

    invoke-interface {p1, v0}, Lcom/android/ims/internal/IImsService;->getEcbmInterface(I)Lcom/android/ims/internal/IImsEcbm;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$getMultiEndpointInterface$14$SecCompatImsService$SecMMTelFeature(Lcom/android/ims/internal/IImsService;)Lcom/android/ims/internal/IImsMultiEndpoint;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 308
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSessionId:I

    invoke-interface {p1, v0}, Lcom/android/ims/internal/IImsService;->getMultiEndpointInterface(I)Lcom/android/ims/internal/IImsMultiEndpoint;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$getUtInterface$8$SecCompatImsService$SecMMTelFeature(Lcom/android/ims/internal/IImsService;)Lcom/android/ims/internal/IImsUt;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 155
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSessionId:I

    invoke-interface {p1, v0}, Lcom/android/ims/internal/IImsService;->getUtInterface(I)Lcom/android/ims/internal/IImsUt;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$isConnected$2$SecCompatImsService$SecMMTelFeature(IILcom/android/ims/internal/IImsService;)Ljava/lang/Boolean;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 119
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSessionId:I

    invoke-interface {p3, v0, p1, p2}, Lcom/android/ims/internal/IImsService;->isConnected(III)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$isOpened$3$SecCompatImsService$SecMMTelFeature(Lcom/android/ims/internal/IImsService;)Ljava/lang/Boolean;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 124
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSessionId:I

    invoke-interface {p1, v0}, Lcom/android/ims/internal/IImsService;->isOpened(I)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$setUiTTYMode$13$SecCompatImsService$SecMMTelFeature(ILandroid/os/Message;Lcom/android/ims/internal/IImsService;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 302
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

    .line 104
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I

    const/4 v1, 0x1

    invoke-interface {p3, v0, v1, p1, p2}, Lcom/android/ims/internal/IImsService;->open(IILandroid/app/PendingIntent;Lcom/android/ims/internal/IImsRegistrationListener;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$turnOffIms$11$SecCompatImsService$SecMMTelFeature(Lcom/android/ims/internal/IImsService;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 285
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I

    invoke-interface {p1, v0}, Lcom/android/ims/internal/IImsService;->turnOffIms(I)V

    return-void
.end method

.method public synthetic lambda$turnOnIms$10$SecCompatImsService$SecMMTelFeature(Lcom/android/ims/internal/IImsService;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 280
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I

    invoke-interface {p1, v0}, Lcom/android/ims/internal/IImsService;->turnOnIms(I)V

    return-void
.end method

.method public setUiTTYMode(ILandroid/os/Message;)V
    .registers 4

    .line 302
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$WYqHd5pvI0d8cdDF88t4NShp0J8;

    invoke-direct {v0, p0, p1, p2}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$WYqHd5pvI0d8cdDF88t4NShp0J8;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;ILandroid/os/Message;)V

    const-string p1, "setUiTTYMode"

    invoke-direct {p0, p1, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runIms(Ljava/lang/String;Lcom/google/ims/SecCompatImsService$RemoteAction;)V

    .line 303
    return-void
.end method

.method public startSession(Landroid/app/PendingIntent;Lcom/android/ims/internal/IImsRegistrationListener;)I
    .registers 5

    .line 103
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

    .line 105
    if-lez p1, :cond_1a

    .line 106
    iput p1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSessionId:I

    .line 108
    :cond_1a
    return p1
.end method

.method public turnOffIms()V
    .registers 3

    .line 285
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$b2hElS-JV1OACv3n0wALYfIogXg;

    invoke-direct {v0, p0}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$b2hElS-JV1OACv3n0wALYfIogXg;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)V

    const-string v1, "turnOffIms"

    invoke-direct {p0, v1, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runIms(Ljava/lang/String;Lcom/google/ims/SecCompatImsService$RemoteAction;)V

    .line 286
    return-void
.end method

.method public turnOnIms()V
    .registers 3

    .line 280
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$L3y_BcXeHKgP0fYOP9ICaBfFXZg;

    invoke-direct {v0, p0}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$L3y_BcXeHKgP0fYOP9ICaBfFXZg;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)V

    const-string v1, "turnOnIms"

    invoke-direct {p0, v1, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runIms(Ljava/lang/String;Lcom/google/ims/SecCompatImsService$RemoteAction;)V

    .line 281
    return-void
.end method
