.class public Lcom/sec/internal/ims/volte2/ImsCallSessionFactory;
.super Ljava/lang/Object;
.source "ImsCallSessionFactory.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "ImsCallSessionFactory"

.field private static mCallIdCounter:I


# instance fields
.field private mModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

.field private mServiceModuleLooper:Landroid/os/Looper;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 33
    const/4 v0, 0x0

    sput v0, Lcom/sec/internal/ims/volte2/ImsCallSessionFactory;->mCallIdCounter:I

    return-void
.end method

.method public constructor <init>(Lcom/sec/internal/ims/volte2/VolteServiceModule;Landroid/os/Looper;)V
    .locals 1
    .param p1, "module"    # Lcom/sec/internal/ims/volte2/VolteServiceModule;
    .param p2, "looper"    # Landroid/os/Looper;

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSessionFactory;->mServiceModuleLooper:Landroid/os/Looper;

    .line 37
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSessionFactory;->mModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 38
    iput-object p2, p0, Lcom/sec/internal/ims/volte2/ImsCallSessionFactory;->mServiceModuleLooper:Landroid/os/Looper;

    .line 39
    return-void
.end method

.method private createCallId()I
    .locals 4

    .line 118
    const/4 v0, 0x0

    .line 120
    .local v0, "repeated":Z
    :goto_0
    sget v1, Lcom/sec/internal/ims/volte2/ImsCallSessionFactory;->mCallIdCounter:I

    const/16 v2, 0xff

    const-string v3, "ImsCallSessionFactory"

    if-lt v1, v2, :cond_1

    .line 121
    const/4 v1, 0x0

    sput v1, Lcom/sec/internal/ims/volte2/ImsCallSessionFactory;->mCallIdCounter:I

    .line 122
    if-eqz v0, :cond_0

    .line 123
    const-string v1, "All CallId is allocated, session create fail"

    invoke-static {v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    const/4 v1, -0x1

    return v1

    .line 127
    :cond_0
    const/4 v0, 0x1

    .line 130
    :cond_1
    sget v1, Lcom/sec/internal/ims/volte2/ImsCallSessionFactory;->mCallIdCounter:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/sec/internal/ims/volte2/ImsCallSessionFactory;->mCallIdCounter:I

    .line 132
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSessionFactory;->mModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    sget v2, Lcom/sec/internal/ims/volte2/ImsCallSessionFactory;->mCallIdCounter:I

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getSessionByCallId(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v1

    if-nez v1, :cond_2

    .line 133
    nop

    .line 139
    sget v1, Lcom/sec/internal/ims/volte2/ImsCallSessionFactory;->mCallIdCounter:I

    return v1

    .line 136
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Call "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v2, Lcom/sec/internal/ims/volte2/ImsCallSessionFactory;->mCallIdCounter:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " is exist"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method private isDefaultConfSession(Lcom/sec/ims/ImsRegistration;)Z
    .locals 2
    .param p1, "reg"    # Lcom/sec/ims/ImsRegistration;

    .line 107
    if-eqz p1, :cond_1

    .line 108
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 109
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->SKT:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_0

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->LGU:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_1

    .line 110
    :cond_0
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->isSamsungMdmnEnabled()Z

    move-result v1

    if-nez v1, :cond_1

    .line 111
    const/4 v1, 0x1

    return v1

    .line 114
    .end local v0    # "mno":Lcom/sec/internal/ims/util/Mno;
    :cond_1
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public declared-synchronized create(Lcom/sec/ims/volte2/data/CallProfile;Lcom/sec/ims/ImsRegistration;Z)Lcom/sec/internal/ims/volte2/ImsCallSession;
    .locals 9
    .param p1, "profile"    # Lcom/sec/ims/volte2/data/CallProfile;
    .param p2, "reg"    # Lcom/sec/ims/ImsRegistration;
    .param p3, "isPendingCall"    # Z

    monitor-enter p0

    .line 43
    if-nez p2, :cond_0

    .line 44
    :try_start_0
    invoke-virtual {p1}, Lcom/sec/ims/volte2/data/CallProfile;->getPhoneId()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    goto :goto_0

    .line 46
    .end local v0    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local p0    # "this":Lcom/sec/internal/ims/volte2/ImsCallSessionFactory;
    :cond_0
    invoke-virtual {p2}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 49
    .restart local v0    # "mno":Lcom/sec/internal/ims/util/Mno;
    :goto_0
    invoke-static {p1}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    invoke-virtual {p1}, Lcom/sec/ims/volte2/data/CallProfile;->getNetworkType()I

    move-result v1

    const/16 v2, 0xf

    if-eq v1, v2, :cond_1

    if-nez p3, :cond_1

    .line 51
    invoke-static {p2}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    :cond_1
    invoke-virtual {p1}, Lcom/sec/ims/volte2/data/CallProfile;->getNetworkType()I

    move-result v1

    if-ne v1, v2, :cond_2

    .line 56
    const-string v1, "ImsCallSessionFactory"

    const-string v2, "createImsCallSession: emergency session."

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    new-instance v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSessionFactory;->mModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSessionFactory;->mServiceModuleLooper:Landroid/os/Looper;

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsCallSessionFactory;->mModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-direct {v1, v2, p1, v3, v4}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;-><init>(Landroid/content/Context;Lcom/sec/ims/volte2/data/CallProfile;Landroid/os/Looper;Lcom/sec/internal/ims/volte2/IVolteServiceModule;)V

    .local v1, "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    goto/16 :goto_2

    .line 59
    .end local v1    # "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :cond_2
    if-nez p2, :cond_5

    if-eqz p3, :cond_5

    .line 60
    invoke-virtual {p1}, Lcom/sec/ims/volte2/data/CallProfile;->getCmcType()I

    move-result v1

    if-nez v1, :cond_4

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->SKT:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_3

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->LGU:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_4

    .line 62
    :cond_3
    const-string v1, "ImsCallSessionFactory"

    const-string v2, "createImsCallSession: conf call session without regi info"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    new-instance v1, Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSessionFactory;->mModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v7, p0, Lcom/sec/internal/ims/volte2/ImsCallSessionFactory;->mServiceModuleLooper:Landroid/os/Looper;

    iget-object v8, p0, Lcom/sec/internal/ims/volte2/ImsCallSessionFactory;->mModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    move-object v3, v1

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v3 .. v8}, Lcom/sec/internal/ims/volte2/ImsConfSession;-><init>(Landroid/content/Context;Lcom/sec/ims/volte2/data/CallProfile;Lcom/sec/ims/ImsRegistration;Landroid/os/Looper;Lcom/sec/internal/ims/volte2/IVolteServiceModule;)V

    .restart local v1    # "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    goto/16 :goto_2

    .line 66
    .end local v1    # "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :cond_4
    const-string v1, "ImsCallSessionFactory"

    const-string v2, "createImsCallSession: normal call session without regi info"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    new-instance v1, Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSessionFactory;->mModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v7, p0, Lcom/sec/internal/ims/volte2/ImsCallSessionFactory;->mServiceModuleLooper:Landroid/os/Looper;

    iget-object v8, p0, Lcom/sec/internal/ims/volte2/ImsCallSessionFactory;->mModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    move-object v3, v1

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v3 .. v8}, Lcom/sec/internal/ims/volte2/ImsCallSession;-><init>(Landroid/content/Context;Lcom/sec/ims/volte2/data/CallProfile;Lcom/sec/ims/ImsRegistration;Landroid/os/Looper;Lcom/sec/internal/ims/volte2/IVolteServiceModule;)V

    .restart local v1    # "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    goto/16 :goto_2

    .line 70
    .end local v1    # "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :cond_5
    invoke-virtual {p1}, Lcom/sec/ims/volte2/data/CallProfile;->isConferenceCall()Z

    move-result v1

    if-nez v1, :cond_9

    invoke-direct {p0, p2}, Lcom/sec/internal/ims/volte2/ImsCallSessionFactory;->isDefaultConfSession(Lcom/sec/ims/ImsRegistration;)Z

    move-result v1

    if-eqz v1, :cond_6

    goto/16 :goto_1

    .line 74
    :cond_6
    if-eqz p2, :cond_8

    invoke-static {}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->getInstance()Lcom/sec/internal/ims/util/os/ImsCscFeature;

    move-result-object v1

    invoke-virtual {p2}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v2

    const-string v3, "CscFeature_IMS_ConfigMdmnType"

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->getString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 75
    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Jansky"

    .line 76
    invoke-virtual {v2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v2

    .line 75
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_8

    const-string v1, "cdpn"

    .line 76
    invoke-virtual {p2, v1}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_7

    .line 77
    invoke-virtual {p1}, Lcom/sec/ims/volte2/data/CallProfile;->getDialingNumber()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_8

    .line 78
    invoke-virtual {p1}, Lcom/sec/ims/volte2/data/CallProfile;->getDialingNumber()Ljava/lang/String;

    move-result-object v1

    const-string v2, "?TRN"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 79
    :cond_7
    const-string v1, "ImsCallSessionFactory"

    const-string v2, "createImsCallSession: CDPN session"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    invoke-virtual {p1}, Lcom/sec/ims/volte2/data/CallProfile;->getDialingNumber()Ljava/lang/String;

    move-result-object v1

    const-string v2, "?TRN"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/sec/ims/volte2/data/CallProfile;->setDialingNumber(Ljava/lang/String;)V

    .line 81
    new-instance v1, Lcom/sec/internal/ims/volte2/ImsCdpnSession;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSessionFactory;->mModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v6, p0, Lcom/sec/internal/ims/volte2/ImsCallSessionFactory;->mServiceModuleLooper:Landroid/os/Looper;

    iget-object v7, p0, Lcom/sec/internal/ims/volte2/ImsCallSessionFactory;->mModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    move-object v2, v1

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/volte2/ImsCdpnSession;-><init>(Landroid/content/Context;Lcom/sec/ims/volte2/data/CallProfile;Lcom/sec/ims/ImsRegistration;Landroid/os/Looper;Lcom/sec/internal/ims/volte2/VolteServiceModule;)V

    .restart local v1    # "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    goto :goto_2

    .line 84
    .end local v1    # "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :cond_8
    const-string v1, "ImsCallSessionFactory"

    const-string v2, "createImsCallSession: normal call session"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    new-instance v1, Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSessionFactory;->mModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v7, p0, Lcom/sec/internal/ims/volte2/ImsCallSessionFactory;->mServiceModuleLooper:Landroid/os/Looper;

    iget-object v8, p0, Lcom/sec/internal/ims/volte2/ImsCallSessionFactory;->mModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    move-object v3, v1

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v3 .. v8}, Lcom/sec/internal/ims/volte2/ImsCallSession;-><init>(Landroid/content/Context;Lcom/sec/ims/volte2/data/CallProfile;Lcom/sec/ims/ImsRegistration;Landroid/os/Looper;Lcom/sec/internal/ims/volte2/IVolteServiceModule;)V

    .restart local v1    # "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    goto :goto_2

    .line 71
    .end local v1    # "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :cond_9
    :goto_1
    const-string v1, "ImsCallSessionFactory"

    const-string v2, "createImsCallSession: conference session."

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    new-instance v1, Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsCallSessionFactory;->mModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v7, p0, Lcom/sec/internal/ims/volte2/ImsCallSessionFactory;->mServiceModuleLooper:Landroid/os/Looper;

    iget-object v8, p0, Lcom/sec/internal/ims/volte2/ImsCallSessionFactory;->mModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    move-object v3, v1

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v3 .. v8}, Lcom/sec/internal/ims/volte2/ImsConfSession;-><init>(Landroid/content/Context;Lcom/sec/ims/volte2/data/CallProfile;Lcom/sec/ims/ImsRegistration;Landroid/os/Looper;Lcom/sec/internal/ims/volte2/IVolteServiceModule;)V

    .line 89
    .restart local v1    # "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :goto_2
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getInstance()Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getVolteStackAdaptor()Lcom/sec/internal/ims/imsservice/handler/VolteHandler;

    move-result-object v2

    .line 90
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v3

    .line 89
    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->init(Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;Lcom/sec/internal/ims/imsservice/IRegistrationManager;)V

    .line 91
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/ImsCallSessionFactory;->createCallId()I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 93
    .local v2, "callId":I
    if-gez v2, :cond_a

    .line 94
    const/4 v3, 0x0

    monitor-exit p0

    return-object v3

    .line 97
    .restart local p0    # "this":Lcom/sec/internal/ims/volte2/ImsCallSessionFactory;
    :cond_a
    if-eqz p2, :cond_b

    :try_start_1
    invoke-virtual {p2}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    if-eqz v3, :cond_b

    .line 98
    invoke-virtual {p2}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->getMdecType()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->setMdecType(I)V

    goto :goto_3

    .line 99
    .end local p0    # "this":Lcom/sec/internal/ims/volte2/ImsCallSessionFactory;
    :cond_b
    if-nez p2, :cond_c

    invoke-virtual {p1}, Lcom/sec/ims/volte2/data/CallProfile;->getCmcType()I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_c

    .line 100
    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/volte2/ImsCallSession;->setMdecType(I)V

    .line 102
    :cond_c
    :goto_3
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->setCallId(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 103
    monitor-exit p0

    return-object v1

    .line 42
    .end local v0    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v1    # "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    .end local v2    # "callId":I
    .end local p1    # "profile":Lcom/sec/ims/volte2/data/CallProfile;
    .end local p2    # "reg":Lcom/sec/ims/ImsRegistration;
    .end local p3    # "isPendingCall":Z
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
