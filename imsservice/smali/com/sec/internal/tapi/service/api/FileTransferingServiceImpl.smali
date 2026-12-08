.class public Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;
.super Lcom/gsma/services/rcs/filetransfer/IFileTransferService$Stub;
.source "FileTransferingServiceImpl.java"

# interfaces
.implements Lcom/sec/internal/ims/im/IFtEventListener;
.implements Lcom/sec/internal/tapi/service/broadcaster/IRegistrationStatusBroadcaster;


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field static mContext:Landroid/content/Context;

.field private static mIFtSessions:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable<",
            "Ljava/lang/String;",
            "Lcom/gsma/services/rcs/filetransfer/IFileTransfer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mGroupFileTransferBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/GroupFileTransferBroadcaster;

.field private mImModule:Lcom/sec/internal/ims/im/ImModule;

.field private mLock:Ljava/lang/Object;

.field private mOneToOneFileTransferBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/OneToOneFileTransferBroadcaster;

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
.method private static synthetic $closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    .locals 1
    .param p0, "x0"    # Ljava/lang/Throwable;
    .param p1, "x1"    # Ljava/lang/AutoCloseable;

    .line 795
    if-eqz p0, :cond_0

    :try_start_0
    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V

    :goto_0
    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 89
    const-class v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    .line 99
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    sput-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mIFtSessions:Ljava/util/Hashtable;

    .line 125
    const/4 v0, 0x0

    sput-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mContext:Landroid/content/Context;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/sec/internal/ims/ServiceModuleBase;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "service"    # Lcom/sec/internal/ims/ServiceModuleBase;

    .line 130
    invoke-direct {p0}, Lcom/gsma/services/rcs/filetransfer/IFileTransferService$Stub;-><init>()V

    .line 93
    new-instance v0, Landroid/os/RemoteCallbackList;

    invoke-direct {v0}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mServiceListeners:Landroid/os/RemoteCallbackList;

    .line 105
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mOneToOneFileTransferBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/OneToOneFileTransferBroadcaster;

    .line 110
    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mGroupFileTransferBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/GroupFileTransferBroadcaster;

    .line 115
    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 120
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mLock:Ljava/lang/Object;

    .line 131
    sput-object p1, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mContext:Landroid/content/Context;

    .line 132
    move-object v0, p2

    check-cast v0, Lcom/sec/internal/ims/im/ImModule;

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 133
    new-instance v0, Lcom/sec/internal/tapi/service/broadcaster/OneToOneFileTransferBroadcaster;

    sget-object v1, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/sec/internal/tapi/service/broadcaster/OneToOneFileTransferBroadcaster;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mOneToOneFileTransferBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/OneToOneFileTransferBroadcaster;

    .line 134
    new-instance v0, Lcom/sec/internal/tapi/service/broadcaster/GroupFileTransferBroadcaster;

    sget-object v1, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/sec/internal/tapi/service/broadcaster/GroupFileTransferBroadcaster;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mGroupFileTransferBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/GroupFileTransferBroadcaster;

    .line 135
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Type;->MULTIMEDIA:Lcom/sec/internal/ims/im/MessageBase$Type;

    invoke-virtual {v0, v1, p0}, Lcom/sec/internal/ims/im/ImModule;->registerFtEventListener(Lcom/sec/internal/ims/im/MessageBase$Type;Lcom/sec/internal/ims/im/IFtEventListener;)V

    .line 136
    return-void
.end method

.method public static FtCancelReasonTranslator(Lcom/sec/internal/ims/im/CancelReason;)Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;
    .locals 2
    .param p0, "value"    # Lcom/sec/internal/ims/im/CancelReason;

    .line 1114
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl$1;->$SwitchMap$com$sec$internal$ims$im$CancelReason:[I

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/CancelReason;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 1146
    sget-object v0, Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;

    return-object v0

    .line 1128
    :pswitch_0
    sget-object v0, Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;->REJECTED_MAX_SIZE:Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;

    return-object v0

    .line 1126
    :pswitch_1
    sget-object v0, Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;->REJECTED_LOW_SPACE:Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;

    return-object v0

    .line 1124
    :pswitch_2
    sget-object v0, Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;->REJECTED_BY_TIMEOUT:Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;

    return-object v0

    .line 1122
    :pswitch_3
    sget-object v0, Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;->REJECTED_BY_REMOTE:Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;

    return-object v0

    .line 1120
    :pswitch_4
    sget-object v0, Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;->ABORTED_BY_SYSTEM:Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;

    return-object v0

    .line 1118
    :pswitch_5
    sget-object v0, Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;->ABORTED_BY_REMOTE:Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;

    return-object v0

    .line 1116
    :pswitch_6
    sget-object v0, Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;->ABORTED_BY_USER:Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static FtRejectReasonTranslator(Lcom/sec/internal/ims/im/FtRejectReason;)Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;
    .locals 2
    .param p0, "value"    # Lcom/sec/internal/ims/im/FtRejectReason;

    .line 1150
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl$1;->$SwitchMap$com$sec$internal$ims$im$FtRejectReason:[I

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtRejectReason;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 1158
    sget-object v0, Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;

    return-object v0

    .line 1154
    :cond_0
    sget-object v0, Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;->FAILED_INITIATION:Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;

    return-object v0

    .line 1152
    :cond_1
    sget-object v0, Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;->REJECTED_MAX_SIZE:Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;

    return-object v0
.end method

.method public static addFileTransferingSession(Ljava/lang/String;Lcom/sec/internal/tapi/service/api/OneToOneFileTransferImpl;)V
    .locals 3
    .param p0, "sessionId"    # Ljava/lang/String;
    .param p1, "transfer"    # Lcom/sec/internal/tapi/service/api/OneToOneFileTransferImpl;

    .line 379
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "addFileTransferingSession id:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 380
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mIFtSessions:Ljava/util/Hashtable;

    invoke-virtual {v0, p0}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 381
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mIFtSessions:Ljava/util/Hashtable;

    invoke-virtual {v0, p0, p1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 383
    :cond_0
    return-void
.end method

.method private addRecord(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    .locals 2
    .param p1, "chatIdString"    # Ljava/lang/String;
    .param p2, "idString"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;)V"
        }
    .end annotation

    .line 1217
    .local p3, "msgs":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    invoke-interface {p3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    .line 1218
    .local v0, "setMsgs":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    if-nez v0, :cond_0

    .line 1219
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    move-object v0, v1

    .line 1220
    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1221
    invoke-interface {p3, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 1223
    :cond_0
    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1225
    :goto_0
    return-void
.end method

.method public static removeFileTransferingSession(Ljava/lang/String;)V
    .locals 3
    .param p0, "sessionId"    # Ljava/lang/String;

    .line 391
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "removeFileTransferingSession id:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 392
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mIFtSessions:Ljava/util/Hashtable;

    invoke-virtual {v0, p0}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 393
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mIFtSessions:Ljava/util/Hashtable;

    invoke-virtual {v0, p0}, Ljava/util/Hashtable;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 395
    :cond_0
    return-void
.end method


# virtual methods
.method public addEventListener(Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;)V
    .locals 3
    .param p1, "listener"    # Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 183
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 184
    :try_start_0
    sget-object v1, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "start : addServiceRegistrationListener()"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 185
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mServiceListeners:Landroid/os/RemoteCallbackList;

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

.method public addGroupFileTransferListener(Lcom/gsma/services/rcs/filetransfer/IGroupFileTransferListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/gsma/services/rcs/filetransfer/IGroupFileTransferListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 351
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : addGroupFileTransferListener()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 352
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 353
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mGroupFileTransferBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/GroupFileTransferBroadcaster;

    invoke-virtual {v1, p1}, Lcom/sec/internal/tapi/service/broadcaster/GroupFileTransferBroadcaster;->addGroupFileTransferListener(Lcom/gsma/services/rcs/filetransfer/IGroupFileTransferListener;)V

    .line 354
    monitor-exit v0

    .line 355
    return-void

    .line 354
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public addOneToOneFileTransferListener(Lcom/gsma/services/rcs/filetransfer/IOneToOneFileTransferListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/gsma/services/rcs/filetransfer/IOneToOneFileTransferListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 321
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : addOneToOneFileTransferListener()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 322
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 323
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mOneToOneFileTransferBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/OneToOneFileTransferBroadcaster;

    invoke-virtual {v1, p1}, Lcom/sec/internal/tapi/service/broadcaster/OneToOneFileTransferBroadcaster;->addOneToOneFileTransferListener(Lcom/gsma/services/rcs/filetransfer/IOneToOneFileTransferListener;)V

    .line 324
    monitor-exit v0

    .line 325
    return-void

    .line 324
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public canTransferFileToGroupChat(Ljava/lang/String;)Z
    .locals 5
    .param p1, "chatId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 503
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : canTransferFileToGroupChat()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 504
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v0

    .line 505
    .local v0, "cache":Lcom/sec/internal/ims/im/ImCache;
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ImCache;->getImSession(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v1

    .line 507
    .local v1, "session":Lcom/sec/internal/ims/im/ImSession;
    if-nez v1, :cond_0

    .line 508
    sget-object v2, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "attachFileToGroupChat: chat not exist - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 509
    const/4 v2, 0x0

    return v2

    .line 511
    :cond_0
    const/4 v2, 0x1

    return v2
.end method

.method public clearFileTransferDeliveryExpiration(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1266
    .local p1, "arg0":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    return-void
.end method

.method public deleteFileTransfer(Ljava/lang/String;)V
    .locals 8
    .param p1, "transferId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 674
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : deleteFileTransfer()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 675
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 676
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 677
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lcom/sec/internal/ims/im/ImModule;->deleteMessages(Ljava/util/List;Z)Ljava/util/concurrent/FutureTask;

    .line 678
    invoke-virtual {p0, p1}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->getFileTransferByID(Ljava/lang/String;)Lcom/sec/internal/tapi/service/api/OneToOneFileTransferImpl;

    move-result-object v1

    .line 679
    .local v1, "fileTransfer":Lcom/sec/internal/tapi/service/api/OneToOneFileTransferImpl;
    if-nez v1, :cond_0

    .line 680
    return-void

    .line 682
    :cond_0
    const/4 v2, 0x0

    .line 683
    .local v2, "isGroup":Z
    const/4 v3, 0x0

    .line 684
    .local v3, "chatId":Ljava/lang/String;
    const/4 v4, 0x0

    .line 685
    .local v4, "contactId":Lcom/gsma/services/rcs/contact/ContactId;
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 686
    .local v5, "msgs":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-interface {v5, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 688
    :try_start_0
    invoke-virtual {v1}, Lcom/sec/internal/tapi/service/api/OneToOneFileTransferImpl;->isGroupTransfer()Z

    move-result v6

    move v2, v6

    .line 689
    invoke-virtual {v1}, Lcom/sec/internal/tapi/service/api/OneToOneFileTransferImpl;->getChatId()Ljava/lang/String;

    move-result-object v6

    move-object v3, v6

    .line 690
    invoke-virtual {v1}, Lcom/sec/internal/tapi/service/api/OneToOneFileTransferImpl;->getRemoteContact()Lcom/gsma/services/rcs/contact/ContactId;

    move-result-object v6
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v4, v6

    .line 694
    nop

    .line 695
    if-eqz v2, :cond_1

    .line 696
    iget-object v6, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mGroupFileTransferBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/GroupFileTransferBroadcaster;

    invoke-virtual {v6, v3, v5}, Lcom/sec/internal/tapi/service/broadcaster/GroupFileTransferBroadcaster;->broadcastDeleted(Ljava/lang/String;Ljava/util/Set;)V

    goto :goto_0

    .line 698
    :cond_1
    if-nez v4, :cond_2

    .line 699
    return-void

    .line 701
    :cond_2
    iget-object v6, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mOneToOneFileTransferBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/OneToOneFileTransferBroadcaster;

    invoke-virtual {v4}, Lcom/gsma/services/rcs/contact/ContactId;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7, v5}, Lcom/sec/internal/tapi/service/broadcaster/OneToOneFileTransferBroadcaster;->broadcastDeleted(Ljava/lang/String;Ljava/util/Set;)V

    .line 703
    :goto_0
    invoke-virtual {p0, v0}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->removeFileTransferingSessions(Ljava/util/List;)V

    .line 704
    invoke-virtual {p0}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->notifyChangeForDelete()V

    .line 705
    return-void

    .line 691
    :catch_0
    move-exception v6

    .line 692
    .local v6, "e":Landroid/os/RemoteException;
    invoke-virtual {v6}, Landroid/os/RemoteException;->printStackTrace()V

    .line 693
    return-void
.end method

.method public deleteGroupFileTransfers()V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 581
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : deleteGroupFileTransfers()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 582
    const-string v0, "is_filetransfer = 1"

    .line 583
    .local v0, "selection":Ljava/lang/String;
    const/4 v1, 0x1

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->getFileTransfers(ZLjava/lang/String;)Ljava/util/Map;

    move-result-object v1

    .line 584
    .local v1, "msgs":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    if-eqz v1, :cond_1

    .line 585
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 586
    .local v2, "listMsgs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    .line 588
    .local v3, "entries":Ljava/util/Set;, "Ljava/util/Set<Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;>;"
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 589
    .local v5, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v2, v6}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 590
    iget-object v6, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v6

    .line 591
    :try_start_0
    iget-object v7, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mGroupFileTransferBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/GroupFileTransferBroadcaster;

    .line 592
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Set;

    invoke-virtual {v7, v8, v9}, Lcom/sec/internal/tapi/service/broadcaster/GroupFileTransferBroadcaster;->broadcastDeleted(Ljava/lang/String;Ljava/util/Set;)V

    .line 593
    monitor-exit v6

    .line 594
    .end local v5    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    goto :goto_0

    .line 593
    .restart local v5    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    :catchall_0
    move-exception v4

    monitor-exit v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v4

    .line 595
    .end local v5    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    :cond_0
    iget-object v4, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    const/4 v5, 0x0

    invoke-virtual {v4, v2, v5}, Lcom/sec/internal/ims/im/ImModule;->deleteMessages(Ljava/util/List;Z)Ljava/util/concurrent/FutureTask;

    .line 596
    invoke-virtual {p0, v2}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->removeFileTransferingSessions(Ljava/util/List;)V

    .line 597
    invoke-virtual {p0}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->notifyChangeForDelete()V

    .line 599
    .end local v2    # "listMsgs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v3    # "entries":Ljava/util/Set;, "Ljava/util/Set<Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;>;"
    :cond_1
    return-void
.end method

.method public deleteGroupFileTransfersByChatId(Ljava/lang/String;)V
    .locals 10
    .param p1, "chatId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 647
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : deleteGroupFileTransfersByChatId()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 648
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "is_filetransfer = 1 and chat_id = \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 650
    .local v0, "selection":Ljava/lang/String;
    const/4 v1, 0x1

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->getFileTransfers(ZLjava/lang/String;)Ljava/util/Map;

    move-result-object v1

    .line 651
    .local v1, "msgs":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    if-eqz v1, :cond_1

    .line 652
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 653
    .local v2, "listMsgs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    .line 655
    .local v3, "entries":Ljava/util/Set;, "Ljava/util/Set<Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;>;"
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 656
    .local v5, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v2, v6}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 657
    iget-object v6, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v6

    .line 658
    :try_start_0
    iget-object v7, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mGroupFileTransferBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/GroupFileTransferBroadcaster;

    .line 659
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Set;

    invoke-virtual {v7, v8, v9}, Lcom/sec/internal/tapi/service/broadcaster/GroupFileTransferBroadcaster;->broadcastDeleted(Ljava/lang/String;Ljava/util/Set;)V

    .line 660
    monitor-exit v6

    .line 661
    .end local v5    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    goto :goto_0

    .line 660
    .restart local v5    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    :catchall_0
    move-exception v4

    monitor-exit v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v4

    .line 662
    .end local v5    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    :cond_0
    iget-object v4, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    const/4 v5, 0x0

    invoke-virtual {v4, v2, v5}, Lcom/sec/internal/ims/im/ImModule;->deleteMessages(Ljava/util/List;Z)Ljava/util/concurrent/FutureTask;

    .line 663
    invoke-virtual {p0, v2}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->removeFileTransferingSessions(Ljava/util/List;)V

    .line 664
    invoke-virtual {p0}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->notifyChangeForDelete()V

    .line 666
    .end local v2    # "listMsgs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v3    # "entries":Ljava/util/Set;, "Ljava/util/Set<Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;>;"
    :cond_1
    return-void
.end method

.method public deleteOneToOneFileTransfers()V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 553
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : deleteOneToOneFileTransfers()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 554
    const-string v0, "is_filetransfer = 1"

    .line 555
    .local v0, "selection":Ljava/lang/String;
    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->getFileTransfers(ZLjava/lang/String;)Ljava/util/Map;

    move-result-object v2

    .line 556
    .local v2, "msgs":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    if-eqz v2, :cond_1

    .line 557
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 558
    .local v3, "listMsgs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    .line 560
    .local v4, "entries":Ljava/util/Set;, "Ljava/util/Set<Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;>;"
    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    .line 561
    .local v6, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v3, v7}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 562
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {p0, v7}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->getImSessionByChatId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 563
    .local v7, "uriString":Ljava/lang/String;
    iget-object v8, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v8

    .line 564
    :try_start_0
    iget-object v9, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mOneToOneFileTransferBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/OneToOneFileTransferBroadcaster;

    .line 565
    invoke-static {v7}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 566
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/Set;

    .line 564
    invoke-virtual {v9, v10, v11}, Lcom/sec/internal/tapi/service/broadcaster/OneToOneFileTransferBroadcaster;->broadcastDeleted(Ljava/lang/String;Ljava/util/Set;)V

    .line 567
    monitor-exit v8

    .line 568
    .end local v6    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    .end local v7    # "uriString":Ljava/lang/String;
    goto :goto_0

    .line 567
    .restart local v6    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    .restart local v7    # "uriString":Ljava/lang/String;
    :catchall_0
    move-exception v1

    monitor-exit v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 569
    .end local v6    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    .end local v7    # "uriString":Ljava/lang/String;
    :cond_0
    iget-object v5, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v5, v3, v1}, Lcom/sec/internal/ims/im/ImModule;->deleteMessages(Ljava/util/List;Z)Ljava/util/concurrent/FutureTask;

    .line 570
    invoke-virtual {p0, v3}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->removeFileTransferingSessions(Ljava/util/List;)V

    .line 571
    invoke-virtual {p0}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->notifyChangeForDelete()V

    .line 573
    .end local v3    # "listMsgs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v4    # "entries":Ljava/util/Set;, "Ljava/util/Set<Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;>;"
    :cond_1
    return-void
.end method

.method public deleteOneToOneFileTransfersByContactId(Lcom/gsma/services/rcs/contact/ContactId;)V
    .locals 17
    .param p1, "contact"    # Lcom/gsma/services/rcs/contact/ContactId;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 608
    move-object/from16 v1, p0

    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "start : deleteOneToOneFileTransfersByContactId()"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 609
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "tel:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/gsma/services/rcs/contact/ContactId;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 610
    .local v2, "telUri":Ljava/lang/String;
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    move-object v3, v0

    .line 611
    .local v3, "uris":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    invoke-static {v2}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    invoke-interface {v3, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 612
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v0

    sget-object v4, Lcom/sec/internal/ims/im/ChatData$ChatType;->ONE_TO_ONE_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    const-string v5, ""

    invoke-virtual {v0, v3, v4, v5}, Lcom/sec/internal/ims/im/ImCache;->getImSessionByParticipants(Ljava/util/Set;Lcom/sec/internal/ims/im/ChatData$ChatType;Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v4

    .line 614
    .local v4, "session":Lcom/sec/internal/ims/im/ImSession;
    if-nez v4, :cond_0

    .line 615
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v5, "there is no session for ft"

    invoke-static {v0, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 616
    return-void

    .line 618
    :cond_0
    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v5

    .line 619
    .local v5, "chatId":Ljava/lang/String;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "is_filetransfer = 1 and chat_id = \'"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\'"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 621
    .local v6, "selection":Ljava/lang/String;
    const/4 v0, 0x0

    invoke-virtual {v1, v0, v6}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->getFileTransfers(ZLjava/lang/String;)Ljava/util/Map;

    move-result-object v7

    .line 622
    .local v7, "msgs":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    if-eqz v7, :cond_2

    .line 623
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 624
    .local v8, "listMsgs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v7}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v9

    .line 626
    .local v9, "entries":Ljava/util/Set;, "Ljava/util/Set<Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;>;"
    invoke-interface {v9}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_1

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/Map$Entry;

    .line 627
    .local v11, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    invoke-interface {v11}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/Collection;

    invoke-interface {v8, v12}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 628
    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-virtual {v1, v12}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->getImSessionByChatId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 629
    .local v12, "uriString":Ljava/lang/String;
    iget-object v13, v1, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v13

    .line 630
    :try_start_0
    iget-object v14, v1, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mOneToOneFileTransferBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/OneToOneFileTransferBroadcaster;

    .line 631
    invoke-static {v12}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 632
    invoke-interface {v11}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v0, v16

    check-cast v0, Ljava/util/Set;

    .line 630
    invoke-virtual {v14, v15, v0}, Lcom/sec/internal/tapi/service/broadcaster/OneToOneFileTransferBroadcaster;->broadcastDeleted(Ljava/lang/String;Ljava/util/Set;)V

    .line 633
    monitor-exit v13

    .line 634
    .end local v11    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    .end local v12    # "uriString":Ljava/lang/String;
    const/4 v0, 0x0

    goto :goto_0

    .line 633
    .restart local v11    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    .restart local v12    # "uriString":Ljava/lang/String;
    :catchall_0
    move-exception v0

    monitor-exit v13
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 635
    .end local v11    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    .end local v12    # "uriString":Ljava/lang/String;
    :cond_1
    iget-object v0, v1, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    const/4 v10, 0x0

    invoke-virtual {v0, v8, v10}, Lcom/sec/internal/ims/im/ImModule;->deleteMessages(Ljava/util/List;Z)Ljava/util/concurrent/FutureTask;

    .line 636
    invoke-virtual {v1, v8}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->removeFileTransferingSessions(Ljava/util/List;)V

    .line 637
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->notifyChangeForDelete()V

    .line 639
    .end local v8    # "listMsgs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v9    # "entries":Ljava/util/Set;, "Ljava/util/Set<Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;>;"
    :cond_2
    return-void
.end method

.method public getConfiguration()Lcom/gsma/services/rcs/filetransfer/IFileTransferServiceConfiguration;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 205
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : getConfiguration()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 206
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImModule;->getImConfig()Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v0

    .line 207
    .local v0, "config":Lcom/sec/internal/ims/im/ImConfig;
    new-instance v1, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;

    invoke-direct {v1, v0}, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;-><init>(Lcom/sec/internal/ims/im/ImConfig;)V

    return-object v1
.end method

.method public getFileTransfer(Ljava/lang/String;)Lcom/gsma/services/rcs/filetransfer/IFileTransfer;
    .locals 3
    .param p1, "transferId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 236
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "start : getFileTransfer() transferId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 237
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mIFtSessions:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gsma/services/rcs/filetransfer/IFileTransfer;

    return-object v0
.end method

.method public getFileTransferByID(Ljava/lang/String;)Lcom/sec/internal/tapi/service/api/OneToOneFileTransferImpl;
    .locals 3
    .param p1, "transferId"    # Ljava/lang/String;

    .line 246
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "start : getFileTransferByID() transferId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 247
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mIFtSessions:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/tapi/service/api/OneToOneFileTransferImpl;

    return-object v0
.end method

.method public getFileTransfers()Ljava/util/List;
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

    .line 218
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getFileTransfers get all transfered file."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 219
    new-instance v0, Ljava/util/ArrayList;

    sget-object v1, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mIFtSessions:Ljava/util/Hashtable;

    invoke-virtual {v1}, Ljava/util/Hashtable;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 220
    .local v0, "result":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/os/IBinder;>;"
    const/4 v1, 0x0

    .line 221
    .local v1, "temp":Lcom/gsma/services/rcs/filetransfer/IFileTransfer;
    sget-object v2, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mIFtSessions:Ljava/util/Hashtable;

    invoke-virtual {v2}, Ljava/util/Hashtable;->elements()Ljava/util/Enumeration;

    move-result-object v2

    .local v2, "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/gsma/services/rcs/filetransfer/IFileTransfer;>;"
    :goto_0
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 222
    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v3

    move-object v1, v3

    check-cast v1, Lcom/gsma/services/rcs/filetransfer/IFileTransfer;

    .line 223
    invoke-interface {v1}, Lcom/gsma/services/rcs/filetransfer/IFileTransfer;->asBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 225
    .end local v2    # "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/gsma/services/rcs/filetransfer/IFileTransfer;>;"
    :cond_0
    return-object v0
.end method

.method public getFileTransfers(ZLjava/lang/String;)Ljava/util/Map;
    .locals 10
    .param p1, "isGroup"    # Z
    .param p2, "selection"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 1184
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : deleteFileTransfers()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1185
    const-string v0, "chat_id"

    const-string v1, "_id"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v2

    .line 1188
    .local v2, "MESSAGES_COLUMS":[Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v3

    .line 1189
    .local v3, "cache":Lcom/sec/internal/ims/im/ImCache;
    new-instance v4, Ljava/util/TreeMap;

    invoke-direct {v4}, Ljava/util/TreeMap;-><init>()V

    .line 1190
    .local v4, "msgs":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    const/4 v5, 0x0

    invoke-virtual {v3, v2, p2, v5, v5}, Lcom/sec/internal/ims/im/ImCache;->queryMessages([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 1191
    .local v6, "cursorDb":Landroid/database/Cursor;
    :try_start_0
    invoke-interface {v6}, Landroid/database/Cursor;->getCount()I

    move-result v7

    if-nez v7, :cond_0

    .line 1192
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "deleteOneToOneFileTransfers: Message not found."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1193
    nop

    .line 1209
    invoke-static {v5, v6}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1193
    return-object v5

    .line 1195
    :cond_0
    :goto_0
    :try_start_1
    invoke-interface {v6}, Landroid/database/Cursor;->moveToNext()Z

    move-result v7

    if-eqz v7, :cond_3

    .line 1196
    nop

    .line 1197
    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    .line 1196
    invoke-interface {v6, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 1198
    .local v7, "chatIdString":Ljava/lang/String;
    invoke-virtual {v3, v7}, Lcom/sec/internal/ims/im/ImCache;->getImSession(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v8

    .line 1199
    .local v8, "session":Lcom/sec/internal/ims/im/ImSession;
    if-nez v8, :cond_1

    .line 1200
    goto :goto_0

    .line 1202
    :cond_1
    invoke-virtual {v8}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v9

    if-eq v9, p1, :cond_2

    .line 1203
    goto :goto_0

    .line 1205
    :cond_2
    nop

    .line 1206
    invoke-interface {v6, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v9

    .line 1205
    invoke-interface {v6, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    .line 1207
    .local v9, "idString":Ljava/lang/String;
    invoke-direct {p0, v7, v9, v4}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->addRecord(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1208
    .end local v7    # "chatIdString":Ljava/lang/String;
    .end local v8    # "session":Lcom/sec/internal/ims/im/ImSession;
    .end local v9    # "idString":Ljava/lang/String;
    goto :goto_0

    .line 1209
    :cond_3
    invoke-static {v5, v6}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1210
    .end local v6    # "cursorDb":Landroid/database/Cursor;
    return-object v4

    .line 1190
    .restart local v6    # "cursorDb":Landroid/database/Cursor;
    :catchall_0
    move-exception v0

    .end local v2    # "MESSAGES_COLUMS":[Ljava/lang/String;
    .end local v3    # "cache":Lcom/sec/internal/ims/im/ImCache;
    .end local v4    # "msgs":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    .end local v6    # "cursorDb":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;
    .end local p1    # "isGroup":Z
    .end local p2    # "selection":Ljava/lang/String;
    :try_start_2
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1209
    .restart local v2    # "MESSAGES_COLUMS":[Ljava/lang/String;
    .restart local v3    # "cache":Lcom/sec/internal/ims/im/ImCache;
    .restart local v4    # "msgs":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    .restart local v6    # "cursorDb":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;
    .restart local p1    # "isGroup":Z
    .restart local p2    # "selection":Ljava/lang/String;
    :catchall_1
    move-exception v1

    if-eqz v6, :cond_4

    invoke-static {v0, v6}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_4
    throw v1
.end method

.method public getImSessionByChatId(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p1, "chatId"    # Ljava/lang/String;

    .line 1167
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v0

    .line 1168
    .local v0, "cache":Lcom/sec/internal/ims/im/ImCache;
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ImCache;->getImSession(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v1

    .line 1169
    .local v1, "imSession":Lcom/sec/internal/ims/im/ImSession;
    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 1170
    return-object v2

    .line 1172
    :cond_0
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImSession;->getParticipantsString()Ljava/util/List;

    move-result-object v3

    .line 1174
    .local v3, "participantsString":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    if-lez v4, :cond_1

    .line 1175
    const/4 v2, 0x0

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    return-object v2

    .line 1177
    :cond_1
    return-object v2
.end method

.method public getServiceVersion()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 1234
    const/4 v0, 0x2

    return v0
.end method

.method public getUndeliveredFileTransfers(Lcom/gsma/services/rcs/contact/ContactId;)Ljava/util/List;
    .locals 10
    .param p1, "contact"    # Lcom/gsma/services/rcs/contact/ContactId;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gsma/services/rcs/contact/ContactId;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 771
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : getUndeliveredFileTransfers()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 772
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

    .line 773
    .local v0, "uri":Lcom/sec/ims/util/ImsUri;
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 774
    .local v1, "uris":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 775
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/im/ChatData$ChatType;->ONE_TO_ONE_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    const-string v4, ""

    invoke-virtual {v2, v1, v3, v4}, Lcom/sec/internal/ims/im/ImCache;->getImSessionByParticipants(Ljava/util/Set;Lcom/sec/internal/ims/im/ChatData$ChatType;Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v2

    .line 777
    .local v2, "session":Lcom/sec/internal/ims/im/ImSession;
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 778
    .local v3, "msgIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-nez v2, :cond_0

    .line 779
    return-object v3

    .line 781
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v4

    .line 782
    .local v4, "cache":Lcom/sec/internal/ims/im/ImCache;
    const-string v5, "_id"

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v5

    .line 785
    .local v5, "projection":[Ljava/lang/String;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "chat_id = \'"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\' and"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "notification_status"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v8, Lcom/sec/internal/ims/im/NotificationStatus;->NONE:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 787
    invoke-virtual {v8}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " and "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "direction"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v7, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    .line 788
    invoke-virtual {v7}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "is_filetransfer"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " = 1"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 789
    .local v6, "selection":Ljava/lang/String;
    const/4 v7, 0x0

    invoke-virtual {v4, v5, v6, v7, v7}, Lcom/sec/internal/ims/im/ImCache;->queryMessages([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8

    .line 790
    .local v8, "cursor":Landroid/database/Cursor;
    if-eqz v8, :cond_1

    .line 791
    :goto_0
    :try_start_0
    invoke-interface {v8}, Landroid/database/Cursor;->moveToNext()Z

    move-result v9

    if-eqz v9, :cond_1

    .line 792
    const/4 v9, 0x0

    invoke-interface {v8, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v3, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 789
    :catchall_0
    move-exception v7

    .end local v0    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v1    # "uris":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    .end local v2    # "session":Lcom/sec/internal/ims/im/ImSession;
    .end local v3    # "msgIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v4    # "cache":Lcom/sec/internal/ims/im/ImCache;
    .end local v5    # "projection":[Ljava/lang/String;
    .end local v6    # "selection":Ljava/lang/String;
    .end local v8    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;
    .end local p1    # "contact":Lcom/gsma/services/rcs/contact/ContactId;
    :try_start_1
    throw v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 795
    .restart local v0    # "uri":Lcom/sec/ims/util/ImsUri;
    .restart local v1    # "uris":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    .restart local v2    # "session":Lcom/sec/internal/ims/im/ImSession;
    .restart local v3    # "msgIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v4    # "cache":Lcom/sec/internal/ims/im/ImCache;
    .restart local v5    # "projection":[Ljava/lang/String;
    .restart local v6    # "selection":Ljava/lang/String;
    .restart local v8    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;
    .restart local p1    # "contact":Lcom/gsma/services/rcs/contact/ContactId;
    :catchall_1
    move-exception v9

    invoke-static {v7, v8}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v9

    :cond_1
    if-eqz v8, :cond_2

    invoke-static {v7, v8}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 796
    .end local v8    # "cursor":Landroid/database/Cursor;
    :cond_2
    return-object v3
.end method

.method public handleContentTransfered(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 9
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 920
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleContentTransfered id:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 921
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getChatId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->getImSessionByChatId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 922
    .local v0, "uriString":Ljava/lang/String;
    new-instance v1, Lcom/gsma/services/rcs/contact/ContactId;

    invoke-static {v0}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/gsma/services/rcs/contact/ContactId;-><init>(Ljava/lang/String;)V

    .line 923
    .local v1, "contact":Lcom/gsma/services/rcs/contact/ContactId;
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v2

    .line 924
    .local v2, "cache":Lcom/sec/internal/ims/im/ImCache;
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getChatId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/ImCache;->getImSession(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v3

    .line 925
    .local v3, "session":Lcom/sec/internal/ims/im/ImSession;
    if-nez v3, :cond_0

    .line 926
    sget-object v4, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "cannot get ImSession from chatId : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getChatId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 927
    return-void

    .line 929
    :cond_0
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 930
    iget-object v4, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mGroupFileTransferBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/GroupFileTransferBroadcaster;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getChatId()Ljava/lang/String;

    move-result-object v5

    .line 931
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;->TRANSFERRED:Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;

    sget-object v8, Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;

    .line 930
    invoke-virtual {v4, v5, v6, v7, v8}, Lcom/sec/internal/tapi/service/broadcaster/GroupFileTransferBroadcaster;->broadcastTransferStateChanged(Ljava/lang/String;Ljava/lang/String;Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;)V

    goto :goto_0

    .line 934
    :cond_1
    iget-object v4, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mOneToOneFileTransferBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/OneToOneFileTransferBroadcaster;

    .line 935
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;->TRANSFERRED:Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;

    sget-object v7, Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;

    .line 934
    invoke-virtual {v4, v1, v5, v6, v7}, Lcom/sec/internal/tapi/service/broadcaster/OneToOneFileTransferBroadcaster;->broadcastTransferStateChanged(Lcom/gsma/services/rcs/contact/ContactId;Ljava/lang/String;Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;)V

    .line 938
    :goto_0
    return-void
.end method

.method public handleMessageDeliveryStatus(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/NotificationStatus;)V
    .locals 12
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;
    .param p2, "status"    # Lcom/sec/internal/ims/im/NotificationStatus;

    .line 994
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getChatId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->getImSessionByChatId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 995
    .local v0, "uriString":Ljava/lang/String;
    new-instance v1, Lcom/gsma/services/rcs/contact/ContactId;

    invoke-static {v0}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/gsma/services/rcs/contact/ContactId;-><init>(Ljava/lang/String;)V

    .line 996
    .local v1, "contact":Lcom/gsma/services/rcs/contact/ContactId;
    sget-object v2, Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;->FAILED:Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;

    .line 997
    .local v2, "state":Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;
    sget-object v3, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    if-ne v3, p2, :cond_0

    .line 998
    sget-object v2, Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;->DELIVERED:Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;

    goto :goto_0

    .line 999
    :cond_0
    sget-object v3, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    if-ne v3, p2, :cond_1

    .line 1000
    sget-object v2, Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;->DISPLAYED:Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;

    .line 1002
    :cond_1
    :goto_0
    iget-object v9, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v9

    .line 1003
    :try_start_0
    sget-object v3, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "start : handleMessageDeliveryStatus()"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1004
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v3

    move-object v10, v3

    .line 1005
    .local v10, "cache":Lcom/sec/internal/ims/im/ImCache;
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getChatId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v3}, Lcom/sec/internal/ims/im/ImCache;->getImSession(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v3

    move-object v11, v3

    .line 1006
    .local v11, "session":Lcom/sec/internal/ims/im/ImSession;
    if-nez v11, :cond_2

    .line 1007
    sget-object v3, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "cannot get ImSession from chatId : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getChatId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1008
    monitor-exit v9

    return-void

    .line 1010
    :cond_2
    invoke-virtual {v11}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 1011
    iget-object v3, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mGroupFileTransferBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/GroupFileTransferBroadcaster;

    .line 1012
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getChatId()Ljava/lang/String;

    move-result-object v4

    .line 1013
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    sget-object v7, Lcom/gsma/services/rcs/groupdelivery/GroupDeliveryInfo$Status;->DELIVERED:Lcom/gsma/services/rcs/groupdelivery/GroupDeliveryInfo$Status;

    sget-object v8, Lcom/gsma/services/rcs/groupdelivery/GroupDeliveryInfo$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/groupdelivery/GroupDeliveryInfo$ReasonCode;

    .line 1011
    move-object v6, v1

    invoke-virtual/range {v3 .. v8}, Lcom/sec/internal/tapi/service/broadcaster/GroupFileTransferBroadcaster;->broadcastGroupDeliveryInfoStateChanged(Ljava/lang/String;Ljava/lang/String;Lcom/gsma/services/rcs/contact/ContactId;Lcom/gsma/services/rcs/groupdelivery/GroupDeliveryInfo$Status;Lcom/gsma/services/rcs/groupdelivery/GroupDeliveryInfo$ReasonCode;)V

    .line 1015
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getNotDisplayedCounter()I

    move-result v3

    if-nez v3, :cond_4

    .line 1016
    iget-object v3, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mGroupFileTransferBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/GroupFileTransferBroadcaster;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getChatId()Ljava/lang/String;

    move-result-object v4

    .line 1017
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;

    .line 1016
    invoke-virtual {v3, v4, v5, v2, v6}, Lcom/sec/internal/tapi/service/broadcaster/GroupFileTransferBroadcaster;->broadcastTransferStateChanged(Ljava/lang/String;Ljava/lang/String;Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;)V

    goto :goto_1

    .line 1020
    :cond_3
    iget-object v3, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mOneToOneFileTransferBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/OneToOneFileTransferBroadcaster;

    .line 1021
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;

    .line 1020
    invoke-virtual {v3, v1, v4, v2, v5}, Lcom/sec/internal/tapi/service/broadcaster/OneToOneFileTransferBroadcaster;->broadcastTransferStateChanged(Lcom/gsma/services/rcs/contact/ContactId;Ljava/lang/String;Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;)V

    .line 1024
    .end local v10    # "cache":Lcom/sec/internal/ims/im/ImCache;
    .end local v11    # "session":Lcom/sec/internal/ims/im/ImSession;
    :cond_4
    :goto_1
    monitor-exit v9

    .line 1025
    return-void

    .line 1024
    :catchall_0
    move-exception v3

    monitor-exit v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v3
.end method

.method public handleTransferReceived(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 9
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 944
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleTransferReceived id:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 945
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getChatId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->getImSessionByChatId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 946
    .local v0, "uriString":Ljava/lang/String;
    new-instance v1, Lcom/gsma/services/rcs/contact/ContactId;

    invoke-static {v0}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/gsma/services/rcs/contact/ContactId;-><init>(Ljava/lang/String;)V

    .line 947
    .local v1, "contact":Lcom/gsma/services/rcs/contact/ContactId;
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v2

    .line 948
    .local v2, "cache":Lcom/sec/internal/ims/im/ImCache;
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getChatId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/ImCache;->getImSession(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v3

    .line 949
    .local v3, "session":Lcom/sec/internal/ims/im/ImSession;
    if-nez v3, :cond_0

    .line 950
    sget-object v4, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "cannot get ImSession from chatId : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getChatId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 951
    return-void

    .line 953
    :cond_0
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 954
    iget-object v4, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mGroupFileTransferBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/GroupFileTransferBroadcaster;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getChatId()Ljava/lang/String;

    move-result-object v5

    .line 955
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;->INVITED:Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;

    sget-object v8, Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;

    .line 954
    invoke-virtual {v4, v5, v6, v7, v8}, Lcom/sec/internal/tapi/service/broadcaster/GroupFileTransferBroadcaster;->broadcastTransferStateChanged(Ljava/lang/String;Ljava/lang/String;Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;)V

    .line 957
    iget-object v4, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mGroupFileTransferBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/GroupFileTransferBroadcaster;

    .line 958
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v5

    .line 957
    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/sec/internal/tapi/service/broadcaster/GroupFileTransferBroadcaster;->broadcastFileTransferInvitation(Ljava/lang/String;)V

    goto :goto_0

    .line 960
    :cond_1
    iget-object v4, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mOneToOneFileTransferBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/OneToOneFileTransferBroadcaster;

    .line 961
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;->INVITED:Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;

    sget-object v7, Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;

    .line 960
    invoke-virtual {v4, v1, v5, v6, v7}, Lcom/sec/internal/tapi/service/broadcaster/OneToOneFileTransferBroadcaster;->broadcastTransferStateChanged(Lcom/gsma/services/rcs/contact/ContactId;Ljava/lang/String;Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;)V

    .line 963
    iget-object v4, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mOneToOneFileTransferBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/OneToOneFileTransferBroadcaster;

    .line 964
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v5

    .line 963
    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/sec/internal/tapi/service/broadcaster/OneToOneFileTransferBroadcaster;->broadcastFileTransferInvitation(Ljava/lang/String;)V

    .line 966
    :goto_0
    return-void
.end method

.method public handleTransferState(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 13
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 822
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleTransferState"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 823
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getCancelReason()Lcom/sec/internal/ims/im/CancelReason;

    move-result-object v0

    .line 824
    .local v0, "cancel":Lcom/sec/internal/ims/im/CancelReason;
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getRejectReason()Lcom/sec/internal/ims/im/FtRejectReason;

    move-result-object v1

    .line 825
    .local v1, "reject":Lcom/sec/internal/ims/im/FtRejectReason;
    sget-object v2, Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;

    .line 826
    .local v2, "reasonCode":Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getStateId()I

    move-result v3

    .line 827
    .local v3, "msgState":I
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v4

    .line 828
    .local v4, "direction":Lcom/sec/internal/ims/im/ImDirection;
    if-eqz v1, :cond_0

    .line 829
    invoke-static {v1}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->FtRejectReasonTranslator(Lcom/sec/internal/ims/im/FtRejectReason;)Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;

    move-result-object v2

    goto :goto_0

    .line 831
    :cond_0
    invoke-static {v0}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->FtCancelReasonTranslator(Lcom/sec/internal/ims/im/CancelReason;)Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;

    move-result-object v2

    .line 833
    :goto_0
    sget-object v5, Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;->FAILED:Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;

    .line 834
    .local v5, "state":Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;
    packed-switch v3, :pswitch_data_0

    goto :goto_1

    .line 861
    :pswitch_0
    sget-object v5, Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;->QUEUED:Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;

    .line 862
    goto :goto_1

    .line 857
    :pswitch_1
    sget-object v5, Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;->ABORTED:Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;

    .line 858
    goto :goto_1

    .line 848
    :pswitch_2
    sget-object v5, Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;->TRANSFERRED:Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;

    .line 849
    goto :goto_1

    .line 845
    :pswitch_3
    sget-object v5, Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;->STARTED:Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;

    .line 846
    goto :goto_1

    .line 851
    :pswitch_4
    sget-object v6, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v6, v4, :cond_2

    .line 852
    sget-object v5, Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;->ACCEPTING:Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;

    goto :goto_1

    .line 837
    :pswitch_5
    sget-object v6, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v6, v4, :cond_1

    .line 838
    sget-object v5, Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;->INVITED:Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;

    goto :goto_1

    .line 840
    :cond_1
    sget-object v5, Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;->INITIATING:Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;

    .line 842
    nop

    .line 866
    :cond_2
    :goto_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getChatId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->getImSessionByChatId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 867
    .local v6, "uriString":Ljava/lang/String;
    new-instance v7, Lcom/gsma/services/rcs/contact/ContactId;

    invoke-static {v6}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Lcom/gsma/services/rcs/contact/ContactId;-><init>(Ljava/lang/String;)V

    .line 868
    .local v7, "contact":Lcom/gsma/services/rcs/contact/ContactId;
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v8

    .line 869
    .local v8, "cache":Lcom/sec/internal/ims/im/ImCache;
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getChatId()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/im/ImCache;->getImSession(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v9

    .line 870
    .local v9, "session":Lcom/sec/internal/ims/im/ImSession;
    if-nez v9, :cond_3

    .line 871
    sget-object v10, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "cannot get ImSession from chatId : "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getChatId()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 872
    return-void

    .line 874
    :cond_3
    invoke-virtual {v9}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v10

    if-eqz v10, :cond_4

    .line 875
    iget-object v10, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mGroupFileTransferBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/GroupFileTransferBroadcaster;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getChatId()Ljava/lang/String;

    move-result-object v11

    .line 876
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v12

    invoke-static {v12}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v12

    .line 875
    invoke-virtual {v10, v11, v12, v5, v2}, Lcom/sec/internal/tapi/service/broadcaster/GroupFileTransferBroadcaster;->broadcastTransferStateChanged(Ljava/lang/String;Ljava/lang/String;Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;)V

    goto :goto_2

    .line 878
    :cond_4
    iget-object v10, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mOneToOneFileTransferBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/OneToOneFileTransferBroadcaster;

    .line 879
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v11

    invoke-static {v11}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11

    .line 878
    invoke-virtual {v10, v7, v11, v5, v2}, Lcom/sec/internal/tapi/service/broadcaster/OneToOneFileTransferBroadcaster;->broadcastTransferStateChanged(Lcom/gsma/services/rcs/contact/ContactId;Ljava/lang/String;Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;)V

    .line 882
    :goto_2
    iget-object v10, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mOneToOneFileTransferBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/OneToOneFileTransferBroadcaster;

    invoke-virtual {v10, v7}, Lcom/sec/internal/tapi/service/broadcaster/OneToOneFileTransferBroadcaster;->broadcastUndeliveredFileTransfer(Lcom/gsma/services/rcs/contact/ContactId;)V

    .line 884
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v10

    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->removeFileTransferingSession(Ljava/lang/String;)V

    .line 885
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_5
        :pswitch_1
        :pswitch_0
        :pswitch_3
    .end packed-switch
.end method

.method public handleTransferingProgress(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 17
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 891
    move-object/from16 v0, p0

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/FtMessage;->getTransferredBytes()J

    move-result-wide v13

    .line 892
    .local v13, "currentSize":J
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/FtMessage;->getFileSize()J

    move-result-wide v11

    .line 893
    .local v11, "totalSize":J
    sget-object v1, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleSharingProgress id:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "  currentSize: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " totalSize: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 896
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/FtMessage;->getChatId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->getImSessionByChatId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 897
    .local v15, "uriString":Ljava/lang/String;
    new-instance v9, Lcom/gsma/services/rcs/contact/ContactId;

    invoke-static {v15}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v9, v1}, Lcom/gsma/services/rcs/contact/ContactId;-><init>(Ljava/lang/String;)V

    .line 899
    .local v9, "contact":Lcom/gsma/services/rcs/contact/ContactId;
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v10

    .line 900
    .local v10, "cache":Lcom/sec/internal/ims/im/ImCache;
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/FtMessage;->getChatId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v10, v1}, Lcom/sec/internal/ims/im/ImCache;->getImSession(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v16

    .line 901
    .local v16, "session":Lcom/sec/internal/ims/im/ImSession;
    if-nez v16, :cond_0

    .line 902
    sget-object v1, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cannot get ImSession from chatId : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/FtMessage;->getChatId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 903
    return-void

    .line 905
    :cond_0
    invoke-virtual/range {v16 .. v16}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 906
    iget-object v1, v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mGroupFileTransferBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/GroupFileTransferBroadcaster;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/FtMessage;->getChatId()Ljava/lang/String;

    move-result-object v2

    .line 907
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    .line 906
    move-wide v4, v13

    move-wide v6, v11

    invoke-virtual/range {v1 .. v7}, Lcom/sec/internal/tapi/service/broadcaster/GroupFileTransferBroadcaster;->broadcastTransferprogress(Ljava/lang/String;Ljava/lang/String;JJ)V

    move-object v2, v10

    move-wide v3, v11

    move-wide v5, v13

    goto :goto_0

    .line 910
    :cond_1
    iget-object v8, v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mOneToOneFileTransferBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/OneToOneFileTransferBroadcaster;

    .line 911
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    .line 910
    move-object v2, v10

    .end local v10    # "cache":Lcom/sec/internal/ims/im/ImCache;
    .local v2, "cache":Lcom/sec/internal/ims/im/ImCache;
    move-object v10, v1

    move-wide v3, v11

    .end local v11    # "totalSize":J
    .local v3, "totalSize":J
    move-wide v11, v13

    move-wide v5, v13

    .end local v13    # "currentSize":J
    .local v5, "currentSize":J
    move-wide v13, v3

    invoke-virtual/range {v8 .. v14}, Lcom/sec/internal/tapi/service/broadcaster/OneToOneFileTransferBroadcaster;->broadcastTransferprogress(Lcom/gsma/services/rcs/contact/ContactId;Ljava/lang/String;JJ)V

    .line 914
    :goto_0
    return-void
.end method

.method public isAllowedToTransferFile(Lcom/gsma/services/rcs/contact/ContactId;)Z
    .locals 6
    .param p1, "contact"    # Lcom/gsma/services/rcs/contact/ContactId;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1271
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 1272
    return v0

    .line 1275
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v1

    .line 1277
    .local v1, "phoneId":I
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->NAME:Ljava/lang/String;

    .line 1278
    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 1280
    .local v2, "discoveryModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    invoke-virtual {p1}, Lcom/gsma/services/rcs/contact/ContactId;->toString()Ljava/lang/String;

    move-result-object v3

    sget v4, Lcom/sec/ims/options/Capabilities;->FEATURE_FT:I

    int-to-long v4, v4

    invoke-virtual {v2, v3, v4, v5, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilities(Ljava/lang/String;JI)Lcom/sec/ims/options/Capabilities;

    move-result-object v3

    .line 1282
    .local v3, "capx":Lcom/sec/ims/options/Capabilities;
    if-eqz v3, :cond_2

    sget v4, Lcom/sec/ims/options/Capabilities;->FEATURE_FT:I

    invoke-virtual {v3, v4}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_0

    .line 1285
    :cond_1
    const/4 v0, 0x1

    return v0

    .line 1283
    :cond_2
    :goto_0
    return v0
.end method

.method public isAllowedTotransferFile(Lcom/gsma/services/rcs/contact/ContactId;)Z
    .locals 3
    .param p1, "contact"    # Lcom/gsma/services/rcs/contact/ContactId;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 487
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : isAllowedTotransferFile()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 489
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->NAME:Ljava/lang/String;

    .line 490
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 491
    .local v0, "discoveryModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    invoke-virtual {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getOwnCapabilities()Lcom/sec/ims/options/Capabilities;

    move-result-object v1

    .line 492
    .local v1, "capx":Lcom/sec/ims/options/Capabilities;
    if-eqz v1, :cond_1

    sget v2, Lcom/sec/ims/options/Capabilities;->FEATURE_FT:I

    invoke-virtual {v1, v2}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 495
    :cond_0
    const/4 v2, 0x1

    return v2

    .line 493
    :cond_1
    :goto_0
    const/4 v2, 0x0

    return v2
.end method

.method public isFileTransferAutoAccepted()Z
    .locals 2

    .line 1258
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImModule;->getImConfig()Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v0

    .line 1259
    .local v0, "config":Lcom/sec/internal/ims/im/ImConfig;
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImConfig;->isFtAutAccept()Z

    move-result v1

    return v1
.end method

.method public isFtAutoAcceptedModeChangeable()Z
    .locals 2

    .line 1243
    invoke-static {}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->getInstance()Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    move-result-object v0

    .line 1244
    .local v0, "rcsSetting":Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;
    if-eqz v0, :cond_0

    .line 1245
    nop

    .line 1246
    const-string v1, "AutoAcceptFtChangeable"

    invoke-virtual {v0, v1}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->readParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1245
    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v1

    return v1

    .line 1248
    :cond_0
    const/4 v1, 0x0

    return v1
.end method

.method public isServiceRegistered()Z
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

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
    if-ge v5, v4, :cond_3

    aget-object v6, v3, v5

    .line 165
    .local v6, "reg":Lcom/sec/ims/ImsRegistration;
    const-string v7, "ft"

    invoke-virtual {v6, v7}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_2

    .line 166
    const-string v7, "ft_http"

    invoke-virtual {v6, v7}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    goto :goto_1

    .line 164
    .end local v6    # "reg":Lcom/sec/ims/ImsRegistration;
    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 167
    .restart local v6    # "reg":Lcom/sec/ims/ImsRegistration;
    :cond_2
    :goto_1
    const/4 v2, 0x1

    return v2

    .line 171
    .end local v6    # "reg":Lcom/sec/ims/ImsRegistration;
    :cond_3
    return v2
.end method

.method public markFileTransferAsRead(Ljava/lang/String;)V
    .locals 8
    .param p1, "transferId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 523
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : markFileTransferAsRead()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 524
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImCache;->getFtMessage(I)Lcom/sec/internal/ims/im/FtMessage;

    move-result-object v0

    .line 525
    .local v0, "message":Lcom/sec/internal/ims/im/FtMessage;
    if-nez v0, :cond_0

    .line 526
    return-void

    .line 528
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 529
    .local v1, "msgIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 530
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMessage;->getChatId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Lcom/sec/internal/ims/im/ImModule;->readMessages(Ljava/lang/String;Ljava/util/List;)V

    .line 532
    sget-object v2, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/im/FtMessage;->updateNotificationStatus(Lcom/sec/internal/ims/im/NotificationStatus;)V

    .line 533
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMessage;->getChatId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->getImSessionByChatId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 534
    .local v2, "uriString":Ljava/lang/String;
    invoke-static {v2}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 535
    .local v3, "phoneNum":Ljava/lang/String;
    new-instance v4, Lcom/gsma/services/rcs/contact/ContactId;

    invoke-direct {v4, v3}, Lcom/gsma/services/rcs/contact/ContactId;-><init>(Ljava/lang/String;)V

    .line 536
    .local v4, "contactId":Lcom/gsma/services/rcs/contact/ContactId;
    iget-object v5, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mOneToOneFileTransferBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/OneToOneFileTransferBroadcaster;

    sget-object v6, Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;->DISPLAYED:Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;

    sget-object v7, Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;

    invoke-virtual {v5, v4, p1, v6, v7}, Lcom/sec/internal/tapi/service/broadcaster/OneToOneFileTransferBroadcaster;->broadcastTransferStateChanged(Lcom/gsma/services/rcs/contact/ContactId;Ljava/lang/String;Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;)V

    .line 538
    return-void
.end method

.method public markUndeliveredFileTransfersAsProcessed(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 806
    .local p1, "transferIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : markUndeliveredFileTransfersAsProcessed()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 807
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v0

    .line 808
    .local v0, "cache":Lcom/sec/internal/ims/im/ImCache;
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 809
    .local v2, "msgId":Ljava/lang/String;
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/im/ImCache;->getImMessage(I)Lcom/sec/internal/ims/im/ImMessage;

    move-result-object v3

    .line 810
    .local v3, "message":Lcom/sec/internal/ims/im/ImMessage;
    if-nez v3, :cond_0

    .line 811
    goto :goto_0

    .line 813
    :cond_0
    sget-object v4, Lcom/sec/internal/ims/im/MessageBase$Status;->SENT:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/ImMessage;->updateStatus(Lcom/sec/internal/ims/im/MessageBase$Status;)V

    .line 814
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/im/ImCache;->removeFromPendingList(I)V

    .line 815
    .end local v2    # "msgId":Ljava/lang/String;
    .end local v3    # "message":Lcom/sec/internal/ims/im/ImMessage;
    goto :goto_0

    .line 816
    :cond_1
    return-void
.end method

.method public notifyChangeForDelete()V
    .locals 3

    .line 544
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/gsma/services/rcs/filetransfer/FileTransferLog;->CONTENT_URI:Landroid/net/Uri;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 545
    return-void
.end method

.method public notifyRegistrationEvent(ZLcom/gsma/services/rcs/RcsServiceRegistration$ReasonCode;)V
    .locals 4
    .param p1, "registered"    # Z
    .param p2, "code"    # Lcom/gsma/services/rcs/RcsServiceRegistration$ReasonCode;

    .line 418
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : notifyRegistrationEvent()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 419
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 420
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mServiceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 421
    .local v1, "N":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v1, :cond_1

    .line 423
    if-eqz p1, :cond_0

    .line 424
    :try_start_1
    iget-object v3, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mServiceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v3, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;

    invoke-interface {v3}, Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;->onServiceRegistered()V

    goto :goto_1

    .line 426
    :cond_0
    iget-object v3, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mServiceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v3, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;

    invoke-interface {v3, p2}, Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;->onServiceUnregistered(Lcom/gsma/services/rcs/RcsServiceRegistration$ReasonCode;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 430
    :goto_1
    goto :goto_2

    .line 428
    :catch_0
    move-exception v3

    .line 429
    .local v3, "e":Landroid/os/RemoteException;
    :try_start_2
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 421
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 432
    .end local v2    # "i":I
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mServiceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 433
    .end local v1    # "N":I
    monitor-exit v0

    .line 434
    return-void

    .line 433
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

    .line 1106
    return-void
.end method

.method public onFileResizingNeeded(Lcom/sec/internal/ims/im/FtMessage;J)V
    .locals 0
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;
    .param p2, "resizeLimit"    # J

    .line 1101
    return-void
.end method

.method public onFileTransferAttached(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 0
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 1059
    return-void
.end method

.method public onFileTransferCreated(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 8
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 1032
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onFileTransferCreated() id:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1033
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mIFtSessions:Ljava/util/Hashtable;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1034
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/im/ImModule;->sendFile(J)V

    .line 1036
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v0

    .line 1037
    .local v0, "cache":Lcom/sec/internal/ims/im/ImCache;
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getChatId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImCache;->getImSession(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v1

    .line 1038
    .local v1, "session":Lcom/sec/internal/ims/im/ImSession;
    if-nez v1, :cond_0

    .line 1039
    sget-object v2, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "cannot get ImSession from chatId : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getChatId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1040
    return-void

    .line 1042
    :cond_0
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1043
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mGroupFileTransferBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/GroupFileTransferBroadcaster;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getChatId()Ljava/lang/String;

    move-result-object v3

    .line 1044
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;->STARTED:Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;

    sget-object v6, Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;

    .line 1043
    invoke-virtual {v2, v3, v4, v5, v6}, Lcom/sec/internal/tapi/service/broadcaster/GroupFileTransferBroadcaster;->broadcastTransferStateChanged(Ljava/lang/String;Ljava/lang/String;Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;)V

    goto :goto_0

    .line 1047
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getChatId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->getImSessionByChatId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1048
    .local v2, "uriString":Ljava/lang/String;
    new-instance v3, Lcom/gsma/services/rcs/contact/ContactId;

    invoke-static {v2}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/gsma/services/rcs/contact/ContactId;-><init>(Ljava/lang/String;)V

    .line 1049
    .local v3, "contact":Lcom/gsma/services/rcs/contact/ContactId;
    iget-object v4, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mOneToOneFileTransferBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/OneToOneFileTransferBroadcaster;

    .line 1050
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;->STARTED:Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;

    sget-object v7, Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;

    .line 1049
    invoke-virtual {v4, v3, v5, v6, v7}, Lcom/sec/internal/tapi/service/broadcaster/OneToOneFileTransferBroadcaster;->broadcastTransferStateChanged(Lcom/gsma/services/rcs/contact/ContactId;Ljava/lang/String;Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;)V

    .line 1054
    .end local v0    # "cache":Lcom/sec/internal/ims/im/ImCache;
    .end local v1    # "session":Lcom/sec/internal/ims/im/ImSession;
    .end local v2    # "uriString":Ljava/lang/String;
    .end local v3    # "contact":Lcom/gsma/services/rcs/contact/ContactId;
    :cond_2
    :goto_0
    return-void
.end method

.method public onFileTransferReceived(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 2
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 1063
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : receiveFileTransferingInvitation()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1065
    new-instance v0, Lcom/sec/internal/tapi/service/api/OneToOneFileTransferImpl;

    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-direct {v0, p1, v1}, Lcom/sec/internal/tapi/service/api/OneToOneFileTransferImpl;-><init>(Lcom/sec/internal/ims/im/FtMessage;Lcom/sec/internal/ims/im/ImModule;)V

    .line 1067
    .local v0, "oneToOneFileTransfer":Lcom/sec/internal/tapi/service/api/OneToOneFileTransferImpl;
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->addFileTransferingSession(Ljava/lang/String;Lcom/sec/internal/tapi/service/api/OneToOneFileTransferImpl;)V

    .line 1069
    invoke-virtual {p0, p1}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->handleTransferReceived(Lcom/sec/internal/ims/im/FtMessage;)V

    .line 1070
    return-void
.end method

.method public onImdnNotificationReceived(Lcom/sec/internal/ims/im/FtMessage;Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/NotificationStatus;Z)V
    .locals 1
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;
    .param p2, "remoteUri"    # Lcom/sec/ims/util/ImsUri;
    .param p3, "status"    # Lcom/sec/internal/ims/im/NotificationStatus;
    .param p4, "isGroupChat"    # Z

    .line 1095
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getNotificationStatus()Lcom/sec/internal/ims/im/NotificationStatus;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->handleMessageDeliveryStatus(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/NotificationStatus;)V

    .line 1096
    return-void
.end method

.method public onMessageSendingFailed(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;Lcom/sec/internal/ims/im/event/Result;)V
    .locals 0
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;
    .param p2, "strategyResponse"    # Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    .param p3, "result"    # Lcom/sec/internal/ims/im/event/Result;

    .line 1111
    return-void
.end method

.method public onTransferCanceled(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 0
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 1089
    invoke-virtual {p0, p1}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->handleTransferState(Lcom/sec/internal/ims/im/FtMessage;)V

    .line 1090
    return-void
.end method

.method public onTransferCompleted(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 0
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 1084
    invoke-virtual {p0, p1}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->handleContentTransfered(Lcom/sec/internal/ims/im/FtMessage;)V

    .line 1085
    return-void
.end method

.method public onTransferProgressReceived(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 0
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 1074
    invoke-virtual {p0, p1}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->handleTransferingProgress(Lcom/sec/internal/ims/im/FtMessage;)V

    .line 1075
    return-void
.end method

.method public onTransferStarted(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 0
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 1080
    return-void
.end method

.method public removeEventListener(Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;)V
    .locals 3
    .param p1, "listener"    # Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 193
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 194
    :try_start_0
    sget-object v1, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "start : removeServiceRegistrationListener()"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mServiceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    .line 196
    monitor-exit v0

    .line 197
    return-void

    .line 196
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public removeFileTransferingSessions(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 403
    .local p1, "sessionIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "removeFileTransferingSessions : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 404
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 405
    .local v1, "sessionId":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mIFtSessions:Ljava/util/Hashtable;

    invoke-virtual {v2, v1}, Ljava/util/Hashtable;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 406
    .end local v1    # "sessionId":Ljava/lang/String;
    goto :goto_0

    .line 407
    :cond_0
    return-void
.end method

.method public removeGroupFileTransferListener(Lcom/gsma/services/rcs/filetransfer/IGroupFileTransferListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/gsma/services/rcs/filetransfer/IGroupFileTransferListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 366
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : removeGroupFileTransferListener()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 367
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 368
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mGroupFileTransferBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/GroupFileTransferBroadcaster;

    invoke-virtual {v1, p1}, Lcom/sec/internal/tapi/service/broadcaster/GroupFileTransferBroadcaster;->removeGroupFileTransferListener(Lcom/gsma/services/rcs/filetransfer/IGroupFileTransferListener;)V

    .line 369
    monitor-exit v0

    .line 370
    return-void

    .line 369
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public removeOneToOneFileTransferListener(Lcom/gsma/services/rcs/filetransfer/IOneToOneFileTransferListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/gsma/services/rcs/filetransfer/IOneToOneFileTransferListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 336
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : removeOneToOneFileTransferListener()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 337
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 338
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mOneToOneFileTransferBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/OneToOneFileTransferBroadcaster;

    invoke-virtual {v1, p1}, Lcom/sec/internal/tapi/service/broadcaster/OneToOneFileTransferBroadcaster;->removeOneToOneFileTransferListener(Lcom/gsma/services/rcs/filetransfer/IOneToOneFileTransferListener;)V

    .line 339
    monitor-exit v0

    .line 340
    return-void

    .line 339
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public setAutoAccept(Z)V
    .locals 2
    .param p1, "enable"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 719
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : setAutoAccept()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 720
    invoke-virtual {p0}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->isFtAutoAcceptedModeChangeable()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 723
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImModule;->setAutoAcceptFt(I)V

    .line 724
    return-void

    .line 721
    :cond_0
    new-instance v0, Lcom/sec/internal/tapi/service/api/ServerApiException;

    const-string v1, "Auto accept mode is not changeable"

    invoke-direct {v0, v1}, Lcom/sec/internal/tapi/service/api/ServerApiException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setAutoAcceptInRoaming(Z)V
    .locals 2
    .param p1, "enable"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 738
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : setAutoAcceptInRoaming()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 739
    invoke-virtual {p0}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->isFtAutoAcceptedModeChangeable()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 742
    invoke-virtual {p0}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->isFileTransferAutoAccepted()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 745
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImModule;->setAutoAcceptFt(I)V

    .line 746
    return-void

    .line 743
    :cond_0
    new-instance v0, Lcom/sec/internal/tapi/service/api/ServerApiException;

    const-string v1, "Auto accept mode in normal conditions must be enabled"

    invoke-direct {v0, v1}, Lcom/sec/internal/tapi/service/api/ServerApiException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 740
    :cond_1
    new-instance v0, Lcom/sec/internal/tapi/service/api/ServerApiException;

    const-string v1, "Auto accept mode is not changeable"

    invoke-direct {v0, v1}, Lcom/sec/internal/tapi/service/api/ServerApiException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setImageResizeOption(I)V
    .locals 3
    .param p1, "option"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 756
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : setImageResizeOption()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 757
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 758
    .local v0, "data":Landroid/content/ContentValues;
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "ImageResizeOption"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 759
    sget-object v1, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/config/ConfigProvider;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v1, v2, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    .line 760
    return-void
.end method

.method public transferAudioMessage(Lcom/gsma/services/rcs/contact/ContactId;Landroid/net/Uri;)Lcom/gsma/services/rcs/filetransfer/IFileTransfer;
    .locals 19
    .param p1, "contact"    # Lcom/gsma/services/rcs/contact/ContactId;
    .param p2, "file"    # Landroid/net/Uri;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1291
    move-object/from16 v1, p0

    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "transferAudioMessage()"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1292
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "tel:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/gsma/services/rcs/contact/ContactId;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1293
    .local v2, "telUri":Ljava/lang/String;
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mContext:Landroid/content/Context;

    move-object/from16 v3, p2

    invoke-static {v0, v3}, Lcom/sec/internal/tapi/service/utils/FileUtils;->getFilePathFromUri(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v15

    .line 1294
    .local v15, "fileName":Ljava/lang/String;
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "fileName = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1295
    iget-object v4, v1, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-static {v2}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v7

    sget-object v0, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    sget-object v5, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 1296
    invoke-static {v0, v5}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v8

    sget-object v17, Lcom/sec/internal/ims/im/FileDisposition;->ATTACH:Lcom/sec/internal/ims/im/FileDisposition;

    .line 1295
    const/4 v5, 0x0

    const/4 v9, 0x0

    const-string v10, "application/audio-message"

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v0, 0x0

    const/16 v16, 0x0

    move-object v6, v15

    move-object/from16 v18, v15

    .end local v15    # "fileName":Ljava/lang/String;
    .local v18, "fileName":Ljava/lang/String;
    move v15, v0

    invoke-virtual/range {v4 .. v17}, Lcom/sec/internal/ims/im/ImModule;->attachFileToSingleChat(ILjava/lang/String;Lcom/sec/ims/util/ImsUri;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;ZZLjava/lang/String;Lcom/sec/internal/ims/im/FileDisposition;)Ljava/util/concurrent/Future;

    move-result-object v4

    .line 1299
    .local v4, "msg":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Lcom/sec/internal/ims/im/FtMessage;>;"
    const/4 v5, 0x0

    .line 1301
    .local v5, "messageId":Ljava/lang/String;
    :try_start_0
    invoke-interface {v4}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/FtMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v5, v0

    .line 1306
    :goto_0
    goto :goto_1

    .line 1304
    :catch_0
    move-exception v0

    .line 1305
    .local v0, "e":Ljava/util/concurrent/ExecutionException;
    invoke-virtual {v0}, Ljava/util/concurrent/ExecutionException;->printStackTrace()V

    goto :goto_1

    .line 1302
    .end local v0    # "e":Ljava/util/concurrent/ExecutionException;
    :catch_1
    move-exception v0

    .line 1303
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .end local v0    # "e":Ljava/lang/InterruptedException;
    goto :goto_0

    .line 1307
    :goto_1
    if-nez v5, :cond_0

    .line 1308
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v6, "attachFileToSingleChat failed, return null!"

    invoke-static {v0, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1309
    const/4 v0, 0x0

    return-object v0

    .line 1311
    :cond_0
    new-instance v0, Lcom/sec/internal/tapi/service/api/OneToOneFileTransferImpl;

    iget-object v6, v1, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-direct {v0, v5, v6}, Lcom/sec/internal/tapi/service/api/OneToOneFileTransferImpl;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/im/ImModule;)V

    .line 1313
    .local v0, "transferImpl":Lcom/sec/internal/tapi/service/api/OneToOneFileTransferImpl;
    invoke-static {v5, v0}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->addFileTransferingSession(Ljava/lang/String;Lcom/sec/internal/tapi/service/api/OneToOneFileTransferImpl;)V

    .line 1314
    return-object v0
.end method

.method public transferFile(Lcom/gsma/services/rcs/contact/ContactId;Landroid/net/Uri;Lcom/gsma/services/rcs/filetransfer/FileTransfer$Disposition;Z)Lcom/gsma/services/rcs/filetransfer/IFileTransfer;
    .locals 21
    .param p1, "contact"    # Lcom/gsma/services/rcs/contact/ContactId;
    .param p2, "file"    # Landroid/net/Uri;
    .param p3, "disposition"    # Lcom/gsma/services/rcs/filetransfer/FileTransfer$Disposition;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "attachFileIcon"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 284
    move-object/from16 v1, p0

    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "transferFile()"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 285
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "tel:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/gsma/services/rcs/contact/ContactId;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 286
    .local v2, "telUri":Ljava/lang/String;
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mContext:Landroid/content/Context;

    move-object/from16 v3, p2

    invoke-static {v0, v3}, Lcom/sec/internal/tapi/service/utils/FileUtils;->getFilePathFromUri(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v15

    .line 287
    .local v15, "fileName":Ljava/lang/String;
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "fileName = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 289
    const/16 v18, 0x0

    :try_start_0
    iget-object v4, v1, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    const/4 v5, 0x0

    invoke-static {v2}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v7

    sget-object v0, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    sget-object v6, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 290
    invoke-static {v0, v6}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v8

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v0, 0x0

    const/16 v16, 0x0

    .line 292
    sget-object v6, Lcom/gsma/services/rcs/filetransfer/FileTransfer$Disposition;->RENDER:Lcom/gsma/services/rcs/filetransfer/FileTransfer$Disposition;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_4

    move-object/from16 v14, p3

    if-ne v14, v6, :cond_0

    :try_start_1
    sget-object v6, Lcom/sec/internal/ims/im/FileDisposition;->RENDER:Lcom/sec/internal/ims/im/FileDisposition;
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 305
    :catch_0
    move-exception v0

    move-object/from16 v20, v15

    goto :goto_1

    .line 303
    :catch_1
    move-exception v0

    move-object/from16 v20, v15

    goto :goto_2

    .line 292
    :cond_0
    :try_start_2
    sget-object v6, Lcom/sec/internal/ims/im/FileDisposition;->ATTACH:Lcom/sec/internal/ims/im/FileDisposition;
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_5
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_2 .. :try_end_2} :catch_4

    :goto_0
    move-object/from16 v19, v6

    .line 289
    move-object v6, v15

    const/4 v14, 0x0

    move-object/from16 v20, v15

    .end local v15    # "fileName":Ljava/lang/String;
    .local v20, "fileName":Ljava/lang/String;
    move v15, v0

    move-object/from16 v17, v19

    :try_start_3
    invoke-virtual/range {v4 .. v17}, Lcom/sec/internal/ims/im/ImModule;->attachFileToSingleChat(ILjava/lang/String;Lcom/sec/ims/util/ImsUri;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;ZZLjava/lang/String;Lcom/sec/internal/ims/im/FileDisposition;)Ljava/util/concurrent/Future;

    move-result-object v0

    .line 292
    invoke-interface {v0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/FtMessage;

    .line 294
    .local v0, "ftMessage":Lcom/sec/internal/ims/im/FtMessage;
    if-nez v0, :cond_1

    .line 295
    sget-object v4, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v5, "attachFileToSingleChat failed, return null!"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 296
    return-object v18

    .line 299
    :cond_1
    new-instance v4, Lcom/sec/internal/tapi/service/api/OneToOneFileTransferImpl;

    iget-object v5, v1, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-direct {v4, v0, v5}, Lcom/sec/internal/tapi/service/api/OneToOneFileTransferImpl;-><init>(Lcom/sec/internal/ims/im/FtMessage;Lcom/sec/internal/ims/im/ImModule;)V

    .line 301
    .local v4, "transferImpl":Lcom/sec/internal/tapi/service/api/OneToOneFileTransferImpl;
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v4}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->addFileTransferingSession(Ljava/lang/String;Lcom/sec/internal/tapi/service/api/OneToOneFileTransferImpl;)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_3 .. :try_end_3} :catch_2

    .line 302
    return-object v4

    .line 305
    .end local v0    # "ftMessage":Lcom/sec/internal/ims/im/FtMessage;
    .end local v4    # "transferImpl":Lcom/sec/internal/tapi/service/api/OneToOneFileTransferImpl;
    :catch_2
    move-exception v0

    goto :goto_1

    .line 303
    :catch_3
    move-exception v0

    goto :goto_2

    .line 305
    .end local v20    # "fileName":Ljava/lang/String;
    .restart local v15    # "fileName":Ljava/lang/String;
    :catch_4
    move-exception v0

    move-object/from16 v20, v15

    .line 306
    .end local v15    # "fileName":Ljava/lang/String;
    .local v0, "e":Ljava/util/concurrent/ExecutionException;
    .restart local v20    # "fileName":Ljava/lang/String;
    :goto_1
    invoke-virtual {v0}, Ljava/util/concurrent/ExecutionException;->printStackTrace()V

    goto :goto_3

    .line 303
    .end local v0    # "e":Ljava/util/concurrent/ExecutionException;
    .end local v20    # "fileName":Ljava/lang/String;
    .restart local v15    # "fileName":Ljava/lang/String;
    :catch_5
    move-exception v0

    move-object/from16 v20, v15

    .line 304
    .end local v15    # "fileName":Ljava/lang/String;
    .local v0, "e":Ljava/lang/InterruptedException;
    .restart local v20    # "fileName":Ljava/lang/String;
    :goto_2
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 307
    .end local v0    # "e":Ljava/lang/InterruptedException;
    nop

    .line 309
    :goto_3
    return-object v18
.end method

.method public transferFileToGroupChat(Ljava/lang/String;Landroid/net/Uri;Lcom/gsma/services/rcs/filetransfer/FileTransfer$Disposition;Z)Lcom/gsma/services/rcs/filetransfer/IFileTransfer;
    .locals 17
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "file"    # Landroid/net/Uri;
    .param p3, "disposition"    # Lcom/gsma/services/rcs/filetransfer/FileTransfer$Disposition;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "attachFileIcon"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 453
    move-object/from16 v1, p0

    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "start : transferFileToGroupChat()"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 454
    invoke-virtual/range {p0 .. p1}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->canTransferFileToGroupChat(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_0

    .line 455
    return-object v2

    .line 457
    :cond_0
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mContext:Landroid/content/Context;

    move-object/from16 v3, p2

    invoke-static {v0, v3}, Lcom/sec/internal/tapi/service/utils/FileUtils;->getFilePathFromUri(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v15

    .line 458
    .local v15, "fileName":Ljava/lang/String;
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "fileName = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 460
    :try_start_0
    iget-object v4, v1, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    sget-object v0, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    sget-object v5, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 461
    invoke-static {v0, v5}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    .line 463
    sget-object v0, Lcom/gsma/services/rcs/filetransfer/FileTransfer$Disposition;->RENDER:Lcom/gsma/services/rcs/filetransfer/FileTransfer$Disposition;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_4

    move-object/from16 v6, p3

    if-ne v6, v0, :cond_1

    :try_start_1
    sget-object v0, Lcom/sec/internal/ims/im/FileDisposition;->RENDER:Lcom/sec/internal/ims/im/FileDisposition;
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 475
    :catch_0
    move-exception v0

    move-object/from16 v16, v15

    goto :goto_1

    .line 473
    :catch_1
    move-exception v0

    move-object/from16 v16, v15

    goto :goto_2

    .line 463
    :cond_1
    :try_start_2
    sget-object v0, Lcom/sec/internal/ims/im/FileDisposition;->ATTACH:Lcom/sec/internal/ims/im/FileDisposition;
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_5
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_2 .. :try_end_2} :catch_4

    .line 460
    :goto_0
    move-object/from16 v5, p1

    move-object v6, v15

    move-object/from16 v16, v15

    .end local v15    # "fileName":Ljava/lang/String;
    .local v16, "fileName":Ljava/lang/String;
    move-object v15, v0

    :try_start_3
    invoke-virtual/range {v4 .. v15}, Lcom/sec/internal/ims/im/ImModule;->attachFileToGroupChat(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;ZZZZLjava/lang/String;Lcom/sec/internal/ims/im/FileDisposition;)Ljava/util/concurrent/Future;

    move-result-object v0

    .line 463
    invoke-interface {v0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/FtMessage;

    .line 465
    .local v0, "ftMessage":Lcom/sec/internal/ims/im/FtMessage;
    if-nez v0, :cond_2

    .line 466
    sget-object v4, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v5, "attachFileToGroupChat failed, return null!"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 467
    return-object v2

    .line 469
    :cond_2
    new-instance v4, Lcom/sec/internal/tapi/service/api/OneToOneFileTransferImpl;

    iget-object v5, v1, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-direct {v4, v0, v5}, Lcom/sec/internal/tapi/service/api/OneToOneFileTransferImpl;-><init>(Lcom/sec/internal/ims/im/FtMessage;Lcom/sec/internal/ims/im/ImModule;)V

    .line 471
    .local v4, "transferImpl":Lcom/sec/internal/tapi/service/api/OneToOneFileTransferImpl;
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v4}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->addFileTransferingSession(Ljava/lang/String;Lcom/sec/internal/tapi/service/api/OneToOneFileTransferImpl;)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_3 .. :try_end_3} :catch_2

    .line 472
    return-object v4

    .line 475
    .end local v0    # "ftMessage":Lcom/sec/internal/ims/im/FtMessage;
    .end local v4    # "transferImpl":Lcom/sec/internal/tapi/service/api/OneToOneFileTransferImpl;
    :catch_2
    move-exception v0

    goto :goto_1

    .line 473
    :catch_3
    move-exception v0

    goto :goto_2

    .line 475
    .end local v16    # "fileName":Ljava/lang/String;
    .restart local v15    # "fileName":Ljava/lang/String;
    :catch_4
    move-exception v0

    move-object/from16 v16, v15

    .line 476
    .end local v15    # "fileName":Ljava/lang/String;
    .local v0, "e":Ljava/util/concurrent/ExecutionException;
    .restart local v16    # "fileName":Ljava/lang/String;
    :goto_1
    invoke-virtual {v0}, Ljava/util/concurrent/ExecutionException;->printStackTrace()V

    goto :goto_3

    .line 473
    .end local v0    # "e":Ljava/util/concurrent/ExecutionException;
    .end local v16    # "fileName":Ljava/lang/String;
    .restart local v15    # "fileName":Ljava/lang/String;
    :catch_5
    move-exception v0

    move-object/from16 v16, v15

    .line 474
    .end local v15    # "fileName":Ljava/lang/String;
    .local v0, "e":Ljava/lang/InterruptedException;
    .restart local v16    # "fileName":Ljava/lang/String;
    :goto_2
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 477
    .end local v0    # "e":Ljava/lang/InterruptedException;
    nop

    .line 479
    :goto_3
    return-object v2
.end method
