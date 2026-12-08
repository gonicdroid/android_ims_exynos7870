.class public Lcom/sec/internal/ims/options/OptionsModule;
.super Lcom/sec/internal/ims/ServiceModuleBase;
.source "OptionsModule.java"

# interfaces
.implements Lcom/sec/internal/ims/options/ICapabilityExchangeControl;


# static fields
.field protected static final EVT_CAPABILITIES_UPDATE:I = 0x1

.field private static final LOG_TAG:Ljava/lang/String; = "OptionsModule"


# instance fields
.field mController:Lcom/sec/internal/ims/options/OptionsRequestController;

.field private mIsOptionsEnabled:Lcom/sec/internal/ims/util/PhoneIdKeyMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sec/internal/ims/util/PhoneIdKeyMap<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field mListener:Lcom/sec/internal/ims/options/ICapabilityEventListener;


# direct methods
.method public constructor <init>(Landroid/os/Looper;)V
    .locals 3
    .param p1, "looper"    # Landroid/os/Looper;

    .line 51
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;-><init>(Landroid/os/Looper;)V

    .line 52
    new-instance v0, Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneCount()I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Lcom/sec/internal/ims/options/OptionsModule;->mIsOptionsEnabled:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 53
    return-void
.end method

.method private convertOptionsError(Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;)Lcom/sec/internal/ims/options/CapExResult;
    .locals 1
    .param p1, "reason"    # Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    .line 210
    sget-object v0, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;->USER_NOT_AVAILABLE:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    if-ne p1, v0, :cond_0

    .line 211
    sget-object v0, Lcom/sec/internal/ims/options/CapExResult;->USER_NOT_FOUND:Lcom/sec/internal/ims/options/CapExResult;

    return-object v0

    .line 212
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;->DOES_NOT_EXIST_ANYWHERE:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    if-ne p1, v0, :cond_1

    .line 213
    sget-object v0, Lcom/sec/internal/ims/options/CapExResult;->DOES_NOT_EXIST_ANYWHERE:Lcom/sec/internal/ims/options/CapExResult;

    return-object v0

    .line 214
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;->USER_NOT_REACHABLE:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    if-eq p1, v0, :cond_8

    sget-object v0, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;->USER_NOT_REGISTERED:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    if-ne p1, v0, :cond_2

    goto :goto_1

    .line 217
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;->FORBIDDEN_403:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    if-ne p1, v0, :cond_3

    .line 218
    sget-object v0, Lcom/sec/internal/ims/options/CapExResult;->FORBIDDEN_403:Lcom/sec/internal/ims/options/CapExResult;

    return-object v0

    .line 219
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;->REQUEST_TIMED_OUT:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    if-ne p1, v0, :cond_4

    .line 220
    sget-object v0, Lcom/sec/internal/ims/options/CapExResult;->REQUEST_TIMED_OUT:Lcom/sec/internal/ims/options/CapExResult;

    return-object v0

    .line 221
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;->INVALID_DATA:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    if-ne p1, v0, :cond_5

    .line 222
    sget-object v0, Lcom/sec/internal/ims/options/CapExResult;->INVALID_DATA:Lcom/sec/internal/ims/options/CapExResult;

    return-object v0

    .line 223
    :cond_5
    sget-object v0, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;->USER_AVAILABLE_OFFLINE:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    if-eq p1, v0, :cond_7

    sget-object v0, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;->AUTOMATA_PRESENT:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    if-ne p1, v0, :cond_6

    goto :goto_0

    .line 227
    :cond_6
    sget-object v0, Lcom/sec/internal/ims/options/CapExResult;->UNCLASSIFIED_ERROR:Lcom/sec/internal/ims/options/CapExResult;

    return-object v0

    .line 225
    :cond_7
    :goto_0
    sget-object v0, Lcom/sec/internal/ims/options/CapExResult;->USER_AVAILABLE_OFFLINE:Lcom/sec/internal/ims/options/CapExResult;

    return-object v0

    .line 216
    :cond_8
    :goto_1
    sget-object v0, Lcom/sec/internal/ims/options/CapExResult;->USER_UNAVAILABLE:Lcom/sec/internal/ims/options/CapExResult;

    return-object v0
.end method

.method private onCapabilitiesUpdate(Lcom/sec/internal/ims/options/OptionsEvent;)V
    .locals 8
    .param p1, "event"    # Lcom/sec/internal/ims/options/OptionsEvent;

    .line 179
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCapabilitiesUpdate: success "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 180
    invoke-virtual {p1}, Lcom/sec/internal/ims/options/OptionsEvent;->isSuccess()Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " uri "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 181
    invoke-virtual {p1}, Lcom/sec/internal/ims/options/OptionsEvent;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 179
    const-string v2, "OptionsModule"

    invoke-static {v2, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 183
    sget-object v0, Lcom/sec/internal/ims/options/CapExResult;->SUCCESS:Lcom/sec/internal/ims/options/CapExResult;

    .line 184
    .local v0, "result":Lcom/sec/internal/ims/options/CapExResult;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v3

    .line 186
    .local v3, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-virtual {p1}, Lcom/sec/internal/ims/options/OptionsEvent;->isSuccess()Z

    move-result v4

    if-nez v4, :cond_1

    .line 187
    invoke-virtual {p1}, Lcom/sec/internal/ims/options/OptionsEvent;->getReason()Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/sec/internal/ims/options/OptionsModule;->convertOptionsError(Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;)Lcom/sec/internal/ims/options/CapExResult;

    move-result-object v0

    .line 188
    sget-object v4, Lcom/sec/internal/ims/options/CapExResult;->USER_AVAILABLE_OFFLINE:Lcom/sec/internal/ims/options/CapExResult;

    if-eq v0, v4, :cond_0

    .line 189
    sget v4, Lcom/sec/ims/options/Capabilities;->FEATURE_NON_RCS_USER:I

    int-to-long v4, v4

    invoke-virtual {p1, v4, v5}, Lcom/sec/internal/ims/options/OptionsEvent;->setFeatures(J)V

    goto :goto_0

    .line 191
    :cond_0
    sget v4, Lcom/sec/ims/options/Capabilities;->FEATURE_OFFLINE_RCS_USER:I

    int-to-long v4, v4

    invoke-virtual {p1, v4, v5}, Lcom/sec/internal/ims/options/OptionsEvent;->setFeatures(J)V

    goto :goto_0

    .line 193
    :cond_1
    invoke-static {v3}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsEur(Lcom/sec/internal/ims/util/Mno;)Z

    move-result v4

    if-nez v4, :cond_2

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/Mno;->isTelstra()Z

    move-result v4

    if-eqz v4, :cond_3

    .line 194
    :cond_2
    invoke-virtual {p1}, Lcom/sec/internal/ims/options/OptionsEvent;->getFeatures()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-nez v4, :cond_3

    .line 195
    sget v4, Lcom/sec/ims/options/Capabilities;->FEATURE_NON_RCS_USER:I

    int-to-long v4, v4

    invoke-virtual {p1, v4, v5}, Lcom/sec/internal/ims/options/OptionsEvent;->setFeatures(J)V

    .line 199
    :cond_3
    :goto_0
    iget-object v4, p0, Lcom/sec/internal/ims/options/OptionsModule;->mListener:Lcom/sec/internal/ims/options/ICapabilityEventListener;

    if-eqz v4, :cond_4

    .line 200
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 201
    .local v4, "list":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    invoke-virtual {p1}, Lcom/sec/internal/ims/options/OptionsEvent;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 202
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 203
    invoke-virtual {p1}, Lcom/sec/internal/ims/options/OptionsEvent;->isSuccess()Z

    move-result v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " txID "

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 204
    invoke-virtual {p1}, Lcom/sec/internal/ims/options/OptionsEvent;->getTxId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 202
    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    iget-object v1, p0, Lcom/sec/internal/ims/options/OptionsModule;->mListener:Lcom/sec/internal/ims/options/ICapabilityEventListener;

    const/4 v2, 0x0

    invoke-interface {v1, v4, v0, v2, p1}, Lcom/sec/internal/ims/options/ICapabilityEventListener;->onCapabilityUpdate(Ljava/util/List;Lcom/sec/internal/ims/options/CapExResult;Ljava/lang/String;Lcom/sec/internal/ims/options/OptionsEvent;)V

    .line 207
    .end local v4    # "list":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    :cond_4
    return-void
.end method


# virtual methods
.method public deRegisterService(Ljava/util/List;I)V
    .locals 0
    .param p2, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)V"
        }
    .end annotation

    .line 262
    .local p1, "serviceId":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    return-void
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 62
    const-class v0, Lcom/sec/internal/ims/options/OptionsModule;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getServicesRequiring()[Ljava/lang/String;
    .locals 1

    .line 67
    const-string/jumbo v0, "options"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public handleIntent(Landroid/content/Intent;)V
    .locals 0
    .param p1, "intent"    # Landroid/content/Intent;

    .line 249
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 2
    .param p1, "msg"    # Landroid/os/Message;

    .line 233
    invoke-super {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;->handleMessage(Landroid/os/Message;)V

    .line 235
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    .line 240
    const-string v0, "OptionsModule"

    const-string v1, "handleMessage: Undefined message."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 237
    :cond_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/options/OptionsEvent;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/options/OptionsModule;->onCapabilitiesUpdate(Lcom/sec/internal/ims/options/OptionsEvent;)V

    .line 238
    nop

    .line 243
    :goto_0
    return-void
.end method

.method public init()V
    .locals 2

    .line 74
    invoke-super {p0}, Lcom/sec/internal/ims/ServiceModuleBase;->init()V

    .line 75
    const-string v0, "OptionsModule"

    const-string v1, "init"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    new-instance v0, Lcom/sec/internal/ims/options/OptionsRequestController;

    invoke-direct {v0}, Lcom/sec/internal/ims/options/OptionsRequestController;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/options/OptionsModule;->mController:Lcom/sec/internal/ims/options/OptionsRequestController;

    .line 78
    iget-object v0, p0, Lcom/sec/internal/ims/options/OptionsModule;->mController:Lcom/sec/internal/ims/options/OptionsRequestController;

    new-instance v1, Lcom/sec/internal/ims/options/OptionsModule$1;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/options/OptionsModule$1;-><init>(Lcom/sec/internal/ims/options/OptionsModule;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/options/OptionsRequestController;->registerOptionsEvent(Lcom/sec/internal/ims/options/OptionsRequestController$IOptionsEventListener;)V

    .line 86
    iget-object v0, p0, Lcom/sec/internal/ims/options/OptionsModule;->mController:Lcom/sec/internal/ims/options/OptionsRequestController;

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/OptionsRequestController;->init()V

    .line 87
    return-void
.end method

.method public isReadyToRequest(I)Z
    .locals 1
    .param p1, "phoneId"    # I

    .line 114
    iget-object v0, p0, Lcom/sec/internal/ims/options/OptionsModule;->mIsOptionsEnabled:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public onDeregistered(Lcom/sec/ims/ImsRegistration;I)V
    .locals 5
    .param p1, "reg"    # Lcom/sec/ims/ImsRegistration;
    .param p2, "error"    # I

    .line 101
    const-string v0, "OptionsModule"

    const-string v1, "onDeregistered:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 102
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/ServiceModuleBase;->onDeregistered(Lcom/sec/ims/ImsRegistration;I)V

    .line 103
    iget-object v1, p0, Lcom/sec/internal/ims/options/OptionsModule;->mController:Lcom/sec/internal/ims/options/OptionsRequestController;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/options/OptionsRequestController;->setImsDeRegistration(Lcom/sec/ims/ImsRegistration;)V

    .line 104
    iget-object v1, p0, Lcom/sec/internal/ims/options/OptionsModule;->mIsOptionsEnabled:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->put(ILjava/lang/Object;)V

    .line 106
    const-string v1, "Options service is disabled."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 107
    iget-object v0, p0, Lcom/sec/internal/ims/options/OptionsModule;->mListener:Lcom/sec/internal/ims/options/ICapabilityEventListener;

    if-eqz v0, :cond_0

    .line 108
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v1

    invoke-interface {v0, v3, v3, v1}, Lcom/sec/internal/ims/options/ICapabilityEventListener;->onMediaReady(ZZI)V

    .line 110
    :cond_0
    return-void
.end method

.method public onRegistered(Lcom/sec/ims/ImsRegistration;)V
    .locals 3
    .param p1, "reg"    # Lcom/sec/ims/ImsRegistration;

    .line 91
    invoke-super {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;->onRegistered(Lcom/sec/ims/ImsRegistration;)V

    .line 93
    iget-object v0, p0, Lcom/sec/internal/ims/options/OptionsModule;->mController:Lcom/sec/internal/ims/options/OptionsRequestController;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/options/OptionsRequestController;->setImsRegistration(Lcom/sec/ims/ImsRegistration;)V

    .line 94
    iget-object v0, p0, Lcom/sec/internal/ims/options/OptionsModule;->mIsOptionsEnabled:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v1

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->put(ILjava/lang/Object;)V

    .line 96
    const-string v0, "OptionsModule"

    const-string v1, "onRegistered: Options service is enabled."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    return-void
.end method

.method public readConfig(I)V
    .locals 0
    .param p1, "phoneId"    # I

    .line 254
    return-void
.end method

.method public registerCapabilityEventListner(Lcom/sec/internal/ims/options/ICapabilityEventListener;)V
    .locals 0
    .param p1, "listener"    # Lcom/sec/internal/ims/options/ICapabilityEventListener;

    .line 57
    iput-object p1, p0, Lcom/sec/internal/ims/options/OptionsModule;->mListener:Lcom/sec/internal/ims/options/ICapabilityEventListener;

    .line 58
    return-void
.end method

.method public registerService(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0
    .param p1, "serviceId"    # Ljava/lang/String;
    .param p2, "version"    # Ljava/lang/String;
    .param p3, "phoneId"    # I

    .line 258
    return-void
.end method

.method public requestCapabilityExchange(Ljava/util/List;Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;I)I
    .locals 2
    .param p2, "type"    # Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;
    .param p3, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;",
            "I)I"
        }
    .end annotation

    .line 134
    .local p1, "uris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    const-string v0, "OptionsModule"

    const-string/jumbo v1, "requestCapabilityExchange: OPTIONS doesn\'t support list."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    const/4 v0, 0x0

    return v0
.end method

.method public requestCapabilityExchange(Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/options/ICapabilityExchangeControl$ICapabilityExchangeCallback;Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;ZJILjava/lang/String;)Z
    .locals 11
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "callback"    # Lcom/sec/internal/ims/options/ICapabilityExchangeControl$ICapabilityExchangeCallback;
    .param p3, "type"    # Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;
    .param p4, "isAlwaysForce"    # Z
    .param p5, "myFeatures"    # J
    .param p7, "phoneId"    # I
    .param p8, "extFeature"    # Ljava/lang/String;

    .line 142
    move-object v0, p0

    move-object v1, p2

    move/from16 v8, p7

    invoke-virtual {p0}, Lcom/sec/internal/ims/options/OptionsModule;->isRunning()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 143
    return v3

    .line 146
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "requestCapabilityExchange: uri "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " iari "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v9, p8

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "OptionsModule"

    invoke-static {v4, v8, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 148
    invoke-static/range {p7 .. p7}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/Mno;->isRjil()Z

    move-result v2

    const/4 v5, 0x0

    if-eqz v2, :cond_1

    .line 149
    invoke-static {}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->getInstance()Lcom/sec/internal/ims/util/UriGeneratorFactory;

    move-result-object v2

    sget-object v6, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    invoke-virtual {v2, v8, v6}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->get(ILcom/sec/internal/ims/util/UriGenerator$URIServiceType;)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v2

    .line 150
    .local v2, "mUriGenerator":Lcom/sec/internal/ims/util/UriGenerator;
    sget-object v6, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    .line 151
    invoke-virtual {p1}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v7

    .line 150
    invoke-virtual {v2, v6, v7, v5}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    move-object v10, v6

    .end local p1    # "uri":Lcom/sec/ims/util/ImsUri;
    .local v6, "uri":Lcom/sec/ims/util/ImsUri;
    goto :goto_0

    .line 148
    .end local v2    # "mUriGenerator":Lcom/sec/internal/ims/util/UriGenerator;
    .end local v6    # "uri":Lcom/sec/ims/util/ImsUri;
    .restart local p1    # "uri":Lcom/sec/ims/util/ImsUri;
    :cond_1
    move-object v10, p1

    .line 154
    .end local p1    # "uri":Lcom/sec/ims/util/ImsUri;
    .local v10, "uri":Lcom/sec/ims/util/ImsUri;
    :goto_0
    if-eqz v1, :cond_2

    .line 156
    invoke-interface {p2, v5}, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$ICapabilityExchangeCallback;->onComplete(Lcom/sec/ims/options/Capabilities;)V

    .line 159
    :cond_2
    iget-object v2, v0, Lcom/sec/internal/ims/options/OptionsModule;->mIsOptionsEnabled:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v2, v8}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 160
    iget-object v2, v0, Lcom/sec/internal/ims/options/OptionsModule;->mController:Lcom/sec/internal/ims/options/OptionsRequestController;

    move-object v3, v10

    move-wide/from16 v4, p5

    move/from16 v6, p7

    move-object/from16 v7, p8

    invoke-virtual/range {v2 .. v7}, Lcom/sec/internal/ims/options/OptionsRequestController;->requestCapabilityExchange(Lcom/sec/ims/util/ImsUri;JILjava/lang/String;)Z

    move-result v2

    return v2

    .line 162
    :cond_3
    const-string/jumbo v2, "requestCapabilityExchange: Options service is disabled."

    invoke-static {v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    return v3
.end method

.method public reset(I)V
    .locals 0
    .param p1, "phoneId"    # I

    .line 266
    return-void
.end method

.method public sendCapexResponse(Lcom/sec/ims/util/ImsUri;JLjava/lang/String;IILjava/lang/String;)Z
    .locals 9
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "myFeatures"    # J
    .param p4, "txId"    # Ljava/lang/String;
    .param p5, "lastSeen"    # I
    .param p6, "phoneId"    # I
    .param p7, "extFeature"    # Ljava/lang/String;

    .line 170
    invoke-virtual {p0}, Lcom/sec/internal/ims/options/OptionsModule;->isRunning()Z

    move-result v0

    if-nez v0, :cond_0

    .line 171
    const/4 v0, 0x0

    return v0

    .line 174
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "sendCapexResponse: uri "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OptionsModule"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 175
    move-object v0, p0

    iget-object v1, v0, Lcom/sec/internal/ims/options/OptionsModule;->mController:Lcom/sec/internal/ims/options/OptionsRequestController;

    move-object v2, p1

    move-wide v3, p2

    move-object v5, p4

    move v6, p5

    move v7, p6

    move-object/from16 v8, p7

    invoke-virtual/range {v1 .. v8}, Lcom/sec/internal/ims/options/OptionsRequestController;->sendCapexResponse(Lcom/sec/ims/util/ImsUri;JLjava/lang/String;IILjava/lang/String;)Z

    move-result v1

    return v1
.end method

.method public setOwnCapabilities(JI)V
    .locals 3
    .param p1, "features"    # J
    .param p3, "phoneId"    # I

    .line 119
    invoke-virtual {p0}, Lcom/sec/internal/ims/options/OptionsModule;->isRunning()Z

    move-result v0

    if-nez v0, :cond_0

    .line 120
    return-void

    .line 123
    :cond_0
    const-string v0, "OptionsModule"

    const-string/jumbo v1, "setOwnCapabilities"

    invoke-static {v0, p3, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 125
    iget-object v0, p0, Lcom/sec/internal/ims/options/OptionsModule;->mController:Lcom/sec/internal/ims/options/OptionsRequestController;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/options/OptionsRequestController;->setOwnCapabilities(JI)V

    .line 127
    iget-object v0, p0, Lcom/sec/internal/ims/options/OptionsModule;->mListener:Lcom/sec/internal/ims/options/ICapabilityEventListener;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/options/OptionsModule;->mIsOptionsEnabled:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 128
    iget-object v0, p0, Lcom/sec/internal/ims/options/OptionsModule;->mListener:Lcom/sec/internal/ims/options/ICapabilityEventListener;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2, p3}, Lcom/sec/internal/ims/options/ICapabilityEventListener;->onMediaReady(ZZI)V

    .line 130
    :cond_1
    return-void
.end method
