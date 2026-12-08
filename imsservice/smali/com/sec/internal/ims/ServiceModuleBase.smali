.class public abstract Lcom/sec/internal/ims/ServiceModuleBase;
.super Landroid/os/Handler;
.source "ServiceModuleBase.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/ServiceModuleBase$StoppedState;,
        Lcom/sec/internal/ims/ServiceModuleBase$RunningState;,
        Lcom/sec/internal/ims/ServiceModuleBase$ReadyState;,
        Lcom/sec/internal/ims/ServiceModuleBase$InitialState;
    }
.end annotation


# instance fields
.field protected mDefaultPhoneId:I

.field protected mEnabledFeatures:[J

.field protected final mRegistrationList:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/sec/ims/ImsRegistration;",
            ">;"
        }
    .end annotation
.end field

.field mState:Lcom/sec/internal/ims/util/State;


# direct methods
.method protected constructor <init>(Landroid/os/Looper;)V
    .locals 3
    .param p1, "looper"    # Landroid/os/Looper;

    .line 44
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 37
    new-instance v0, Lcom/sec/internal/ims/ServiceModuleBase$InitialState;

    invoke-direct {v0}, Lcom/sec/internal/ims/ServiceModuleBase$InitialState;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/ServiceModuleBase;->mState:Lcom/sec/internal/ims/util/State;

    .line 40
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/ServiceModuleBase;->mDefaultPhoneId:I

    .line 41
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/ServiceModuleBase;->mRegistrationList:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 45
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimSlotPriority()I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/ServiceModuleBase;->mDefaultPhoneId:I

    .line 46
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneCount()I

    move-result v0

    new-array v0, v0, [J

    iput-object v0, p0, Lcom/sec/internal/ims/ServiceModuleBase;->mEnabledFeatures:[J

    .line 47
    iget-object v0, p0, Lcom/sec/internal/ims/ServiceModuleBase;->mEnabledFeatures:[J

    const-wide/16 v1, 0x0

    invoke-static {v0, v1, v2}, Ljava/util/Arrays;->fill([JJ)V

    .line 48
    return-void
.end method

.method private updateState(Lcom/sec/internal/ims/util/State;)V
    .locals 1
    .param p1, "state"    # Lcom/sec/internal/ims/util/State;

    .line 268
    iget-object v0, p0, Lcom/sec/internal/ims/ServiceModuleBase;->mState:Lcom/sec/internal/ims/util/State;

    if-ne v0, p1, :cond_0

    .line 269
    return-void

    .line 271
    :cond_0
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/State;->exit()V

    .line 272
    iput-object p1, p0, Lcom/sec/internal/ims/ServiceModuleBase;->mState:Lcom/sec/internal/ims/util/State;

    .line 273
    iget-object v0, p0, Lcom/sec/internal/ims/ServiceModuleBase;->mState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/State;->enter()V

    .line 274
    return-void
.end method


# virtual methods
.method public cleanUp()V
    .locals 0

    .line 277
    return-void
.end method

.method public dump()V
    .locals 0

    .line 301
    return-void
.end method

.method public getImsRegistration()Lcom/sec/ims/ImsRegistration;
    .locals 1

    .line 104
    iget v0, p0, Lcom/sec/internal/ims/ServiceModuleBase;->mDefaultPhoneId:I

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/ServiceModuleBase;->getImsRegistration(I)Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    return-object v0
.end method

.method public getImsRegistration(I)Lcom/sec/ims/ImsRegistration;
    .locals 1
    .param p1, "phoneId"    # I

    .line 108
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, v0}, Lcom/sec/internal/ims/ServiceModuleBase;->getImsRegistration(IZI)Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    return-object v0
.end method

.method public getImsRegistration(II)Lcom/sec/ims/ImsRegistration;
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "cmcType"    # I

    .line 122
    iget-object v0, p0, Lcom/sec/internal/ims/ServiceModuleBase;->mRegistrationList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/ims/ImsRegistration;

    .line 123
    .local v1, "reg":Lcom/sec/ims/ImsRegistration;
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v2

    if-ne v2, p1, :cond_0

    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getMdecType()I

    move-result v2

    if-ne v2, p2, :cond_0

    .line 124
    return-object v1

    .line 126
    .end local v1    # "reg":Lcom/sec/ims/ImsRegistration;
    :cond_0
    goto :goto_0

    .line 128
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getImsRegistration(IZ)Lcom/sec/ims/ImsRegistration;
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "isEmergency"    # Z

    .line 112
    iget-object v0, p0, Lcom/sec/internal/ims/ServiceModuleBase;->mRegistrationList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/ims/ImsRegistration;

    .line 113
    .local v1, "reg":Lcom/sec/ims/ImsRegistration;
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v2

    if-ne v2, p1, :cond_0

    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v2

    if-ne v2, p2, :cond_0

    .line 114
    return-object v1

    .line 116
    .end local v1    # "reg":Lcom/sec/ims/ImsRegistration;
    :cond_0
    goto :goto_0

    .line 118
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getImsRegistration(IZI)Lcom/sec/ims/ImsRegistration;
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "isEmergency"    # Z
    .param p3, "cmcType"    # I

    .line 132
    iget-object v0, p0, Lcom/sec/internal/ims/ServiceModuleBase;->mRegistrationList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/ims/ImsRegistration;

    .line 133
    .local v1, "reg":Lcom/sec/ims/ImsRegistration;
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v2

    if-ne v2, p1, :cond_0

    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v2

    if-ne v2, p2, :cond_0

    .line 134
    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getMdecType()I

    move-result v2

    if-ne v2, p3, :cond_0

    .line 135
    return-object v1

    .line 137
    .end local v1    # "reg":Lcom/sec/ims/ImsRegistration;
    :cond_0
    goto :goto_0

    .line 139
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 51
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected getRegistrationInfo()Lcom/sec/ims/ImsRegistration;
    .locals 2

    .line 91
    iget-object v0, p0, Lcom/sec/internal/ims/ServiceModuleBase;->mRegistrationList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 93
    iget-object v0, p0, Lcom/sec/internal/ims/ServiceModuleBase;->mRegistrationList:Ljava/util/concurrent/CopyOnWriteArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/ims/ImsRegistration;

    return-object v0

    .line 95
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method protected getRegistrationInfoId(Lcom/sec/ims/ImsRegistration;)I
    .locals 1
    .param p1, "regiInfo"    # Lcom/sec/ims/ImsRegistration;

    .line 99
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getRegistrationInfoId(Lcom/sec/ims/ImsRegistration;)I

    move-result v0

    return v0
.end method

.method public abstract getServicesRequiring()[Ljava/lang/String;
.end method

.method public getSupportFeature(I)J
    .locals 2
    .param p1, "phoneId"    # I

    .line 58
    iget-object v0, p0, Lcom/sec/internal/ims/ServiceModuleBase;->mEnabledFeatures:[J

    aget-wide v0, v0, p1

    return-wide v0
.end method

.method public abstract handleIntent(Landroid/content/Intent;)V
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 2
    .param p1, "msg"    # Landroid/os/Message;

    .line 237
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x1f40

    if-le v0, v1, :cond_1

    .line 239
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x2327

    if-ne v0, v1, :cond_0

    .line 241
    return-void

    .line 243
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;->handleModuleChannelRequest(Landroid/os/Message;)V

    .line 245
    return-void

    .line 247
    :cond_1
    return-void
.end method

.method public handleModuleChannelRequest(Landroid/os/Message;)V
    .locals 0
    .param p1, "msg"    # Landroid/os/Message;

    .line 251
    return-void
.end method

.method public init()V
    .locals 1

    .line 62
    new-instance v0, Lcom/sec/internal/ims/ServiceModuleBase$ReadyState;

    invoke-direct {v0}, Lcom/sec/internal/ims/ServiceModuleBase$ReadyState;-><init>()V

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/ServiceModuleBase;->updateState(Lcom/sec/internal/ims/util/State;)V

    .line 63
    return-void
.end method

.method public isReady()Z
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/sec/internal/ims/ServiceModuleBase;->mState:Lcom/sec/internal/ims/util/State;

    instance-of v0, v0, Lcom/sec/internal/ims/ServiceModuleBase$ReadyState;

    return v0
.end method

.method public isRunning()Z
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/sec/internal/ims/ServiceModuleBase;->mState:Lcom/sec/internal/ims/util/State;

    instance-of v0, v0, Lcom/sec/internal/ims/ServiceModuleBase$RunningState;

    return v0
.end method

.method public isStopped()Z
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 85
    iget-object v0, p0, Lcom/sec/internal/ims/ServiceModuleBase;->mState:Lcom/sec/internal/ims/util/State;

    instance-of v0, v0, Lcom/sec/internal/ims/ServiceModuleBase$StoppedState;

    return v0
.end method

.method public onCallStateChanged(ILjava/util/List;)V
    .locals 0
    .param p1, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;",
            ">;)V"
        }
    .end annotation

    .line 205
    .local p2, "calls":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;>;"
    return-void
.end method

.method public onConfigured(I)V
    .locals 0
    .param p1, "phoneId"    # I

    .line 178
    return-void
.end method

.method public onDeregistered(Lcom/sec/ims/ImsRegistration;I)V
    .locals 4
    .param p1, "regiInfo"    # Lcom/sec/ims/ImsRegistration;
    .param p2, "errorCode"    # I

    .line 166
    iget-object v0, p0, Lcom/sec/internal/ims/ServiceModuleBase;->mRegistrationList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/ims/ImsRegistration;

    .line 167
    .local v1, "reg":Lcom/sec/ims/ImsRegistration;
    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v2

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v3

    if-ne v2, v3, :cond_0

    .line 168
    iget-object v0, p0, Lcom/sec/internal/ims/ServiceModuleBase;->mRegistrationList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 169
    goto :goto_1

    .line 171
    .end local v1    # "reg":Lcom/sec/ims/ImsRegistration;
    :cond_0
    goto :goto_0

    .line 172
    :cond_1
    :goto_1
    return-void
.end method

.method public onDeregistering(Lcom/sec/ims/ImsRegistration;)V
    .locals 0
    .param p1, "reg"    # Lcom/sec/ims/ImsRegistration;

    .line 160
    return-void
.end method

.method public onImsConifgChanged(ILjava/lang/String;)V
    .locals 0
    .param p1, "phoneId"    # I
    .param p2, "dmUri"    # Ljava/lang/String;

    .line 181
    return-void
.end method

.method public onNetworkChanged(Lcom/sec/internal/ims/net/NetworkEvent;I)V
    .locals 0
    .param p1, "event"    # Lcom/sec/internal/ims/net/NetworkEvent;
    .param p2, "phoneId"    # I

    .line 175
    return-void
.end method

.method public onReRegistering(ILjava/util/Set;)V
    .locals 0
    .param p1, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 163
    .local p2, "newServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    return-void
.end method

.method public onRegistered(Lcom/sec/ims/ImsRegistration;)V
    .locals 5
    .param p1, "regiInfo"    # Lcom/sec/ims/ImsRegistration;

    .line 143
    const/4 v0, -0x1

    .line 144
    .local v0, "oldRegiIndex":I
    iget-object v1, p0, Lcom/sec/internal/ims/ServiceModuleBase;->mRegistrationList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/ImsRegistration;

    .line 145
    .local v2, "reg":Lcom/sec/ims/ImsRegistration;
    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v3

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v4

    if-eq v3, v4, :cond_1

    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v3

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v4

    if-ne v3, v4, :cond_0

    .line 146
    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_1

    .line 150
    .end local v2    # "reg":Lcom/sec/ims/ImsRegistration;
    :cond_0
    goto :goto_0

    .line 147
    .restart local v2    # "reg":Lcom/sec/ims/ImsRegistration;
    :cond_1
    :goto_1
    iget-object v1, p0, Lcom/sec/internal/ims/ServiceModuleBase;->mRegistrationList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 148
    nop

    .line 152
    .end local v2    # "reg":Lcom/sec/ims/ImsRegistration;
    :cond_2
    const/4 v1, -0x1

    if-ne v0, v1, :cond_3

    .line 153
    iget-object v1, p0, Lcom/sec/internal/ims/ServiceModuleBase;->mRegistrationList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 155
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/ServiceModuleBase;->mRegistrationList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1, v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 157
    :goto_2
    return-void
.end method

.method public onServiceSwitched(ILandroid/content/ContentValues;)V
    .locals 0
    .param p1, "phoneId"    # I
    .param p2, "switchStatus"    # Landroid/content/ContentValues;

    .line 202
    return-void
.end method

.method public onSimChanged(I)V
    .locals 0
    .param p1, "phoneId"    # I

    .line 184
    return-void
.end method

.method public onSimReady(I)V
    .locals 0
    .param p1, "subId"    # I

    .line 187
    return-void
.end method

.method public queryCapabilityStatus(I)Landroid/telephony/ims/feature/ImsFeature$Capabilities;
    .locals 1
    .param p1, "phoneId"    # I

    .line 232
    new-instance v0, Landroid/telephony/ims/feature/ImsFeature$Capabilities;

    invoke-direct {v0}, Landroid/telephony/ims/feature/ImsFeature$Capabilities;-><init>()V

    return-object v0
.end method

.method protected sendModuleResponse(Landroid/os/Message;ILjava/lang/Object;)V
    .locals 4
    .param p1, "msg"    # Landroid/os/Message;
    .param p2, "result"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 254
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "callback_msg"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/os/Message;

    .line 255
    .local v0, "resp":Landroid/os/Message;
    if-eqz v0, :cond_0

    .line 256
    iget-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/ModuleChannel$Listener;

    .line 257
    .local v1, "listener":Lcom/sec/internal/ims/util/ModuleChannel$Listener;
    iput p2, v0, Landroid/os/Message;->arg1:I

    .line 258
    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const/4 v3, 0x1

    aput-object p3, v2, v3

    iput-object v2, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 261
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 263
    .end local v1    # "listener":Lcom/sec/internal/ims/util/ModuleChannel$Listener;
    :cond_0
    return-void
.end method

.method public start()V
    .locals 1

    .line 66
    new-instance v0, Lcom/sec/internal/ims/ServiceModuleBase$RunningState;

    invoke-direct {v0}, Lcom/sec/internal/ims/ServiceModuleBase$RunningState;-><init>()V

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/ServiceModuleBase;->updateState(Lcom/sec/internal/ims/util/State;)V

    .line 67
    return-void
.end method

.method public stop()V
    .locals 3

    .line 70
    iget-object v0, p0, Lcom/sec/internal/ims/ServiceModuleBase;->mEnabledFeatures:[J

    const-wide/16 v1, 0x0

    invoke-static {v0, v1, v2}, Ljava/util/Arrays;->fill([JJ)V

    .line 71
    iget-object v0, p0, Lcom/sec/internal/ims/ServiceModuleBase;->mRegistrationList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    .line 72
    new-instance v0, Lcom/sec/internal/ims/ServiceModuleBase$StoppedState;

    invoke-direct {v0}, Lcom/sec/internal/ims/ServiceModuleBase$StoppedState;-><init>()V

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/ServiceModuleBase;->updateState(Lcom/sec/internal/ims/util/State;)V

    .line 73
    return-void
.end method

.method public updateCapabilities(I)V
    .locals 0
    .param p1, "phoneId"    # I

    .line 221
    return-void
.end method
