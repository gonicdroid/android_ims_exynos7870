.class public abstract Lcom/sec/internal/ims/im/FtMessage;
.super Lcom/sec/internal/ims/im/MessageBase;
.source "FtMessage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;,
        Lcom/sec/internal/ims/im/FtMessage$Builder;
    }
.end annotation


# static fields
.field public static final DEFAULT_PLAYING_LENGTH:I = 0x0

.field protected static final DEFAULT_TRANSFER_TIMEOUT:J = 0x493e0L

.field protected static final DEFAULT_WAKE_LOCK_TIMEOUT:J = 0x2710L

.field protected static final EVENT_ACCEPT_TRANSFER:I = 0x4

.field protected static final EVENT_ACCEPT_TRANSFER_DONE:I = 0x5

.field protected static final EVENT_ATTACH_FILE:I = 0x1

.field protected static final EVENT_ATTACH_FILE_ON_CREATE_THUMBNAIL:I = 0x13

.field protected static final EVENT_ATTACH_SLM_FILE:I = 0x10

.field protected static final EVENT_AUTOACCEPT_RESUMING:I = 0xf

.field protected static final EVENT_AUTO_RESUME_FILE_TIMER_TIMEOUT:I = 0x15

.field protected static final EVENT_CANCEL_TRANSFER:I = 0x8

.field protected static final EVENT_CANCEL_TRANSFER_DONE:I = 0x9

.field protected static final EVENT_DELAY_CANCEL_TRANSFER:I = 0x34

.field protected static final EVENT_HANDLE_FILE_RESIZE_RESPONSE:I = 0x14

.field protected static final EVENT_QUEUED_FILE:I = 0xe

.field protected static final EVENT_RECEIVE_TRANSFER:I = 0xa

.field protected static final EVENT_REJECT_TRANSFER:I = 0x6

.field protected static final EVENT_REJECT_TRANSFER_DONE:I = 0x7

.field protected static final EVENT_RETRY_SEND_FILE:I = 0x12

.field protected static final EVENT_SEND_DELIVERED_NOTIFICATION_DONE:I = 0xd

.field protected static final EVENT_SEND_FILE:I = 0xb

.field protected static final EVENT_SEND_FILE_DONE:I = 0x2

.field protected static final EVENT_SEND_FILE_REQUEST_TIMEOUT:I = 0x11

.field protected static final EVENT_SEND_FILE_SESSION_HANDLE:I = 0x16

.field protected static final EVENT_SEND_SLM_FILE_DONE:I = 0xc

.field protected static final EVENT_SET_UP_NETWORK_FAILURE_FOR_FT:I = 0x33

.field protected static final EVENT_SET_UP_NETWORK_SUCCESS_FOR_FT:I = 0x32

.field protected static final EVENT_TRANSFER_PROGRESS:I = 0x3

.field protected static final EVENT_TRANSFER_TIMER_TIMEOUT:I = 0x17

.field protected static final FILE_RENAME_HASHVALUE_LEN:I = 0x5

.field private static final FTHTTP_POOL_SIZE:I = 0x3

.field private static final KEEP_ALIVE:I = 0x1

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final MAXIMUM_POOL_SIZE:I = 0x3

.field protected static final MAX_FILE_NAME_LEN:I = 0x80

.field protected static final MAX_RETRY_COUNT:I = 0x3

.field protected static final SET_UP_NETWORK_TIMEOUT:I = 0x3a98

.field private static final sCancelReasonTranslator:Lcom/sec/internal/ims/util/MappingTranslator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sec/internal/ims/util/MappingTranslator<",
            "Lcom/sec/internal/ims/im/ImError;",
            "Lcom/sec/internal/ims/im/CancelReason;",
            ">;"
        }
    .end annotation
.end field

.field protected static final sFtHttpThreadPool:Ljava/util/concurrent/Executor;

.field private static final sPoolWorkQueue:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field protected static final sReceivedFilesDir:Ljava/lang/String;

.field private static final sThreadFactory:Ljava/util/concurrent/ThreadFactory;

.field protected static final sThumbnailDir:Ljava/lang/String;

.field protected static final sTidGenerator:Lcom/sec/internal/ims/im/TidGenerator;


# instance fields
.field protected FT_SIZE_MARGIN:J

.field protected MAX_SIZE_DOWNLOAD_THUMBNAIL:J

.field protected MAX_SIZE_THUMBNAIL:J

.field protected mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

.field protected mDeaccentedFilePath:Ljava/lang/String;

.field protected mErrorNotificationId:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;

.field protected mFileBrandedUrl:Ljava/lang/String;

.field protected mFileDataUrl:Ljava/lang/String;

.field protected mFileDisposition:Lcom/sec/internal/ims/im/FileDisposition;

.field protected mFileExpire:Ljava/lang/String;

.field protected mFileFingerPrint:Ljava/lang/String;

.field protected mFileName:Ljava/lang/String;

.field protected mFilePath:Ljava/lang/String;

.field protected mFileSize:J

.field protected mFileTransferId:Ljava/lang/String;

.field protected mFtCompleteCallback:Landroid/os/Message;

.field protected final mInReplyToContributionId:Ljava/lang/String;

.field protected mIsAutoDownload:Z

.field protected mIsBootup:Z

.field protected mIsConferenceUriChanged:Z

.field protected mIsGroupChat:Z

.field protected mIsNetworkConnected:Z

.field protected mIsNetworkRequested:Z

.field protected mIsResizable:Z

.field protected mIsResuming:Z

.field protected mListener:Lcom/sec/internal/ims/im/FtMessageListener;

.field private mNetworkStateCallback:Landroid/net/ConnectivityManager$NetworkCallback;

.field protected mPlayingLength:I

.field protected mRawHandle:Ljava/lang/Object;

.field protected mRejectReason:Lcom/sec/internal/ims/im/FtRejectReason;

.field protected mResumableOptionCode:I

.field protected mRetryCount:I

.field protected mStateId:I

.field protected mStateMachine:Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;

.field protected mThumbnailContentType:Ljava/lang/String;

.field protected mThumbnailPath:Ljava/lang/String;

.field protected mTimeDuration:I

.field protected mTransferredBytes:J

.field protected final mWakeLock:Landroid/os/PowerManager$WakeLock;


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .line 68
    const-class v0, Lcom/sec/internal/ims/im/FtMessage;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    .line 150
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-char v1, Ljava/io/File;->separatorChar:C

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, "Samsung Messages"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/im/FtMessage;->sReceivedFilesDir:Ljava/lang/String;

    .line 151
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-char v1, Ljava/io/File;->separatorChar:C

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ".thumbnail"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/im/FtMessage;->sThumbnailDir:Ljava/lang/String;

    .line 161
    new-instance v0, Lcom/sec/internal/ims/im/TidGenerator;

    invoke-direct {v0}, Lcom/sec/internal/ims/im/TidGenerator;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/im/FtMessage;->sTidGenerator:Lcom/sec/internal/ims/im/TidGenerator;

    .line 176
    new-instance v0, Lcom/sec/internal/ims/im/FtMessage$1;

    invoke-direct {v0}, Lcom/sec/internal/ims/im/FtMessage$1;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/im/FtMessage;->sThreadFactory:Ljava/util/concurrent/ThreadFactory;

    .line 184
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    const/16 v1, 0x80

    invoke-direct {v0, v1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    sput-object v0, Lcom/sec/internal/ims/im/FtMessage;->sPoolWorkQueue:Ljava/util/concurrent/BlockingQueue;

    .line 187
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v7, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    sget-object v8, Lcom/sec/internal/ims/im/FtMessage;->sPoolWorkQueue:Ljava/util/concurrent/BlockingQueue;

    sget-object v9, Lcom/sec/internal/ims/im/FtMessage;->sThreadFactory:Ljava/util/concurrent/ThreadFactory;

    const/4 v3, 0x3

    const/4 v4, 0x3

    const-wide/16 v5, 0x1

    move-object v2, v0

    invoke-direct/range {v2 .. v9}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    sput-object v0, Lcom/sec/internal/ims/im/FtMessage;->sFtHttpThreadPool:Ljava/util/concurrent/Executor;

    .line 315
    new-instance v0, Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->REMOTE_PARTY_CANCELED:Lcom/sec/internal/ims/im/ImError;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_REMOTE:Lcom/sec/internal/ims/im/CancelReason;

    .line 317
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->REMOTE_PARTY_REJECTED:Lcom/sec/internal/ims/im/ImError;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->REJECTED_BY_REMOTE:Lcom/sec/internal/ims/im/CancelReason;

    .line 318
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->REMOTE_PARTY_DECLINED:Lcom/sec/internal/ims/im/ImError;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->REJECTED_BY_REMOTE:Lcom/sec/internal/ims/im/CancelReason;

    .line 319
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->SESSION_TIMED_OUT:Lcom/sec/internal/ims/im/ImError;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->TIME_OUT:Lcom/sec/internal/ims/im/CancelReason;

    .line 320
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImError;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->UNKNOWN:Lcom/sec/internal/ims/im/CancelReason;

    .line 321
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->NETWORK_ERROR:Lcom/sec/internal/ims/im/ImError;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    .line 322
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->NORMAL_RELEASE:Lcom/sec/internal/ims/im/ImError;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    .line 323
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->SERVICE_UNAVAILABLE:Lcom/sec/internal/ims/im/ImError;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    .line 324
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->CONNECTION_RELEASED:Lcom/sec/internal/ims/im/ImError;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->CONNECTION_RELEASED:Lcom/sec/internal/ims/im/CancelReason;

    .line 325
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_NO_WARNING_HEADER:Lcom/sec/internal/ims/im/ImError;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->NOT_AUTHORIZED:Lcom/sec/internal/ims/im/CancelReason;

    .line 326
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->REMOTE_TEMPORARILY_UNAVAILABLE:Lcom/sec/internal/ims/im/ImError;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->REMOTE_TEMPORARILY_UNAVAILABLE:Lcom/sec/internal/ims/im/CancelReason;

    .line 327
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->REMOTE_USER_INVALID:Lcom/sec/internal/ims/im/ImError;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->REMOTE_USER_INVALID:Lcom/sec/internal/ims/im/CancelReason;

    .line 329
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->NO_RESPONSE:Lcom/sec/internal/ims/im/ImError;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->NO_RESPONSE:Lcom/sec/internal/ims/im/CancelReason;

    .line 330
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->CANCELED_BY_LOCAL:Lcom/sec/internal/ims/im/ImError;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_USER:Lcom/sec/internal/ims/im/CancelReason;

    .line 331
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->REMOTE_PARTY_CLOSED:Lcom/sec/internal/ims/im/ImError;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_REMOTE:Lcom/sec/internal/ims/im/CancelReason;

    .line 332
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_SERVICE_NOT_AUTHORISED:Lcom/sec/internal/ims/im/ImError;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->FORBIDDEN_NO_RETRY_FALLBACK:Lcom/sec/internal/ims/im/CancelReason;

    .line 333
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_VERSION_NOT_SUPPORTED:Lcom/sec/internal/ims/im/ImError;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->FORBIDDEN_NO_RETRY_FALLBACK:Lcom/sec/internal/ims/im/CancelReason;

    .line 335
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->CONTENT_REACHED_DOWNSIZE:Lcom/sec/internal/ims/im/ImError;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->CONTENT_REACHED_DOWNSIZE:Lcom/sec/internal/ims/im/CancelReason;

    .line 337
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->INVALID_REQUEST:Lcom/sec/internal/ims/im/ImError;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->INVALID_REQUEST:Lcom/sec/internal/ims/im/CancelReason;

    .line 339
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->DEVICE_UNREGISTERED:Lcom/sec/internal/ims/im/ImError;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->DEVICE_UNREGISTERED:Lcom/sec/internal/ims/im/CancelReason;

    .line 340
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_REQUEST_UNINTELLIGIBLE:Lcom/sec/internal/ims/im/ImError;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    .line 341
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_TRANSACTION_TIMED_OUT:Lcom/sec/internal/ims/im/ImError;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    .line 342
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_ACTION_NOT_ALLOWED:Lcom/sec/internal/ims/im/ImError;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->MSRP_SESSION_ERROR_NO_RESUME:Lcom/sec/internal/ims/im/CancelReason;

    .line 343
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_UNKNOWN_CONTENT_TYPE:Lcom/sec/internal/ims/im/ImError;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->MSRP_SESSION_ERROR_NO_RESUME:Lcom/sec/internal/ims/im/CancelReason;

    .line 345
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_SESSION_DOES_NOT_EXIST:Lcom/sec/internal/ims/im/ImError;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    .line 347
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_SESSION_ON_OTHER_CONNECTION:Lcom/sec/internal/ims/im/ImError;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->MSRP_SESSION_ERROR_NO_RESUME:Lcom/sec/internal/ims/im/CancelReason;

    .line 349
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_PARAMETERS_OUT_OF_BOUND:Lcom/sec/internal/ims/im/ImError;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->REMOTE_TEMPORARILY_UNAVAILABLE:Lcom/sec/internal/ims/im/CancelReason;

    .line 351
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_UNKNOWN_METHOD:Lcom/sec/internal/ims/im/ImError;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->REMOTE_TEMPORARILY_UNAVAILABLE:Lcom/sec/internal/ims/im/CancelReason;

    .line 353
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->METHOD_NOT_ALLOWED:Lcom/sec/internal/ims/im/ImError;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->REMOTE_TEMPORARILY_UNAVAILABLE:Lcom/sec/internal/ims/im/CancelReason;

    .line 355
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_DO_NOT_SEND_THIS_MESSAGE:Lcom/sec/internal/ims/im/ImError;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->MSRP_SESSION_ERROR_NO_RESUME:Lcom/sec/internal/ims/im/CancelReason;

    .line 357
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->DEDICATED_BEARER_ERROR:Lcom/sec/internal/ims/im/ImError;

    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    .line 359
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 360
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->buildTranslator()Lcom/sec/internal/ims/util/MappingTranslator;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/im/FtMessage;->sCancelReasonTranslator:Lcom/sec/internal/ims/util/MappingTranslator;

    .line 315
    return-void
.end method

.method protected constructor <init>(Lcom/sec/internal/ims/im/FtMessage$Builder;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/FtMessage$Builder<",
            "*>;)V"
        }
    .end annotation

    .line 363
    .local p1, "builder":Lcom/sec/internal/ims/im/FtMessage$Builder;, "Lcom/sec/internal/ims/im/FtMessage$Builder<*>;"
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/MessageBase;-><init>(Lcom/sec/internal/ims/im/MessageBase$Builder;)V

    .line 104
    const-wide/16 v0, 0x2400

    iput-wide v0, p0, Lcom/sec/internal/ims/im/FtMessage;->MAX_SIZE_THUMBNAIL:J

    .line 106
    const-wide/32 v0, 0x100000

    iput-wide v0, p0, Lcom/sec/internal/ims/im/FtMessage;->MAX_SIZE_DOWNLOAD_THUMBNAIL:J

    .line 108
    const-wide/16 v0, 0x2800

    iput-wide v0, p0, Lcom/sec/internal/ims/im/FtMessage;->FT_SIZE_MARGIN:J

    .line 124
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mPlayingLength:I

    .line 169
    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;->NONE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;

    iput-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mErrorNotificationId:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;

    .line 1109
    new-instance v1, Lcom/sec/internal/ims/im/FtMessage$2;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/im/FtMessage$2;-><init>(Lcom/sec/internal/ims/im/FtMessage;)V

    iput-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mNetworkStateCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    .line 365
    invoke-static {p1}, Lcom/sec/internal/ims/im/FtMessage$Builder;->access$000(Lcom/sec/internal/ims/im/FtMessage$Builder;)Lcom/sec/internal/ims/im/FtMessageListener;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 366
    invoke-static {p1}, Lcom/sec/internal/ims/im/FtMessage$Builder;->access$000(Lcom/sec/internal/ims/im/FtMessage$Builder;)Lcom/sec/internal/ims/im/FtMessageListener;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    .line 367
    invoke-static {p1}, Lcom/sec/internal/ims/im/FtMessage$Builder;->access$100(Lcom/sec/internal/ims/im/FtMessage$Builder;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mFilePath:Ljava/lang/String;

    .line 368
    invoke-static {p1}, Lcom/sec/internal/ims/im/FtMessage$Builder;->access$200(Lcom/sec/internal/ims/im/FtMessage$Builder;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mFileName:Ljava/lang/String;

    .line 369
    invoke-static {p1}, Lcom/sec/internal/ims/im/FtMessage$Builder;->access$100(Lcom/sec/internal/ims/im/FtMessage$Builder;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/FtMessage;->deAccent(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mDeaccentedFilePath:Ljava/lang/String;

    .line 370
    invoke-static {p1}, Lcom/sec/internal/ims/im/FtMessage$Builder;->access$300(Lcom/sec/internal/ims/im/FtMessage$Builder;)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/sec/internal/ims/im/FtMessage;->mFileSize:J

    .line 371
    invoke-static {p1}, Lcom/sec/internal/ims/im/FtMessage$Builder;->access$400(Lcom/sec/internal/ims/im/FtMessage$Builder;)Lcom/sec/internal/ims/im/FileDisposition;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mFileDisposition:Lcom/sec/internal/ims/im/FileDisposition;

    .line 372
    invoke-static {p1}, Lcom/sec/internal/ims/im/FtMessage$Builder;->access$500(Lcom/sec/internal/ims/im/FtMessage$Builder;)I

    move-result v1

    iput v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mPlayingLength:I

    .line 373
    invoke-static {p1}, Lcom/sec/internal/ims/im/FtMessage$Builder;->access$600(Lcom/sec/internal/ims/im/FtMessage$Builder;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mThumbnailPath:Ljava/lang/String;

    .line 374
    invoke-static {p1}, Lcom/sec/internal/ims/im/FtMessage$Builder;->access$700(Lcom/sec/internal/ims/im/FtMessage$Builder;)I

    move-result v1

    iput v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mTimeDuration:I

    .line 375
    invoke-static {p1}, Lcom/sec/internal/ims/im/FtMessage$Builder;->access$800(Lcom/sec/internal/ims/im/FtMessage$Builder;)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/sec/internal/ims/im/FtMessage;->mTransferredBytes:J

    .line 376
    invoke-static {p1}, Lcom/sec/internal/ims/im/FtMessage$Builder;->access$900(Lcom/sec/internal/ims/im/FtMessage$Builder;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mInReplyToContributionId:Ljava/lang/String;

    .line 377
    invoke-static {p1}, Lcom/sec/internal/ims/im/FtMessage$Builder;->access$1000(Lcom/sec/internal/ims/im/FtMessage$Builder;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mFileTransferId:Ljava/lang/String;

    .line 378
    invoke-static {p1}, Lcom/sec/internal/ims/im/FtMessage$Builder;->access$1100(Lcom/sec/internal/ims/im/FtMessage$Builder;)I

    move-result v1

    iput v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mResumableOptionCode:I

    .line 379
    invoke-static {p1}, Lcom/sec/internal/ims/im/FtMessage$Builder;->access$1200(Lcom/sec/internal/ims/im/FtMessage$Builder;)I

    move-result v1

    invoke-static {v1}, Lcom/sec/internal/ims/im/CancelReason;->valueOf(I)Lcom/sec/internal/ims/im/CancelReason;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 380
    invoke-static {p1}, Lcom/sec/internal/ims/im/FtMessage$Builder;->access$1300(Lcom/sec/internal/ims/im/FtMessage$Builder;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mIsResizable:Z

    .line 381
    invoke-static {p1}, Lcom/sec/internal/ims/im/FtMessage$Builder;->access$1400(Lcom/sec/internal/ims/im/FtMessage$Builder;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mIsGroupChat:Z

    .line 383
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMessage;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string/jumbo v3, "power"

    invoke-virtual {v1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/PowerManager;

    .line 385
    .local v1, "pm":Landroid/os/PowerManager;
    const-class v3, Lcom/sec/internal/ims/im/FtMessage;

    .line 386
    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    .line 385
    invoke-virtual {v1, v2, v3}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/im/FtMessage;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    .line 387
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMessage;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v2, v0}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    .line 389
    invoke-static {p1}, Lcom/sec/internal/ims/im/FtMessage$Builder;->access$1500(Lcom/sec/internal/ims/im/FtMessage$Builder;)Landroid/os/Looper;

    move-result-object v0

    invoke-static {p1}, Lcom/sec/internal/ims/im/FtMessage$Builder;->access$1600(Lcom/sec/internal/ims/im/FtMessage$Builder;)I

    move-result v2

    invoke-virtual {p0, v0, v2}, Lcom/sec/internal/ims/im/FtMessage;->initStateMachine(Landroid/os/Looper;I)V

    .line 390
    const-string v0, ""

    iput-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mFileFingerPrint:Ljava/lang/String;

    .line 391
    return-void
.end method

.method static synthetic access$1700()Ljava/lang/String;
    .locals 1

    .line 67
    sget-object v0, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1800(Lcom/sec/internal/ims/im/FtMessage;Landroid/net/Network;Z)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtMessage;
    .param p1, "x1"    # Landroid/net/Network;
    .param p2, "x2"    # Z

    .line 67
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/im/FtMessage;->onConnectionChanged(Landroid/net/Network;Z)V

    return-void
.end method

.method protected static checkAvailableStorage(Ljava/lang/String;J)Z
    .locals 7
    .param p0, "dir"    # Ljava/lang/String;
    .param p1, "reqSize"    # J

    .line 898
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Landroid/os/StatFs;

    invoke-direct {v1, p0}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 902
    .local v1, "stat":Landroid/os/StatFs;
    nop

    .line 903
    invoke-virtual {v1}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v2

    .line 904
    .local v2, "sdAvailSize":J
    sget-object v4, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "checkAvailableStorage: reqSize="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, " available="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 906
    cmp-long v4, p1, v2

    if-gtz v4, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    .line 899
    .end local v1    # "stat":Landroid/os/StatFs;
    .end local v2    # "sdAvailSize":J
    :catch_0
    move-exception v1

    .line 900
    .local v1, "e":Ljava/lang/IllegalArgumentException;
    invoke-virtual {v1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    .line 901
    return v0
.end method

.method public static deAccent(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 5
    .param p0, "input"    # Ljava/lang/String;
    .param p1, "specialToUnderscore"    # Z

    .line 973
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 977
    :cond_0
    sget-object v0, Ljava/text/Normalizer$Form;->NFD:Ljava/text/Normalizer$Form;

    invoke-static {p0, v0}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object v0

    .line 978
    .local v0, "result":Ljava/lang/String;
    const-string v1, "\\p{InCombiningDiacriticalMarks}+"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    .line 980
    .local v1, "pattern":Ljava/util/regex/Pattern;
    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 981
    if-eqz p1, :cond_1

    .line 982
    sget-object v2, Ljava/text/Normalizer$Form;->NFD:Ljava/text/Normalizer$Form;

    invoke-static {v0, v2}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "_"

    const-string v4, "[^\\p{ASCII}]"

    invoke-virtual {v2, v4, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 984
    const-string v2, "`"

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "\'"

    invoke-virtual {v2, v4, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 987
    :cond_1
    return-object v0

    .line 974
    .end local v0    # "result":Ljava/lang/String;
    .end local v1    # "pattern":Ljava/util/regex/Pattern;
    :cond_2
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method protected static generateUniqueFilePath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 14
    .param p0, "directory"    # Ljava/lang/String;
    .param p1, "fileFullName"    # Ljava/lang/String;

    .line 824
    const-string v0, "."

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    .line 825
    .local v1, "lastDot":I
    const/16 v2, 0x28

    const-string v3, "generateUniqueFilePath: "

    const/16 v4, 0x7b

    const/16 v5, 0x80

    const/4 v6, 0x5

    const/4 v7, 0x0

    if-gez v1, :cond_2

    .line 826
    const/4 v0, 0x1

    .line 827
    .local v0, "counter":I
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 828
    .local v8, "stringBuilder":Ljava/lang/StringBuilder;
    move-object v9, p1

    .line 829
    .local v9, "fileNameNew":Ljava/lang/String;
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    if-ge v10, v5, :cond_0

    .line 830
    :goto_0
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, p0, v9}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 831
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 832
    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v0, 0x1

    .end local v0    # "counter":I
    .local v4, "counter":I
    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 833
    const-string v0, ")"

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 834
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    move v0, v4

    goto :goto_0

    .line 837
    .end local v4    # "counter":I
    .restart local v0    # "counter":I
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 840
    invoke-static {v6, v6}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateString(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 843
    :cond_1
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p0, v9}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    .line 844
    .local v2, "generatedPath":Ljava/lang/String;
    sget-object v4, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 845
    return-object v2

    .line 847
    .end local v0    # "counter":I
    .end local v2    # "generatedPath":Ljava/lang/String;
    .end local v8    # "stringBuilder":Ljava/lang/StringBuilder;
    .end local v9    # "fileNameNew":Ljava/lang/String;
    :cond_2
    invoke-virtual {p1, v7, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    .line 848
    .local v8, "name":Ljava/lang/String;
    add-int/lit8 v9, v1, 0x1

    invoke-virtual {p1, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    .line 849
    .local v9, "extension":Ljava/lang/String;
    sget-object v10, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "extractFileNameCoreAndExtension"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " returned value:"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 852
    const/4 v10, 0x1

    .line 853
    .local v10, "counter":I
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    .line 854
    .local v11, "stringBuilder":Ljava/lang/StringBuilder;
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 855
    .local v12, "fileNameNew":Ljava/lang/String;
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v13

    if-ge v13, v5, :cond_3

    .line 856
    :goto_1
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, v12}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 857
    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 858
    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v10, 0x1

    .end local v10    # "counter":I
    .restart local v0    # "counter":I
    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v4, 0x29

    .line 859
    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v4, 0x2e

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 860
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    move v10, v0

    goto :goto_1

    .line 863
    .end local v0    # "counter":I
    .restart local v10    # "counter":I
    :cond_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 865
    invoke-static {v6, v6}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateString(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 868
    :cond_4
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, v12}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 869
    .local v0, "generatedPath":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 870
    return-object v0
.end method

.method public static getType(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Type;
    .locals 1
    .param p0, "contentType"    # Ljava/lang/String;

    .line 965
    const-string v0, "application/vnd.gsma.rcspushlocation+xml"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 966
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$Type;->LOCATION:Lcom/sec/internal/ims/im/MessageBase$Type;

    return-object v0

    .line 969
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$Type;->MULTIMEDIA:Lcom/sec/internal/ims/im/MessageBase$Type;

    return-object v0
.end method

.method private onConnectionChanged(Landroid/net/Network;Z)V
    .locals 3
    .param p1, "network"    # Landroid/net/Network;
    .param p2, "isAvailable"    # Z

    .line 1127
    sget-object v0, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onConnectionChanged: network = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", available = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1129
    if-eqz p2, :cond_1

    .line 1130
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mIsNetworkRequested:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mIsNetworkConnected:Z

    if-nez v0, :cond_2

    .line 1131
    if-eqz p1, :cond_0

    .line 1132
    sget-object v0, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onConnectionChanged: successful"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1133
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/FtMessage;->setNetwork(Landroid/net/Network;)V

    .line 1134
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mIsNetworkConnected:Z

    .line 1135
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mStateMachine:Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;

    const/16 v1, 0x32

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->sendMessage(I)V

    goto :goto_0

    .line 1137
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onConnectionChanged: empty connection info"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1138
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mStateMachine:Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;

    const/16 v1, 0x33

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->sendMessage(I)V

    goto :goto_0

    .line 1142
    :cond_1
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mIsNetworkRequested:Z

    if-eqz v0, :cond_2

    .line 1143
    sget-object v0, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onConnectionChanged: onLost"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1144
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtMessage;->setNetwork(Landroid/net/Network;)V

    .line 1145
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mIsNetworkConnected:Z

    .line 1148
    :cond_2
    :goto_0
    return-void
.end method

.method protected static translateToCancelReason(Lcom/sec/internal/ims/im/ImError;)Lcom/sec/internal/ims/im/CancelReason;
    .locals 1
    .param p0, "reason"    # Lcom/sec/internal/ims/im/ImError;

    .line 783
    sget-object v0, Lcom/sec/internal/ims/im/FtMessage;->sCancelReasonTranslator:Lcom/sec/internal/ims/util/MappingTranslator;

    invoke-virtual {v0, p0}, Lcom/sec/internal/ims/util/MappingTranslator;->isTranslationDefined(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 784
    sget-object v0, Lcom/sec/internal/ims/im/FtMessage;->sCancelReasonTranslator:Lcom/sec/internal/ims/util/MappingTranslator;

    invoke-virtual {v0, p0}, Lcom/sec/internal/ims/util/MappingTranslator;->translate(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/CancelReason;

    return-object v0

    .line 786
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/CancelReason;->UNKNOWN:Lcom/sec/internal/ims/im/CancelReason;

    return-object v0
.end method


# virtual methods
.method public acceptTransfer()V
    .locals 2

    .line 464
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mStateMachine:Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->sendMessage(Landroid/os/Message;)V

    .line 465
    return-void
.end method

.method protected acquireNetworkForFT(I)V
    .locals 6
    .param p1, "networkCapability"    # I

    .line 1081
    sget-object v0, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    const-string v1, "acquireNetworkForFT"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1082
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mIsNetworkRequested:Z

    .line 1084
    const/16 v0, 0x33

    :try_start_0
    new-instance v1, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v1}, Landroid/net/NetworkRequest$Builder;-><init>()V

    const/4 v2, 0x0

    .line 1085
    invoke-virtual {v1, v2}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v1

    .line 1086
    invoke-virtual {v1, p1}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v1

    .line 1087
    invoke-virtual {v1}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object v1

    .line 1088
    .local v1, "mNetworkRequest":Landroid/net/NetworkRequest;
    nop

    .line 1089
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMessage;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "connectivity"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/ConnectivityManager;

    .line 1090
    .local v2, "mConnectivityManager":Landroid/net/ConnectivityManager;
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMessage;->mNetworkStateCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-virtual {v2, v1, v3}, Landroid/net/ConnectivityManager;->registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V

    .line 1091
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMessage;->mNetworkStateCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-virtual {v2, v1, v3}, Landroid/net/ConnectivityManager;->requestNetwork(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V

    .line 1092
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMessage;->mStateMachine:Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;

    const-wide/16 v4, 0x3a98

    invoke-virtual {v3, v0, v4, v5}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->sendMessageDelayed(IJ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1096
    .end local v1    # "mNetworkRequest":Landroid/net/NetworkRequest;
    .end local v2    # "mConnectivityManager":Landroid/net/ConnectivityManager;
    goto :goto_0

    .line 1093
    :catch_0
    move-exception v1

    .line 1094
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 1095
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMessage;->mStateMachine:Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;

    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->sendMessage(I)V

    .line 1097
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method protected acquireWakeLock()V
    .locals 3

    .line 953
    sget-object v0, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "acquireWakeLock: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 954
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    const-wide/16 v1, 0x2710

    invoke-virtual {v0, v1, v2}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    .line 955
    return-void
.end method

.method public attachFile(Z)V
    .locals 2
    .param p1, "checkCapability"    # Z

    .line 439
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mStateMachine:Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;

    .line 440
    const/4 v1, 0x1

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->obtainMessage(II)Landroid/os/Message;

    move-result-object v1

    .line 439
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->sendMessage(Landroid/os/Message;)V

    .line 441
    return-void
.end method

.method public attachSlmFile()V
    .locals 2

    .line 446
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mStateMachine:Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->sendMessage(Landroid/os/Message;)V

    .line 447
    return-void
.end method

.method public cancelTransfer(Lcom/sec/internal/ims/im/CancelReason;)V
    .locals 2
    .param p1, "reason"    # Lcom/sec/internal/ims/im/CancelReason;

    .line 472
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mStateMachine:Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;

    const/16 v1, 0x8

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->sendMessage(Landroid/os/Message;)V

    .line 473
    return-void
.end method

.method protected checkAvailableRetry()Z
    .locals 4

    .line 937
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    const-string v1, "extra_ft_for_ns"

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mNetwork:Landroid/net/Network;

    .line 938
    .local v0, "network":Landroid/net/Network;
    :goto_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMessage;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 939
    const-string v2, "connectivity"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager;

    .line 940
    .local v1, "cm":Landroid/net/ConnectivityManager;
    if-eqz v0, :cond_1

    invoke-virtual {v1, v0}, Landroid/net/ConnectivityManager;->getNetworkInfo(Landroid/net/Network;)Landroid/net/NetworkInfo;

    move-result-object v2

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v2

    .line 941
    .local v2, "ni":Landroid/net/NetworkInfo;
    :goto_1
    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v3, 0x1

    goto :goto_2

    :cond_2
    const/4 v3, 0x0

    :goto_2
    return v3
.end method

.method protected checkValidPeriod()Z
    .locals 7

    .line 911
    const/4 v0, 0x1

    :try_start_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMessage;->getFileExpire()Ljava/lang/String;

    move-result-object v1

    .line 913
    .local v1, "fileExpire":Ljava/lang/String;
    if-nez v1, :cond_2

    .line 914
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMessage;->mBody:Ljava/lang/String;

    invoke-static {v2}, Lcom/sec/internal/ims/im/FtHttpXmlParser;->parse(Ljava/lang/String;)Lcom/sec/internal/ims/im/FtHttpFileInfo;

    move-result-object v2

    .line 916
    .local v2, "fileInfo":Lcom/sec/internal/ims/im/FtHttpFileInfo;
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->getDataUntil()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_0

    goto :goto_0

    .line 920
    :cond_0
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtHttpFileInfo;->getDataUntil()Ljava/lang/String;

    move-result-object v3

    move-object v1, v3

    goto :goto_1

    .line 917
    :cond_1
    :goto_0
    sget-object v3, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    const-string v4, "Failed to parse FtHttpFileInfo or fileExpire is null"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 918
    return v0

    .line 924
    .end local v2    # "fileInfo":Lcom/sec/internal/ims/im/FtHttpFileInfo;
    :cond_2
    :goto_1
    invoke-static {v1}, Lcom/sec/internal/ims/util/Iso8601;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v2

    .line 925
    .local v2, "expiredDate":Ljava/util/Date;
    new-instance v3, Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-direct {v3, v4, v5}, Ljava/util/Date;-><init>(J)V

    .line 927
    .local v3, "currentDate":Ljava/util/Date;
    sget-object v4, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "checkValidPeriod: expiredDate="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, " currentDate="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 929
    invoke-virtual {v2, v3}, Ljava/util/Date;->after(Ljava/util/Date;)Z

    move-result v0
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 930
    .end local v1    # "fileExpire":Ljava/lang/String;
    .end local v2    # "expiredDate":Ljava/util/Date;
    .end local v3    # "currentDate":Ljava/util/Date;
    :catch_0
    move-exception v1

    .line 931
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 932
    return v0
.end method

.method public conferenceUriChanged()V
    .locals 1

    .line 945
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mIsConferenceUriChanged:Z

    .line 946
    return-void
.end method

.method protected abstract createFtStateMachine(Ljava/lang/String;Landroid/os/Looper;)Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;
.end method

.method protected deleteFile()Z
    .locals 3

    .line 707
    const/4 v0, 0x0

    .line 708
    .local v0, "isDeleted":Z
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mFilePath:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 709
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v1, v2

    .line 710
    .local v1, "file":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 711
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    move-result v0

    .line 714
    .end local v1    # "file":Ljava/io/File;
    :cond_0
    return v0
.end method

.method protected deleteThumbnail()Z
    .locals 3

    .line 762
    const/4 v0, 0x0

    .line 763
    .local v0, "isDeleted":Z
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mThumbnailPath:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 764
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v1, v2

    .line 765
    .local v1, "file":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 766
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    move-result v0

    .line 769
    .end local v1    # "file":Ljava/io/File;
    :cond_0
    return v0
.end method

.method protected generateUniqueThumbnailPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p1, "fileName"    # Ljava/lang/String;
    .param p2, "contentType"    # Ljava/lang/String;

    .line 875
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMessage;->getIncomingFileDestinationDir()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/sec/internal/ims/im/FtMessage;->sThumbnailDir:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 877
    .local v0, "dir":Ljava/lang/String;
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 878
    .local v1, "folder":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    .line 879
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v2

    .line 880
    .local v2, "isCreate":Z
    if-eqz v2, :cond_0

    .line 881
    sget-object v3, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    const-string v4, "create Unique Thumbnail folder success "

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 886
    .end local v2    # "isCreate":Z
    :cond_0
    invoke-static {p2}, Lcom/sec/internal/ims/translate/FileExtensionTranslator;->isTranslationDefined(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 887
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/sec/internal/ims/translate/FileExtensionTranslator;->translate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .local v2, "name":Ljava/lang/String;
    goto :goto_0

    .line 889
    .end local v2    # "name":Ljava/lang/String;
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".jpg"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 892
    .restart local v2    # "name":Ljava/lang/String;
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ".tmp"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x3

    invoke-static {v4, v4}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateString(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/sec/internal/ims/im/FtMessage;->generateUniqueFilePath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    return-object v3
.end method

.method public getBody()Ljava/lang/String;
    .locals 1

    .line 546
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mBody:Ljava/lang/String;

    return-object v0
.end method

.method public getCancelReason()Lcom/sec/internal/ims/im/CancelReason;
    .locals 1

    .line 567
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    return-object v0
.end method

.method public getErrorNotificationId()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;
    .locals 1

    .line 995
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mErrorNotificationId:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;

    return-object v0
.end method

.method public getFileBrandedUrl()Ljava/lang/String;
    .locals 1

    .line 524
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mFileBrandedUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getFileDataUrl()Ljava/lang/String;
    .locals 1

    .line 520
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mFileDataUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getFileDisposition()Lcom/sec/internal/ims/im/FileDisposition;
    .locals 1

    .line 531
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mFileDisposition:Lcom/sec/internal/ims/im/FileDisposition;

    return-object v0
.end method

.method public getFileExpire()Ljava/lang/String;
    .locals 1

    .line 516
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mFileExpire:Ljava/lang/String;

    return-object v0
.end method

.method public getFileName()Ljava/lang/String;
    .locals 1

    .line 595
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mFileName:Ljava/lang/String;

    return-object v0
.end method

.method public getFilePath()Ljava/lang/String;
    .locals 1

    .line 508
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mFilePath:Ljava/lang/String;

    return-object v0
.end method

.method public getFileSize()J
    .locals 2

    .line 512
    iget-wide v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mFileSize:J

    return-wide v0
.end method

.method public getFileTransferId()Ljava/lang/String;
    .locals 1

    .line 599
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mFileTransferId:Ljava/lang/String;

    return-object v0
.end method

.method public getFtCallback()Landroid/os/Message;
    .locals 1

    .line 504
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mFtCompleteCallback:Landroid/os/Message;

    return-object v0
.end method

.method protected getFtHttpUserAgent()Ljava/lang/String;
    .locals 3

    .line 991
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMessage;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->getFtHttpUserAgent(Lcom/sec/internal/ims/im/ImConfig;Lcom/sec/ims/util/ImsUri;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getIncomingFileDestinationDir()Ljava/lang/String;
    .locals 7

    .line 790
    sget-object v0, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v0}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 791
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 793
    .local v0, "defaultDirectory":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    invoke-interface {v2}, Lcom/sec/internal/ims/im/FtMessageListener;->onRequestIncomingFtTransferPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/sec/internal/ims/im/FtMessage;->sReceivedFilesDir:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 795
    .local v1, "dir":Ljava/lang/String;
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 796
    .local v2, "folder":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_0

    .line 797
    invoke-virtual {v2}, Ljava/io/File;->mkdir()Z

    move-result v3

    if-nez v3, :cond_0

    .line 798
    sget-object v3, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    const-string v4, "can not create dir. Use default download directory."

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 799
    move-object v1, v0

    .line 803
    :cond_0
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 805
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-char v5, Ljava/io/File;->separatorChar:C

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v5, ".nomedia"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 806
    .local v3, "nomedia":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_2

    .line 808
    :try_start_0
    invoke-virtual {v3}, Ljava/io/File;->createNewFile()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 809
    sget-object v4, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "makeDirectoryToCopyImage, created .nomedia file in: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 812
    :cond_1
    sget-object v4, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "makeDirectoryToCopyImage, created failed in: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 817
    :goto_0
    goto :goto_1

    .line 814
    :catch_0
    move-exception v4

    .line 815
    .local v4, "e":Ljava/io/IOException;
    sget-object v5, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    const-string v6, "makeDirectoryToCopyImage, cannot create .nomedia file"

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 816
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    .line 820
    .end local v3    # "nomedia":Ljava/io/File;
    .end local v4    # "e":Ljava/io/IOException;
    :cond_2
    :goto_1
    return-object v1
.end method

.method public getIsResizable()Z
    .locals 1

    .line 668
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mIsResizable:Z

    return v0
.end method

.method public getPlayingLength()I
    .locals 1

    .line 540
    iget v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mPlayingLength:I

    return v0
.end method

.method public getReasonId()I
    .locals 1

    .line 571
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    if-nez v0, :cond_0

    .line 572
    sget-object v0, Lcom/sec/internal/ims/im/CancelReason;->UNKNOWN:Lcom/sec/internal/ims/im/CancelReason;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/CancelReason;->getId()I

    move-result v0

    return v0

    .line 574
    :cond_0
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/CancelReason;->getId()I

    move-result v0

    return v0
.end method

.method public getRejectReason()Lcom/sec/internal/ims/im/FtRejectReason;
    .locals 1

    .line 563
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mRejectReason:Lcom/sec/internal/ims/im/FtRejectReason;

    return-object v0
.end method

.method public getResumableOptionCode()I
    .locals 1

    .line 591
    iget v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mResumableOptionCode:I

    return v0
.end method

.method public getRetryCount()I
    .locals 1

    .line 623
    iget v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mRetryCount:I

    return v0
.end method

.method protected getServiceInstanceToken()Ljava/lang/String;
    .locals 2

    .line 999
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMessage;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->getServiceInstanceToken(Lcom/sec/ims/util/ImsUri;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getServiceTag()Ljava/lang/String;
    .locals 1

    .line 500
    const-string v0, "FT"

    return-object v0
.end method

.method public getStateId()I
    .locals 1

    .line 559
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mStateMachine:Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->getStateId()I

    move-result v0

    return v0
.end method

.method public getStateName()Ljava/lang/String;
    .locals 1

    .line 555
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mStateMachine:Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->getState()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getThumbnailPath()Ljava/lang/String;
    .locals 1

    .line 583
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mThumbnailPath:Ljava/lang/String;

    return-object v0
.end method

.method public getTimeDuration()I
    .locals 1

    .line 587
    iget v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mTimeDuration:I

    return v0
.end method

.method public abstract getTransferMech()I
.end method

.method public getTransferredBytes()J
    .locals 2

    .line 579
    iget-wide v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mTransferredBytes:J

    return-wide v0
.end method

.method public handleFileResizeResponse(ZLjava/lang/String;)V
    .locals 3
    .param p1, "isSuccess"    # Z
    .param p2, "resizedFilePath"    # Ljava/lang/String;

    .line 476
    new-instance v0, Lcom/sec/internal/ims/im/event/FileResizeResponse;

    invoke-direct {v0, p1, p2}, Lcom/sec/internal/ims/im/event/FileResizeResponse;-><init>(ZLjava/lang/String;)V

    .line 477
    .local v0, "resizeResponse":Lcom/sec/internal/ims/im/event/FileResizeResponse;
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mStateMachine:Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;

    const/16 v2, 0x14

    invoke-virtual {v1, v2, v0}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->sendMessage(Landroid/os/Message;)V

    .line 479
    return-void
.end method

.method public handleTransferProgress(Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;)V
    .locals 2
    .param p1, "event"    # Lcom/sec/internal/ims/im/event/FtTransferProgressEvent;

    .line 488
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mStateMachine:Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;

    const/4 v1, 0x3

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->sendMessage(Landroid/os/Message;)V

    .line 489
    return-void
.end method

.method protected initStateMachine(Landroid/os/Looper;I)V
    .locals 3
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "transferState"    # I

    .line 396
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mImdnId:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x4

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mImdnId:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 399
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mImdnId:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Landroid/text/TextUtils;->substring(Ljava/lang/CharSequence;II)Ljava/lang/String;

    move-result-object v0

    .local v0, "name":Ljava/lang/String;
    goto :goto_1

    .line 397
    .end local v0    # "name":Ljava/lang/String;
    :cond_1
    :goto_0
    const-string v0, ""

    .line 402
    .restart local v0    # "name":Ljava/lang/String;
    :goto_1
    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/im/FtMessage;->createFtStateMachine(Ljava/lang/String;Landroid/os/Looper;)Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/im/FtMessage;->mStateMachine:Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;

    .line 403
    if-eq p2, v1, :cond_2

    const/4 v1, 0x3

    if-eq p2, v1, :cond_2

    const/4 v1, 0x2

    if-ne p2, v1, :cond_3

    .line 406
    :cond_2
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mIsBootup:Z

    .line 410
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mStateMachine:Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->getState(Ljava/lang/Integer;)Lcom/sec/internal/ims/util/State;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->initState(Lcom/sec/internal/ims/util/State;)V

    .line 411
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mStateMachine:Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->getStateId()I

    move-result v1

    iput v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mStateId:I

    .line 412
    return-void
.end method

.method protected invokeFtQueueCallBack()V
    .locals 2

    .line 773
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mFtCompleteCallback:Landroid/os/Message;

    if-eqz v0, :cond_0

    .line 774
    iput-object p0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 775
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    goto :goto_0

    .line 777
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    const-string v1, "mFtCompleteCallback is not set"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 779
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mFtCompleteCallback:Landroid/os/Message;

    .line 780
    return-void
.end method

.method public isAutoAccept()Z
    .locals 1

    .line 603
    const/4 v0, 0x1

    return v0
.end method

.method public isAutoResumable()Z
    .locals 1

    .line 660
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImConfig;->getEnableFtAutoResumable()Z

    move-result v0

    return v0
.end method

.method public isConferenceUriChanged()Z
    .locals 1

    .line 949
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mIsConferenceUriChanged:Z

    return v0
.end method

.method protected isExternalStorageAvailable()Z
    .locals 2

    .line 676
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v0

    .line 677
    .local v0, "state":Ljava/lang/String;
    const-string v1, "mounted"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    return v1
.end method

.method public isResuming()Z
    .locals 1

    .line 652
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mIsResuming:Z

    return v0
.end method

.method public listToDumpFormat(IILjava/util/List;)V
    .locals 5
    .param p1, "MainSub"    # I
    .param p2, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1152
    .local p3, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :try_start_0
    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {p3, v1, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 1153
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mChatId:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v2, "none"

    const/4 v3, 0x4

    if-eqz v0, :cond_0

    :try_start_1
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mChatId:Ljava/lang/String;

    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    const/4 v4, 0x1

    invoke-interface {p3, v4, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 1154
    const/4 v0, 0x2

    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMessage;->mImdnId:Ljava/lang/String;

    if-eqz v4, :cond_1

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMessage;->mImdnId:Ljava/lang/String;

    invoke-virtual {v2, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-interface {p3, v0, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 1155
    const/4 v0, 0x3

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    sget-object v2, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v1, v2, :cond_2

    const-string v1, "MT"

    goto :goto_1

    :cond_2
    const-string v1, "MO"

    :goto_1
    invoke-interface {p3, v0, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 1156
    iget-wide v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mFileSize:J

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p3, v3, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 1157
    const-string v0, ""

    .line 1158
    .local v0, "fileExt":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mFileName:Ljava/lang/String;

    if-eqz v1, :cond_3

    .line 1159
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mFileName:Ljava/lang/String;

    const/16 v2, 0x2e

    invoke-virtual {v1, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 1160
    .local v1, "i":I
    const/4 v2, -0x1

    if-le v1, v2, :cond_3

    .line 1161
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMessage;->mFileName:Ljava/lang/String;

    add-int/lit8 v3, v1, 0x1

    add-int/lit8 v4, v1, 0x4

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    move-object v0, v2

    .line 1164
    .end local v1    # "i":I
    :cond_3
    const/4 v1, 0x5

    invoke-interface {p3, v1, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 1165
    const-string v1, ","

    invoke-static {v1, p3}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v1

    .line 1166
    .local v1, "StrCommaSeparated":Ljava/lang/String;
    invoke-static {p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 1170
    .end local v0    # "fileExt":Ljava/lang/String;
    .end local v1    # "StrCommaSeparated":Ljava/lang/String;
    goto :goto_2

    .line 1167
    :catch_0
    move-exception v0

    .line 1168
    .local v0, "e":Ljava/lang/Exception;
    sget-object v1, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    const-string v2, "listToDumpFormat has an exception"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1169
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 1171
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_2
    return-void
.end method

.method protected needToAcquireNetworkForFT()Z
    .locals 2

    .line 1075
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    const-string v1, "ft_internet_pdn"

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1076
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    const-string v1, "ft_net_capability"

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->intSetting(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mIsNetworkConnected:Z

    if-nez v0, :cond_0

    .line 1077
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMessage;->isWifiConnected()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1075
    :goto_0
    return v0
.end method

.method public receiveTransfer(Landroid/os/Message;Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;Z)V
    .locals 2
    .param p1, "callback"    # Landroid/os/Message;
    .param p2, "event"    # Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;
    .param p3, "resume"    # Z

    .line 482
    iput-boolean p3, p0, Lcom/sec/internal/ims/im/FtMessage;->mIsResuming:Z

    .line 483
    iput-object p1, p0, Lcom/sec/internal/ims/im/FtMessage;->mFtCompleteCallback:Landroid/os/Message;

    .line 484
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mStateMachine:Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;

    const/16 v1, 0xa

    invoke-virtual {v0, v1, p2}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->sendMessage(Landroid/os/Message;)V

    .line 485
    return-void
.end method

.method public rejectTransfer()V
    .locals 2

    .line 468
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mStateMachine:Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->sendMessage(Landroid/os/Message;)V

    .line 469
    return-void
.end method

.method protected releaseNetworkAcquiredForFT()V
    .locals 2

    .line 1100
    sget-object v0, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "releaseNetworkAcquiredForFT"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1101
    nop

    .line 1102
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMessage;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 1103
    .local v0, "mConnectivityManager":Landroid/net/ConnectivityManager;
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mNetworkStateCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-virtual {v0, v1}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    .line 1104
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/im/FtMessage;->setNetwork(Landroid/net/Network;)V

    .line 1105
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mIsNetworkRequested:Z

    .line 1106
    iput-boolean v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mIsNetworkConnected:Z

    .line 1107
    return-void
.end method

.method protected releaseWakeLock()V
    .locals 3

    .line 958
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 959
    sget-object v0, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "releaseWakeLock: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 960
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 962
    :cond_0
    return-void
.end method

.method public removeAutoResumeFileTimer()V
    .locals 2

    .line 492
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mStateMachine:Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v0

    const/16 v1, 0x15

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 493
    return-void
.end method

.method protected removeThumbnail()V
    .locals 2

    .line 753
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mThumbnailPath:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImConfig;->isFtThumb()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 754
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    const-string/jumbo v1, "remove_ft_thumbnail"

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 755
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mThumbnailPath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 756
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 757
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mThumbnailPath:Ljava/lang/String;

    .line 759
    .end local v0    # "file":Ljava/io/File;
    :cond_0
    return-void
.end method

.method protected renameFile()Z
    .locals 7

    .line 681
    const/4 v0, 0x1

    .line 683
    .local v0, "renameSuccess":Z
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMessage;->mFilePath:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 684
    .local v1, "oldFile":Ljava/io/File;
    sget-object v2, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "temporary file path: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMessage;->mFilePath:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 685
    invoke-virtual {v1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v2

    .line 686
    .local v2, "dir":Ljava/lang/String;
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 687
    .local v3, "folder":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_0

    .line 688
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    move-result v4

    if-nez v4, :cond_0

    .line 689
    sget-object v4, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    const-string v5, "Fail to create folder"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 693
    :cond_0
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMessage;->mFileName:Ljava/lang/String;

    invoke-static {v2, v4}, Lcom/sec/internal/ims/im/FtMessage;->generateUniqueFilePath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/sec/internal/ims/im/FtMessage;->mFilePath:Ljava/lang/String;

    .line 694
    sget-object v4, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "new file path: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/sec/internal/ims/im/FtMessage;->mFilePath:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 695
    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMessage;->mFilePath:Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 696
    .local v4, "newFile":Ljava/io/File;
    invoke-virtual {v1, v4}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 697
    sget-object v5, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    const-string v6, "file rename success"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 699
    :cond_1
    sget-object v5, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    const-string v6, "file rename failure"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 700
    const/4 v0, 0x0

    .line 703
    :goto_0
    return v0
.end method

.method protected renameThumbnail()Z
    .locals 7

    .line 718
    const/4 v0, 0x1

    .line 720
    .local v0, "renameSuccess":Z
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mThumbnailPath:Ljava/lang/String;

    if-nez v1, :cond_0

    .line 721
    sget-object v1, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    const-string v2, "mThumbnailPath is null"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 722
    const/4 v1, 0x1

    return v1

    .line 725
    :cond_0
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v1, v2

    .line 726
    .local v1, "oldFile":Ljava/io/File;
    sget-object v2, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "temporary thumbnail path: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMessage;->mThumbnailPath:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 727
    invoke-virtual {v1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v2

    .line 728
    .local v2, "dir":Ljava/lang/String;
    const-string v3, ".jpg"

    .line 731
    .local v3, "extension":Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMessage;->mThumbnailContentType:Ljava/lang/String;

    invoke-static {v4}, Lcom/sec/internal/ims/translate/FileExtensionTranslator;->isTranslationDefined(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 732
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMessage;->mThumbnailContentType:Ljava/lang/String;

    invoke-static {v5}, Lcom/sec/internal/ims/translate/FileExtensionTranslator;->translate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 735
    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMessage;->mFileName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/sec/internal/ims/im/FtMessage;->generateUniqueFilePath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/sec/internal/ims/im/FtMessage;->mThumbnailPath:Ljava/lang/String;

    .line 737
    sget-object v4, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "new file path: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/sec/internal/ims/im/FtMessage;->mThumbnailPath:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 738
    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMessage;->mThumbnailPath:Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 739
    .local v4, "newFile":Ljava/io/File;
    invoke-virtual {v1, v4}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 740
    sget-object v5, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    const-string v6, "Thumbnail rename success"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 742
    :cond_2
    sget-object v5, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    const-string v6, "Thumbnail rename failure"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 743
    const/4 v0, 0x0

    .line 746
    :goto_0
    if-eqz v0, :cond_3

    .line 747
    sget-object v5, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/im/FtMessage;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 749
    :cond_3
    return v0
.end method

.method protected sendCancelFtSession(Lcom/sec/internal/ims/im/CancelReason;)V
    .locals 5
    .param p1, "reason"    # Lcom/sec/internal/ims/im/CancelReason;

    .line 1050
    iput-object p1, p0, Lcom/sec/internal/ims/im/FtMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 1053
    sget-object v0, Lcom/sec/internal/ims/im/FtMessage$3;->$SwitchMap$com$sec$internal$ims$im$CancelReason:[I

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/CancelReason;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    .line 1058
    sget-object v0, Lcom/sec/internal/ims/im/FtRejectReason;->DECLINE:Lcom/sec/internal/ims/im/FtRejectReason;

    .local v0, "rejectReason":Lcom/sec/internal/ims/im/FtRejectReason;
    goto :goto_0

    .line 1055
    .end local v0    # "rejectReason":Lcom/sec/internal/ims/im/FtRejectReason;
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/FtRejectReason;->SESSION_TIMEOUT:Lcom/sec/internal/ims/im/FtRejectReason;

    .line 1056
    .restart local v0    # "rejectReason":Lcom/sec/internal/ims/im/FtRejectReason;
    nop

    .line 1063
    :goto_0
    new-instance v1, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMessage;->mRawHandle:Ljava/lang/Object;

    iget-object v3, p0, Lcom/sec/internal/ims/im/FtMessage;->mStateMachine:Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;

    const/16 v4, 0x9

    .line 1064
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/im/FtMessage;->mFileTransferId:Ljava/lang/String;

    invoke-direct {v1, v2, v3, v0, v4}, Lcom/sec/internal/ims/im/event/RejectFtSessionParams;-><init>(Ljava/lang/Object;Landroid/os/Message;Lcom/sec/internal/ims/im/FtRejectReason;Ljava/lang/String;)V

    .line 1067
    .local v1, "rejectParams":Lcom/sec/internal/ims/im/event/RejectFtSessionParams;
    iget-boolean v2, p0, Lcom/sec/internal/ims/im/FtMessage;->mIsSlmSvcMsg:Z

    if-eqz v2, :cond_1

    .line 1068
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMessage;->mSlmService:Lcom/sec/internal/ims/im/ISlmServiceInterface;

    invoke-interface {v2, v1}, Lcom/sec/internal/ims/im/ISlmServiceInterface;->cancelFtSlmMessage(Lcom/sec/internal/ims/im/event/RejectFtSessionParams;)V

    goto :goto_1

    .line 1070
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtMessage;->mImsService:Lcom/sec/internal/ims/im/IImServiceInterface;

    invoke-interface {v2, v1}, Lcom/sec/internal/ims/im/IImServiceInterface;->cancelFtSession(Lcom/sec/internal/ims/im/event/RejectFtSessionParams;)V

    .line 1072
    :goto_1
    return-void
.end method

.method public sendFile()V
    .locals 2

    .line 456
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mIsResuming:Z

    if-eqz v0, :cond_0

    .line 457
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mStateMachine:Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, v1}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->obtainMessage(II)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->sendMessage(Landroid/os/Message;)V

    goto :goto_0

    .line 459
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mStateMachine:Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->sendMessage(Landroid/os/Message;)V

    .line 461
    :goto_0
    return-void
.end method

.method protected sendSlmFile(Landroid/os/Message;)Z
    .locals 27
    .param p1, "sendFileCallback"    # Landroid/os/Message;

    .line 1003
    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/FtMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v1

    iget-object v2, v0, Lcom/sec/internal/ims/im/FtMessage;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    iget-object v3, v0, Lcom/sec/internal/ims/im/FtMessage;->mListener:Lcom/sec/internal/ims/im/FtMessageListener;

    iget-object v4, v0, Lcom/sec/internal/ims/im/FtMessage;->mChatId:Ljava/lang/String;

    .line 1004
    invoke-interface {v3, v4}, Lcom/sec/internal/ims/im/FtMessageListener;->onRequestParticipantUris(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v3

    .line 1003
    invoke-interface {v1, v2, v3}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->getNetworkPreferredUri(Lcom/sec/internal/ims/util/UriGenerator;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    .line 1005
    .local v1, "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    const/4 v2, 0x0

    .line 1007
    .local v2, "networkPrefUri":Lcom/sec/ims/util/ImsUri;
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/FtMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v3

    iget-object v4, v0, Lcom/sec/internal/ims/im/FtMessage;->mContentType:Ljava/lang/String;

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->checkSlmFileType(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 1008
    sget-object v3, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "can\'t send slm. contentType = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/sec/internal/ims/im/FtMessage;->mContentType:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1009
    sget-object v3, Lcom/sec/internal/ims/im/CancelReason;->FORBIDDEN_NO_RETRY_FALLBACK:Lcom/sec/internal/ims/im/CancelReason;

    iput-object v3, v0, Lcom/sec/internal/ims/im/FtMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 1010
    const/4 v3, 0x0

    return v3

    .line 1013
    :cond_0
    iget-object v3, v0, Lcom/sec/internal/ims/im/FtMessage;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    if-eqz v3, :cond_1

    iget-object v3, v0, Lcom/sec/internal/ims/im/FtMessage;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    sget-object v4, Lcom/sec/ims/util/ImsUri;->EMPTY:Lcom/sec/ims/util/ImsUri;

    .line 1014
    invoke-virtual {v3, v4}, Lcom/sec/ims/util/ImsUri;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 1015
    iget-object v3, v0, Lcom/sec/internal/ims/im/FtMessage;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    sget-object v4, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    iget-object v5, v0, Lcom/sec/internal/ims/im/FtMessage;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    .line 1016
    invoke-virtual {v5}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    .line 1015
    invoke-virtual {v3, v4, v5, v6}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    .line 1018
    :cond_1
    iget-object v3, v0, Lcom/sec/internal/ims/im/FtMessage;->mSlmService:Lcom/sec/internal/ims/im/ISlmServiceInterface;

    new-instance v6, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;

    move-object v4, v6

    iget v5, v0, Lcom/sec/internal/ims/im/FtMessage;->mId:I

    const/4 v7, 0x0

    const/4 v8, 0x0

    iget-object v9, v0, Lcom/sec/internal/ims/im/FtMessage;->mFileName:Ljava/lang/String;

    iget-object v10, v0, Lcom/sec/internal/ims/im/FtMessage;->mFilePath:Ljava/lang/String;

    iget-wide v11, v0, Lcom/sec/internal/ims/im/FtMessage;->mFileSize:J

    iget-object v13, v0, Lcom/sec/internal/ims/im/FtMessage;->mContentType:Ljava/lang/String;

    iget-object v14, v0, Lcom/sec/internal/ims/im/FtMessage;->mContentType:Ljava/lang/String;

    iget-object v15, v0, Lcom/sec/internal/ims/im/FtMessage;->mContributionId:Ljava/lang/String;

    iget-object v7, v0, Lcom/sec/internal/ims/im/FtMessage;->mConversationId:Ljava/lang/String;

    move-object/from16 v16, v7

    iget-object v7, v0, Lcom/sec/internal/ims/im/FtMessage;->mInReplyToContributionId:Ljava/lang/String;

    move-object/from16 v17, v7

    iget-object v7, v0, Lcom/sec/internal/ims/im/FtMessage;->mImdnId:Ljava/lang/String;

    move-object/from16 v18, v7

    iget-object v7, v0, Lcom/sec/internal/ims/im/FtMessage;->mDispNotification:Ljava/util/Set;

    move-object/from16 v19, v7

    .line 1022
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/FtMessage;->isBroadcastMsg()Z

    move-result v22

    iget-object v7, v0, Lcom/sec/internal/ims/im/FtMessage;->mDeviceName:Ljava/lang/String;

    move-object/from16 v23, v7

    iget-object v7, v0, Lcom/sec/internal/ims/im/FtMessage;->mReliableMessage:Ljava/lang/String;

    move-object/from16 v24, v7

    iget-boolean v7, v0, Lcom/sec/internal/ims/im/FtMessage;->mExtraFt:Z

    move/from16 v25, v7

    iget-object v7, v0, Lcom/sec/internal/ims/im/FtMessage;->mSimIMSI:Ljava/lang/String;

    move-object/from16 v26, v7

    move-object v7, v6

    move-object v6, v1

    move-object/from16 v20, p1

    move-object/from16 v21, v2

    move-object v0, v7

    const/4 v7, 0x0

    invoke-direct/range {v4 .. v26}, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;-><init>(ILjava/util/Set;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Landroid/os/Message;Lcom/sec/ims/util/ImsUri;ZLjava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V

    .line 1018
    invoke-interface {v3, v0}, Lcom/sec/internal/ims/im/ISlmServiceInterface;->sendFtSlmMessage(Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;)V

    .line 1023
    const/4 v0, 0x1

    return v0
.end method

.method public setContributionId(Ljava/lang/String;)V
    .locals 0
    .param p1, "contributionId"    # Ljava/lang/String;

    .line 611
    iput-object p1, p0, Lcom/sec/internal/ims/im/FtMessage;->mContributionId:Ljava/lang/String;

    .line 612
    return-void
.end method

.method public setConversationId(Ljava/lang/String;)V
    .locals 0
    .param p1, "conversationId"    # Ljava/lang/String;

    .line 607
    iput-object p1, p0, Lcom/sec/internal/ims/im/FtMessage;->mConversationId:Ljava/lang/String;

    .line 608
    return-void
.end method

.method public setFtCompleteCallback(Landroid/os/Message;)V
    .locals 3
    .param p1, "callback"    # Landroid/os/Message;

    .line 450
    sget-object v0, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setFtCompleteCallback : msg id : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 451
    iput-object p1, p0, Lcom/sec/internal/ims/im/FtMessage;->mFtCompleteCallback:Landroid/os/Message;

    .line 452
    return-void
.end method

.method public setIsGroupChat(Z)V
    .locals 0
    .param p1, "isGroupChat"    # Z

    .line 672
    iput-boolean p1, p0, Lcom/sec/internal/ims/im/FtMessage;->mIsGroupChat:Z

    .line 673
    return-void
.end method

.method public setIsResizable(Z)V
    .locals 0
    .param p1, "isResizable"    # Z

    .line 664
    iput-boolean p1, p0, Lcom/sec/internal/ims/im/FtMessage;->mIsResizable:Z

    .line 665
    return-void
.end method

.method public setIsResuming(Z)V
    .locals 0
    .param p1, "isResuming"    # Z

    .line 656
    iput-boolean p1, p0, Lcom/sec/internal/ims/im/FtMessage;->mIsResuming:Z

    .line 657
    return-void
.end method

.method public setRetryCount(I)V
    .locals 0
    .param p1, "retryCount"    # I

    .line 619
    iput p1, p0, Lcom/sec/internal/ims/im/FtMessage;->mRetryCount:I

    .line 620
    return-void
.end method

.method public setTransferredBytes(I)V
    .locals 2
    .param p1, "transferredBytes"    # I

    .line 615
    int-to-long v0, p1

    iput-wide v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mTransferredBytes:J

    .line 616
    return-void
.end method

.method public startFileTransferTimer()V
    .locals 0

    .line 496
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 1175
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "FtMessage [mId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mFilePath="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mFilePath:Ljava/lang/String;

    .line 1176
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mDeaccentedFilePath="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mDeaccentedFilePath:Ljava/lang/String;

    .line 1177
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mFileSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mFileSize:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mFileName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mFileName:Ljava/lang/String;

    .line 1179
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mThumbnailPath="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mThumbnailPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mIsGroupChat="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mIsGroupChat:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mTimeDuration="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mTimeDuration:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mContributionId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mContributionId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mConversationId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mConversationId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mInReplyToContributionId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mInReplyToContributionId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mTransferredBytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mTransferredBytes:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mRejectReason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mRejectReason:Lcom/sec/internal/ims/im/FtRejectReason;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mCancelReason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mChatId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mChatId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mImdnId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mImdnId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mContentType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mContentType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mType:Lcom/sec/internal/ims/im/MessageBase$Type;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mStatus="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mStatus:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mInsertedTimestamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mInsertedTimestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mSentTimestamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mSentTimestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mDeliveredTimestamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mDeliveredTimestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mDisplayedTimestamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mDisplayedTimestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mRemoteUri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mRemoteUri:Lcom/sec/ims/util/ImsUri;

    .line 1198
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mDirection="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mUserAlias="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mUserAlias:Ljava/lang/String;

    .line 1200
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mCurrentRetryCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mCurrentRetryCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mDispNotification="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mDispNotification:Ljava/util/Set;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mNotificationStatus="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mNotificationStatus:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mDesiredNotificationStatus="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mDesiredNotificationStatus:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mNotDisplayedCounter="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mNotDisplayedCounter:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", State="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1206
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMessage;->getStateName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mIsResuming="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mIsResuming:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mPreferredLineUri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    .line 1208
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mDeviceName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mDeviceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mIsBroadcastMsg="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mIsBroadcastMsg:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mWakeLock="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mExtInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mExtInfo:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mFileFingerPrint="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mFileFingerPrint:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mFileDisposition="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mFileDisposition:Lcom/sec/internal/ims/im/FileDisposition;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1175
    return-object v0
.end method

.method public updateBody(Ljava/lang/String;)V
    .locals 1
    .param p1, "body"    # Ljava/lang/String;

    .line 550
    iput-object p1, p0, Lcom/sec/internal/ims/im/FtMessage;->mBody:Ljava/lang/String;

    .line 551
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtMessage;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 552
    return-void
.end method

.method public updateQueued()V
    .locals 2

    .line 627
    sget-object v0, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "updateQueued"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 628
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mStateMachine:Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;

    const/16 v1, 0xe

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->sendMessage(Landroid/os/Message;)V

    .line 629
    return-void
.end method

.method public updateResumeableOptionCode(I)V
    .locals 1
    .param p1, "resumeable"    # I

    .line 640
    iget v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mResumableOptionCode:I

    if-eq v0, p1, :cond_0

    .line 641
    iput p1, p0, Lcom/sec/internal/ims/im/FtMessage;->mResumableOptionCode:I

    .line 642
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtMessage;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 644
    :cond_0
    return-void
.end method

.method public updateState()V
    .locals 2

    .line 632
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMessage;->getStateId()I

    move-result v0

    .line 633
    .local v0, "stateId":I
    iget v1, p0, Lcom/sec/internal/ims/im/FtMessage;->mStateId:I

    if-eq v1, v0, :cond_0

    .line 634
    iput v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mStateId:I

    .line 635
    sget-object v1, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/im/FtMessage;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 637
    :cond_0
    return-void
.end method

.method public updateTransferredBytes(J)V
    .locals 1
    .param p1, "bytes"    # J

    .line 647
    iput-wide p1, p0, Lcom/sec/internal/ims/im/FtMessage;->mTransferredBytes:J

    .line 648
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/FtMessage;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 649
    return-void
.end method

.method protected validateFileResizeResponse(Lcom/sec/internal/ims/im/event/FileResizeResponse;)Z
    .locals 7
    .param p1, "resizeResponse"    # Lcom/sec/internal/ims/im/event/FileResizeResponse;

    .line 1027
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/FtMessage;->mIsSlmSvcMsg:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1028
    sget-object v0, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "validateFileResizeResponse called for non SLM msg, return"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1030
    return v1

    .line 1032
    :cond_0
    iget-boolean v0, p1, Lcom/sec/internal/ims/im/event/FileResizeResponse;->isResizeSuccessful:Z

    const-string/jumbo v2, "validateFileResizeResponse File resizing failed id:"

    if-nez v0, :cond_1

    .line 1033
    sget-object v0, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/im/FtMessage;->mId:I

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1034
    return v1

    .line 1036
    :cond_1
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/FileResizeResponse;->resizedFilePath:Ljava/lang/String;

    if-nez v0, :cond_2

    .line 1037
    sget-object v0, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "validateFileResizeResponse no resized filepath, id:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/im/FtMessage;->mId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1038
    return v1

    .line 1040
    :cond_2
    new-instance v0, Ljava/io/File;

    iget-object v3, p1, Lcom/sec/internal/ims/im/event/FileResizeResponse;->resizedFilePath:Ljava/lang/String;

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1041
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v3

    iget-object v5, p0, Lcom/sec/internal/ims/im/FtMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImConfig;->getSlmMaxMsgSize()J

    move-result-wide v5

    cmp-long v3, v3, v5

    if-lez v3, :cond_3

    goto :goto_0

    .line 1046
    :cond_3
    const/4 v1, 0x1

    return v1

    .line 1042
    :cond_4
    :goto_0
    sget-object v3, Lcom/sec/internal/ims/im/FtMessage;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/im/FtMessage;->mId:I

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", length:"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1043
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1042
    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1044
    return v1
.end method
