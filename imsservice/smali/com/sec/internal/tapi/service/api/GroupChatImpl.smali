.class public Lcom/sec/internal/tapi/service/api/GroupChatImpl;
.super Lcom/gsma/services/rcs/chat/IGroupChat$Stub;
.source "GroupChatImpl.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private mGroupChatState:Lcom/gsma/services/rcs/chat/GroupChat$State;

.field private mImModule:Lcom/sec/internal/ims/im/ImModule;

.field private mReasonCode:Lcom/gsma/services/rcs/chat/GroupChat$ReasonCode;

.field private mSession:Lcom/sec/internal/ims/im/ImSession;

.field private mSessionLeaved:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 53
    const-class v0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/sec/internal/ims/im/ImSession;)V
    .locals 2
    .param p1, "session"    # Lcom/sec/internal/ims/im/ImSession;

    .line 80
    invoke-direct {p0}, Lcom/gsma/services/rcs/chat/IGroupChat$Stub;-><init>()V

    .line 58
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    .line 62
    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 63
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->mSessionLeaved:Z

    .line 68
    sget-object v0, Lcom/gsma/services/rcs/chat/GroupChat$State;->STARTED:Lcom/gsma/services/rcs/chat/GroupChat$State;

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->mGroupChatState:Lcom/gsma/services/rcs/chat/GroupChat$State;

    .line 73
    sget-object v0, Lcom/gsma/services/rcs/chat/GroupChat$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/chat/GroupChat$ReasonCode;

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->mReasonCode:Lcom/gsma/services/rcs/chat/GroupChat$ReasonCode;

    .line 81
    iput-object p1, p0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    .line 82
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImModule;->NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImModule;

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 83
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 2
    .param p1, "chatId"    # Ljava/lang/String;

    .line 90
    invoke-direct {p0}, Lcom/gsma/services/rcs/chat/IGroupChat$Stub;-><init>()V

    .line 58
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    .line 62
    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 63
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->mSessionLeaved:Z

    .line 68
    sget-object v0, Lcom/gsma/services/rcs/chat/GroupChat$State;->STARTED:Lcom/gsma/services/rcs/chat/GroupChat$State;

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->mGroupChatState:Lcom/gsma/services/rcs/chat/GroupChat$State;

    .line 73
    sget-object v0, Lcom/gsma/services/rcs/chat/GroupChat$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/chat/GroupChat$ReasonCode;

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->mReasonCode:Lcom/gsma/services/rcs/chat/GroupChat$ReasonCode;

    .line 91
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ImCache;->getImSession(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    .line 92
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImModule;->NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImModule;

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 93
    return-void
.end method


# virtual methods
.method public addParticipants(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gsma/services/rcs/contact/ContactId;",
            ">;)V"
        }
    .end annotation

    .line 352
    .local p1, "participants":Ljava/util/List;, "Ljava/util/List<Lcom/gsma/services/rcs/contact/ContactId;>;"
    sget-object v0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : addParticipants()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 353
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 355
    .local v0, "uriList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/util/ImsUri;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gsma/services/rcs/contact/ContactId;

    .line 356
    .local v2, "contact":Lcom/gsma/services/rcs/contact/ContactId;
    if-eqz v2, :cond_0

    .line 357
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "tel:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/gsma/services/rcs/contact/ContactId;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 359
    .end local v2    # "contact":Lcom/gsma/services/rcs/contact/ContactId;
    :cond_0
    goto :goto_0

    .line 360
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lcom/sec/internal/ims/im/ImModule;->addParticipants(Ljava/lang/String;Ljava/util/List;)V

    .line 361
    return-void
.end method

.method public canAddListParticipants(Ljava/util/List;)Z
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gsma/services/rcs/contact/ContactId;",
            ">;)Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 327
    .local p1, "participants":Ljava/util/List;, "Ljava/util/List<Lcom/gsma/services/rcs/contact/ContactId;>;"
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v0

    .line 328
    .local v0, "phoneId":I
    iget-boolean v1, p0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->mSessionLeaved:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 329
    return v2

    .line 332
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    sget-object v3, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->NAME:Ljava/lang/String;

    .line 333
    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 334
    .local v1, "discoveryModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gsma/services/rcs/contact/ContactId;

    .line 335
    .local v4, "number":Lcom/gsma/services/rcs/contact/ContactId;
    invoke-virtual {v4}, Lcom/gsma/services/rcs/contact/ContactId;->toString()Ljava/lang/String;

    move-result-object v5

    sget v6, Lcom/sec/ims/options/Capabilities;->FEATURE_SF_GROUP_CHAT:I

    int-to-long v6, v6

    invoke-virtual {v1, v5, v6, v7, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilities(Ljava/lang/String;JI)Lcom/sec/ims/options/Capabilities;

    move-result-object v5

    .line 337
    .local v5, "capx":Lcom/sec/ims/options/Capabilities;
    if-eqz v5, :cond_2

    sget v6, Lcom/sec/ims/options/Capabilities;->FEATURE_SF_GROUP_CHAT:I

    invoke-virtual {v5, v6}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v6

    if-nez v6, :cond_1

    goto :goto_1

    .line 340
    .end local v4    # "number":Lcom/gsma/services/rcs/contact/ContactId;
    .end local v5    # "capx":Lcom/sec/ims/options/Capabilities;
    :cond_1
    goto :goto_0

    .line 338
    .restart local v4    # "number":Lcom/gsma/services/rcs/contact/ContactId;
    .restart local v5    # "capx":Lcom/sec/ims/options/Capabilities;
    :cond_2
    :goto_1
    return v2

    .line 341
    .end local v4    # "number":Lcom/gsma/services/rcs/contact/ContactId;
    .end local v5    # "capx":Lcom/sec/ims/options/Capabilities;
    :cond_3
    const/4 v2, 0x1

    return v2
.end method

.method public canAddParticipants()Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 314
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->NAME:Ljava/lang/String;

    .line 315
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 316
    .local v0, "discoveryModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    invoke-virtual {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getOwnCapabilities()Lcom/sec/ims/options/Capabilities;

    move-result-object v1

    .line 317
    .local v1, "capx":Lcom/sec/ims/options/Capabilities;
    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 318
    return v2

    .line 320
    :cond_0
    iget-boolean v3, p0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->mSessionLeaved:Z

    if-nez v3, :cond_1

    sget v3, Lcom/sec/ims/options/Capabilities;->FEATURE_SF_GROUP_CHAT:I

    invoke-virtual {v1, v3}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v2, 0x1

    :cond_1
    return v2
.end method

.method public canSendMessage()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 229
    iget-boolean v0, p0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->mSessionLeaved:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public convertStatus(Lcom/sec/internal/ims/im/ImParticipant$Status;)Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;
    .locals 3
    .param p1, "imStatus"    # Lcom/sec/internal/ims/im/ImParticipant$Status;

    .line 96
    sget-object v0, Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;->DISCONNECTED:Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;

    .line 97
    .local v0, "status":Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;
    sget-object v1, Lcom/sec/internal/tapi/service/api/GroupChatImpl$1;->$SwitchMap$com$sec$internal$ims$im$ImParticipant$Status:[I

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImParticipant$Status;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    .line 121
    sget-object v0, Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;->DISCONNECTED:Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;

    goto :goto_0

    .line 118
    :pswitch_0
    sget-object v0, Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;->INVITING:Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;

    .line 119
    goto :goto_0

    .line 115
    :pswitch_1
    sget-object v0, Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;->TIMEOUT:Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;

    .line 116
    goto :goto_0

    .line 112
    :pswitch_2
    sget-object v0, Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;->DEPARTED:Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;

    .line 113
    goto :goto_0

    .line 109
    :pswitch_3
    sget-object v0, Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;->DECLINED:Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;

    .line 110
    goto :goto_0

    .line 106
    :pswitch_4
    sget-object v0, Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;->CONNECTED:Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;

    .line 107
    goto :goto_0

    .line 102
    :pswitch_5
    sget-object v0, Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;->INVITED:Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;

    .line 103
    goto :goto_0

    .line 99
    :pswitch_6
    sget-object v0, Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;->CONNECTED:Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;

    .line 100
    nop

    .line 124
    :goto_0
    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getChatId()Ljava/lang/String;
    .locals 1

    .line 144
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDirection()I
    .locals 1

    .line 184
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImSession;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v0

    return v0
.end method

.method public getMaxParticipants()I
    .locals 2

    .line 373
    sget-object v0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : getMaxParticipants()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 374
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImSession;->getMaxParticipantsCount()I

    move-result v0

    return v0
.end method

.method public getParticipants()Ljava/util/Map;
    .locals 5

    .line 167
    sget-object v0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : getParticipants()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 170
    .local v0, "participants":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImSession;->getParticipants()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/ImParticipant;

    .line 171
    .local v2, "p":Lcom/sec/internal/ims/im/ImParticipant;
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImParticipant;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImParticipant;->getStatus()Lcom/sec/internal/ims/im/ImParticipant$Status;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->convertStatus(Lcom/sec/internal/ims/im/ImParticipant$Status;)Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;

    move-result-object v4

    invoke-virtual {v4}, Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;->ordinal()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 172
    .end local v2    # "p":Lcom/sec/internal/ims/im/ImParticipant;
    goto :goto_0

    .line 173
    :cond_0
    return-object v0
.end method

.method public getReasonCode()Lcom/gsma/services/rcs/chat/GroupChat$ReasonCode;
    .locals 1

    .line 211
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->mReasonCode:Lcom/gsma/services/rcs/chat/GroupChat$ReasonCode;

    return-object v0
.end method

.method public getRemoteContact()Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 408
    sget-object v0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : getRemoteContact()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 409
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImSession;->getParticipants()Ljava/util/Set;

    move-result-object v0

    .line 410
    .local v0, "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 411
    .local v1, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/im/ImParticipant;>;"
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 412
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/ImParticipant;

    .line 413
    .local v2, "participant":Lcom/sec/internal/ims/im/ImParticipant;
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImParticipant;->getType()Lcom/sec/internal/ims/im/ImParticipant$Type;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/im/ImParticipant$Type;->CHAIRMAN:Lcom/sec/internal/ims/im/ImParticipant$Type;

    if-ne v3, v4, :cond_0

    .line 414
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImParticipant;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 416
    .end local v2    # "participant":Lcom/sec/internal/ims/im/ImParticipant;
    :cond_0
    goto :goto_0

    .line 417
    :cond_1
    const/4 v2, 0x0

    return-object v2
.end method

.method public getState()Lcom/gsma/services/rcs/chat/GroupChat$State;
    .locals 1

    .line 195
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->mGroupChatState:Lcom/gsma/services/rcs/chat/GroupChat$State;

    return-object v0
.end method

.method public getSubject()Ljava/lang/String;
    .locals 1

    .line 155
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImSession;->getSubject()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTimestamp()J
    .locals 2

    .line 134
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public isAllowedToLeave()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 398
    sget-object v0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : isAllowedToLeave()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 399
    iget-boolean v0, p0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->mSessionLeaved:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public leave()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 385
    sget-object v0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : leave()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 386
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImModule;->closeChat(Ljava/lang/String;)V

    .line 387
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->mSessionLeaved:Z

    .line 388
    return-void
.end method

.method public openChat()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 224
    return-void
.end method

.method public sendGeoloc(Lcom/gsma/services/rcs/Geoloc;)Lcom/gsma/services/rcs/chat/IChatMessage;
    .locals 13
    .param p1, "geoloc"    # Lcom/gsma/services/rcs/Geoloc;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 265
    new-instance v0, Landroid/location/Location;

    const-string v1, "gps"

    invoke-direct {v0, v1}, Landroid/location/Location;-><init>(Ljava/lang/String;)V

    .line 266
    .local v0, "location":Landroid/location/Location;
    invoke-virtual {p1}, Lcom/gsma/services/rcs/Geoloc;->getLatitude()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/location/Location;->setLatitude(D)V

    .line 267
    invoke-virtual {p1}, Lcom/gsma/services/rcs/Geoloc;->getLongitude()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/location/Location;->setLongitude(D)V

    .line 268
    invoke-virtual {p1}, Lcom/gsma/services/rcs/Geoloc;->getAccuracy()F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/location/Location;->setAccuracy(F)V

    .line 269
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/gls/GlsModule;->NAME:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/gls/GlsModule;

    .line 273
    .local v1, "glsModule":Lcom/sec/internal/ims/gls/GlsModule;
    const/4 v12, 0x0

    .line 274
    .local v12, "imMessage":Lcom/sec/internal/ims/im/ImMessage;
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    .line 275
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v3

    sget-object v2, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    sget-object v4, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 276
    invoke-static {v2, v4}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v4

    .line 277
    invoke-virtual {p1}, Lcom/gsma/services/rcs/Geoloc;->getLabel()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x0

    .line 275
    move-object v2, v1

    move-object v5, v0

    invoke-virtual/range {v2 .. v11}, Lcom/sec/internal/ims/gls/GlsModule;->shareLocationInChat(Ljava/lang/String;Ljava/util/Set;Landroid/location/Location;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/ims/util/ImsUri;ZLjava/lang/String;)Ljava/util/concurrent/Future;

    move-result-object v2

    .line 278
    .local v2, "imMessageFuture":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Lcom/sec/internal/ims/im/ImMessage;>;"
    if-eqz v2, :cond_0

    .line 279
    invoke-interface {v2}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/ImMessage;

    move-object v12, v3

    .line 282
    :cond_0
    if-eqz v12, :cond_1

    .line 287
    new-instance v3, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;

    invoke-virtual {v12}, Lcom/sec/internal/ims/im/ImMessage;->getId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;-><init>(Ljava/lang/String;)V

    return-object v3

    .line 283
    :cond_1
    new-instance v3, Lcom/sec/internal/tapi/service/api/ServerApiException;

    const-string v4, "Can not get imMessage with messageId "

    invoke-direct {v3, v4}, Lcom/sec/internal/tapi/service/api/ServerApiException;-><init>(Ljava/lang/String;)V

    .end local v0    # "location":Landroid/location/Location;
    .end local v1    # "glsModule":Lcom/sec/internal/ims/gls/GlsModule;
    .end local p0    # "this":Lcom/sec/internal/tapi/service/api/GroupChatImpl;
    .end local p1    # "geoloc":Lcom/gsma/services/rcs/Geoloc;
    throw v3
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    .line 290
    .end local v2    # "imMessageFuture":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Lcom/sec/internal/ims/im/ImMessage;>;"
    .end local v12    # "imMessage":Lcom/sec/internal/ims/im/ImMessage;
    .restart local v0    # "location":Landroid/location/Location;
    .restart local v1    # "glsModule":Lcom/sec/internal/ims/gls/GlsModule;
    .restart local p0    # "this":Lcom/sec/internal/tapi/service/api/GroupChatImpl;
    .restart local p1    # "geoloc":Lcom/gsma/services/rcs/Geoloc;
    :catch_0
    move-exception v2

    .line 291
    .local v2, "e":Ljava/util/concurrent/ExecutionException;
    invoke-virtual {v2}, Ljava/util/concurrent/ExecutionException;->printStackTrace()V

    goto :goto_0

    .line 288
    .end local v2    # "e":Ljava/util/concurrent/ExecutionException;
    :catch_1
    move-exception v2

    .line 289
    .local v2, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 292
    .end local v2    # "e":Ljava/lang/InterruptedException;
    nop

    .line 294
    :goto_0
    const/4 v2, 0x0

    return-object v2
.end method

.method public sendIsComposingEvent(Z)V
    .locals 2
    .param p1, "status"    # Z

    .line 306
    sget-object v0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : sendIsComposingEvent()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 307
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/sec/internal/ims/im/ImSession;->sendComposing(ZI)V

    .line 308
    return-void
.end method

.method public sendMessage(Ljava/lang/String;)Lcom/gsma/services/rcs/chat/IChatMessage;
    .locals 19
    .param p1, "text"    # Ljava/lang/String;

    .line 241
    move-object/from16 v1, p0

    sget-object v0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "start : sendMessage()"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    const/4 v2, 0x0

    :try_start_0
    iget-object v3, v1, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    iget-object v0, v1, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v4

    sget-object v0, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    sget-object v5, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 245
    invoke-static {v0, v5}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v6

    const-string/jumbo v7, "text/plain"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 247
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, ""

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v9, -0x1

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    .line 244
    move-object/from16 v5, p1

    invoke-virtual/range {v3 .. v18}, Lcom/sec/internal/ims/im/ImModule;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;IZZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLjava/lang/String;)Ljava/util/concurrent/Future;

    move-result-object v0

    .line 248
    invoke-interface {v0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage;

    .line 249
    .local v0, "imMessage":Lcom/sec/internal/ims/im/ImMessage;
    if-nez v0, :cond_0

    .line 250
    return-object v2

    .line 252
    :cond_0
    new-instance v3, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImMessage;->getId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v3

    .line 255
    .end local v0    # "imMessage":Lcom/sec/internal/ims/im/ImMessage;
    :catch_0
    move-exception v0

    .line 256
    .local v0, "e":Ljava/util/concurrent/ExecutionException;
    invoke-virtual {v0}, Ljava/util/concurrent/ExecutionException;->printStackTrace()V

    goto :goto_0

    .line 253
    .end local v0    # "e":Ljava/util/concurrent/ExecutionException;
    :catch_1
    move-exception v0

    .line 254
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 257
    .end local v0    # "e":Ljava/lang/InterruptedException;
    nop

    .line 259
    :goto_0
    return-object v2
.end method

.method public setComposingStatus(Z)V
    .locals 3
    .param p1, "ongoing"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 423
    sget-object v0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "start : setComposingStatus() ongoing="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 424
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    if-eqz v0, :cond_0

    .line 425
    const/4 v1, 0x3

    invoke-virtual {v0, p1, v1}, Lcom/sec/internal/ims/im/ImSession;->sendComposing(ZI)V

    .line 427
    :cond_0
    return-void
.end method
