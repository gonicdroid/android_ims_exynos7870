.class public Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;
.super Lcom/gsma/services/rcs/sharing/image/IImageSharingService$Stub;
.source "ImageSharingServiceImpl.java"

# interfaces
.implements Lcom/sec/internal/tapi/service/broadcaster/IRegistrationStatusBroadcaster;


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private ishModule:Lcom/sec/internal/ims/csh/ImageShareModule;

.field private mImageSharingListeners:Landroid/os/RemoteCallbackList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/RemoteCallbackList<",
            "Lcom/gsma/services/rcs/sharing/image/IImageSharingListener;",
            ">;"
        }
    .end annotation
.end field

.field private mIshListenerLock:Ljava/lang/Object;

.field private mIshSessionsMap:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable<",
            "Ljava/lang/String;",
            "Lcom/gsma/services/rcs/sharing/image/IImageSharing;",
            ">;"
        }
    .end annotation
.end field

.field private mServiceListenerlock:Ljava/lang/Object;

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

    .line 48
    const-class v0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/sec/internal/ims/ServiceModuleBase;)V
    .locals 1
    .param p1, "service"    # Lcom/sec/internal/ims/ServiceModuleBase;

    .line 87
    invoke-direct {p0}, Lcom/gsma/services/rcs/sharing/image/IImageSharingService$Stub;-><init>()V

    .line 52
    new-instance v0, Landroid/os/RemoteCallbackList;

    invoke-direct {v0}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->mServiceListeners:Landroid/os/RemoteCallbackList;

    .line 58
    new-instance v0, Landroid/os/RemoteCallbackList;

    invoke-direct {v0}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->mImageSharingListeners:Landroid/os/RemoteCallbackList;

    .line 64
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->mIshSessionsMap:Ljava/util/Hashtable;

    .line 70
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->ishModule:Lcom/sec/internal/ims/csh/ImageShareModule;

    .line 80
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->mServiceListenerlock:Ljava/lang/Object;

    .line 82
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->mIshListenerLock:Ljava/lang/Object;

    .line 90
    move-object v0, p1

    check-cast v0, Lcom/sec/internal/ims/csh/ImageShareModule;

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->ishModule:Lcom/sec/internal/ims/csh/ImageShareModule;

    .line 94
    return-void
.end method


# virtual methods
.method public addEventListener(Lcom/gsma/services/rcs/sharing/image/IImageSharingListener;)V
    .locals 3
    .param p1, "listener"    # Lcom/gsma/services/rcs/sharing/image/IImageSharingListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 360
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->mIshListenerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 361
    :try_start_0
    sget-object v1, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v2, "addEventListener"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 362
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->mImageSharingListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    .line 363
    monitor-exit v0

    .line 364
    return-void

    .line 363
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method addImageSharingSession(Ljava/lang/String;Lcom/sec/internal/tapi/service/api/ImageSharingImpl;)V
    .locals 2
    .param p1, "sharedId"    # Ljava/lang/String;
    .param p2, "session"    # Lcom/sec/internal/tapi/service/api/ImageSharingImpl;

    .line 102
    sget-object v0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : addImageSharingSession()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->mIshSessionsMap:Ljava/util/Hashtable;

    invoke-virtual {v0, p1, p2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    return-void
.end method

.method public addServiceRegistrationListener(Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;)V
    .locals 3
    .param p1, "listener"    # Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;

    .line 259
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->mServiceListenerlock:Ljava/lang/Object;

    monitor-enter v0

    .line 260
    :try_start_0
    sget-object v1, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "start : addServiceRegistrationListener()"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 261
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->mServiceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    .line 262
    monitor-exit v0

    .line 263
    return-void

    .line 262
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public deleteAllImageSharings()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 383
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->mIshSessionsMap:Ljava/util/Hashtable;

    invoke-virtual {v0}, Ljava/util/Hashtable;->elements()Ljava/util/Enumeration;

    move-result-object v0

    .local v0, "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/gsma/services/rcs/sharing/image/IImageSharing;>;"
    :goto_0
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 384
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gsma/services/rcs/sharing/image/IImageSharing;

    .line 385
    .local v1, "sessionApi":Lcom/gsma/services/rcs/sharing/image/IImageSharing;
    invoke-interface {v1}, Lcom/gsma/services/rcs/sharing/image/IImageSharing;->abortSharing()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 386
    .end local v1    # "sessionApi":Lcom/gsma/services/rcs/sharing/image/IImageSharing;
    goto :goto_0

    .line 389
    .end local v0    # "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/gsma/services/rcs/sharing/image/IImageSharing;>;"
    :cond_0
    nop

    .line 391
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->mIshSessionsMap:Ljava/util/Hashtable;

    invoke-virtual {v0}, Ljava/util/Hashtable;->clear()V

    .line 392
    return-void

    .line 387
    :catch_0
    move-exception v0

    .line 388
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Lcom/sec/internal/tapi/service/api/ServerApiException;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/sec/internal/tapi/service/api/ServerApiException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public deleteImageSharing(Ljava/lang/String;)V
    .locals 2
    .param p1, "sharingId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 413
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->mIshSessionsMap:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gsma/services/rcs/sharing/image/IImageSharing;

    .line 414
    .local v0, "ish":Lcom/gsma/services/rcs/sharing/image/IImageSharing;
    invoke-interface {v0}, Lcom/gsma/services/rcs/sharing/image/IImageSharing;->abortSharing()V

    .line 415
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->mIshSessionsMap:Ljava/util/Hashtable;

    invoke-virtual {v1, p1}, Ljava/util/Hashtable;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 416
    return-void
.end method

.method public deleteImageSharings(Lcom/gsma/services/rcs/contact/ContactId;)V
    .locals 4
    .param p1, "contact"    # Lcom/gsma/services/rcs/contact/ContactId;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 398
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->mIshSessionsMap:Ljava/util/Hashtable;

    invoke-virtual {v0}, Ljava/util/Hashtable;->keySet()Ljava/util/Set;

    move-result-object v0

    check-cast v0, Ljava/util/Iterator;

    .line 399
    .local v0, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 400
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 401
    .local v1, "sharingid":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->mIshSessionsMap:Ljava/util/Hashtable;

    invoke-virtual {v2, v1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gsma/services/rcs/sharing/image/IImageSharing;

    .line 402
    .local v2, "ish":Lcom/gsma/services/rcs/sharing/image/IImageSharing;
    invoke-interface {v2}, Lcom/gsma/services/rcs/sharing/image/IImageSharing;->getRemoteContact()Lcom/gsma/services/rcs/contact/ContactId;

    move-result-object v3

    invoke-virtual {p1, v3}, Lcom/gsma/services/rcs/contact/ContactId;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 403
    invoke-interface {v2}, Lcom/gsma/services/rcs/sharing/image/IImageSharing;->abortSharing()V

    .line 404
    iget-object v3, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->mIshSessionsMap:Ljava/util/Hashtable;

    invoke-virtual {v3, v1}, Ljava/util/Hashtable;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 406
    .end local v1    # "sharingid":Ljava/lang/String;
    .end local v2    # "ish":Lcom/gsma/services/rcs/sharing/image/IImageSharing;
    :cond_0
    goto :goto_0

    .line 407
    :cond_1
    return-void
.end method

.method public getConfiguration()Lcom/gsma/services/rcs/sharing/image/ImageSharingServiceConfiguration;
    .locals 5

    .line 287
    sget-object v0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : getConfiguration()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 288
    new-instance v0, Lcom/gsma/services/rcs/sharing/image/ImageSharingServiceConfiguration;

    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->ishModule:Lcom/sec/internal/ims/csh/ImageShareModule;

    invoke-virtual {v1}, Lcom/sec/internal/ims/csh/ImageShareModule;->getMaxSize()J

    move-result-wide v1

    iget-object v3, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->ishModule:Lcom/sec/internal/ims/csh/ImageShareModule;

    .line 289
    invoke-virtual {v3}, Lcom/sec/internal/ims/csh/ImageShareModule;->getWarnSize()J

    move-result-wide v3

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/gsma/services/rcs/sharing/image/ImageSharingServiceConfiguration;-><init>(JJ)V

    .line 288
    return-object v0
.end method

.method public getImageSharing(Ljava/lang/String;)Lcom/gsma/services/rcs/sharing/image/IImageSharing;
    .locals 2
    .param p1, "sharingId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 321
    sget-object v0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : getImageSharing(String sharingId)"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 322
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->mIshSessionsMap:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gsma/services/rcs/sharing/image/IImageSharing;

    return-object v0
.end method

.method public getImageSharings()Ljava/util/List;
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
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 300
    sget-object v0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : getImageSharings()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 302
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->mIshSessionsMap:Ljava/util/Hashtable;

    invoke-virtual {v1}, Ljava/util/Hashtable;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 303
    .local v0, "result":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/os/IBinder;>;"
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->mIshSessionsMap:Ljava/util/Hashtable;

    invoke-virtual {v1}, Ljava/util/Hashtable;->elements()Ljava/util/Enumeration;

    move-result-object v1

    .local v1, "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/gsma/services/rcs/sharing/image/IImageSharing;>;"
    :goto_0
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 304
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gsma/services/rcs/sharing/image/IImageSharing;

    .line 305
    .local v2, "sessionApi":Lcom/gsma/services/rcs/sharing/image/IImageSharing;
    invoke-interface {v2}, Lcom/gsma/services/rcs/sharing/image/IImageSharing;->asBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 306
    nop

    .end local v2    # "sessionApi":Lcom/gsma/services/rcs/sharing/image/IImageSharing;
    goto :goto_0

    .line 307
    .end local v1    # "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/gsma/services/rcs/sharing/image/IImageSharing;>;"
    :cond_0
    return-object v0

    .line 308
    .end local v0    # "result":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/os/IBinder;>;"
    :catch_0
    move-exception v0

    .line 309
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Lcom/sec/internal/tapi/service/api/ServerApiException;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/sec/internal/tapi/service/api/ServerApiException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public getServiceVersion()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 329
    const/4 v0, 0x0

    return v0
.end method

.method public isServiceRegistered()Z
    .locals 7

    .line 240
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    .line 241
    .local v0, "service":Lcom/sec/internal/ims/imsservice/ImsServiceStub;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v1

    .line 242
    .local v1, "manager":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 243
    return v2

    .line 245
    :cond_0
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getRegistrationInfo()[Lcom/sec/ims/ImsRegistration;

    move-result-object v3

    .line 246
    .local v3, "registration":[Lcom/sec/ims/ImsRegistration;
    aget-object v2, v3, v2

    const-string v4, "is"

    invoke-virtual {v2, v4}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v2

    .line 247
    .local v2, "isReg":Z
    sget-object v4, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "start : isServiceRegistered() = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 248
    return v2
.end method

.method public notifyImageSharingProgress(Ljava/lang/String;J)V
    .locals 11
    .param p1, "sharedId"    # Ljava/lang/String;
    .param p2, "currentSize"    # J

    .line 180
    sget-object v0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : notifyImageSharingProgress()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->mIshListenerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 182
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->mIshSessionsMap:Ljava/util/Hashtable;

    invoke-virtual {v1, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/tapi/service/api/ImageSharingImpl;

    .line 184
    .local v1, "ishSession":Lcom/sec/internal/tapi/service/api/ImageSharingImpl;
    if-nez v1, :cond_0

    .line 185
    sget-object v2, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v3, "notifyImageSharingProgress(): session is null"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    monitor-exit v0

    return-void

    .line 189
    :cond_0
    invoke-virtual {v1}, Lcom/sec/internal/tapi/service/api/ImageSharingImpl;->getRemoteContact()Lcom/gsma/services/rcs/contact/ContactId;

    move-result-object v3

    .line 190
    .local v3, "contact":Lcom/gsma/services/rcs/contact/ContactId;
    invoke-virtual {v1}, Lcom/sec/internal/tapi/service/api/ImageSharingImpl;->getSharingId()Ljava/lang/String;

    move-result-object v4

    .line 191
    .local v4, "sharingId":Ljava/lang/String;
    invoke-virtual {v1}, Lcom/sec/internal/tapi/service/api/ImageSharingImpl;->getFileSize()J

    move-result-wide v7

    .line 193
    .local v7, "totalSize":J
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->mImageSharingListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v9, v2

    .line 194
    .local v9, "N":I
    const/4 v2, 0x0

    move v10, v2

    .local v10, "i":I
    :goto_0
    if-ge v10, v9, :cond_1

    .line 196
    :try_start_1
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->mImageSharingListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v10}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/gsma/services/rcs/sharing/image/IImageSharingListener;

    move-wide v5, p2

    invoke-interface/range {v2 .. v8}, Lcom/gsma/services/rcs/sharing/image/IImageSharingListener;->onProgressUpdate(Lcom/gsma/services/rcs/contact/ContactId;Ljava/lang/String;JJ)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 201
    goto :goto_1

    .line 199
    :catch_0
    move-exception v2

    .line 200
    .local v2, "e1":Landroid/os/RemoteException;
    :try_start_2
    invoke-virtual {v2}, Landroid/os/RemoteException;->printStackTrace()V

    .line 194
    .end local v2    # "e1":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 203
    .end local v10    # "i":I
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->mImageSharingListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 204
    .end local v1    # "ishSession":Lcom/sec/internal/tapi/service/api/ImageSharingImpl;
    .end local v3    # "contact":Lcom/gsma/services/rcs/contact/ContactId;
    .end local v4    # "sharingId":Ljava/lang/String;
    .end local v7    # "totalSize":J
    .end local v9    # "N":I
    monitor-exit v0

    .line 205
    return-void

    .line 204
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public notifyRegistrationEvent(ZLcom/gsma/services/rcs/RcsServiceRegistration$ReasonCode;)V
    .locals 4
    .param p1, "registered"    # Z
    .param p2, "code"    # Lcom/gsma/services/rcs/RcsServiceRegistration$ReasonCode;

    .line 127
    sget-object v0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : notifyRegistrationEvent()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->mServiceListenerlock:Ljava/lang/Object;

    monitor-enter v0

    .line 129
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->mServiceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 130
    .local v1, "N":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v1, :cond_1

    .line 132
    if-eqz p1, :cond_0

    .line 133
    :try_start_1
    iget-object v3, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->mServiceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v3, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;

    invoke-interface {v3}, Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;->onServiceRegistered()V

    goto :goto_1

    .line 135
    :cond_0
    iget-object v3, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->mServiceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v3, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;

    invoke-interface {v3, p2}, Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;->onServiceUnregistered(Lcom/gsma/services/rcs/RcsServiceRegistration$ReasonCode;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 139
    :goto_1
    goto :goto_2

    .line 137
    :catch_0
    move-exception v3

    .line 130
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 141
    .end local v2    # "i":I
    :cond_1
    :try_start_2
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->mServiceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 142
    .end local v1    # "N":I
    monitor-exit v0

    .line 143
    return-void

    .line 142
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public removeEventListener(Lcom/gsma/services/rcs/sharing/image/IImageSharingListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/gsma/services/rcs/sharing/image/IImageSharingListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 370
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->mIshListenerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 371
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->mImageSharingListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    .line 372
    monitor-exit v0

    .line 373
    return-void

    .line 372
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

    .line 273
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->mServiceListenerlock:Ljava/lang/Object;

    monitor-enter v0

    .line 274
    :try_start_0
    sget-object v1, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "start : removeServiceRegistrationListener()"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 275
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->mServiceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    .line 276
    monitor-exit v0

    .line 277
    return-void

    .line 276
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public shareImage(Lcom/gsma/services/rcs/contact/ContactId;Ljava/lang/String;)Lcom/gsma/services/rcs/sharing/image/IImageSharing;
    .locals 6
    .param p1, "contact"    # Lcom/gsma/services/rcs/contact/ContactId;
    .param p2, "fileUri"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 336
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "tel:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    .line 338
    .local v0, "contactUri":Lcom/sec/ims/util/ImsUri;
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->ishModule:Lcom/sec/internal/ims/csh/ImageShareModule;

    invoke-virtual {v1, v0, p2}, Lcom/sec/internal/ims/csh/ImageShareModule;->createShare(Lcom/sec/ims/util/ImsUri;Ljava/lang/String;)Ljava/util/concurrent/Future;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/csh/ImageShare;

    .line 339
    .local v1, "session":Lcom/sec/internal/ims/csh/ImageShare;
    if-eqz v1, :cond_0

    .line 343
    new-instance v2, Lcom/sec/internal/tapi/service/api/ImageSharingImpl;

    invoke-direct {v2, v1}, Lcom/sec/internal/tapi/service/api/ImageSharingImpl;-><init>(Lcom/sec/internal/ims/csh/ImageShare;)V

    .line 344
    .local v2, "sessionImpl":Lcom/sec/internal/tapi/service/api/ImageSharingImpl;
    sget-object v3, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "shareImage: sharingId = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/tapi/service/api/ImageSharingImpl;->getSharingId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 345
    invoke-virtual {v2}, Lcom/sec/internal/tapi/service/api/ImageSharingImpl;->getSharingId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3, v2}, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->addImageSharingSession(Ljava/lang/String;Lcom/sec/internal/tapi/service/api/ImageSharingImpl;)V

    .line 346
    return-object v2

    .line 340
    .end local v2    # "sessionImpl":Lcom/sec/internal/tapi/service/api/ImageSharingImpl;
    :cond_0
    new-instance v2, Landroid/os/RemoteException;

    const-string/jumbo v3, "session is null"

    invoke-direct {v2, v3}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v0    # "contactUri":Lcom/sec/ims/util/ImsUri;
    .end local p0    # "this":Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;
    .end local p1    # "contact":Lcom/gsma/services/rcs/contact/ContactId;
    .end local p2    # "fileUri":Ljava/lang/String;
    throw v2
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    .line 349
    .end local v1    # "session":Lcom/sec/internal/ims/csh/ImageShare;
    .restart local v0    # "contactUri":Lcom/sec/ims/util/ImsUri;
    .restart local p0    # "this":Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;
    .restart local p1    # "contact":Lcom/gsma/services/rcs/contact/ContactId;
    .restart local p2    # "fileUri":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 350
    .local v1, "e":Ljava/util/concurrent/ExecutionException;
    invoke-virtual {v1}, Ljava/util/concurrent/ExecutionException;->printStackTrace()V

    goto :goto_0

    .line 347
    .end local v1    # "e":Ljava/util/concurrent/ExecutionException;
    :catch_1
    move-exception v1

    .line 348
    .local v1, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 351
    .end local v1    # "e":Ljava/lang/InterruptedException;
    nop

    .line 353
    :goto_0
    const/4 v1, 0x0

    return-object v1
.end method
