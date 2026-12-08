.class public Lcom/sec/internal/ims/imsservice/SlotBasedConfig;
.super Ljava/lang/Object;
.source "SlotBasedConfig.java"


# static fields
.field private static final sInstances:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Lcom/sec/internal/ims/imsservice/SlotBasedConfig;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mCdmaAvailableForVoice:Z

.field private mDataUsageExceeded:Z

.field private mEntitlementNsds:Z

.field private mGlobalSettingsRepo:Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

.field private mIconManager:Lcom/sec/internal/ims/imsservice/ImsIconManager;

.field private mInviteRejected:Z

.field private mNetworkEvent:Lcom/sec/internal/ims/net/NetworkEvent;

.field private mProfileList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/ims/settings/ImsProfile;",
            ">;"
        }
    .end annotation
.end field

.field private mProfileListExt:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/sec/ims/settings/ImsProfile;",
            ">;"
        }
    .end annotation
.end field

.field private mRTTMode:Z

.field private mRcsPolicySettings:Lcom/sec/internal/ims/settings/RcsPolicySettings;

.field private mRegistrationList:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/sec/ims/ImsRegistration;",
            ">;"
        }
    .end annotation
.end field

.field private mRegistrationListeners:Landroid/os/RemoteCallbackList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/RemoteCallbackList<",
            "Lcom/sec/ims/IImsRegistrationListener;",
            ">;"
        }
    .end annotation
.end field

.field private mRegistrationTasks:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;

.field private mSSACPolicy:Z

.field private mSimMobilityActivation:Z

.field private mSimMobilityStatusListeners:Landroid/os/RemoteCallbackList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/RemoteCallbackList<",
            "Lcom/sec/ims/ISimMobilityStatusListener;",
            ">;"
        }
    .end annotation
.end field

.field private mSuspendRegiWhileIrat:Z

.field private mTTYMode:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 45
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->sInstances:Ljava/util/HashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mProfileList:Ljava/util/List;

    .line 37
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mProfileListExt:Ljava/util/Map;

    .line 38
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mRegistrationList:Ljava/util/Map;

    .line 39
    new-instance v0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mRegistrationTasks:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;

    .line 69
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->clear()V

    .line 70
    return-void
.end method

.method public static getInstance(I)Lcom/sec/internal/ims/imsservice/SlotBasedConfig;
    .locals 3
    .param p0, "phoneId"    # I

    .line 73
    sget-object v0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->sInstances:Ljava/util/HashMap;

    monitor-enter v0

    .line 74
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->sInstances:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 75
    sget-object v1, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->sInstances:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;

    monitor-exit v0

    return-object v1

    .line 77
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 78
    new-instance v0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;-><init>()V

    .line 79
    .local v0, "config":Lcom/sec/internal/ims/imsservice/SlotBasedConfig;
    sget-object v1, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->sInstances:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    return-object v0

    .line 77
    .end local v0    # "config":Lcom/sec/internal/ims/imsservice/SlotBasedConfig;
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method


# virtual methods
.method public activeSimMobility(Z)V
    .locals 0
    .param p1, "active"    # Z

    .line 221
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mSimMobilityActivation:Z

    .line 222
    return-void
.end method

.method public addExtendedProfile(ILcom/sec/ims/settings/ImsProfile;)V
    .locals 2
    .param p1, "profileId"    # I
    .param p2, "profile"    # Lcom/sec/ims/settings/ImsProfile;

    .line 136
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mProfileListExt:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 137
    return-void
.end method

.method public addImsRegistration(ILcom/sec/ims/ImsRegistration;)V
    .locals 2
    .param p1, "profileId"    # I
    .param p2, "registration"    # Lcom/sec/ims/ImsRegistration;

    .line 148
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mRegistrationList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 149
    return-void
.end method

.method public addProfile(Lcom/sec/ims/settings/ImsProfile;)V
    .locals 1
    .param p1, "profile"    # Lcom/sec/ims/settings/ImsProfile;

    .line 128
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mProfileList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 129
    return-void
.end method

.method public clear()V
    .locals 17

    .line 85
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mIconManager:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 86
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->updateRegistrationIcon(Z)V

    .line 89
    :cond_0
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mProfileList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 90
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mProfileListExt:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 91
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mRegistrationList:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 92
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mRegistrationTasks:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;->clear()V

    .line 94
    iput-boolean v2, v0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mTTYMode:Z

    .line 95
    iput-boolean v2, v0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mRTTMode:Z

    .line 96
    iput-boolean v2, v0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mInviteRejected:Z

    .line 97
    iput-boolean v2, v0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mCdmaAvailableForVoice:Z

    .line 99
    iput-boolean v2, v0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mEntitlementNsds:Z

    .line 100
    iput-boolean v2, v0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mSimMobilityActivation:Z

    .line 101
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mSSACPolicy:Z

    .line 102
    iput-boolean v2, v0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mSuspendRegiWhileIrat:Z

    .line 103
    iput-boolean v2, v0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mDataUsageExceeded:Z

    .line 105
    new-instance v1, Lcom/sec/internal/ims/net/NetworkEvent;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    sget-object v10, Lcom/sec/internal/ims/util/VoPsIndication;->UNKNOWN:Lcom/sec/internal/ims/util/VoPsIndication;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const-string v14, ""

    move-object v3, v1

    invoke-direct/range {v3 .. v16}, Lcom/sec/internal/ims/net/NetworkEvent;-><init>(IIZZZZLcom/sec/internal/ims/util/VoPsIndication;ZZZLjava/lang/String;ZZ)V

    iput-object v1, v0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mNetworkEvent:Lcom/sec/internal/ims/net/NetworkEvent;

    .line 108
    return-void
.end method

.method public clearProfiles()V
    .locals 1

    .line 120
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mProfileList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 121
    return-void
.end method

.method public createIconManager(Landroid/content/Context;Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/imsservice/PdnController;Lcom/sec/internal/ims/util/Mno;I)V
    .locals 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "regMgr"    # Lcom/sec/internal/ims/imsservice/IRegistrationManager;
    .param p3, "pdnController"    # Lcom/sec/internal/ims/imsservice/PdnController;
    .param p4, "mno"    # Lcom/sec/internal/ims/util/Mno;
    .param p5, "phoneId"    # I

    .line 116
    new-instance v6, Lcom/sec/internal/ims/imsservice/ImsIconManager;

    move-object v0, v6

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/imsservice/ImsIconManager;-><init>(Landroid/content/Context;Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/imsservice/PdnController;Lcom/sec/internal/ims/util/Mno;I)V

    iput-object v6, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mIconManager:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    .line 117
    return-void
.end method

.method public enableSsac(Z)V
    .locals 0
    .param p1, "enabled"    # Z

    .line 230
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mSSACPolicy:Z

    return-void
.end method

.method public getEntitlementNsds()Z
    .locals 1

    .line 213
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mEntitlementNsds:Z

    return v0
.end method

.method public getExtendedProfiles()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/sec/ims/settings/ImsProfile;",
            ">;"
        }
    .end annotation

    .line 132
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mProfileListExt:Ljava/util/Map;

    return-object v0
.end method

.method public declared-synchronized getGlobalSettings(Landroid/content/Context;I)Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneId"    # I

    monitor-enter p0

    .line 246
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mGlobalSettingsRepo:Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    if-nez v0, :cond_0

    .line 247
    new-instance v0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;

    invoke-direct {v0, p1, p2}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mGlobalSettingsRepo:Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    .line 249
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/SlotBasedConfig;
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mGlobalSettingsRepo:Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 245
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "phoneId":I
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public getIconManager()Lcom/sec/internal/ims/imsservice/ImsIconManager;
    .locals 1

    .line 111
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mIconManager:Lcom/sec/internal/ims/imsservice/ImsIconManager;

    return-object v0
.end method

.method public getImsRegistrationListeners()Landroid/os/RemoteCallbackList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/os/RemoteCallbackList<",
            "Lcom/sec/ims/IImsRegistrationListener;",
            ">;"
        }
    .end annotation

    .line 152
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mRegistrationListeners:Landroid/os/RemoteCallbackList;

    return-object v0
.end method

.method public getImsRegistrations()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/sec/ims/ImsRegistration;",
            ">;"
        }
    .end annotation

    .line 144
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mRegistrationList:Ljava/util/Map;

    return-object v0
.end method

.method public getNetworkEvent()Lcom/sec/internal/ims/net/NetworkEvent;
    .locals 1

    .line 169
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mNetworkEvent:Lcom/sec/internal/ims/net/NetworkEvent;

    return-object v0
.end method

.method public getProfiles()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/sec/ims/settings/ImsProfile;",
            ">;"
        }
    .end annotation

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mProfileList:Ljava/util/List;

    return-object v0
.end method

.method public getRTTMode()Z
    .locals 1

    .line 185
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mRTTMode:Z

    return v0
.end method

.method public declared-synchronized getRcsPolicySettings(Landroid/content/Context;I)Lcom/sec/internal/ims/settings/RcsPolicySettings;
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneId"    # I

    monitor-enter p0

    .line 255
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mRcsPolicySettings:Lcom/sec/internal/ims/settings/RcsPolicySettings;

    if-nez v0, :cond_0

    .line 256
    new-instance v0, Lcom/sec/internal/ims/settings/RcsPolicySettings;

    invoke-direct {v0, p1, p2}, Lcom/sec/internal/ims/settings/RcsPolicySettings;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mRcsPolicySettings:Lcom/sec/internal/ims/settings/RcsPolicySettings;

    .line 258
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/SlotBasedConfig;
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mRcsPolicySettings:Lcom/sec/internal/ims/settings/RcsPolicySettings;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 254
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "phoneId":I
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public getRegistrationTasks()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    .locals 1

    .line 209
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mRegistrationTasks:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;

    return-object v0
.end method

.method public getSimMobilityStatusListeners()Landroid/os/RemoteCallbackList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/os/RemoteCallbackList<",
            "Lcom/sec/ims/ISimMobilityStatusListener;",
            ">;"
        }
    .end annotation

    .line 160
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mSimMobilityStatusListeners:Landroid/os/RemoteCallbackList;

    return-object v0
.end method

.method public getTTYMode()Z
    .locals 1

    .line 177
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mTTYMode:Z

    return v0
.end method

.method public isCdmaAvailableForVoice()Z
    .locals 1

    .line 201
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mCdmaAvailableForVoice:Z

    return v0
.end method

.method public isDataUsageExceeded()Z
    .locals 1

    .line 236
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mDataUsageExceeded:Z

    return v0
.end method

.method public isInviteRejected()Z
    .locals 1

    .line 193
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mInviteRejected:Z

    return v0
.end method

.method public isSimMobilityActivated()Z
    .locals 1

    .line 225
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mSimMobilityActivation:Z

    return v0
.end method

.method public isSsacEnabled()Z
    .locals 1

    .line 228
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mSSACPolicy:Z

    return v0
.end method

.method public isSuspendedWhileIrat()Z
    .locals 1

    .line 232
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mSuspendRegiWhileIrat:Z

    return v0
.end method

.method public removeExtendedProfile(I)V
    .locals 2
    .param p1, "profileId"    # I

    .line 140
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mProfileListExt:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 141
    return-void
.end method

.method public setCdmaAvailableForVoice(Z)V
    .locals 0
    .param p1, "available"    # Z

    .line 205
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mCdmaAvailableForVoice:Z

    .line 206
    return-void
.end method

.method public setDataUsageExceed(Z)V
    .locals 0
    .param p1, "limited"    # Z

    .line 238
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mDataUsageExceeded:Z

    return-void
.end method

.method public setEntitlementNsds(Ljava/lang/Boolean;)V
    .locals 1
    .param p1, "isEntitled"    # Ljava/lang/Boolean;

    .line 217
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mEntitlementNsds:Z

    .line 218
    return-void
.end method

.method public setGlobalSettings(Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;)V
    .locals 0
    .param p1, "settings"    # Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    .line 252
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mGlobalSettingsRepo:Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    return-void
.end method

.method public setImsRegistrationListeners(Landroid/os/RemoteCallbackList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/RemoteCallbackList<",
            "Lcom/sec/ims/IImsRegistrationListener;",
            ">;)V"
        }
    .end annotation

    .line 156
    .local p1, "registrationListeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/IImsRegistrationListener;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mRegistrationListeners:Landroid/os/RemoteCallbackList;

    .line 157
    return-void
.end method

.method public setInviteReject(Z)V
    .locals 0
    .param p1, "rejected"    # Z

    .line 197
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mInviteRejected:Z

    .line 198
    return-void
.end method

.method public setNetworkEvent(Lcom/sec/internal/ims/net/NetworkEvent;)V
    .locals 0
    .param p1, "networkEvent"    # Lcom/sec/internal/ims/net/NetworkEvent;

    .line 173
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mNetworkEvent:Lcom/sec/internal/ims/net/NetworkEvent;

    .line 174
    return-void
.end method

.method public setRTTMode(Ljava/lang/Boolean;)V
    .locals 1
    .param p1, "rttMode"    # Ljava/lang/Boolean;

    .line 189
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mRTTMode:Z

    .line 190
    return-void
.end method

.method public setSimMobilityStatusListeners(Landroid/os/RemoteCallbackList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/RemoteCallbackList<",
            "Lcom/sec/ims/ISimMobilityStatusListener;",
            ">;)V"
        }
    .end annotation

    .line 165
    .local p1, "SimMobilityStatusListeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/ISimMobilityStatusListener;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mSimMobilityStatusListeners:Landroid/os/RemoteCallbackList;

    .line 166
    return-void
.end method

.method public setSuspendWhileIrat(Z)V
    .locals 0
    .param p1, "suspend"    # Z

    .line 234
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mSuspendRegiWhileIrat:Z

    return-void
.end method

.method public setTTYMode(Ljava/lang/Boolean;)V
    .locals 1
    .param p1, "ttyMode"    # Ljava/lang/Boolean;

    .line 181
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->mTTYMode:Z

    .line 182
    return-void
.end method
