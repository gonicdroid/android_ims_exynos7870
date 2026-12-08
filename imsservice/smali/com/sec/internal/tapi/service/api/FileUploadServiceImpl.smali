.class public Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;
.super Lcom/gsma/services/rcs/upload/IFileUploadService$Stub;
.source "FileUploadServiceImpl.java"

# interfaces
.implements Lcom/sec/internal/tapi/core/ims/service/upload/IFileUploadTaskListener;
.implements Lcom/sec/internal/tapi/service/broadcaster/IRegistrationStatusBroadcaster;


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mImConfig:Lcom/sec/internal/ims/im/ImConfig;

.field private mImModule:Lcom/sec/internal/ims/im/ImModule;

.field private mLock:Ljava/lang/Object;

.field private mMaxUploadCnt:I

.field private final mServiceListeners:Landroid/os/RemoteCallbackList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/RemoteCallbackList<",
            "Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mUploadListeners:Landroid/os/RemoteCallbackList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/RemoteCallbackList<",
            "Lcom/gsma/services/rcs/upload/IFileUploadListener;",
            ">;"
        }
    .end annotation
.end field

.field private mUploadTasks:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable<",
            "Ljava/lang/String;",
            "Lcom/gsma/services/rcs/upload/IFileUpload;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 55
    const-class v0, Lcom/gsma/services/rcs/upload/FileUploadService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/sec/internal/ims/ServiceModuleBase;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "service"    # Lcom/sec/internal/ims/ServiceModuleBase;

    .line 103
    invoke-direct {p0}, Lcom/gsma/services/rcs/upload/IFileUploadService$Stub;-><init>()V

    .line 59
    new-instance v0, Landroid/os/RemoteCallbackList;

    invoke-direct {v0}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mServiceListeners:Landroid/os/RemoteCallbackList;

    .line 65
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mLock:Ljava/lang/Object;

    .line 70
    new-instance v0, Landroid/os/RemoteCallbackList;

    invoke-direct {v0}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mUploadListeners:Landroid/os/RemoteCallbackList;

    .line 76
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mUploadTasks:Ljava/util/Hashtable;

    .line 83
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mMaxUploadCnt:I

    .line 88
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mContext:Landroid/content/Context;

    .line 93
    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 98
    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mImConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 104
    iput-object p1, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mContext:Landroid/content/Context;

    .line 105
    move-object v0, p2

    check-cast v0, Lcom/sec/internal/ims/im/ImModule;

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 106
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImModule;->getImConfig()Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mImConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 107
    return-void
.end method

.method private addFileUploadTask(Lcom/sec/internal/tapi/service/api/FileUploadImpl;)V
    .locals 2
    .param p1, "task"    # Lcom/sec/internal/tapi/service/api/FileUploadImpl;

    .line 234
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mUploadTasks:Ljava/util/Hashtable;

    invoke-virtual {p1}, Lcom/sec/internal/tapi/service/api/FileUploadImpl;->getUploadId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 235
    return-void
.end method

.method private broadcastFileUploadComplete(Ljava/lang/String;Lcom/gsma/services/rcs/upload/FileUploadInfo;)V
    .locals 6
    .param p1, "uploadId"    # Ljava/lang/String;
    .param p2, "info"    # Lcom/gsma/services/rcs/upload/FileUploadInfo;

    .line 320
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mUploadListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 321
    .local v0, "listenerCnt":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 323
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mUploadListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/gsma/services/rcs/upload/IFileUploadListener;

    invoke-interface {v2, p1, p2}, Lcom/gsma/services/rcs/upload/IFileUploadListener;->onUploaded(Ljava/lang/String;Lcom/gsma/services/rcs/upload/FileUploadInfo;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 327
    goto :goto_1

    .line 324
    :catch_0
    move-exception v2

    .line 325
    .local v2, "e":Landroid/os/RemoteException;
    invoke-virtual {v2}, Landroid/os/RemoteException;->printStackTrace()V

    .line 326
    sget-object v3, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Can\'t notify listener: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 321
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 329
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mUploadListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 330
    return-void
.end method

.method private broadcastFileUploadProgress(Ljava/lang/String;JJ)V
    .locals 9
    .param p1, "uploadId"    # Ljava/lang/String;
    .param p2, "currentSize"    # J
    .param p4, "totalSize"    # J

    .line 300
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mUploadListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 301
    .local v0, "listenerCnt":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 303
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mUploadListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/gsma/services/rcs/upload/IFileUploadListener;

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-interface/range {v3 .. v8}, Lcom/gsma/services/rcs/upload/IFileUploadListener;->onProgressUpdate(Ljava/lang/String;JJ)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 308
    goto :goto_1

    .line 305
    :catch_0
    move-exception v2

    .line 306
    .local v2, "e":Landroid/os/RemoteException;
    invoke-virtual {v2}, Landroid/os/RemoteException;->printStackTrace()V

    .line 307
    sget-object v3, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Can\'t notify listener: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 301
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 310
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mUploadListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 311
    return-void
.end method

.method private broadcastFileUploadStateChanged(Ljava/lang/String;Lcom/gsma/services/rcs/upload/FileUpload$State;)V
    .locals 6
    .param p1, "uploadId"    # Ljava/lang/String;
    .param p2, "state"    # Lcom/gsma/services/rcs/upload/FileUpload$State;

    .line 280
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mUploadListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 281
    .local v0, "listenerCnt":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 283
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mUploadListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/gsma/services/rcs/upload/IFileUploadListener;

    invoke-interface {v2, p1, p2}, Lcom/gsma/services/rcs/upload/IFileUploadListener;->onStateChanged(Ljava/lang/String;Lcom/gsma/services/rcs/upload/FileUpload$State;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 287
    goto :goto_1

    .line 284
    :catch_0
    move-exception v2

    .line 285
    .local v2, "e":Landroid/os/RemoteException;
    invoke-virtual {v2}, Landroid/os/RemoteException;->printStackTrace()V

    .line 286
    sget-object v3, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Can\'t notify listener: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 281
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 289
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mUploadListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 290
    return-void
.end method

.method private removeFileUploadTask(Ljava/lang/String;)V
    .locals 1
    .param p1, "uploadId"    # Ljava/lang/String;

    .line 243
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mUploadTasks:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 244
    return-void
.end method


# virtual methods
.method public addEventListener(Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 411
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 412
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mServiceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    .line 413
    monitor-exit v0

    .line 414
    return-void

    .line 413
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public addFileUploadEventListener(Lcom/gsma/services/rcs/upload/IFileUploadListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/gsma/services/rcs/upload/IFileUploadListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 254
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 255
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mUploadListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    .line 256
    monitor-exit v0

    .line 257
    return-void

    .line 256
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public canUploadFile()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 194
    iget v0, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mMaxUploadCnt:I

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mUploadTasks:Ljava/util/Hashtable;

    invoke-virtual {v0}, Ljava/util/Hashtable;->size()I

    move-result v0

    iget v1, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mMaxUploadCnt:I

    if-lt v0, v1, :cond_0

    .line 195
    const/4 v0, 0x0

    return v0

    .line 197
    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public getConfiguration()Lcom/gsma/services/rcs/upload/FileUploadServiceConfiguration;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 117
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mImConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImConfig;->getMaxSizeExtraFileTr()J

    move-result-wide v0

    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mImConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 118
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImConfig;->getMaxSizeFileTr()J

    move-result-wide v2

    .line 117
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 120
    .local v0, "MaxSizeFileTr":J
    new-instance v2, Lcom/gsma/services/rcs/upload/FileUploadServiceConfiguration;

    invoke-direct {v2, v0, v1}, Lcom/gsma/services/rcs/upload/FileUploadServiceConfiguration;-><init>(J)V

    return-object v2
.end method

.method public getFileUpload(Ljava/lang/String;)Lcom/gsma/services/rcs/upload/IFileUpload;
    .locals 1
    .param p1, "uploadId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 225
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mUploadTasks:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gsma/services/rcs/upload/IFileUpload;

    return-object v0
.end method

.method public getFileUploads()Ljava/util/List;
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

    .line 209
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mUploadTasks:Ljava/util/Hashtable;

    invoke-virtual {v1}, Ljava/util/Hashtable;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 210
    .local v0, "result":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/os/IBinder;>;"
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mUploadTasks:Ljava/util/Hashtable;

    invoke-virtual {v1}, Ljava/util/Hashtable;->elements()Ljava/util/Enumeration;

    move-result-object v1

    .local v1, "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/gsma/services/rcs/upload/IFileUpload;>;"
    :goto_0
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 211
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gsma/services/rcs/upload/IFileUpload;

    .line 212
    .local v2, "sessionApi":Lcom/gsma/services/rcs/upload/IFileUpload;
    invoke-interface {v2}, Lcom/gsma/services/rcs/upload/IFileUpload;->asBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 213
    .end local v2    # "sessionApi":Lcom/gsma/services/rcs/upload/IFileUpload;
    goto :goto_0

    .line 214
    .end local v1    # "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/gsma/services/rcs/upload/IFileUpload;>;"
    :cond_0
    return-object v0
.end method

.method public getServiceVersion()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 466
    const/4 v0, 0x2

    return v0
.end method

.method public isServiceRegistered()Z
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 390
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    .line 391
    .local v0, "service":Lcom/sec/internal/ims/imsservice/ImsServiceStub;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v1

    .line 392
    .local v1, "manager":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    const/4 v2, 0x0

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getRegistrationInfo()[Lcom/sec/ims/ImsRegistration;

    move-result-object v3

    array-length v3, v3

    if-gtz v3, :cond_0

    goto :goto_0

    .line 396
    :cond_0
    iget-object v3, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImModule;->getImConfig()Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImConfig;->getFtDefaultMech()Lcom/sec/internal/ims/im/ImConfig$FtMech;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/im/ImConfig$FtMech;->HTTP:Lcom/sec/internal/ims/im/ImConfig$FtMech;

    if-ne v3, v4, :cond_1

    .line 397
    const/4 v2, 0x1

    return v2

    .line 399
    :cond_1
    return v2

    .line 393
    :cond_2
    :goto_0
    return v2
.end method

.method public notifyRegistrationEvent(ZLcom/gsma/services/rcs/RcsServiceRegistration$ReasonCode;)V
    .locals 7
    .param p1, "registered"    # Z
    .param p2, "code"    # Lcom/gsma/services/rcs/RcsServiceRegistration$ReasonCode;

    .line 440
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 441
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mServiceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 442
    .local v1, "N":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v1, :cond_1

    .line 444
    if-eqz p1, :cond_0

    .line 445
    :try_start_1
    iget-object v3, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mServiceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v3, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;

    invoke-interface {v3}, Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;->onServiceRegistered()V

    goto :goto_1

    .line 447
    :cond_0
    iget-object v3, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mServiceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v3, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;

    invoke-interface {v3, p2}, Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;->onServiceUnregistered(Lcom/gsma/services/rcs/RcsServiceRegistration$ReasonCode;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 452
    :goto_1
    goto :goto_2

    .line 449
    :catch_0
    move-exception v3

    .line 450
    .local v3, "e":Landroid/os/RemoteException;
    :try_start_2
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 451
    sget-object v4, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Can\'t notify listener: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 442
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 454
    .end local v2    # "i":I
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mServiceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 455
    .end local v1    # "N":I
    monitor-exit v0

    .line 456
    return-void

    .line 455
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public onUploadComplete(Ljava/lang/String;Lcom/gsma/services/rcs/upload/FileUploadInfo;)V
    .locals 2
    .param p1, "uploadId"    # Ljava/lang/String;
    .param p2, "info"    # Lcom/gsma/services/rcs/upload/FileUploadInfo;

    .line 376
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 378
    :try_start_0
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->broadcastFileUploadComplete(Ljava/lang/String;Lcom/gsma/services/rcs/upload/FileUploadInfo;)V

    .line 379
    monitor-exit v0

    .line 380
    return-void

    .line 379
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public onUploadProgress(Ljava/lang/String;JJ)V
    .locals 2
    .param p1, "uploadId"    # Ljava/lang/String;
    .param p2, "currentSize"    # J
    .param p4, "totalSize"    # J

    .line 361
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 363
    :try_start_0
    invoke-direct/range {p0 .. p5}, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->broadcastFileUploadProgress(Ljava/lang/String;JJ)V

    .line 364
    monitor-exit v0

    .line 365
    return-void

    .line 364
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public onUploadStateChanged(Ljava/lang/String;Lcom/gsma/services/rcs/upload/FileUpload$State;Z)V
    .locals 2
    .param p1, "uploadId"    # Ljava/lang/String;
    .param p2, "state"    # Lcom/gsma/services/rcs/upload/FileUpload$State;
    .param p3, "finished"    # Z

    .line 341
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 343
    :try_start_0
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->broadcastFileUploadStateChanged(Ljava/lang/String;Lcom/gsma/services/rcs/upload/FileUpload$State;)V

    .line 346
    if-eqz p3, :cond_0

    .line 347
    invoke-direct {p0, p1}, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->removeFileUploadTask(Ljava/lang/String;)V

    .line 349
    :cond_0
    monitor-exit v0

    .line 350
    return-void

    .line 349
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public removeEventListener(Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 425
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 426
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mServiceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    .line 427
    monitor-exit v0

    .line 428
    return-void

    .line 427
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public removeFileUploadEventListener(Lcom/gsma/services/rcs/upload/IFileUploadListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/gsma/services/rcs/upload/IFileUploadListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 268
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 269
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mUploadListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    .line 270
    monitor-exit v0

    .line 271
    return-void

    .line 270
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public uploadFile(Landroid/net/Uri;Z)Lcom/gsma/services/rcs/upload/IFileUpload;
    .locals 17
    .param p1, "fileUri"    # Landroid/net/Uri;
    .param p2, "fileicon"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 135
    move-object/from16 v0, p0

    move-object/from16 v10, p1

    const/4 v11, 0x0

    .line 136
    .local v11, "fuImpl":Lcom/sec/internal/tapi/service/api/FileUploadImpl;
    sget-object v1, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v2, "file upload enter."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    if-eqz v10, :cond_6

    .line 145
    iget-object v1, v0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImModule;->getImConfig()Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mImConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 148
    iget-object v1, v0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mImConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImConfig;->getFtHttpCsUri()Landroid/net/Uri;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 154
    iget v1, v0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mMaxUploadCnt:I

    if-eqz v1, :cond_1

    iget-object v1, v0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mUploadTasks:Ljava/util/Hashtable;

    invoke-virtual {v1}, Ljava/util/Hashtable;->size()I

    move-result v1

    iget v2, v0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mMaxUploadCnt:I

    if-ge v1, v2, :cond_0

    goto :goto_0

    .line 155
    :cond_0
    sget-object v1, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Max file transfer tasks achieved!"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    new-instance v1, Lcom/sec/internal/tapi/service/api/ServerApiException;

    const-string v2, "Max file transfer tasks achieved"

    invoke-direct {v1, v2}, Lcom/sec/internal/tapi/service/api/ServerApiException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 160
    :cond_1
    :goto_0
    iget-object v1, v0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v1, v10}, Lcom/sec/internal/tapi/service/utils/FileUtils;->getFilePathFromUri(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v12

    .line 161
    .local v12, "filePath":Ljava/lang/String;
    if-eqz v12, :cond_4

    .line 167
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v12}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v13, v1

    .line 168
    .local v13, "file":Ljava/io/File;
    iget-object v1, v0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mImConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImConfig;->getMaxSizeExtraFileTr()J

    move-result-wide v1

    iget-object v3, v0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mImConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 169
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImConfig;->getMaxSizeFileTr()J

    move-result-wide v3

    .line 168
    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v14

    .line 171
    .local v14, "MaxSizeFileTr":J
    const-wide/16 v1, 0x0

    cmp-long v1, v14, v1

    if-eqz v1, :cond_3

    invoke-virtual {v13}, Ljava/io/File;->length()J

    move-result-wide v1

    cmp-long v1, v1, v14

    if-gtz v1, :cond_2

    goto :goto_1

    .line 172
    :cond_2
    sget-object v1, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Max file size exceeds!"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 173
    new-instance v1, Lcom/sec/internal/tapi/service/api/ServerApiException;

    const-string v2, "Max file size exceeds"

    invoke-direct {v1, v2}, Lcom/sec/internal/tapi/service/api/ServerApiException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 176
    :cond_3
    :goto_1
    new-instance v16, Lcom/sec/internal/tapi/core/ims/service/upload/FileUploadMessage;

    iget-object v2, v0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mImConfig:Lcom/sec/internal/ims/im/ImConfig;

    iget-object v1, v0, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImModule;->getLooper()Landroid/os/Looper;

    move-result-object v3

    .line 178
    invoke-virtual {v13}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v13}, Ljava/io/File;->length()J

    move-result-wide v7

    move-object/from16 v1, v16

    move-object/from16 v4, p1

    move-object v5, v12

    move/from16 v9, p2

    invoke-direct/range {v1 .. v9}, Lcom/sec/internal/tapi/core/ims/service/upload/FileUploadMessage;-><init>(Lcom/sec/internal/ims/im/ImConfig;Landroid/os/Looper;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;JZ)V

    .line 179
    .local v1, "fuMessage":Lcom/sec/internal/tapi/core/ims/service/upload/FileUploadMessage;
    new-instance v2, Lcom/sec/internal/tapi/service/api/FileUploadImpl;

    invoke-direct {v2, v1, v0}, Lcom/sec/internal/tapi/service/api/FileUploadImpl;-><init>(Lcom/sec/internal/tapi/core/ims/service/upload/FileUploadMessage;Lcom/sec/internal/tapi/core/ims/service/upload/IFileUploadTaskListener;)V

    .line 180
    .end local v11    # "fuImpl":Lcom/sec/internal/tapi/service/api/FileUploadImpl;
    .local v2, "fuImpl":Lcom/sec/internal/tapi/service/api/FileUploadImpl;
    invoke-direct {v0, v2}, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->addFileUploadTask(Lcom/sec/internal/tapi/service/api/FileUploadImpl;)V

    .line 181
    invoke-virtual {v2}, Lcom/sec/internal/tapi/service/api/FileUploadImpl;->startUpload()V

    .line 183
    return-object v2

    .line 162
    .end local v1    # "fuMessage":Lcom/sec/internal/tapi/core/ims/service/upload/FileUploadMessage;
    .end local v2    # "fuImpl":Lcom/sec/internal/tapi/service/api/FileUploadImpl;
    .end local v13    # "file":Ljava/io/File;
    .end local v14    # "MaxSizeFileTr":J
    .restart local v11    # "fuImpl":Lcom/sec/internal/tapi/service/api/FileUploadImpl;
    :cond_4
    sget-object v1, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Can\'t retrieve file path from uri: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    new-instance v1, Lcom/sec/internal/tapi/service/api/ServerApiException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/sec/internal/tapi/service/api/ServerApiException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 149
    .end local v12    # "filePath":Ljava/lang/String;
    :cond_5
    sget-object v1, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Can\'t find proper http content server."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    new-instance v1, Lcom/sec/internal/tapi/service/api/ServerApiException;

    invoke-direct {v1, v2}, Lcom/sec/internal/tapi/service/api/ServerApiException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 140
    :cond_6
    sget-object v1, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Invalid file uri!"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 141
    new-instance v1, Lcom/sec/internal/tapi/service/api/ServerApiException;

    const-string v2, "Invalid file uri"

    invoke-direct {v1, v2}, Lcom/sec/internal/tapi/service/api/ServerApiException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
