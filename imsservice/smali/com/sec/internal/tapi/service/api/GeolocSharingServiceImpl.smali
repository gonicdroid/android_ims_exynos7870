.class public Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;
.super Lcom/gsma/services/rcs/sharing/geoloc/IGeolocSharingService$Stub;
.source "GeolocSharingServiceImpl.java"

# interfaces
.implements Lcom/sec/internal/ims/im/IMessageEventListener;
.implements Lcom/sec/internal/ims/im/IFtEventListener;
.implements Lcom/sec/internal/tapi/service/broadcaster/IRegistrationStatusBroadcaster;


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private mGeolocSharingEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/GeolocSharingEventBroadcaster;

.field private mGlsModule:Lcom/sec/internal/ims/gls/GlsModule;

.field private final mGshSessions:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable<",
            "Ljava/lang/String;",
            "Lcom/gsma/services/rcs/sharing/geoloc/IGeolocSharing;",
            ">;"
        }
    .end annotation
.end field

.field private final mLock:Ljava/lang/Object;

.field private mServiceListeners:Landroid/os/RemoteCallbackList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/RemoteCallbackList<",
            "Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 76
    const-class v0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/sec/internal/ims/ServiceModuleBase;)V
    .locals 2
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "service"    # Lcom/sec/internal/ims/ServiceModuleBase;

    .line 105
    invoke-direct {p0}, Lcom/gsma/services/rcs/sharing/geoloc/IGeolocSharingService$Stub;-><init>()V

    .line 83
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mGshSessions:Ljava/util/Hashtable;

    .line 87
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mLock:Ljava/lang/Object;

    .line 91
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mGeolocSharingEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/GeolocSharingEventBroadcaster;

    .line 95
    new-instance v1, Landroid/os/RemoteCallbackList;

    invoke-direct {v1}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mServiceListeners:Landroid/os/RemoteCallbackList;

    .line 100
    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mGlsModule:Lcom/sec/internal/ims/gls/GlsModule;

    .line 106
    move-object v0, p2

    check-cast v0, Lcom/sec/internal/ims/gls/GlsModule;

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mGlsModule:Lcom/sec/internal/ims/gls/GlsModule;

    .line 107
    new-instance v0, Lcom/sec/internal/tapi/service/broadcaster/GeolocSharingEventBroadcaster;

    invoke-direct {v0, p1}, Lcom/sec/internal/tapi/service/broadcaster/GeolocSharingEventBroadcaster;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mGeolocSharingEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/GeolocSharingEventBroadcaster;

    .line 108
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mGlsModule:Lcom/sec/internal/ims/gls/GlsModule;

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Type;->LOCATION:Lcom/sec/internal/ims/im/MessageBase$Type;

    invoke-virtual {v0, v1, p0}, Lcom/sec/internal/ims/gls/GlsModule;->registerMessageEventListener(Lcom/sec/internal/ims/im/MessageBase$Type;Lcom/sec/internal/ims/im/IMessageEventListener;)V

    .line 109
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mGlsModule:Lcom/sec/internal/ims/gls/GlsModule;

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Type;->LOCATION:Lcom/sec/internal/ims/im/MessageBase$Type;

    invoke-virtual {v0, v1, p0}, Lcom/sec/internal/ims/gls/GlsModule;->registerFtEventListener(Lcom/sec/internal/ims/im/MessageBase$Type;Lcom/sec/internal/ims/im/IFtEventListener;)V

    .line 110
    return-void
.end method

.method private addGeolocSharingSession(Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;)V
    .locals 2
    .param p1, "session"    # Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;

    .line 118
    sget-object v0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "addGeolocSharingSession()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mGshSessions:Ljava/util/Hashtable;

    invoke-virtual {p1}, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->getSharingId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Lcom/sec/internal/tapi/service/api/ServerApiException; {:try_start_0 .. :try_end_0} :catch_0

    .line 123
    goto :goto_0

    .line 121
    :catch_0
    move-exception v0

    .line 122
    .local v0, "e":Lcom/sec/internal/tapi/service/api/ServerApiException;
    invoke-virtual {v0}, Lcom/sec/internal/tapi/service/api/ServerApiException;->printStackTrace()V

    .line 124
    .end local v0    # "e":Lcom/sec/internal/tapi/service/api/ServerApiException;
    :goto_0
    return-void
.end method

.method private getContactId(Lcom/sec/internal/ims/im/FtMessage;)Lcom/gsma/services/rcs/contact/ContactId;
    .locals 2
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 526
    new-instance v0, Lcom/gsma/services/rcs/contact/ContactId;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/gsma/services/rcs/contact/ContactId;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private getGeoMessage(Ljava/lang/String;)Ljava/util/Map;
    .locals 11
    .param p1, "selection"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 489
    sget-object v0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, " getGeoMessage()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 490
    const-string v0, "chat_id"

    const-string v1, "_id"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v2

    .line 494
    .local v2, "MESSAGES_COLUMS":[Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v3

    .line 495
    .local v3, "cache":Lcom/sec/internal/ims/im/ImCache;
    new-instance v4, Ljava/util/TreeMap;

    invoke-direct {v4}, Ljava/util/TreeMap;-><init>()V

    .line 496
    .local v4, "msgs":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    const/4 v5, 0x0

    invoke-virtual {v3, v2, p1, v5, v5}, Lcom/sec/internal/ims/im/ImCache;->queryMessages([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 497
    .local v6, "cursorDb":Landroid/database/Cursor;
    if-eqz v6, :cond_0

    :try_start_0
    invoke-interface {v6}, Landroid/database/Cursor;->getCount()I

    move-result v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v7, :cond_0

    .line 498
    nop

    .line 520
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 498
    return-object v5

    .line 496
    :catchall_0
    move-exception v0

    goto :goto_2

    .line 501
    :cond_0
    :goto_0
    if-eqz v6, :cond_4

    :try_start_1
    invoke-interface {v6}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 502
    nop

    .line 503
    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    .line 502
    invoke-interface {v6, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 504
    .local v5, "chatIdString":Ljava/lang/String;
    invoke-virtual {v3, v5}, Lcom/sec/internal/ims/im/ImCache;->getImSession(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v7

    .line 505
    .local v7, "session":Lcom/sec/internal/ims/im/ImSession;
    if-nez v7, :cond_1

    .line 506
    goto :goto_0

    .line 509
    :cond_1
    nop

    .line 510
    invoke-interface {v6, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    .line 509
    invoke-interface {v6, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    .line 511
    .local v8, "idString":Ljava/lang/String;
    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Set;

    .line 512
    .local v9, "setMsgs":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    if-nez v9, :cond_2

    .line 513
    new-instance v10, Ljava/util/HashSet;

    invoke-direct {v10}, Ljava/util/HashSet;-><init>()V

    move-object v9, v10

    .line 514
    invoke-interface {v9, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 515
    invoke-interface {v4, v5, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 517
    :cond_2
    invoke-interface {v9, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 519
    .end local v5    # "chatIdString":Ljava/lang/String;
    .end local v7    # "session":Lcom/sec/internal/ims/im/ImSession;
    .end local v8    # "idString":Ljava/lang/String;
    .end local v9    # "setMsgs":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :goto_1
    goto :goto_0

    .line 496
    .end local v2    # "MESSAGES_COLUMS":[Ljava/lang/String;
    .end local v3    # "cache":Lcom/sec/internal/ims/im/ImCache;
    .end local v4    # "msgs":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    .end local v6    # "cursorDb":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;
    .end local p1    # "selection":Ljava/lang/String;
    :goto_2
    :try_start_2
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 520
    .restart local v2    # "MESSAGES_COLUMS":[Ljava/lang/String;
    .restart local v3    # "cache":Lcom/sec/internal/ims/im/ImCache;
    .restart local v4    # "msgs":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    .restart local v6    # "cursorDb":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;
    .restart local p1    # "selection":Ljava/lang/String;
    :catchall_1
    move-exception v1

    if-eqz v6, :cond_3

    :try_start_3
    invoke-interface {v6}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v5

    invoke-virtual {v0, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_3
    throw v1

    :cond_4
    if-eqz v6, :cond_5

    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 522
    .end local v6    # "cursorDb":Landroid/database/Cursor;
    :cond_5
    return-object v4
.end method

.method private getImSessionByChatId(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p1, "chatId"    # Ljava/lang/String;

    .line 475
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v0

    .line 476
    .local v0, "cache":Lcom/sec/internal/ims/im/ImCache;
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ImCache;->getImSession(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v1

    .line 477
    .local v1, "imSession":Lcom/sec/internal/ims/im/ImSession;
    if-nez v1, :cond_0

    .line 478
    const/4 v2, 0x0

    return-object v2

    .line 480
    :cond_0
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImSession;->getParticipantsString()Ljava/util/List;

    move-result-object v2

    .line 481
    .local v2, "participantsString":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v3, 0x0

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    return-object v3
.end method

.method private getSharingId(Lcom/sec/internal/ims/im/FtMessage;)Ljava/lang/String;
    .locals 1
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 530
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private notifyStateChanged(Lcom/sec/internal/ims/im/FtMessage;Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$State;Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;)V
    .locals 4
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;
    .param p2, "state"    # Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$State;
    .param p3, "reason"    # Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;

    .line 569
    sget-object v0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyStateChanged state="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", reason="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 571
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 572
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 573
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mGeolocSharingEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/GeolocSharingEventBroadcaster;

    invoke-direct {p0, p1}, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->getContactId(Lcom/sec/internal/ims/im/FtMessage;)Lcom/gsma/services/rcs/contact/ContactId;

    move-result-object v2

    .line 574
    invoke-direct {p0, p1}, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->getSharingId(Lcom/sec/internal/ims/im/FtMessage;)Ljava/lang/String;

    move-result-object v3

    .line 573
    invoke-virtual {v1, v2, v3, p2, p3}, Lcom/sec/internal/tapi/service/broadcaster/GeolocSharingEventBroadcaster;->broadcastGeolocSharingStateChanged(Lcom/gsma/services/rcs/contact/ContactId;Ljava/lang/String;Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$State;Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;)V

    .line 575
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 577
    :cond_0
    :goto_0
    return-void
.end method

.method private removeGeolocSharingSession(Ljava/lang/String;)V
    .locals 3
    .param p1, "sessionId"    # Ljava/lang/String;

    .line 132
    sget-object v0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Remove a geoloc sharing session from the list (size="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mGshSessions:Ljava/util/Hashtable;

    invoke-virtual {v2}, Ljava/util/Hashtable;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mGshSessions:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 135
    return-void
.end method

.method public static translateToReasonCode(Lcom/sec/internal/ims/im/CancelReason;)Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;
    .locals 3
    .param p0, "code"    # Lcom/sec/internal/ims/im/CancelReason;

    .line 534
    sget-object v0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "translateToReasonCode(), CancelReason: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 536
    sget-object v0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl$1;->$SwitchMap$com$sec$internal$ims$im$CancelReason:[I

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/CancelReason;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 565
    sget-object v0, Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;

    return-object v0

    .line 547
    :pswitch_0
    sget-object v0, Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;->FAILED_SHARING:Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;

    return-object v0

    .line 545
    :pswitch_1
    sget-object v0, Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;->REJECTED_BY_REMOTE:Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;

    return-object v0

    .line 543
    :pswitch_2
    sget-object v0, Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;->ABORTED_BY_REMOTE:Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;

    return-object v0

    .line 541
    :pswitch_3
    sget-object v0, Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;->ABORTED_BY_USER:Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;

    return-object v0

    .line 539
    :pswitch_4
    sget-object v0, Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;->ABORTED_BY_SYSTEM:Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public addEventListener(Lcom/gsma/services/rcs/sharing/geoloc/IGeolocSharingListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/gsma/services/rcs/sharing/geoloc/IGeolocSharingListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 326
    sget-object v0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Add a Geoloc sharing event listener"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 328
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 329
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mGeolocSharingEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/GeolocSharingEventBroadcaster;

    invoke-virtual {v1, p1}, Lcom/sec/internal/tapi/service/broadcaster/GeolocSharingEventBroadcaster;->addEventListener(Lcom/gsma/services/rcs/sharing/geoloc/IGeolocSharingListener;)V

    .line 330
    monitor-exit v0

    .line 331
    return-void

    .line 330
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public addServiceRegistrationListener(Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 182
    sget-object v0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Add a service listener"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 185
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mServiceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    .line 186
    monitor-exit v0

    .line 187
    return-void

    .line 186
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public deleteAllGeolocSharings()V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 366
    sget-object v0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "deleteAllGeolocSharings()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 368
    const-string v0, "content_type =\'application/vnd.gsma.rcspushlocation+xml\'"

    .line 369
    .local v0, "selection":Ljava/lang/String;
    invoke-direct {p0, v0}, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->getGeoMessage(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    .line 370
    .local v1, "msgs":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    if-nez v1, :cond_0

    .line 371
    sget-object v2, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v3, "deleteAllGeolocSharings: Message not found."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 372
    return-void

    .line 375
    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 376
    .local v2, "listMsgs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    .line 377
    .local v3, "entries":Ljava/util/Set;, "Ljava/util/Set<Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;>;"
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 378
    .local v5, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v2, v6}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 379
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-direct {p0, v6}, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->getImSessionByChatId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 380
    .local v6, "uriString":Ljava/lang/String;
    new-instance v7, Lcom/gsma/services/rcs/contact/ContactId;

    invoke-static {v6}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Lcom/gsma/services/rcs/contact/ContactId;-><init>(Ljava/lang/String;)V

    .line 381
    .local v7, "contact":Lcom/gsma/services/rcs/contact/ContactId;
    iget-object v8, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v8

    .line 382
    :try_start_0
    iget-object v9, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mGeolocSharingEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/GeolocSharingEventBroadcaster;

    new-instance v10, Ljava/util/ArrayList;

    .line 383
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/Collection;

    invoke-direct {v10, v11}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 382
    invoke-virtual {v9, v7, v10}, Lcom/sec/internal/tapi/service/broadcaster/GeolocSharingEventBroadcaster;->broadcastDeleted(Lcom/gsma/services/rcs/contact/ContactId;Ljava/util/List;)V

    .line 384
    monitor-exit v8

    .line 385
    .end local v5    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    .end local v6    # "uriString":Ljava/lang/String;
    .end local v7    # "contact":Lcom/gsma/services/rcs/contact/ContactId;
    goto :goto_0

    .line 384
    .restart local v5    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    .restart local v6    # "uriString":Ljava/lang/String;
    .restart local v7    # "contact":Lcom/gsma/services/rcs/contact/ContactId;
    :catchall_0
    move-exception v4

    monitor-exit v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v4

    .line 387
    .end local v5    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    .end local v6    # "uriString":Ljava/lang/String;
    .end local v7    # "contact":Lcom/gsma/services/rcs/contact/ContactId;
    :cond_1
    iget-object v4, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mGlsModule:Lcom/sec/internal/ims/gls/GlsModule;

    invoke-virtual {v4, v2}, Lcom/sec/internal/ims/gls/GlsModule;->deleteGeolocSharings(Ljava/util/List;)V

    .line 388
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 389
    .local v5, "id":Ljava/lang/String;
    invoke-direct {p0, v5}, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->removeGeolocSharingSession(Ljava/lang/String;)V

    .line 390
    .end local v5    # "id":Ljava/lang/String;
    goto :goto_1

    .line 391
    :cond_2
    return-void
.end method

.method public deleteGeolocSharingBySharingId(Ljava/lang/String;)V
    .locals 5
    .param p1, "sharingId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 450
    sget-object v0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "deleteGeolocSharingBySharingId(),sharingId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 452
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 453
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 454
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mGlsModule:Lcom/sec/internal/ims/gls/GlsModule;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/gls/GlsModule;->deleteGeolocSharings(Ljava/util/List;)V

    .line 456
    invoke-virtual {p0, p1}, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->getGeolocSharing(Ljava/lang/String;)Lcom/gsma/services/rcs/sharing/geoloc/IGeolocSharing;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;

    .line 457
    .local v1, "geoSharing":Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;
    if-nez v1, :cond_0

    .line 458
    sget-object v2, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v3, "deleteGeolocSharingBySharingId: GeolocSharingImpl not found."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 459
    return-void

    .line 462
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 463
    :try_start_0
    iget-object v3, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mGeolocSharingEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/GeolocSharingEventBroadcaster;

    invoke-virtual {v1}, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->getRemoteContact()Lcom/gsma/services/rcs/contact/ContactId;

    move-result-object v4

    invoke-virtual {v3, v4, v0}, Lcom/sec/internal/tapi/service/broadcaster/GeolocSharingEventBroadcaster;->broadcastDeleted(Lcom/gsma/services/rcs/contact/ContactId;Ljava/util/List;)V

    .line 464
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 466
    invoke-direct {p0, p1}, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->removeGeolocSharingSession(Ljava/lang/String;)V

    .line 467
    return-void

    .line 464
    :catchall_0
    move-exception v3

    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v3
.end method

.method public deleteGeolocSharingsByContactId(Lcom/gsma/services/rcs/contact/ContactId;)V
    .locals 14
    .param p1, "contact"    # Lcom/gsma/services/rcs/contact/ContactId;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 399
    if-eqz p1, :cond_4

    .line 400
    sget-object v0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "deleteGeolocSharingsByContactId(),contact="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/gsma/services/rcs/contact/ContactId;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 405
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "tel:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/gsma/services/rcs/contact/ContactId;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 406
    .local v0, "telUri":Ljava/lang/String;
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 407
    .local v1, "uris":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    invoke-static {v0}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 408
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/im/ChatData$ChatType;->ONE_TO_ONE_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    const-string v4, ""

    invoke-virtual {v2, v1, v3, v4}, Lcom/sec/internal/ims/im/ImCache;->getImSessionByParticipants(Ljava/util/Set;Lcom/sec/internal/ims/im/ChatData$ChatType;Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v2

    .line 410
    .local v2, "session":Lcom/sec/internal/ims/im/ImSession;
    if-nez v2, :cond_0

    .line 411
    sget-object v3, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "there is no session for geoloc"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 412
    return-void

    .line 415
    :cond_0
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v3

    .line 416
    .local v3, "chatId":Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "is_filetransfer = 1 and chat_id = \'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\' and "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "content_type"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " =\'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "application/vnd.gsma.rcspushlocation+xml"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 420
    .local v4, "selection":Ljava/lang/String;
    invoke-direct {p0, v4}, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->getGeoMessage(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v5

    .line 421
    .local v5, "msgs":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    if-nez v5, :cond_1

    .line 422
    sget-object v6, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v7, "deleteGeolocSharingsByContactId: Message not found."

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 423
    return-void

    .line 426
    :cond_1
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 427
    .local v6, "listMsgs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v7

    .line 429
    .local v7, "entries":Ljava/util/Set;, "Ljava/util/Set<Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;>;"
    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_2

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    .line 430
    .local v9, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Collection;

    invoke-interface {v6, v10}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 431
    iget-object v10, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v10

    .line 432
    :try_start_0
    iget-object v11, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mGeolocSharingEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/GeolocSharingEventBroadcaster;

    new-instance v12, Ljava/util/ArrayList;

    .line 433
    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/Collection;

    invoke-direct {v12, v13}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 432
    invoke-virtual {v11, p1, v12}, Lcom/sec/internal/tapi/service/broadcaster/GeolocSharingEventBroadcaster;->broadcastDeleted(Lcom/gsma/services/rcs/contact/ContactId;Ljava/util/List;)V

    .line 434
    monitor-exit v10

    .line 435
    .end local v9    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    goto :goto_0

    .line 434
    .restart local v9    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    :catchall_0
    move-exception v8

    monitor-exit v10
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v8

    .line 437
    .end local v9    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    :cond_2
    iget-object v8, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mGlsModule:Lcom/sec/internal/ims/gls/GlsModule;

    invoke-virtual {v8, v6}, Lcom/sec/internal/ims/gls/GlsModule;->deleteGeolocSharings(Ljava/util/List;)V

    .line 438
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_3

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 439
    .local v9, "id":Ljava/lang/String;
    invoke-direct {p0, v9}, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->removeGeolocSharingSession(Ljava/lang/String;)V

    .line 440
    .end local v9    # "id":Ljava/lang/String;
    goto :goto_1

    .line 442
    :cond_3
    return-void

    .line 402
    .end local v0    # "telUri":Ljava/lang/String;
    .end local v1    # "uris":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    .end local v2    # "session":Lcom/sec/internal/ims/im/ImSession;
    .end local v3    # "chatId":Ljava/lang/String;
    .end local v4    # "selection":Ljava/lang/String;
    .end local v5    # "msgs":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    .end local v6    # "listMsgs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v7    # "entries":Ljava/util/Set;, "Ljava/util/Set<Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;>;"
    :cond_4
    return-void
.end method

.method public getGeolocSharing(Ljava/lang/String;)Lcom/gsma/services/rcs/sharing/geoloc/IGeolocSharing;
    .locals 2
    .param p1, "sharingId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 314
    sget-object v0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Get geoloc sharing session"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 315
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mGshSessions:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gsma/services/rcs/sharing/geoloc/IGeolocSharing;

    return-object v0
.end method

.method public getGeolocSharings()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/os/IBinder;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 297
    sget-object v0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Get geoloc sharing sessions"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 299
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mGshSessions:Ljava/util/Hashtable;

    invoke-virtual {v1}, Ljava/util/Hashtable;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 300
    .local v0, "result":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/os/IBinder;>;"
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mGshSessions:Ljava/util/Hashtable;

    invoke-virtual {v1}, Ljava/util/Hashtable;->elements()Ljava/util/Enumeration;

    move-result-object v1

    .local v1, "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/gsma/services/rcs/sharing/geoloc/IGeolocSharing;>;"
    :goto_0
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 301
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gsma/services/rcs/sharing/geoloc/IGeolocSharing;

    .line 302
    .local v2, "sessionApi":Lcom/gsma/services/rcs/sharing/geoloc/IGeolocSharing;
    invoke-interface {v2}, Lcom/gsma/services/rcs/sharing/geoloc/IGeolocSharing;->asBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 303
    .end local v2    # "sessionApi":Lcom/gsma/services/rcs/sharing/geoloc/IGeolocSharing;
    goto :goto_0

    .line 304
    .end local v1    # "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/gsma/services/rcs/sharing/geoloc/IGeolocSharing;>;"
    :cond_0
    return-object v0
.end method

.method public getServiceVersion()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 357
    const/4 v0, 0x2

    return v0
.end method

.method public handleGeolocSharingProgress(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 8
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 580
    sget-object v0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleSharingProgress id:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 581
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "  progress:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 582
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getTransferredBytes()J

    move-result-wide v2

    const-wide/16 v4, 0x64

    mul-long/2addr v2, v4

    .line 583
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getFileSize()J

    move-result-wide v4

    div-long/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "%."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 580
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 584
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 585
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 586
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mGeolocSharingEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/GeolocSharingEventBroadcaster;

    invoke-direct {p0, p1}, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->getContactId(Lcom/sec/internal/ims/im/FtMessage;)Lcom/gsma/services/rcs/contact/ContactId;

    move-result-object v2

    .line 587
    invoke-direct {p0, p1}, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->getSharingId(Lcom/sec/internal/ims/im/FtMessage;)Ljava/lang/String;

    move-result-object v3

    .line 588
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getTransferredBytes()J

    move-result-wide v4

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getFileSize()J

    move-result-wide v6

    .line 586
    invoke-virtual/range {v1 .. v7}, Lcom/sec/internal/tapi/service/broadcaster/GeolocSharingEventBroadcaster;->broadcastGeolocSharingprogress(Lcom/gsma/services/rcs/contact/ContactId;Ljava/lang/String;JJ)V

    .line 589
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 591
    :cond_0
    :goto_0
    return-void
.end method

.method public isServiceRegistered()Z
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 155
    sget-object v0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "isServiceRegistered()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    .line 158
    .local v0, "service":Lcom/sec/internal/ims/imsservice/ImsServiceStub;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v1

    .line 159
    .local v1, "manager":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 160
    return v2

    .line 163
    :cond_0
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getRegistrationInfo()[Lcom/sec/ims/ImsRegistration;

    move-result-object v3

    .line 164
    .local v3, "registration":[Lcom/sec/ims/ImsRegistration;
    array-length v4, v3

    move v5, v2

    :goto_0
    if-ge v5, v4, :cond_2

    aget-object v6, v3, v5

    .line 165
    .local v6, "reg":Lcom/sec/ims/ImsRegistration;
    const-string v7, "gls"

    invoke-virtual {v6, v7}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 166
    const/4 v2, 0x1

    return v2

    .line 164
    .end local v6    # "reg":Lcom/sec/ims/ImsRegistration;
    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 170
    :cond_2
    return v2
.end method

.method public notifyRegistrationEvent(ZLcom/gsma/services/rcs/RcsServiceRegistration$ReasonCode;)V
    .locals 4
    .param p1, "registered"    # Z
    .param p2, "code"    # Lcom/gsma/services/rcs/RcsServiceRegistration$ReasonCode;

    .line 214
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 215
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mServiceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 216
    .local v1, "N":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v1, :cond_1

    .line 218
    if-eqz p1, :cond_0

    .line 219
    :try_start_1
    iget-object v3, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mServiceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v3, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;

    invoke-interface {v3}, Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;->onServiceRegistered()V

    goto :goto_1

    .line 221
    :cond_0
    iget-object v3, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mServiceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v3, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;

    invoke-interface {v3, p2}, Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;->onServiceUnregistered(Lcom/gsma/services/rcs/RcsServiceRegistration$ReasonCode;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 225
    :goto_1
    goto :goto_2

    .line 223
    :catch_0
    move-exception v3

    .line 224
    .local v3, "e":Landroid/os/RemoteException;
    :try_start_2
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 216
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 227
    .end local v2    # "i":I
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mServiceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 228
    .end local v1    # "N":I
    monitor-exit v0

    .line 229
    return-void

    .line 228
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public onCancelRequestFailed(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 0
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 664
    return-void
.end method

.method public onFileResizingNeeded(Lcom/sec/internal/ims/im/FtMessage;J)V
    .locals 0
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;
    .param p2, "resizeLimit"    # J

    .line 659
    return-void
.end method

.method public onFileTransferAttached(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 0
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 604
    return-void
.end method

.method public onFileTransferCreated(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 3
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 595
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mGshSessions:Ljava/util/Hashtable;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 596
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mGlsModule:Lcom/sec/internal/ims/gls/GlsModule;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/gls/GlsModule;->startLocationShareInCall(J)V

    .line 597
    sget-object v0, Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$State;->INITIATING:Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$State;

    sget-object v1, Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;

    invoke-direct {p0, p1, v0, v1}, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->notifyStateChanged(Lcom/sec/internal/ims/im/FtMessage;Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$State;Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;)V

    .line 599
    :cond_0
    return-void
.end method

.method public onFileTransferReceived(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 3
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 608
    new-instance v0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;

    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mGlsModule:Lcom/sec/internal/ims/gls/GlsModule;

    invoke-direct {v0, p1, v1}, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;-><init>(Lcom/sec/internal/ims/im/FtMessage;Lcom/sec/internal/ims/gls/GlsModule;)V

    .line 609
    .local v0, "sessionApi":Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;
    invoke-direct {p0, v0}, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->addGeolocSharingSession(Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;)V

    .line 610
    sget-object v1, Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$State;->INVITED:Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$State;

    sget-object v2, Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;

    invoke-direct {p0, p1, v1, v2}, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->notifyStateChanged(Lcom/sec/internal/ims/im/FtMessage;Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$State;Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;)V

    .line 612
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mGeolocSharingEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/GeolocSharingEventBroadcaster;

    invoke-direct {p0, p1}, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->getSharingId(Lcom/sec/internal/ims/im/FtMessage;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/tapi/service/broadcaster/GeolocSharingEventBroadcaster;->broadcastGeolocSharingInvitation(Ljava/lang/String;)V

    .line 613
    return-void
.end method

.method public onImdnNotificationReceived(Lcom/sec/internal/ims/im/FtMessage;Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/NotificationStatus;Z)V
    .locals 0
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;
    .param p2, "remoteUri"    # Lcom/sec/ims/util/ImsUri;
    .param p3, "status"    # Lcom/sec/internal/ims/im/NotificationStatus;
    .param p4, "isGroupChat"    # Z

    .line 654
    return-void
.end method

.method public onImdnNotificationReceived(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/NotificationStatus;Z)V
    .locals 0
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;
    .param p2, "remoteUri"    # Lcom/sec/ims/util/ImsUri;
    .param p3, "status"    # Lcom/sec/internal/ims/im/NotificationStatus;
    .param p4, "isGroupChat"    # Z

    .line 701
    return-void
.end method

.method public onMessageReceived(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/ImSession;)V
    .locals 0
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;
    .param p2, "session"    # Lcom/sec/internal/ims/im/ImSession;

    .line 679
    return-void
.end method

.method public onMessageSendResponse(Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 0
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 674
    return-void
.end method

.method public onMessageSendResponseFailed(Ljava/lang/String;ILcom/sec/ims/util/ImsUri;ILjava/lang/String;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "messageNumber"    # I
    .param p3, "preferredLine"    # Lcom/sec/ims/util/ImsUri;
    .param p4, "reasoncode"    # I
    .param p5, "requestMessageId"    # Ljava/lang/String;

    .line 695
    return-void
.end method

.method public onMessageSendResponseTimeout(Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 0
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 669
    return-void
.end method

.method public onMessageSendingFailed(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;Lcom/sec/internal/ims/im/event/Result;)V
    .locals 0
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;
    .param p2, "reason"    # Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    .param p3, "result"    # Lcom/sec/internal/ims/im/event/Result;

    .line 689
    return-void
.end method

.method public onMessageSendingSucceeded(Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 0
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 684
    return-void
.end method

.method public onTransferCanceled(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 3
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 641
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getCancelReason()Lcom/sec/internal/ims/im/CancelReason;

    move-result-object v0

    .line 642
    .local v0, "cancelReason":Lcom/sec/internal/ims/im/CancelReason;
    sget-object v1, Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;

    .line 643
    .local v1, "reasonCode":Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;
    if-eqz v0, :cond_0

    .line 644
    invoke-static {v0}, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->translateToReasonCode(Lcom/sec/internal/ims/im/CancelReason;)Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;

    move-result-object v1

    .line 647
    :cond_0
    sget-object v2, Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$State;->ABORTED:Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$State;

    invoke-direct {p0, p1, v2, v1}, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->notifyStateChanged(Lcom/sec/internal/ims/im/FtMessage;Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$State;Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;)V

    .line 648
    return-void
.end method

.method public onTransferCompleted(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 2
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 636
    sget-object v0, Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$State;->TRANSFERRED:Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$State;

    sget-object v1, Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;

    invoke-direct {p0, p1, v0, v1}, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->notifyStateChanged(Lcom/sec/internal/ims/im/FtMessage;Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$State;Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;)V

    .line 637
    return-void
.end method

.method public onTransferProgressReceived(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 8
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 617
    invoke-virtual {p0, p1}, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->handleGeolocSharingProgress(Lcom/sec/internal/ims/im/FtMessage;)V

    .line 618
    sget-object v0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onTransferProgressReceived id:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "  progress:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 619
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getTransferredBytes()J

    move-result-wide v2

    const-wide/16 v4, 0x64

    mul-long/2addr v2, v4

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getFileSize()J

    move-result-wide v4

    div-long/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "%."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 618
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 620
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 621
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 622
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mGeolocSharingEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/GeolocSharingEventBroadcaster;

    invoke-direct {p0, p1}, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->getContactId(Lcom/sec/internal/ims/im/FtMessage;)Lcom/gsma/services/rcs/contact/ContactId;

    move-result-object v2

    .line 623
    invoke-direct {p0, p1}, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->getSharingId(Lcom/sec/internal/ims/im/FtMessage;)Ljava/lang/String;

    move-result-object v3

    .line 624
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getTransferredBytes()J

    move-result-wide v4

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getFileSize()J

    move-result-wide v6

    .line 622
    invoke-virtual/range {v1 .. v7}, Lcom/sec/internal/tapi/service/broadcaster/GeolocSharingEventBroadcaster;->broadcastGeolocSharingprogress(Lcom/gsma/services/rcs/contact/ContactId;Ljava/lang/String;JJ)V

    .line 625
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 627
    :cond_0
    :goto_0
    return-void
.end method

.method public onTransferStarted(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 2
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 631
    sget-object v0, Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$State;->STARTED:Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$State;

    sget-object v1, Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;

    invoke-direct {p0, p1, v0, v1}, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->notifyStateChanged(Lcom/sec/internal/ims/im/FtMessage;Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$State;Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;)V

    .line 632
    return-void
.end method

.method public removeEventListener(Lcom/gsma/services/rcs/sharing/geoloc/IGeolocSharingListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/gsma/services/rcs/sharing/geoloc/IGeolocSharingListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 341
    sget-object v0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Remove a Geoloc sharing event listener"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 343
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 344
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mGeolocSharingEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/GeolocSharingEventBroadcaster;

    invoke-virtual {v1, p1}, Lcom/sec/internal/tapi/service/broadcaster/GeolocSharingEventBroadcaster;->removeEventListener(Lcom/gsma/services/rcs/sharing/geoloc/IGeolocSharingListener;)V

    .line 345
    monitor-exit v0

    .line 346
    return-void

    .line 345
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public removeServiceRegistrationListener(Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 198
    sget-object v0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Remove a service listener"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 201
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mServiceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    .line 202
    monitor-exit v0

    .line 203
    return-void

    .line 202
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public shareGeoloc(Lcom/gsma/services/rcs/contact/ContactId;Lcom/gsma/services/rcs/Geoloc;)Lcom/gsma/services/rcs/sharing/geoloc/IGeolocSharing;
    .locals 12
    .param p1, "contact"    # Lcom/gsma/services/rcs/contact/ContactId;
    .param p2, "geoloc"    # Lcom/gsma/services/rcs/Geoloc;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 244
    sget-object v0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Initiate a geoloc sharing session with "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 246
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "tel:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/gsma/services/rcs/contact/ContactId;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    .line 247
    .local v0, "uri":Lcom/sec/ims/util/ImsUri;
    new-instance v1, Landroid/location/Location;

    const-string v2, "gps"

    invoke-direct {v1, v2}, Landroid/location/Location;-><init>(Ljava/lang/String;)V

    move-object v10, v1

    .line 248
    .local v10, "location":Landroid/location/Location;
    const/4 v11, 0x0

    if-eqz p2, :cond_3

    .line 249
    invoke-virtual {p2}, Lcom/gsma/services/rcs/Geoloc;->getLatitude()D

    move-result-wide v1

    invoke-virtual {v10, v1, v2}, Landroid/location/Location;->setLatitude(D)V

    .line 250
    invoke-virtual {p2}, Lcom/gsma/services/rcs/Geoloc;->getLongitude()D

    move-result-wide v1

    invoke-virtual {v10, v1, v2}, Landroid/location/Location;->setLongitude(D)V

    .line 251
    invoke-virtual {p2}, Lcom/gsma/services/rcs/Geoloc;->getAccuracy()F

    move-result v1

    invoke-virtual {v10, v1}, Landroid/location/Location;->setAccuracy(F)V

    .line 256
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mGlsModule:Lcom/sec/internal/ims/gls/GlsModule;

    if-nez v1, :cond_0

    .line 257
    sget-object v1, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v2, "GLS module is not created"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 258
    return-object v11

    .line 260
    :cond_0
    const/4 v2, 0x0

    sget-object v3, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 261
    invoke-static {v3}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v4

    .line 262
    invoke-virtual {p2}, Lcom/gsma/services/rcs/Geoloc;->getLabel()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 260
    move-object v3, v0

    move-object v5, v10

    invoke-virtual/range {v1 .. v9}, Lcom/sec/internal/ims/gls/GlsModule;->createInCallLocationShare(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Ljava/util/Set;Landroid/location/Location;Ljava/lang/String;Ljava/lang/String;ZZ)Ljava/util/concurrent/Future;

    move-result-object v1

    .line 263
    .local v1, "future":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Lcom/sec/internal/ims/im/FtMessage;>;"
    const-string/jumbo v2, "sharing geolocation  failed, return null!"

    if-nez v1, :cond_1

    .line 264
    sget-object v3, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 265
    return-object v11

    .line 269
    :cond_1
    :try_start_0
    invoke-interface {v1}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtMessage;

    .line 270
    .local v3, "msg":Lcom/sec/internal/ims/im/FtMessage;
    if-nez v3, :cond_2

    .line 271
    sget-object v4, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    invoke-static {v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 272
    return-object v11

    .line 276
    :cond_2
    new-instance v2, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;

    iget-object v4, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->mGlsModule:Lcom/sec/internal/ims/gls/GlsModule;

    invoke-direct {v2, v3, v4}, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;-><init>(Lcom/sec/internal/ims/im/FtMessage;Lcom/sec/internal/ims/gls/GlsModule;)V

    .line 277
    .local v2, "sessionApi":Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;
    invoke-direct {p0, v2}, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->addGeolocSharingSession(Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    .line 279
    return-object v2

    .line 282
    .end local v2    # "sessionApi":Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;
    .end local v3    # "msg":Lcom/sec/internal/ims/im/FtMessage;
    :catch_0
    move-exception v2

    .line 283
    .local v2, "e":Ljava/util/concurrent/ExecutionException;
    invoke-virtual {v2}, Ljava/util/concurrent/ExecutionException;->printStackTrace()V

    goto :goto_0

    .line 280
    .end local v2    # "e":Ljava/util/concurrent/ExecutionException;
    :catch_1
    move-exception v2

    .line 281
    .local v2, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 284
    .end local v2    # "e":Ljava/lang/InterruptedException;
    nop

    .line 286
    :goto_0
    return-object v11

    .line 253
    .end local v1    # "future":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Lcom/sec/internal/ims/im/FtMessage;>;"
    :cond_3
    return-object v11
.end method
