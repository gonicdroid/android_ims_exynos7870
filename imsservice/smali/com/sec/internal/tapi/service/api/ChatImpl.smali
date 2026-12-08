.class public Lcom/sec/internal/tapi/service/api/ChatImpl;
.super Lcom/gsma/services/rcs/chat/IOneToOneChat$Stub;
.source "ChatImpl.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private contact:Lcom/gsma/services/rcs/contact/ContactId;

.field private mGlsModule:Lcom/sec/internal/ims/gls/GlsModule;

.field private mImModule:Lcom/sec/internal/ims/im/ImModule;

.field private mSession:Lcom/sec/internal/ims/im/ImSession;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 43
    const-class v0, Lcom/sec/internal/tapi/service/api/ChatImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/tapi/service/api/ChatImpl;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImModule;)V
    .locals 2
    .param p1, "contact"    # Ljava/lang/String;
    .param p2, "session"    # Lcom/sec/internal/ims/im/ImSession;
    .param p3, "module"    # Lcom/sec/internal/ims/im/ImModule;

    .line 68
    invoke-direct {p0}, Lcom/gsma/services/rcs/chat/IOneToOneChat$Stub;-><init>()V

    .line 51
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    .line 55
    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 59
    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatImpl;->mGlsModule:Lcom/sec/internal/ims/gls/GlsModule;

    .line 69
    new-instance v0, Lcom/gsma/services/rcs/contact/ContactId;

    invoke-direct {v0, p1}, Lcom/gsma/services/rcs/contact/ContactId;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatImpl;->contact:Lcom/gsma/services/rcs/contact/ContactId;

    .line 70
    iput-object p2, p0, Lcom/sec/internal/tapi/service/api/ChatImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    .line 71
    iput-object p3, p0, Lcom/sec/internal/tapi/service/api/ChatImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 72
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/gls/GlsModule;->NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/gls/GlsModule;

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatImpl;->mGlsModule:Lcom/sec/internal/ims/gls/GlsModule;

    .line 73
    return-void
.end method


# virtual methods
.method public getCoreSession()Lcom/sec/internal/ims/im/ImSession;
    .locals 1

    .line 112
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    return-object v0
.end method

.method public getRemoteContact()Lcom/gsma/services/rcs/contact/ContactId;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 123
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : getRemoteContact()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatImpl;->contact:Lcom/gsma/services/rcs/contact/ContactId;

    return-object v0
.end method

.method public isAllowedToSendMessage()Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 221
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : isAllowedToSendMessage()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 223
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->NAME:Ljava/lang/String;

    .line 224
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 225
    .local v0, "discoveryModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    invoke-virtual {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getOwnCapabilities()Lcom/sec/ims/options/Capabilities;

    move-result-object v1

    .line 226
    .local v1, "capx":Lcom/sec/ims/options/Capabilities;
    if-nez v1, :cond_0

    .line 227
    const/4 v2, 0x0

    return v2

    .line 229
    :cond_0
    sget v2, Lcom/sec/ims/options/Capabilities;->FEATURE_CHAT:I

    invoke-virtual {v1, v2}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v2

    return v2
.end method

.method public openChat()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 84
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : openChat()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    return-void
.end method

.method public resendMessage(Ljava/lang/String;)V
    .locals 2
    .param p1, "msgId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 93
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : resendMessage()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImModule;->resendMessage(I)V

    .line 95
    return-void
.end method

.method public sendGeoloc(Lcom/gsma/services/rcs/Geoloc;)Lcom/gsma/services/rcs/chat/IChatMessage;
    .locals 12
    .param p1, "geoloc"    # Lcom/gsma/services/rcs/Geoloc;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 175
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : send Geolocation Message()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 176
    new-instance v0, Landroid/location/Location;

    const-string v1, "gps"

    invoke-direct {v0, v1}, Landroid/location/Location;-><init>(Ljava/lang/String;)V

    .line 177
    .local v0, "location":Landroid/location/Location;
    invoke-virtual {p1}, Lcom/gsma/services/rcs/Geoloc;->getLatitude()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/location/Location;->setLatitude(D)V

    .line 178
    invoke-virtual {p1}, Lcom/gsma/services/rcs/Geoloc;->getLongitude()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/location/Location;->setLongitude(D)V

    .line 179
    invoke-virtual {p1}, Lcom/gsma/services/rcs/Geoloc;->getAccuracy()F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/location/Location;->setAccuracy(F)V

    .line 182
    const/4 v1, 0x0

    .line 183
    .local v1, "imMessage":Lcom/sec/internal/ims/im/ImMessage;
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/ChatImpl;->mGlsModule:Lcom/sec/internal/ims/gls/GlsModule;

    iget-object v3, p0, Lcom/sec/internal/tapi/service/api/ChatImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    sget-object v5, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 184
    invoke-static {v4, v5}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v4

    .line 185
    invoke-virtual {p1}, Lcom/gsma/services/rcs/Geoloc;->getLabel()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    iget-object v5, p0, Lcom/sec/internal/tapi/service/api/ChatImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    .line 186
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImSession;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    .line 183
    move-object v5, v0

    invoke-virtual/range {v2 .. v11}, Lcom/sec/internal/ims/gls/GlsModule;->shareLocationInChat(Ljava/lang/String;Ljava/util/Set;Landroid/location/Location;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/ims/util/ImsUri;ZLjava/lang/String;)Ljava/util/concurrent/Future;

    move-result-object v2

    .line 187
    .local v2, "imMessageFuture":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Lcom/sec/internal/ims/im/ImMessage;>;"
    if-eqz v2, :cond_0

    .line 188
    invoke-interface {v2}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/ImMessage;

    move-object v1, v3

    .line 190
    :cond_0
    if-eqz v1, :cond_1

    .line 193
    new-instance v3, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImMessage;->getId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;-><init>(Ljava/lang/String;)V

    return-object v3

    .line 191
    :cond_1
    new-instance v3, Lcom/sec/internal/tapi/service/api/ServerApiException;

    const-string v4, "Can not make a message"

    invoke-direct {v3, v4}, Lcom/sec/internal/tapi/service/api/ServerApiException;-><init>(Ljava/lang/String;)V

    .end local v0    # "location":Landroid/location/Location;
    .end local p0    # "this":Lcom/sec/internal/tapi/service/api/ChatImpl;
    .end local p1    # "geoloc":Lcom/gsma/services/rcs/Geoloc;
    throw v3
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    .line 196
    .end local v1    # "imMessage":Lcom/sec/internal/ims/im/ImMessage;
    .end local v2    # "imMessageFuture":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Lcom/sec/internal/ims/im/ImMessage;>;"
    .restart local v0    # "location":Landroid/location/Location;
    .restart local p0    # "this":Lcom/sec/internal/tapi/service/api/ChatImpl;
    .restart local p1    # "geoloc":Lcom/gsma/services/rcs/Geoloc;
    :catch_0
    move-exception v1

    .line 197
    .local v1, "e":Ljava/util/concurrent/ExecutionException;
    invoke-virtual {v1}, Ljava/util/concurrent/ExecutionException;->printStackTrace()V

    goto :goto_0

    .line 194
    .end local v1    # "e":Ljava/util/concurrent/ExecutionException;
    :catch_1
    move-exception v1

    .line 195
    .local v1, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 198
    .end local v1    # "e":Ljava/lang/InterruptedException;
    nop

    .line 200
    :goto_0
    const/4 v1, 0x0

    return-object v1
.end method

.method public sendIsComposingEvent(Z)V
    .locals 2
    .param p1, "status"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 212
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : sendIsComposingEvent()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 213
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    const/4 v1, 0x3

    invoke-virtual {v0, p1, v1}, Lcom/sec/internal/ims/im/ImSession;->sendComposing(ZI)V

    .line 214
    return-void
.end method

.method public sendMessage(Ljava/lang/String;)Lcom/gsma/services/rcs/chat/IChatMessage;
    .locals 19
    .param p1, "message"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 136
    move-object/from16 v1, p0

    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "start : sendMessage()"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 141
    :try_start_0
    iget-object v0, v1, Lcom/sec/internal/tapi/service/api/ChatImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    iget-object v2, v1, Lcom/sec/internal/tapi/service/api/ChatImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/im/ImModule;->getImSession(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v0

    if-nez v0, :cond_0

    .line 142
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 143
    .local v0, "uriList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/util/ImsUri;>;"
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "tel:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lcom/sec/internal/tapi/service/api/ChatImpl;->contact:Lcom/gsma/services/rcs/contact/ContactId;

    invoke-virtual {v3}, Lcom/gsma/services/rcs/contact/ContactId;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 144
    iget-object v2, v1, Lcom/sec/internal/tapi/service/api/ChatImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    const/4 v3, 0x0

    const/4 v5, 0x0

    const-string v6, "chat"

    const-string/jumbo v7, "text/plain"

    const/4 v8, -0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v4, v0

    invoke-virtual/range {v2 .. v12}, Lcom/sec/internal/ims/im/ImModule;->createChat(ILjava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ZZLjava/lang/String;)Ljava/util/concurrent/Future;

    move-result-object v2

    .line 145
    invoke-interface {v2}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/ImSession;

    iput-object v2, v1, Lcom/sec/internal/tapi/service/api/ChatImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    .line 147
    .end local v0    # "uriList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/util/ImsUri;>;"
    :cond_0
    iget-object v3, v1, Lcom/sec/internal/tapi/service/api/ChatImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    iget-object v0, v1, Lcom/sec/internal/tapi/service/api/ChatImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v4

    sget-object v0, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    sget-object v2, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 148
    invoke-static {v0, v2}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v6

    const-string/jumbo v7, "text/plain"

    const/4 v8, 0x0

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

    .line 147
    move-object/from16 v5, p1

    invoke-virtual/range {v3 .. v18}, Lcom/sec/internal/ims/im/ImModule;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;IZZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLjava/lang/String;)Ljava/util/concurrent/Future;

    move-result-object v0

    .line 150
    invoke-interface {v0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage;

    .line 152
    .local v0, "imMessage":Lcom/sec/internal/ims/im/ImMessage;
    if-eqz v0, :cond_1

    .line 156
    new-instance v2, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImMessage;->getId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;-><init>(Ljava/lang/String;)V

    return-object v2

    .line 153
    :cond_1
    new-instance v2, Lcom/sec/internal/tapi/service/api/ServerApiException;

    const-string v3, "Can not make a message"

    invoke-direct {v2, v3}, Lcom/sec/internal/tapi/service/api/ServerApiException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/sec/internal/tapi/service/api/ChatImpl;
    .end local p1    # "message":Ljava/lang/String;
    throw v2
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    .line 159
    .end local v0    # "imMessage":Lcom/sec/internal/ims/im/ImMessage;
    .restart local p0    # "this":Lcom/sec/internal/tapi/service/api/ChatImpl;
    .restart local p1    # "message":Ljava/lang/String;
    :catch_0
    move-exception v0

    .line 160
    .local v0, "e":Ljava/util/concurrent/ExecutionException;
    invoke-virtual {v0}, Ljava/util/concurrent/ExecutionException;->printStackTrace()V

    goto :goto_0

    .line 157
    .end local v0    # "e":Ljava/util/concurrent/ExecutionException;
    :catch_1
    move-exception v0

    .line 158
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 161
    .end local v0    # "e":Ljava/lang/InterruptedException;
    nop

    .line 163
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public setComposingStatus(Z)V
    .locals 2
    .param p1, "ongoing"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 236
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : sendIsComposingEvent()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 237
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatImpl;->mSession:Lcom/sec/internal/ims/im/ImSession;

    if-eqz v0, :cond_0

    .line 238
    const/4 v1, 0x3

    invoke-virtual {v0, p1, v1}, Lcom/sec/internal/ims/im/ImSession;->sendComposing(ZI)V

    .line 240
    :cond_0
    return-void
.end method
