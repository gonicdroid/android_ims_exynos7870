.class public Lcom/sec/internal/ims/volte2/VolteService;
.super Lcom/sec/ims/volte2/IVolteService$Stub;
.source "VolteService.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field private static final PERMISSION:Ljava/lang/String; = "com.sec.imsservice.PERMISSION"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mImsServiceStub:Lcom/sec/internal/ims/imsservice/ImsServiceStub;

.field private mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 26
    const-class v0, Lcom/sec/internal/ims/volte2/VolteService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/sec/internal/ims/ServiceModuleBase;)V
    .locals 1
    .param p1, "service"    # Lcom/sec/internal/ims/ServiceModuleBase;

    .line 33
    invoke-direct {p0}, Lcom/sec/ims/volte2/IVolteService$Stub;-><init>()V

    .line 29
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 30
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    .line 31
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mImsServiceStub:Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    .line 34
    move-object v0, p1

    check-cast v0, Lcom/sec/internal/ims/volte2/VolteServiceModule;

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 35
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    .line 36
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mImsServiceStub:Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    .line 37
    return-void
.end method

.method private isPermissionGranted()Z
    .locals 2

    .line 315
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.READ_PHONE_STATE"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    .line 317
    const-string v1, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 315
    :goto_1
    return v0
.end method


# virtual methods
.method public changeAudioPath(II)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "direction"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 323
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 324
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->updateAudioInterface(II)V

    .line 325
    return-void
.end method

.method public createCallProfile(II)Lcom/sec/ims/volte2/data/CallProfile;
    .locals 3
    .param p1, "serviceType"    # I
    .param p2, "callType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 41
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->createCallProfile(II)Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic createSession(Lcom/sec/ims/volte2/data/CallProfile;)Lcom/sec/ims/volte2/IImsCallSession;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 25
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/VolteService;->createSession(Lcom/sec/ims/volte2/data/CallProfile;)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object p1

    return-object p1
.end method

.method public createSession(Lcom/sec/ims/volte2/data/CallProfile;)Lcom/sec/internal/ims/volte2/ImsCallSession;
    .locals 3
    .param p1, "profile"    # Lcom/sec/ims/volte2/data/CallProfile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 47
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 48
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->createSession(Lcom/sec/ims/volte2/data/CallProfile;)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic createSessionWithRegId(Lcom/sec/ims/volte2/data/CallProfile;I)Lcom/sec/ims/volte2/IImsCallSession;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 25
    invoke-virtual {p0, p1, p2}, Lcom/sec/internal/ims/volte2/VolteService;->createSessionWithRegId(Lcom/sec/ims/volte2/data/CallProfile;I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object p1

    return-object p1
.end method

.method public createSessionWithRegId(Lcom/sec/ims/volte2/data/CallProfile;I)Lcom/sec/internal/ims/volte2/ImsCallSession;
    .locals 3
    .param p1, "profile"    # Lcom/sec/ims/volte2/data/CallProfile;
    .param p2, "regId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 54
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 55
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->createSession(Lcom/sec/ims/volte2/data/CallProfile;I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v0

    return-object v0
.end method

.method public deRegisterForVolteServiceEvent(ILcom/sec/ims/volte2/IVolteServiceEventListener;)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "listener"    # Lcom/sec/ims/volte2/IVolteServiceEventListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 86
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->deRegisterForVolteServiceEvent(ILcom/sec/ims/volte2/IVolteServiceEventListener;)V

    .line 88
    return-void
.end method

.method public deregisterForCallStateEvent(Lcom/sec/ims/volte2/IImsCallEventListener;)V
    .locals 3
    .param p1, "listener"    # Lcom/sec/ims/volte2/IImsCallEventListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 103
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/VolteService;->isPermissionGranted()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 107
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->deregisterForCallStateEvent(Lcom/sec/ims/volte2/IImsCallEventListener;)V

    .line 108
    return-void

    .line 104
    :cond_0
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " Permission denied"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public deregisterForCallStateEventForSlot(ILcom/sec/ims/volte2/IImsCallEventListener;)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "listener"    # Lcom/sec/ims/volte2/IImsCallEventListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 137
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/VolteService;->isPermissionGranted()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 141
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->deregisterForCallStateEvent(ILcom/sec/ims/volte2/IImsCallEventListener;)V

    .line 142
    return-void

    .line 138
    :cond_0
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " Permission denied"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public enableCallWaitingRule(Z)V
    .locals 3
    .param p1, "enableRule"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 173
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 174
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->enableCallWaitingRule(Z)V

    .line 175
    return-void
.end method

.method public getCallCount()[I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 213
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/VolteService;->isPermissionGranted()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 217
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getCallCount()[I

    move-result-object v0

    return-object v0

    .line 214
    :cond_0
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " Permission denied"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getMdecTypeWithRegId(I)I
    .locals 3
    .param p1, "regId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 304
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 305
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getMdecTypeWithRegId(I)I

    move-result v0

    return v0
.end method

.method public getMdecTypeWithSessionId(I)I
    .locals 3
    .param p1, "sessionId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 310
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 311
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getMdecTypeWithSessionId(I)I

    move-result v0

    return v0
.end method

.method public getNetworkType(I)I
    .locals 1
    .param p1, "handle"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 293
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mImsServiceStub:Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getNetworkType(I)I

    move-result v0

    return v0
.end method

.method public getParticipantIdForMerge(II)I
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "hostId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 258
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 259
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getParticipantIdForMerge(II)I

    move-result v0

    return v0
.end method

.method public bridge synthetic getPendingSession(Ljava/lang/String;)Lcom/sec/ims/volte2/IImsCallSession;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 25
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/VolteService;->getPendingSession(Ljava/lang/String;)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object p1

    return-object p1
.end method

.method public getPendingSession(Ljava/lang/String;)Lcom/sec/internal/ims/volte2/ImsCallSession;
    .locals 3
    .param p1, "callId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 60
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getPendingSession(Ljava/lang/String;)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getPullingSession(I)Lcom/sec/ims/volte2/IImsCallSession;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 25
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/VolteService;->getPullingSession(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object p1

    return-object p1
.end method

.method public getPullingSession(I)Lcom/sec/internal/ims/volte2/ImsCallSession;
    .locals 3
    .param p1, "callId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 72
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getPullingSession(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v0

    return-object v0
.end method

.method public getRegistrationInfoByPhoneId(I)[Lcom/sec/ims/ImsRegistration;
    .locals 1
    .param p1, "phoneId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 288
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mImsServiceStub:Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationInfoByPhoneId(I)[Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    return-object v0
.end method

.method public getRttMode()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 222
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 223
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getRttMode()I

    move-result v0

    return v0
.end method

.method public bridge synthetic getSession(I)Lcom/sec/ims/volte2/IImsCallSession;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 25
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/VolteService;->getSession(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object p1

    return-object p1
.end method

.method public getSession(I)Lcom/sec/internal/ims/volte2/ImsCallSession;
    .locals 3
    .param p1, "callId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 66
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getSessionByCallId(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v0

    return-object v0
.end method

.method public getSessionByCallId(I)Lcom/sec/ims/volte2/IImsCallSession;
    .locals 3
    .param p1, "callId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 264
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 265
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getSessionByCallId(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v0

    return-object v0
.end method

.method public getTrn(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "srcMsisdn"    # Ljava/lang/String;
    .param p2, "dstMsisdn"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 341
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 342
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getTrn(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isMdecChild(Lcom/sec/ims/ImsRegistration;)Z
    .locals 3
    .param p1, "reg"    # Lcom/sec/ims/ImsRegistration;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 270
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 271
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->isMdecChild(Lcom/sec/ims/ImsRegistration;)Z

    move-result v0

    return v0
.end method

.method public notifyProgressIncomingCall(ILjava/util/Map;)V
    .locals 3
    .param p1, "sessionId"    # I
    .param p2, "headers"    # Ljava/util/Map;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 179
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 181
    instance-of v0, p2, Ljava/util/HashMap;

    if-eqz v0, :cond_0

    .line 182
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    move-object v1, p2

    check-cast v1, Ljava/util/HashMap;

    invoke-virtual {v0, p1, v1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->notifyProgressIncomingCall(ILjava/util/HashMap;)V

    .line 184
    :cond_0
    return-void
.end method

.method public publishDialog(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I
    .locals 9
    .param p1, "regId"    # I
    .param p2, "origUri"    # Ljava/lang/String;
    .param p3, "dispName"    # Ljava/lang/String;
    .param p4, "xmlBody"    # Ljava/lang/String;
    .param p5, "expires"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 201
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 202
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    move v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    move v8, p5

    invoke-virtual/range {v3 .. v8}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->publishDialog(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public registerForCallStateEvent(Lcom/sec/ims/volte2/IImsCallEventListener;)V
    .locals 3
    .param p1, "listener"    # Lcom/sec/ims/volte2/IImsCallEventListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 93
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/VolteService;->isPermissionGranted()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 97
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->registerForCallStateEvent(Lcom/sec/ims/volte2/IImsCallEventListener;)V

    .line 98
    return-void

    .line 94
    :cond_0
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " Permission denied"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public registerForCallStateEventForSlot(ILcom/sec/ims/volte2/IImsCallEventListener;)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "listener"    # Lcom/sec/ims/volte2/IImsCallEventListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 127
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/VolteService;->isPermissionGranted()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 131
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->registerForCallStateEvent(ILcom/sec/ims/volte2/IImsCallEventListener;)V

    .line 132
    return-void

    .line 128
    :cond_0
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " Permission denied"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public registerForVolteServiceEvent(ILcom/sec/ims/volte2/IVolteServiceEventListener;)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "listener"    # Lcom/sec/ims/volte2/IVolteServiceEventListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 79
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->registerForVolteServiceEvent(ILcom/sec/ims/volte2/IVolteServiceEventListener;)V

    .line 81
    return-void
.end method

.method public registerImsRegistrationListener(Lcom/sec/ims/IImsRegistrationListener;ZI)V
    .locals 1
    .param p1, "listener"    # Lcom/sec/ims/IImsRegistrationListener;
    .param p2, "broadcast"    # Z
    .param p3, "phoneId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 277
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mImsServiceStub:Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->registerImsRegistrationListener(Lcom/sec/ims/IImsRegistrationListener;ZI)V

    .line 278
    return-void
.end method

.method public registerRttEventListener(ILcom/sec/ims/IRttEventListener;)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "listener"    # Lcom/sec/ims/IRttEventListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 246
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 247
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->registerRttEventListener(ILcom/sec/ims/IRttEventListener;)V

    .line 248
    return-void
.end method

.method public registerVideoListener(Lcom/sec/ims/volte2/IImsVideoListener;)V
    .locals 3
    .param p1, "listener"    # Lcom/sec/ims/volte2/IImsVideoListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 113
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->registerForVideoEvent(Lcom/sec/ims/volte2/IImsVideoListener;)V

    .line 115
    return-void
.end method

.method public registerVideoListenerForSlot(ILcom/sec/ims/volte2/IImsVideoListener;)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "listener"    # Lcom/sec/ims/volte2/IImsVideoListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 147
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 148
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->registerForVideoEvent(ILcom/sec/ims/volte2/IImsVideoListener;)V

    .line 149
    return-void
.end method

.method public requestFakeCallEnd(I)V
    .locals 3
    .param p1, "sessionId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 188
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 189
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->requestFakeCallEnd(I)V

    .line 190
    return-void
.end method

.method public requestFakeCallEstablished(I)V
    .locals 3
    .param p1, "sessionId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 194
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 195
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->requestFakeCallEstablished(I)V

    .line 196
    return-void
.end method

.method public sendRttSessionModifyRequest(IZ)V
    .locals 3
    .param p1, "callId"    # I
    .param p2, "mode"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 240
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 241
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->sendRttSessionModifyRequest(IZ)I

    .line 242
    return-void
.end method

.method public sendRttSessionModifyResponse(IZ)V
    .locals 3
    .param p1, "callId"    # I
    .param p2, "accept"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 234
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 235
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->sendRttSessionModifyResponse(IZ)V

    .line 236
    return-void
.end method

.method public setAutomaticMode(IZ)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "mode"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 228
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 229
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->setAutomaticMode(IZ)V

    .line 230
    return-void
.end method

.method public setIsMdmnPrimaryDevice(Z)V
    .locals 3
    .param p1, "value"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 207
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 208
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->setIsMdmnPrimaryDevice(Z)V

    .line 209
    return-void
.end method

.method public setTtyMode(I)V
    .locals 3
    .param p1, "mode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 160
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->setTtyMode(I)V

    .line 162
    return-void
.end method

.method public startLocalRingBackTone(III)I
    .locals 3
    .param p1, "streamType"    # I
    .param p2, "volume"    # I
    .param p3, "toneType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 329
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 330
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->startLocalRingBackTone(III)I

    move-result v0

    return v0
.end method

.method public stopLocalRingBackTone()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 335
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 336
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->stopLocalRingBackTone()I

    move-result v0

    return v0
.end method

.method public unregisterImsRegistrationListener(Lcom/sec/ims/IImsRegistrationListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/sec/ims/IImsRegistrationListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 283
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mImsServiceStub:Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->unregisterImsRegistrationListener(Lcom/sec/ims/IImsRegistrationListener;)V

    .line 284
    return-void
.end method

.method public unregisterRttEventListener(ILcom/sec/ims/IRttEventListener;)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "listener"    # Lcom/sec/ims/IRttEventListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 252
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 253
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->unregisterRttEventListener(ILcom/sec/ims/IRttEventListener;)V

    .line 254
    return-void
.end method

.method public unregisterVideoListener(Lcom/sec/ims/volte2/IImsVideoListener;)V
    .locals 3
    .param p1, "listener"    # Lcom/sec/ims/volte2/IImsVideoListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 120
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->unregisterForVideoEvent(Lcom/sec/ims/volte2/IImsVideoListener;)V

    .line 122
    return-void
.end method

.method public unregisterVideoListenerForSlot(ILcom/sec/ims/volte2/IImsVideoListener;)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "listener"    # Lcom/sec/ims/volte2/IImsVideoListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 154
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 155
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->unregisterForVideoEvent(ILcom/sec/ims/volte2/IImsVideoListener;)V

    .line 156
    return-void
.end method

.method public updateEccUrn(ILjava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "dialingNumber"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 298
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 299
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->updateEccUrn(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public updateSSACInfo(IIII)I
    .locals 3
    .param p1, "voiceFactor"    # I
    .param p2, "voiceTime"    # I
    .param p3, "videoFactor"    # I
    .param p4, "videoTime"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 167
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 168
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteService;->mServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->updateSSACInfo(IIII)I

    move-result v0

    return v0
.end method
