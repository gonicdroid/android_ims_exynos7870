.class public Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;
.super Lcom/gsma/services/rcs/sharing/video/IVideoSharingService$Stub;
.source "VideoSharingServiceImpl.java"

# interfaces
.implements Lcom/sec/internal/tapi/service/broadcaster/IRegistrationStatusBroadcaster;


# static fields
.field private static LOG_TAG:Ljava/lang/String;

.field private static videoSharingSessions:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable<",
            "Ljava/lang/String;",
            "Lcom/gsma/services/rcs/sharing/video/IVideoSharing;",
            ">;"
        }
    .end annotation
.end field

.field private static vshModule:Lcom/sec/internal/ims/csh/VideoShareModule;


# instance fields
.field private eventListeners:Landroid/os/RemoteCallbackList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/RemoteCallbackList<",
            "Lcom/gsma/services/rcs/sharing/video/IVideoSharingListener;",
            ">;"
        }
    .end annotation
.end field

.field private lock:Ljava/lang/Object;

.field private serviceListeners:Landroid/os/RemoteCallbackList;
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

    .line 54
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    sput-object v0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->videoSharingSessions:Ljava/util/Hashtable;

    .line 66
    const/4 v0, 0x0

    sput-object v0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->vshModule:Lcom/sec/internal/ims/csh/VideoShareModule;

    .line 76
    const-class v0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/sec/internal/ims/ServiceModuleBase;)V
    .locals 2
    .param p1, "service"    # Lcom/sec/internal/ims/ServiceModuleBase;

    .line 133
    invoke-direct {p0}, Lcom/gsma/services/rcs/sharing/video/IVideoSharingService$Stub;-><init>()V

    .line 48
    new-instance v0, Landroid/os/RemoteCallbackList;

    invoke-direct {v0}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->serviceListeners:Landroid/os/RemoteCallbackList;

    .line 60
    new-instance v0, Landroid/os/RemoteCallbackList;

    invoke-direct {v0}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->eventListeners:Landroid/os/RemoteCallbackList;

    .line 71
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->lock:Ljava/lang/Object;

    .line 134
    sget-object v0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Video sharing API is loaded"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    move-object v0, p1

    check-cast v0, Lcom/sec/internal/ims/csh/VideoShareModule;

    sput-object v0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->vshModule:Lcom/sec/internal/ims/csh/VideoShareModule;

    .line 137
    return-void
.end method

.method protected static addVideoSharingSession(Ljava/lang/String;Lcom/sec/internal/tapi/service/api/VideoSharingImpl;)V
    .locals 3
    .param p0, "sessionId"    # Ljava/lang/String;
    .param p1, "session"    # Lcom/sec/internal/tapi/service/api/VideoSharingImpl;

    .line 153
    sget-object v0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Add a vsh session (size="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->videoSharingSessions:Ljava/util/Hashtable;

    invoke-virtual {v2}, Ljava/util/Hashtable;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ") : sessionid = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    sget-object v0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->videoSharingSessions:Ljava/util/Hashtable;

    invoke-virtual {v0, p0, p1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 156
    return-void
.end method

.method public static getModule()Lcom/sec/internal/ims/csh/VideoShareModule;
    .locals 2

    .line 143
    sget-object v0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "VideoSharingServiceImpl VideoShareModule"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    sget-object v0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->vshModule:Lcom/sec/internal/ims/csh/VideoShareModule;

    return-object v0
.end method

.method protected static removeVideoSharingSession(Ljava/lang/String;)V
    .locals 3
    .param p0, "sessionId"    # Ljava/lang/String;

    .line 164
    sget-object v0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "remove a vsh session (size="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->videoSharingSessions:Ljava/util/Hashtable;

    invoke-virtual {v2}, Ljava/util/Hashtable;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ") : sessionid = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 167
    sget-object v0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->videoSharingSessions:Ljava/util/Hashtable;

    invoke-virtual {v0, p0}, Ljava/util/Hashtable;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 168
    return-void
.end method


# virtual methods
.method public addEventListener(Lcom/gsma/services/rcs/sharing/video/IVideoSharingListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/gsma/services/rcs/sharing/video/IVideoSharingListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 447
    sget-object v0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Add an event listener"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 448
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 449
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->eventListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    .line 450
    monitor-exit v0

    .line 451
    return-void

    .line 450
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public addServiceRegistrationListener(Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;)V
    .locals 3
    .param p1, "listener"    # Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;

    .line 198
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 199
    :try_start_0
    sget-object v1, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Add a service listener"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->serviceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    .line 201
    monitor-exit v0

    .line 202
    return-void

    .line 201
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public deleteVideoSharing(Ljava/lang/String;)V
    .locals 4
    .param p1, "sharingId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 332
    sget-object v0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "delete video sharing session "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 333
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 334
    .local v0, "sharingIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v1, 0x0

    .line 335
    .local v1, "contact":Lcom/gsma/services/rcs/contact/ContactId;
    const/4 v2, 0x0

    .line 336
    .local v2, "contacturi":Ljava/lang/String;
    sget-object v3, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->videoSharingSessions:Ljava/util/Hashtable;

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/util/Hashtable;->size()I

    move-result v3

    if-eqz v3, :cond_0

    .line 338
    :try_start_0
    sget-object v3, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->videoSharingSessions:Ljava/util/Hashtable;

    invoke-virtual {v3, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/gsma/services/rcs/sharing/video/IVideoSharing;

    invoke-interface {v3}, Lcom/gsma/services/rcs/sharing/video/IVideoSharing;->getRemoteContact()Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v2, v3

    .line 341
    goto :goto_0

    .line 339
    :catch_0
    move-exception v3

    .line 340
    .local v3, "e":Landroid/os/RemoteException;
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 342
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_0
    new-instance v3, Lcom/gsma/services/rcs/contact/ContactId;

    invoke-direct {v3, v2}, Lcom/gsma/services/rcs/contact/ContactId;-><init>(Ljava/lang/String;)V

    move-object v1, v3

    .line 343
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 344
    sget-object v3, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->videoSharingSessions:Ljava/util/Hashtable;

    invoke-virtual {v3, p1}, Ljava/util/Hashtable;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 345
    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->handleVideoSessionDeleted(Lcom/gsma/services/rcs/contact/ContactId;Ljava/util/List;)V

    .line 347
    :cond_0
    return-void
.end method

.method public deleteVideoSharings()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 433
    sget-object v0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "delete video sharing sessions"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 434
    sget-object v0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->videoSharingSessions:Ljava/util/Hashtable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/Hashtable;->size()I

    move-result v0

    if-eqz v0, :cond_0

    .line 435
    sget-object v0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->videoSharingSessions:Ljava/util/Hashtable;

    invoke-virtual {v0}, Ljava/util/Hashtable;->clear()V

    .line 437
    :cond_0
    return-void
.end method

.method public deleteVideoSharingsByContactId(Lcom/gsma/services/rcs/contact/ContactId;)V
    .locals 3
    .param p1, "contact"    # Lcom/gsma/services/rcs/contact/ContactId;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 517
    if-nez p1, :cond_0

    .line 518
    sget-object v0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Cannot delete video sharing session, contact is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 519
    return-void

    .line 522
    :cond_0
    sget-object v0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "delete video sharing session "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/gsma/services/rcs/contact/ContactId;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 523
    sget-object v0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->videoSharingSessions:Ljava/util/Hashtable;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/util/Hashtable;->size()I

    move-result v0

    if-eqz v0, :cond_1

    .line 524
    sget-object v0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->videoSharingSessions:Ljava/util/Hashtable;

    invoke-virtual {p1}, Lcom/gsma/services/rcs/contact/ContactId;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Hashtable;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 526
    :cond_1
    return-void
.end method

.method public getConfiguration()Lcom/gsma/services/rcs/sharing/video/VideoSharingServiceConfiguration;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 309
    new-instance v0, Lcom/gsma/services/rcs/sharing/video/VideoSharingServiceConfiguration;

    sget-object v1, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->vshModule:Lcom/sec/internal/ims/csh/VideoShareModule;

    invoke-virtual {v1}, Lcom/sec/internal/ims/csh/VideoShareModule;->getMaxDurationTime()I

    move-result v1

    int-to-long v1, v1

    invoke-direct {v0, v1, v2}, Lcom/gsma/services/rcs/sharing/video/VideoSharingServiceConfiguration;-><init>(J)V

    return-object v0
.end method

.method public getVideoSharing(Ljava/lang/String;)Lcom/gsma/services/rcs/sharing/video/IVideoSharing;
    .locals 3
    .param p1, "sharingId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 321
    sget-object v0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Get video sharing session "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 322
    sget-object v0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->videoSharingSessions:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gsma/services/rcs/sharing/video/IVideoSharing;

    return-object v0
.end method

.method public getVideoSharingByID(Ljava/lang/String;)Lcom/sec/internal/tapi/service/api/VideoSharingImpl;
    .locals 3
    .param p1, "sharingId"    # Ljava/lang/String;

    .line 355
    sget-object v0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Get video sharing session "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "; videoSharingSessions = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->videoSharingSessions:Ljava/util/Hashtable;

    .line 357
    invoke-virtual {v2}, Ljava/util/Hashtable;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 355
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 358
    sget-object v0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->videoSharingSessions:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/tapi/service/api/VideoSharingImpl;

    return-object v0
.end method

.method public getVideoSharings()Ljava/util/List;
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

    .line 415
    sget-object v0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "get video sharing sessions"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 416
    new-instance v0, Ljava/util/ArrayList;

    sget-object v1, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->videoSharingSessions:Ljava/util/Hashtable;

    invoke-virtual {v1}, Ljava/util/Hashtable;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 417
    .local v0, "result":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/os/IBinder;>;"
    sget-object v1, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->videoSharingSessions:Ljava/util/Hashtable;

    invoke-virtual {v1}, Ljava/util/Hashtable;->elements()Ljava/util/Enumeration;

    move-result-object v1

    .line 418
    .local v1, "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/gsma/services/rcs/sharing/video/IVideoSharing;>;"
    :goto_0
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 419
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gsma/services/rcs/sharing/video/IVideoSharing;

    .line 420
    .local v2, "sessionApi":Lcom/gsma/services/rcs/sharing/video/IVideoSharing;
    invoke-interface {v2}, Lcom/gsma/services/rcs/sharing/video/IVideoSharing;->asBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 421
    .end local v2    # "sessionApi":Lcom/gsma/services/rcs/sharing/video/IVideoSharing;
    goto :goto_0

    .line 422
    .end local v1    # "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/gsma/services/rcs/sharing/video/IVideoSharing;>;"
    :cond_0
    return-object v0
.end method

.method public handleVideoSessionDeleted(Lcom/gsma/services/rcs/contact/ContactId;Ljava/util/List;)V
    .locals 6
    .param p1, "contact"    # Lcom/gsma/services/rcs/contact/ContactId;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gsma/services/rcs/contact/ContactId;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 728
    .local p2, "sharingIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    sget-object v0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleVideoSessionDeleted: contactid = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " ,sharingIds = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 730
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 731
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->eventListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 732
    .local v1, "N":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v1, :cond_0

    .line 734
    :try_start_1
    iget-object v3, p0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->eventListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v3, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Lcom/gsma/services/rcs/sharing/video/IVideoSharingListener;

    invoke-interface {v3, p1, p2}, Lcom/gsma/services/rcs/sharing/video/IVideoSharingListener;->onDeleted(Lcom/gsma/services/rcs/contact/ContactId;Ljava/util/List;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 737
    goto :goto_1

    .line 735
    :catch_0
    move-exception v3

    .line 736
    .local v3, "e":Landroid/os/RemoteException;
    :try_start_2
    sget-object v4, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v5, "Can\'t notify listener"

    invoke-static {v4, v5, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 732
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 739
    .end local v2    # "i":I
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->eventListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 740
    .end local v1    # "N":I
    monitor-exit v0

    .line 741
    return-void

    .line 740
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public isServiceRegistered()Z
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 178
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    .line 179
    .local v0, "service":Lcom/sec/internal/ims/imsservice/ImsServiceStub;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v1

    .line 180
    .local v1, "manager":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 181
    return v2

    .line 183
    :cond_0
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getRegistrationInfo()[Lcom/sec/ims/ImsRegistration;

    move-result-object v3

    .line 184
    .local v3, "registration":[Lcom/sec/ims/ImsRegistration;
    aget-object v2, v3, v2

    const-string/jumbo v4, "vs"

    invoke-virtual {v2, v4}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v2

    .line 186
    .local v2, "isReg":Z
    sget-object v4, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "start : isServiceRegistered() = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 187
    return v2
.end method

.method public notifyRegistrationEvent(ZLcom/gsma/services/rcs/RcsServiceRegistration$ReasonCode;)V
    .locals 6
    .param p1, "registered"    # Z
    .param p2, "code"    # Lcom/gsma/services/rcs/RcsServiceRegistration$ReasonCode;

    .line 227
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 228
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->serviceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 229
    .local v1, "N":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v1, :cond_1

    .line 231
    if-eqz p1, :cond_0

    .line 232
    :try_start_1
    iget-object v3, p0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->serviceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v3, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;

    invoke-interface {v3}, Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;->onServiceRegistered()V

    goto :goto_1

    .line 234
    :cond_0
    iget-object v3, p0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->serviceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v3, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;

    invoke-interface {v3, p2}, Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;->onServiceUnregistered(Lcom/gsma/services/rcs/RcsServiceRegistration$ReasonCode;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 238
    :goto_1
    goto :goto_2

    .line 236
    :catch_0
    move-exception v3

    .line 237
    .local v3, "e":Landroid/os/RemoteException;
    :try_start_2
    sget-object v4, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v5, "Can\'t notify listener"

    invoke-static {v4, v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 229
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 240
    .end local v2    # "i":I
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->serviceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 241
    .end local v1    # "N":I
    monitor-exit v0

    .line 242
    return-void

    .line 241
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public removeEventListener(Lcom/gsma/services/rcs/sharing/video/IVideoSharingListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/gsma/services/rcs/sharing/video/IVideoSharingListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 461
    sget-object v0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Remove an event listener"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 462
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 463
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->eventListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    .line 464
    monitor-exit v0

    .line 465
    return-void

    .line 464
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public removeServiceRegistrationListener(Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;)V
    .locals 3
    .param p1, "listener"    # Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;

    .line 212
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 213
    :try_start_0
    sget-object v1, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Remove a service listener"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 214
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->serviceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    .line 215
    monitor-exit v0

    .line 216
    return-void

    .line 215
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public shareVideo(Lcom/gsma/services/rcs/contact/ContactId;Lcom/gsma/services/rcs/sharing/video/IVideoPlayer;)Lcom/gsma/services/rcs/sharing/video/IVideoSharing;
    .locals 5
    .param p1, "contact"    # Lcom/gsma/services/rcs/contact/ContactId;
    .param p2, "player"    # Lcom/gsma/services/rcs/sharing/video/IVideoPlayer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 478
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 479
    sget-object v1, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Cannot initiate a live video session, contact is null"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 480
    return-object v0

    .line 483
    :cond_0
    sget-object v1, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Initiate a live video session with contact "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/gsma/services/rcs/contact/ContactId;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 484
    if-eqz p2, :cond_2

    .line 489
    :try_start_0
    sget-object v1, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->vshModule:Lcom/sec/internal/ims/csh/VideoShareModule;

    invoke-virtual {p1}, Lcom/gsma/services/rcs/contact/ContactId;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    const-string v3, "com.sec.rcs.videosharing.LIVE_VIDEO_CONTENTPATH"

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/csh/VideoShareModule;->createShare(Lcom/sec/ims/util/ImsUri;Ljava/lang/String;)Ljava/util/concurrent/Future;

    move-result-object v1

    .line 490
    invoke-interface {v1}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/csh/VideoShare;

    .line 491
    .local v1, "session":Lcom/sec/internal/ims/csh/VideoShare;
    if-eqz v1, :cond_1

    .line 497
    new-instance v2, Lcom/sec/internal/tapi/service/api/VideoSharingImpl;

    invoke-direct {v2, v1, p2}, Lcom/sec/internal/tapi/service/api/VideoSharingImpl;-><init>(Lcom/sec/internal/ims/csh/VideoShare;Lcom/gsma/services/rcs/sharing/video/IVideoPlayer;)V

    .line 498
    .local v2, "sessionApi":Lcom/sec/internal/tapi/service/api/VideoSharingImpl;
    invoke-virtual {v1}, Lcom/sec/internal/ims/csh/VideoShare;->getContent()Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v3

    iget-wide v3, v3, Lcom/sec/internal/ims/csh/CshInfo;->shareId:J

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v2}, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->addVideoSharingSession(Ljava/lang/String;Lcom/sec/internal/tapi/service/api/VideoSharingImpl;)V

    .line 499
    return-object v2

    .line 492
    .end local v2    # "sessionApi":Lcom/sec/internal/tapi/service/api/VideoSharingImpl;
    :cond_1
    new-instance v2, Lcom/sec/internal/tapi/service/api/ServerApiException;

    const-string/jumbo v3, "session is null"

    invoke-direct {v2, v3}, Lcom/sec/internal/tapi/service/api/ServerApiException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;
    .end local p1    # "contact":Lcom/gsma/services/rcs/contact/ContactId;
    .end local p2    # "player":Lcom/gsma/services/rcs/sharing/video/IVideoPlayer;
    throw v2
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    .line 502
    .end local v1    # "session":Lcom/sec/internal/ims/csh/VideoShare;
    .restart local p0    # "this":Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;
    .restart local p1    # "contact":Lcom/gsma/services/rcs/contact/ContactId;
    .restart local p2    # "player":Lcom/gsma/services/rcs/sharing/video/IVideoPlayer;
    :catch_0
    move-exception v1

    .line 503
    .local v1, "e":Ljava/util/concurrent/ExecutionException;
    invoke-virtual {v1}, Ljava/util/concurrent/ExecutionException;->printStackTrace()V

    goto :goto_0

    .line 500
    .end local v1    # "e":Ljava/util/concurrent/ExecutionException;
    :catch_1
    move-exception v1

    .line 501
    .local v1, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 504
    .end local v1    # "e":Ljava/lang/InterruptedException;
    nop

    .line 506
    :goto_0
    return-object v0

    .line 485
    :cond_2
    new-instance v0, Lcom/sec/internal/tapi/service/api/ServerApiException;

    const-string v1, "Missing video player"

    invoke-direct {v0, v1}, Lcom/sec/internal/tapi/service/api/ServerApiException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
