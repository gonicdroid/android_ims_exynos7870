.class public Lcom/sec/internal/ims/volte2/ImsCdpnSession;
.super Lcom/sec/internal/ims/volte2/ImsCallSession;
.source "ImsCdpnSession.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 34
    const-class v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/sec/ims/volte2/data/CallProfile;Lcom/sec/ims/ImsRegistration;Landroid/os/Looper;Lcom/sec/internal/ims/volte2/VolteServiceModule;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "profile"    # Lcom/sec/ims/volte2/data/CallProfile;
    .param p3, "reg"    # Lcom/sec/ims/ImsRegistration;
    .param p4, "looper"    # Landroid/os/Looper;
    .param p5, "module"    # Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 139
    invoke-direct/range {p0 .. p5}, Lcom/sec/internal/ims/volte2/ImsCallSession;-><init>(Landroid/content/Context;Lcom/sec/ims/volte2/data/CallProfile;Lcom/sec/ims/ImsRegistration;Landroid/os/Looper;Lcom/sec/internal/ims/volte2/IVolteServiceModule;)V

    .line 140
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 33
    sget-object v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/volte2/ImsCdpnSession;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCdpnSession;

    .line 33
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->getTrn()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getTrn()Ljava/lang/String;
    .locals 6

    .line 164
    const/4 v0, 0x0

    .line 165
    .local v0, "trn":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    invoke-interface {v1}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getActiveImpu()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    .line 166
    .local v1, "uri":Lcom/sec/ims/util/ImsUri;
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 171
    :cond_0
    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->getPreferredImpu()Lcom/sec/ims/util/NameAddr;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 172
    sget-object v2, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->LOG_TAG:Ljava/lang/String;

    const-string v3, "getTrn: native line selected."

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 173
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getDialingNumber()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 176
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getJanskyAccountManager()Lcom/sec/internal/ims/imsservice/JanskyAccountManager;

    move-result-object v2

    .line 177
    .local v2, "jam":Lcom/sec/internal/ims/imsservice/JanskyAccountManager;
    if-eqz v2, :cond_2

    .line 178
    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/CallProfile;->getDialingNumber()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    .line 179
    invoke-interface {v5}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getNetwork()Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v5

    iget v5, v5, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    .line 178
    invoke-virtual {v2, v3, v4, v5}, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->getTrn(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 182
    :cond_2
    sget-object v3, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getTrn: TRN="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    return-object v0

    .line 167
    .end local v2    # "jam":Lcom/sec/internal/ims/imsservice/JanskyAccountManager;
    :cond_3
    :goto_0
    sget-object v2, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->LOG_TAG:Ljava/lang/String;

    const-string v3, "getTrn: no active Impu selected. use native line."

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getDialingNumber()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method


# virtual methods
.method public init(Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;Lcom/sec/internal/ims/imsservice/IRegistrationManager;)V
    .locals 4
    .param p1, "stackIf"    # Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;
    .param p2, "rm"    # Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    .line 144
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    .line 145
    iput-object p2, p0, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    .line 147
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mVolteStackEventHandler:Landroid/os/Handler;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-interface {v0, v1, v3, v2}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->registerForCallStateEvent(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 148
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mUssdStackEventHandler:Landroid/os/Handler;

    const/4 v3, 0x4

    invoke-interface {v0, v1, v3, v2}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->registerForUssdEvent(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 150
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mLooper:Landroid/os/Looper;

    const-string v2, "CdpnCallStateMachine"

    invoke-direct {v0, p0, v2, v1}, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;-><init>(Lcom/sec/internal/ims/volte2/ImsCdpnSession;Ljava/lang/String;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    .line 151
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->init()V

    .line 153
    sget-object v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start CallStatMachine"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 154
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->start()V

    .line 156
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v0}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCdpnSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 157
    return-void
.end method
