.class public Lcom/sec/internal/ims/volte2/ImsConfSession;
.super Lcom/sec/internal/ims/volte2/ImsCallSession;
.source "ImsConfSession.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;,
        Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;
    }
.end annotation


# instance fields
.field private LOG_TAG:Ljava/lang/String;

.field private final mGroupInvitingParticipants:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mGroupParticipants:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mInvitingParticipants:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/volte2/ImsCallSession;",
            ">;"
        }
    .end annotation
.end field

.field protected mIsExtendToConference:Z

.field private final mParticipantStatus:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final mParticipants:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/sec/internal/ims/volte2/ImsCallSession;",
            ">;"
        }
    .end annotation
.end field

.field private mPendingAddParticipantId:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/sec/ims/volte2/data/CallProfile;Lcom/sec/ims/ImsRegistration;Landroid/os/Looper;Lcom/sec/internal/ims/volte2/IVolteServiceModule;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "profile"    # Lcom/sec/ims/volte2/data/CallProfile;
    .param p3, "reg"    # Lcom/sec/ims/ImsRegistration;
    .param p4, "looper"    # Landroid/os/Looper;
    .param p5, "module"    # Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    .line 1273
    invoke-direct/range {p0 .. p5}, Lcom/sec/internal/ims/volte2/ImsCallSession;-><init>(Landroid/content/Context;Lcom/sec/ims/volte2/data/CallProfile;Lcom/sec/ims/ImsRegistration;Landroid/os/Looper;Lcom/sec/internal/ims/volte2/IVolteServiceModule;)V

    .line 48
    const-string v0, "ImsConfSession"

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->LOG_TAG:Ljava/lang/String;

    .line 50
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mInvitingParticipants:Ljava/util/List;

    .line 51
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mParticipants:Ljava/util/Map;

    .line 53
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mGroupInvitingParticipants:Ljava/util/List;

    .line 54
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mGroupParticipants:Ljava/util/Map;

    .line 56
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mParticipantStatus:Ljava/util/Map;

    .line 57
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mPendingAddParticipantId:I

    .line 58
    iput-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mIsExtendToConference:Z

    .line 1274
    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsConfSession;

    .line 47
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1200(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsConfSession;

    .line 47
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mParticipants:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$1600(Lcom/sec/internal/ims/volte2/ImsConfSession;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsConfSession;

    .line 47
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mPendingAddParticipantId:I

    return v0
.end method

.method static synthetic access$1602(Lcom/sec/internal/ims/volte2/ImsConfSession;I)I
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsConfSession;
    .param p1, "x1"    # I

    .line 47
    iput p1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mPendingAddParticipantId:I

    return p1
.end method

.method static synthetic access$1700(Lcom/sec/internal/ims/volte2/ImsConfSession;I)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsConfSession;
    .param p1, "x1"    # I

    .line 47
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/ImsConfSession;->getParticipantId(I)I

    move-result v0

    return v0
.end method

.method static synthetic access$1800(Lcom/sec/internal/ims/volte2/ImsConfSession;I)Lcom/sec/internal/ims/volte2/ImsCallSession;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsConfSession;
    .param p1, "x1"    # I

    .line 47
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/ImsConfSession;->getSessionFromInvitingParticipants(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1900(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsConfSession;

    .line 47
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mParticipantStatus:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$2000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsConfSession;

    .line 47
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mGroupParticipants:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/List;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsConfSession;

    .line 47
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mGroupInvitingParticipants:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/List;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsConfSession;

    .line 47
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mInvitingParticipants:Ljava/util/List;

    return-object v0
.end method

.method private getParticipantId(I)I
    .locals 3
    .param p1, "callId"    # I

    .line 1545
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mParticipants:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 1546
    .local v1, "session":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Lcom/sec/internal/ims/volte2/ImsCallSession;>;"
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallId()I

    move-result v2

    if-ne v2, p1, :cond_0

    .line 1547
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    .line 1549
    .end local v1    # "session":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Lcom/sec/internal/ims/volte2/ImsCallSession;>;"
    :cond_0
    goto :goto_0

    .line 1550
    :cond_1
    const/4 v0, -0x1

    return v0
.end method

.method private getSessionFromInvitingParticipants(I)Lcom/sec/internal/ims/volte2/ImsCallSession;
    .locals 3
    .param p1, "sessionId"    # I

    .line 1554
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mInvitingParticipants:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 1555
    .local v1, "s":Lcom/sec/internal/ims/volte2/ImsCallSession;
    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v2

    if-ne v2, p1, :cond_0

    .line 1556
    return-object v1

    .line 1558
    .end local v1    # "s":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :cond_0
    goto :goto_0

    .line 1559
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public extendToConference([Ljava/lang/String;)V
    .locals 2
    .param p1, "participants"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1389
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mIsExtendToConference:Z

    if-eqz v0, :cond_0

    .line 1390
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x35

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(ILjava/lang/Object;)V

    goto :goto_0

    .line 1392
    :cond_0
    invoke-super {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->extendToConference([Ljava/lang/String;)V

    .line 1394
    :goto_0
    return-void
.end method

.method public handleRegistrationDone(Lcom/sec/ims/ImsRegistration;)V
    .locals 2
    .param p1, "regInfo"    # Lcom/sec/ims/ImsRegistration;

    .line 1516
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleRegistrationDone"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1517
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 1518
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 1519
    return-void
.end method

.method public handleRegistrationFailed()V
    .locals 2

    .line 1523
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleRegistrationFailed"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1524
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 1525
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0xd3

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 1526
    return-void
.end method

.method public holdVideo()V
    .locals 2

    .line 1398
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Unsupported API - holdVideo()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1399
    return-void
.end method

.method public init(Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;Lcom/sec/internal/ims/imsservice/IRegistrationManager;)V
    .locals 4
    .param p1, "stackIf"    # Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;
    .param p2, "rm"    # Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    .line 1278
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    .line 1279
    iput-object p2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    .line 1281
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mVolteStackEventHandler:Landroid/os/Handler;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-interface {v0, v1, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->registerForCallStateEvent(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 1282
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mVolteStackEventHandler:Landroid/os/Handler;

    const/4 v2, 0x5

    invoke-interface {v0, v1, v2, p0}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->registerForReferStatus(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 1283
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mMediaController:Lcom/sec/internal/ims/volte2/util/IImsMediaController;

    invoke-interface {v0, p0}, Lcom/sec/internal/ims/volte2/util/IImsMediaController;->registerForMediaEvent(Lcom/sec/internal/ims/volte2/ImsCallSession;)V

    .line 1285
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mLooper:Landroid/os/Looper;

    const-string v2, "ConfCallStateMachine"

    invoke-direct {v0, p0, v2, v1}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;-><init>(Lcom/sec/internal/ims/volte2/ImsConfSession;Ljava/lang/String;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    .line 1286
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->init()V

    .line 1288
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start ConfCallStateMachine state"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1289
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->start()V

    .line 1291
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-nez v0, :cond_0

    .line 1292
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    goto :goto_0

    .line 1294
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v0}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 1296
    :goto_0
    return-void
.end method

.method public inviteGroupParticipant(Ljava/lang/String;)V
    .locals 2
    .param p1, "participant"    # Ljava/lang/String;

    .line 1379
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x35

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(ILjava/lang/Object;)V

    .line 1380
    return-void
.end method

.method public inviteParticipants(I)V
    .locals 6
    .param p1, "participantId"    # I

    .line 1348
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getSessionByCallId(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v0

    .line 1349
    .local v0, "participant":Lcom/sec/internal/ims/volte2/ImsCallSession;
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    .line 1351
    .local v1, "profile":Lcom/sec/ims/settings/ImsProfile;
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->getSupportUpgradeVideoConference()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    if-eqz v2, :cond_0

    if-eqz v0, :cond_0

    .line 1353
    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 1354
    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v2

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v2

    if-nez v2, :cond_0

    .line 1355
    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v2

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    .line 1357
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->LOG_TAG:Ljava/lang/String;

    const-string v4, "Need to Upgrade to Conference Call for add Video Participants"

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1359
    const/4 v2, -0x1

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/volte2/ImsConfSession;->startCamera(I)V

    .line 1360
    new-instance v2, Lcom/sec/ims/volte2/data/CallProfile;

    invoke-direct {v2}, Lcom/sec/ims/volte2/data/CallProfile;-><init>()V

    .line 1361
    .local v2, "callProfile":Lcom/sec/ims/volte2/data/CallProfile;
    const/4 v4, 0x2

    invoke-virtual {v2, v4}, Lcom/sec/ims/volte2/data/CallProfile;->setCallType(I)V

    .line 1362
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v4, v2, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->modifyCallType(Lcom/sec/ims/volte2/data/CallProfile;Z)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1363
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->LOG_TAG:Ljava/lang/String;

    const-string v4, "Modify Request success pending add Participant"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1364
    iput p1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mPendingAddParticipantId:I

    .line 1365
    return-void

    .line 1369
    .end local v2    # "callProfile":Lcom/sec/ims/volte2/data/CallProfile;
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v3, 0x35

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual {v2, v3, p1, v4, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 1370
    return-void
.end method

.method public merge(II)V
    .locals 3
    .param p1, "heldsessionId"    # I
    .param p2, "activesessionId"    # I

    .line 1321
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x48

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, p2, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 1323
    return-void
.end method

.method protected notifyOnConferenceEstablished()V
    .locals 4

    .line 1529
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 1531
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 1532
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/volte2/IImsCallSessionEventListener;

    .line 1535
    .local v2, "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    :try_start_0
    invoke-interface {v2}, Lcom/sec/ims/volte2/IImsCallSessionEventListener;->onConferenceEstablished()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1538
    goto :goto_1

    .line 1536
    :catch_0
    move-exception v3

    .line 1537
    .local v3, "e":Landroid/os/RemoteException;
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1531
    .end local v2    # "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1541
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 1542
    return-void
.end method

.method protected onImsCallEvent(Lcom/sec/internal/ims/volte2/data/CallStateEvent;)V
    .locals 6
    .param p1, "event"    # Lcom/sec/internal/ims/volte2/data/CallStateEvent;

    .line 1433
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mCallProfile.isConferenceCall() "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->isConferenceCall()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1434
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->isConferenceCall()Z

    move-result v0

    const/4 v1, 0x2

    if-nez v0, :cond_3

    .line 1435
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->SKT:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v2, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->LGU:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_0

    goto :goto_0

    .line 1443
    :cond_0
    invoke-super {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->onImsCallEvent(Lcom/sec/internal/ims/volte2/data/CallStateEvent;)V

    .line 1444
    return-void

    .line 1436
    :cond_1
    :goto_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->isConference()Z

    move-result v0

    if-nez v0, :cond_2

    .line 1437
    invoke-super {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->onImsCallEvent(Lcom/sec/internal/ims/volte2/data/CallStateEvent;)V

    .line 1438
    return-void

    .line 1440
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Change to callprofile type"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1441
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setConferenceCall(I)V

    .line 1448
    :cond_3
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getSessionID()I

    move-result v0

    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsConfSession;->getSessionId()I

    move-result v2

    if-eq v0, v2, :cond_4

    .line 1449
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "not interest other sessionId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getSessionID()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1450
    return-void

    .line 1453
    :cond_4
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "event state : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getState()Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1454
    sget-object v0, Lcom/sec/internal/ims/volte2/ImsConfSession$1;->$SwitchMap$com$sec$internal$ims$volte2$data$CallStateEvent$CALL_STATE:[I

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getState()Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->ordinal()I

    move-result v2

    aget v0, v0, v2

    const/4 v2, 0x1

    if-eq v0, v2, :cond_c

    const/4 v2, 0x3

    if-eq v0, v1, :cond_a

    if-eq v0, v2, :cond_9

    const/4 v1, 0x4

    if-eq v0, v1, :cond_8

    const/4 v1, 0x5

    if-eq v0, v1, :cond_5

    .line 1509
    invoke-super {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->onImsCallEvent(Lcom/sec/internal/ims/volte2/data/CallStateEvent;)V

    goto/16 :goto_2

    .line 1496
    :cond_5
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getCallType()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setCallType(I)V

    .line 1497
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->SKT:Lcom/sec/internal/ims/util/Mno;

    const/16 v2, 0x67

    if-eq v0, v1, :cond_7

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->LGU:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_6

    goto :goto_1

    .line 1502
    :cond_6
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    .line 1503
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getUpdatedParticipantsList()Ljava/util/List;

    move-result-object v1

    .line 1502
    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(ILjava/lang/Object;)V

    .line 1505
    goto/16 :goto_2

    .line 1498
    :cond_7
    :goto_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    .line 1500
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getUpdatedParticipantsList()Ljava/util/List;

    move-result-object v1

    const-wide/16 v3, 0x64

    .line 1498
    invoke-virtual {v0, v2, v1, v3, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessageDelayed(ILjava/lang/Object;J)V

    goto/16 :goto_2

    .line 1489
    :cond_8
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getCallType()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setCallType(I)V

    .line 1490
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x66

    .line 1491
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getUpdatedParticipantsList()Ljava/util/List;

    move-result-object v2

    .line 1490
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(ILjava/lang/Object;)V

    .line 1492
    goto/16 :goto_2

    .line 1483
    :cond_9
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getCallType()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setCallType(I)V

    .line 1484
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x65

    .line 1485
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getUpdatedParticipantsList()Ljava/util/List;

    move-result-object v2

    .line 1484
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(ILjava/lang/Object;)V

    .line 1486
    goto/16 :goto_2

    .line 1472
    :cond_a
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getErrorCode()Lcom/sec/ims/util/SipError;

    move-result-object v0

    .line 1473
    .local v0, "error":Lcom/sec/ims/util/SipError;
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "sendMessage CallStateMachine.ON_ENDED"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1474
    if-nez v0, :cond_b

    .line 1475
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    goto :goto_2

    .line 1477
    :cond_b
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    .line 1478
    invoke-virtual {v0}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v3

    const/4 v4, -0x1

    invoke-virtual {v0}, Lcom/sec/ims/util/SipError;->getReason()Ljava/lang/String;

    move-result-object v5

    .line 1477
    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 1480
    goto :goto_2

    .line 1456
    .end local v0    # "error":Lcom/sec/ims/util/SipError;
    :cond_c
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getParams()Lcom/sec/internal/ims/volte2/data/CallParams;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/volte2/ImsConfSession;->updateCallProfile(Lcom/sec/internal/ims/volte2/data/CallParams;)V

    .line 1457
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getCallType()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setCallType(I)V

    .line 1458
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getPeerAddr()Lcom/sec/ims/util/NameAddr;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->getRemoteCallerId(Lcom/sec/ims/util/NameAddr;Lcom/sec/internal/ims/util/Mno;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setDialingNumber(Ljava/lang/String;)V

    .line 1460
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getRemoteVideoCapa()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setRemoteVideoCapa(Z)V

    .line 1462
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(I)V

    .line 1464
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->SKT:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_d

    .line 1465
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "event callType : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getCallType()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1466
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x5b

    .line 1467
    invoke-virtual {p1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->getCallType()I

    move-result v2

    .line 1466
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(II)V

    .line 1512
    :cond_d
    :goto_2
    return-void
.end method

.method public removeGroupParticipant(Ljava/lang/String;)V
    .locals 2
    .param p1, "participant"    # Ljava/lang/String;

    .line 1384
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x36

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(ILjava/lang/Object;)V

    .line 1385
    return-void
.end method

.method public removeParticipants(I)V
    .locals 4
    .param p1, "participantId"    # I

    .line 1374
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v1, 0x36

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, p1, v2, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 1375
    return-void
.end method

.method public resumeVideo()V
    .locals 2

    .line 1403
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Unsupported API - resumeVideo()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1404
    return-void
.end method

.method public sendDtmf(IILandroid/os/Message;)V
    .locals 0
    .param p1, "code"    # I
    .param p2, "duration"    # I
    .param p3, "result"    # Landroid/os/Message;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1413
    invoke-super {p0, p1, p2, p3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->sendDtmf(IILandroid/os/Message;)V

    .line 1414
    return-void
.end method

.method public sendText(Ljava/lang/String;I)V
    .locals 0
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "len"    # I

    .line 1408
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->sendText(Ljava/lang/String;I)V

    .line 1409
    return-void
.end method

.method public setTtyMode(I)V
    .locals 2
    .param p1, "ttyMode"    # I

    .line 1428
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Not supported operation"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1429
    return-void
.end method

.method public start(Ljava/lang/String;Lcom/sec/ims/volte2/data/CallProfile;)I
    .locals 2
    .param p1, "target"    # Ljava/lang/String;
    .param p2, "profile"    # Lcom/sec/ims/volte2/data/CallProfile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1300
    if-nez p2, :cond_0

    .line 1302
    iget-object p2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 1305
    :cond_0
    invoke-virtual {p2}, Lcom/sec/ims/volte2/data/CallProfile;->getConferenceType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 1306
    const-string v0, "\\$"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1307
    .local v0, "participantsList":[Ljava/lang/String;
    invoke-virtual {p0, v0, p2}, Lcom/sec/internal/ims/volte2/ImsConfSession;->startConference([Ljava/lang/String;Lcom/sec/ims/volte2/data/CallProfile;)V

    .line 1308
    .end local v0    # "participantsList":[Ljava/lang/String;
    goto :goto_0

    .line 1309
    :cond_1
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->start(Ljava/lang/String;Lcom/sec/ims/volte2/data/CallProfile;)I

    .line 1311
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public startConference([Ljava/lang/String;Lcom/sec/ims/volte2/data/CallProfile;)V
    .locals 6
    .param p1, "participants"    # [Ljava/lang/String;
    .param p2, "profile"    # Lcom/sec/ims/volte2/data/CallProfile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1327
    if-eqz p2, :cond_2

    .line 1332
    if-eqz p1, :cond_1

    .line 1337
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1338
    .local v0, "participantsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p1, v2

    .line 1339
    .local v3, "p":Ljava/lang/String;
    const/4 v4, 0x0

    invoke-virtual {p2}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v5

    invoke-virtual {p0, v3, v4, v5}, Lcom/sec/internal/ims/volte2/ImsConfSession;->buildUri(Ljava/lang/String;Ljava/lang/String;I)Lcom/sec/ims/util/ImsUri;

    move-result-object v4

    .line 1340
    .local v4, "uri":Lcom/sec/ims/util/ImsUri;
    invoke-virtual {v4}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1338
    .end local v3    # "p":Ljava/lang/String;
    .end local v4    # "uri":Lcom/sec/ims/util/ImsUri;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1343
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/16 v2, 0xb

    invoke-virtual {v1, v2, v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(ILjava/lang/Object;)V

    .line 1344
    return-void

    .line 1333
    .end local v0    # "participantsList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start(): there is no participants"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1334
    new-instance v0, Landroid/os/RemoteException;

    const-string v1, "Cannot conference : participants is null"

    invoke-direct {v0, v1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1328
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "startConference(): profile is NULL"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1329
    new-instance v0, Landroid/os/RemoteException;

    const-string v1, "Cannot make conference call: profile is null"

    invoke-direct {v0, v1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public startDtmf(I)V
    .locals 0
    .param p1, "code"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1418
    invoke-super {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->startDtmf(I)V

    .line 1419
    return-void
.end method

.method public startIncoming()V
    .locals 0

    .line 1316
    invoke-super {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->startIncoming()V

    .line 1317
    return-void
.end method

.method public stopDtmf()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1423
    invoke-super {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->stopDtmf()V

    .line 1424
    return-void
.end method
