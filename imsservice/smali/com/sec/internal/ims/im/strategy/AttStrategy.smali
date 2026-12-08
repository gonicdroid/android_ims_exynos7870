.class public final Lcom/sec/internal/ims/im/strategy/AttStrategy;
.super Lcom/sec/internal/ims/im/strategy/DefaultRCSMnoStrategy;
.source "AttStrategy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/im/strategy/AttStrategy$AttFtCancelReasonResumableOptionCodeMap;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final CONSECUTIVE_SUBSCRIBE_THRESHOLD:I

.field private final LIMITED_SUBSCRIBE_INTERVAL:I

.field private final MAX_RETRY_COUNT:I

.field private final RETRY_AFTER_MAX:I

.field private final mForceRefreshRemoteCapa:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Lcom/sec/internal/ims/im/ImError;",
            ">;"
        }
    .end annotation
.end field

.field private final mFtHttpMOSessionRetryTimerList:[I

.field private final mFtResumeRetryMOTimerList:[I

.field private final mFtResumeRetryMTTimerList:[I

.field private final mReconfigurationTimerList:[J

.field private final mRetryNeededErrorsForFt:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Lcom/sec/internal/ims/im/ImError;",
            ">;"
        }
    .end annotation
.end field

.field private final mRetryNeededErrorsForIm:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Lcom/sec/internal/ims/im/ImError;",
            ">;"
        }
    .end annotation
.end field

.field private final mRetryNeededFT_changecontact:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Lcom/sec/internal/ims/im/ImError;",
            ">;"
        }
    .end annotation
.end field

.field private final mRetryNeededFT_retryafter:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Lcom/sec/internal/ims/im/ImError;",
            ">;"
        }
    .end annotation
.end field

.field private final mRetryNeededIM_changecontact:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Lcom/sec/internal/ims/im/ImError;",
            ">;"
        }
    .end annotation
.end field

.field private final mRetryNeededIM_retryafter:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Lcom/sec/internal/ims/im/ImError;",
            ">;"
        }
    .end annotation
.end field

.field private final mSubscriptionQueue:Ljava/util/concurrent/ArrayBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ArrayBlockingQueue<",
            "Lcom/sec/internal/ims/presence/PresenceModule$Subscription;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 56
    const-class v0, Lcom/sec/internal/ims/im/strategy/AttStrategy;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneId"    # I

    .line 86
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/im/strategy/DefaultRCSMnoStrategy;-><init>(Landroid/content/Context;I)V

    .line 57
    const/4 v0, 0x1

    iput v0, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->MAX_RETRY_COUNT:I

    .line 58
    const/16 v1, 0xa

    iput v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->CONSECUTIVE_SUBSCRIBE_THRESHOLD:I

    .line 59
    const/16 v2, 0x3e8

    iput v2, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->LIMITED_SUBSCRIBE_INTERVAL:I

    .line 60
    const/4 v2, 0x4

    iput v2, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->RETRY_AFTER_MAX:I

    .line 62
    new-instance v2, Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-direct {v2, v1, v0}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(IZ)V

    iput-object v2, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mSubscriptionQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 65
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededErrorsForIm:Ljava/util/HashSet;

    .line 66
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededIM_retryafter:Ljava/util/HashSet;

    .line 67
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededIM_changecontact:Ljava/util/HashSet;

    .line 68
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededFT_retryafter:Ljava/util/HashSet;

    .line 69
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededFT_changecontact:Ljava/util/HashSet;

    .line 70
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededErrorsForFt:Ljava/util/HashSet;

    .line 71
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mForceRefreshRemoteCapa:Ljava/util/HashSet;

    .line 74
    const/4 v1, 0x6

    new-array v1, v1, [I

    fill-array-data v1, :array_0

    iput-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mFtResumeRetryMTTimerList:[I

    .line 77
    new-array v1, v0, [I

    const/4 v2, 0x0

    aput v0, v1, v2

    iput-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mFtResumeRetryMOTimerList:[I

    .line 80
    const/4 v0, 0x3

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    iput-object v0, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mFtHttpMOSessionRetryTimerList:[I

    .line 83
    const/4 v0, 0x5

    new-array v0, v0, [J

    fill-array-data v0, :array_2

    iput-object v0, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mReconfigurationTimerList:[J

    .line 87
    invoke-direct {p0}, Lcom/sec/internal/ims/im/strategy/AttStrategy;->init()V

    .line 88
    return-void

    :array_0
    .array-data 4
        0x1
        0x258
        0xe10
        0x15180
        0x2a300
        0x3f480
    .end array-data

    :array_1
    .array-data 4
        0x0
        0xa
        0x14
    .end array-data

    :array_2
    .array-data 8
        0x0
        0xdbba00
        0x1b77400
        0x36ee800
        0x6ddd000
    .end array-data
.end method

.method private findMatchingCapabilities(Lcom/sec/ims/util/ImsUri;[Lcom/sec/ims/options/Capabilities;)Lcom/sec/ims/options/Capabilities;
    .locals 5
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "capexList"    # [Lcom/sec/ims/options/Capabilities;

    .line 241
    const/4 v0, 0x0

    if-nez p2, :cond_0

    .line 242
    sget-object v1, Lcom/sec/internal/ims/im/strategy/AttStrategy;->TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mPhoneId:I

    const-string v3, "findMatchingCapabilities: capexList is null"

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 243
    return-object v0

    .line 245
    :cond_0
    array-length v1, p2

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p2, v2

    .line 246
    .local v3, "capex":Lcom/sec/ims/options/Capabilities;
    invoke-virtual {v3}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v4

    invoke-virtual {v4, p1}, Lcom/sec/ims/util/ImsUri;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 247
    return-object v3

    .line 245
    .end local v3    # "capex":Lcom/sec/ims/options/Capabilities;
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 250
    :cond_2
    return-object v0
.end method

.method private getResumableOptionGroupFt(Lcom/sec/internal/ims/im/CancelReason;Lcom/sec/internal/ims/im/ImDirection;)Lcom/sec/internal/ims/im/FtResumableOption;
    .locals 4
    .param p1, "cancelreason"    # Lcom/sec/internal/ims/im/CancelReason;
    .param p2, "direction"    # Lcom/sec/internal/ims/im/ImDirection;

    .line 451
    sget-object v0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getResumableOptionGroupFt, cancelreason: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/CancelReason;->getId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " direction:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 452
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 451
    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 453
    sget-object v0, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne p2, v0, :cond_0

    sget-object v0, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_REMOTE:Lcom/sec/internal/ims/im/CancelReason;

    if-ne p1, v0, :cond_0

    .line 454
    sget-object v0, Lcom/sec/internal/ims/im/FtResumableOption;->NOTRESUMABLE:Lcom/sec/internal/ims/im/FtResumableOption;

    return-object v0

    .line 455
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_USER:Lcom/sec/internal/ims/im/CancelReason;

    if-ne p1, v0, :cond_1

    .line 456
    sget-object v0, Lcom/sec/internal/ims/im/FtResumableOption;->MANUALLY_RESUMABLE_ONLY:Lcom/sec/internal/ims/im/FtResumableOption;

    return-object v0

    .line 457
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    if-eq p1, v0, :cond_3

    sget-object v0, Lcom/sec/internal/ims/im/CancelReason;->DEVICE_UNREGISTERED:Lcom/sec/internal/ims/im/CancelReason;

    if-ne p1, v0, :cond_2

    goto :goto_0

    .line 463
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/im/FtResumableOption;->MANUALLY_RESUMABLE_ONLY:Lcom/sec/internal/ims/im/FtResumableOption;

    return-object v0

    .line 459
    :cond_3
    :goto_0
    sget-object v0, Lcom/sec/internal/ims/im/FtResumableOption;->MANUALLY_AUTOMATICALLY_RESUMABLE:Lcom/sec/internal/ims/im/FtResumableOption;

    return-object v0
.end method

.method private getResumableOptionSingleFt(Lcom/sec/internal/ims/im/CancelReason;Lcom/sec/internal/ims/im/ImDirection;)Lcom/sec/internal/ims/im/FtResumableOption;
    .locals 4
    .param p1, "cancelreason"    # Lcom/sec/internal/ims/im/CancelReason;
    .param p2, "direction"    # Lcom/sec/internal/ims/im/ImDirection;

    .line 438
    sget-object v0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getResumableOptionSingleFt, cancelreason: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/CancelReason;->getId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " direction:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 439
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 438
    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 440
    nop

    .line 441
    invoke-static {p1}, Lcom/sec/internal/ims/im/strategy/AttStrategy$AttFtCancelReasonResumableOptionCodeMap;->translateCancelReason(Lcom/sec/internal/ims/im/CancelReason;)Lcom/sec/internal/ims/im/FtResumableOption;

    move-result-object v0

    .line 442
    .local v0, "resumeOption":Lcom/sec/internal/ims/im/FtResumableOption;
    if-nez v0, :cond_0

    .line 443
    sget-object v1, Lcom/sec/internal/ims/im/FtResumableOption;->NOTRESUMABLE:Lcom/sec/internal/ims/im/FtResumableOption;

    return-object v1

    .line 445
    :cond_0
    return-object v0
.end method

.method private handleSendingFtHttpMessageFailure(Lcom/sec/internal/ims/im/ImError;I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    .locals 3
    .param p1, "imError"    # Lcom/sec/internal/ims/im/ImError;
    .param p2, "currentRetryCount"    # I

    .line 170
    invoke-virtual {p0, p2, p1}, Lcom/sec/internal/ims/im/strategy/AttStrategy;->getFtHttpSessionRetryTimer(ILcom/sec/internal/ims/im/ImError;)I

    move-result v0

    .line 172
    .local v0, "ftSessionRetryTimer":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 173
    new-instance v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v2, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->DISPLAY_ERROR:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v1, v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v1

    .line 174
    :cond_0
    if-nez v0, :cond_1

    .line 175
    new-instance v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v2, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->RETRY_IMMEDIATE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v1, v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v1

    .line 177
    :cond_1
    new-instance v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v2, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->RETRY_AFTER:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v1, v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v1
.end method

.method private init()V
    .locals 4

    .line 92
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mPhoneId:I

    .line 93
    const-string/jumbo v2, "rcs_phase_version"

    const-string v3, ""

    invoke-static {v0, v1, v2, v3}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 96
    .local v0, "rcsPhaseVersion":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededErrorsForIm:Ljava/util/HashSet;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->GONE:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 97
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededErrorsForIm:Ljava/util/HashSet;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->UNSUPPORTED_URI_SCHEME:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 98
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededErrorsForIm:Ljava/util/HashSet;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->NETWORK_ERROR:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 99
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededErrorsForIm:Ljava/util/HashSet;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->BAD_GATEWAY:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 100
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededErrorsForIm:Ljava/util/HashSet;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->MSRP_DO_NOT_SEND_THIS_MESSAGE:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 101
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededErrorsForIm:Ljava/util/HashSet;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->REQUEST_PENDING:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 102
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededErrorsForIm:Ljava/util/HashSet;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->TRANSACTION_DOESNT_EXIST:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 103
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededErrorsForIm:Ljava/util/HashSet;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->TRANSACTION_DOESNT_EXIST_RETRY_FALLBACK:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 104
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededErrorsForIm:Ljava/util/HashSet;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->LOOP_DETECTED:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 105
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededErrorsForIm:Ljava/util/HashSet;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->TOO_MANY_HOPS:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 107
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededErrorsForFt:Ljava/util/HashSet;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_RETRY_FALLBACK:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 109
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededErrorsForFt:Ljava/util/HashSet;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->UNSUPPORTED_URI_SCHEME:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 110
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededErrorsForFt:Ljava/util/HashSet;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->BAD_GATEWAY:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 111
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededErrorsForFt:Ljava/util/HashSet;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->REQUEST_PENDING:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 112
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededErrorsForFt:Ljava/util/HashSet;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->TRANSACTION_DOESNT_EXIST:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 113
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededErrorsForFt:Ljava/util/HashSet;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->TRANSACTION_DOESNT_EXIST_RETRY_FALLBACK:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 114
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededErrorsForFt:Ljava/util/HashSet;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->GONE:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 115
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededErrorsForFt:Ljava/util/HashSet;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->LOOP_DETECTED:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 116
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededErrorsForFt:Ljava/util/HashSet;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->TOO_MANY_HOPS:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 119
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededFT_retryafter:Ljava/util/HashSet;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->INTERNAL_SERVER_ERROR:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 120
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededFT_retryafter:Ljava/util/HashSet;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->SERVICE_UNAVAILABLE:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 121
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededFT_retryafter:Ljava/util/HashSet;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->BUSY_EVERYWHERE:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 122
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededIM_retryafter:Ljava/util/HashSet;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->INTERNAL_SERVER_ERROR:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 123
    const-string v1, "RCS_ATT_PHASE2"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 124
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededIM_retryafter:Ljava/util/HashSet;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->SERVICE_UNAVAILABLE:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 126
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededIM_retryafter:Ljava/util/HashSet;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->BUSY_EVERYWHERE:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 128
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededFT_changecontact:Ljava/util/HashSet;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->MULTIPLE_CHOICES:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 129
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededFT_changecontact:Ljava/util/HashSet;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->MOVED_PERMANENTLY:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 130
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededFT_changecontact:Ljava/util/HashSet;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->MOVED_TEMPORARILY:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 131
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededFT_changecontact:Ljava/util/HashSet;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->USE_PROXY:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 132
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededIM_changecontact:Ljava/util/HashSet;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->MULTIPLE_CHOICES:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 133
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededIM_changecontact:Ljava/util/HashSet;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->MOVED_PERMANENTLY:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 134
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededIM_changecontact:Ljava/util/HashSet;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->MOVED_TEMPORARILY:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 135
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededIM_changecontact:Ljava/util/HashSet;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->USE_PROXY:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 137
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mForceRefreshRemoteCapa:Ljava/util/HashSet;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->REMOTE_USER_INVALID:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 138
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mForceRefreshRemoteCapa:Ljava/util/HashSet;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->GONE:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 139
    return-void
.end method


# virtual methods
.method public calSubscribeDelayTime(Lcom/sec/internal/ims/presence/PresenceModule$Subscription;)J
    .locals 11
    .param p1, "subscription"    # Lcom/sec/internal/ims/presence/PresenceModule$Subscription;

    .line 469
    sget-object v0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mPhoneId:I

    const-string v2, "calSubscribeDelayTime"

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 473
    const-wide/16 v0, 0x0

    :try_start_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->clone()Lcom/sec/internal/ims/presence/PresenceModule$Subscription;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_1

    .line 477
    .local v2, "s":Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    nop

    .line 479
    iget-object v3, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mSubscriptionQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v3}, Ljava/util/concurrent/ArrayBlockingQueue;->remainingCapacity()I

    move-result v3

    if-nez v3, :cond_3

    .line 480
    sget-object v3, Lcom/sec/internal/ims/im/strategy/AttStrategy;->TAG:Ljava/lang/String;

    iget v4, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mPhoneId:I

    const-string v5, "calSubscribeDelayTime: threshold is maxed"

    invoke-static {v3, v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 482
    const/4 v3, 0x0

    .line 483
    .local v3, "timestamp":Ljava/util/Date;
    iget-object v4, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mSubscriptionQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v4}, Ljava/util/concurrent/ArrayBlockingQueue;->peek()Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 484
    iget-object v4, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mSubscriptionQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v4}, Ljava/util/concurrent/ArrayBlockingQueue;->peek()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;

    invoke-virtual {v4}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getTimestamp()Ljava/util/Date;

    move-result-object v3

    .line 486
    :cond_0
    const-wide/16 v4, 0x0

    .line 487
    .local v4, "offset":J
    if-eqz v3, :cond_1

    .line 488
    invoke-virtual {v2}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getTimestamp()Ljava/util/Date;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/Date;->getTime()J

    move-result-wide v6

    invoke-virtual {v3}, Ljava/util/Date;->getTime()J

    move-result-wide v8

    sub-long v4, v6, v8

    .line 490
    sget-object v6, Lcom/sec/internal/ims/im/strategy/AttStrategy;->TAG:Ljava/lang/String;

    iget v7, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mPhoneId:I

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "calSubscribeDelayTime: interval from "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 492
    invoke-virtual {v3}, Ljava/util/Date;->getTime()J

    move-result-wide v9

    invoke-virtual {v8, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, " to "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 493
    invoke-virtual {v2}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getTimestamp()Ljava/util/Date;

    move-result-object v9

    invoke-virtual {v9}, Ljava/util/Date;->getTime()J

    move-result-wide v9

    invoke-virtual {v8, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, ", offset "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 490
    invoke-static {v6, v7, v8}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 495
    :cond_1
    const-wide/16 v6, 0x3e8

    cmp-long v8, v4, v6

    if-gez v8, :cond_2

    .line 496
    sub-long/2addr v6, v4

    return-wide v6

    .line 500
    :cond_2
    :try_start_1
    iget-object v6, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mSubscriptionQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v6}, Ljava/util/concurrent/ArrayBlockingQueue;->take()Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    .line 503
    goto :goto_0

    .line 501
    :catch_0
    move-exception v6

    .line 502
    .local v6, "e":Ljava/lang/InterruptedException;
    sget-object v7, Lcom/sec/internal/ims/im/strategy/AttStrategy;->TAG:Ljava/lang/String;

    iget v8, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mPhoneId:I

    const-string v9, "calSubscribeDelayTime: current queue is empty"

    invoke-static {v7, v8, v9}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 506
    .end local v3    # "timestamp":Ljava/util/Date;
    .end local v4    # "offset":J
    .end local v6    # "e":Ljava/lang/InterruptedException;
    :cond_3
    :goto_0
    iget-object v3, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mSubscriptionQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v3, v2}, Ljava/util/concurrent/ArrayBlockingQueue;->add(Ljava/lang/Object;)Z

    .line 507
    return-wide v0

    .line 474
    .end local v2    # "s":Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    :catch_1
    move-exception v2

    .line 475
    .local v2, "e":Ljava/lang/CloneNotSupportedException;
    invoke-virtual {v2}, Ljava/lang/CloneNotSupportedException;->printStackTrace()V

    .line 476
    return-wide v0
.end method

.method public calThrottledPublishRetryDelayTime(JJ)J
    .locals 9
    .param p1, "lastPublishTimestamp"    # J
    .param p3, "sourceThrottlePublish"    # J

    .line 594
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    .line 596
    .local v0, "current":Ljava/util/Date;
    const-wide/16 v1, 0x0

    cmp-long v3, p3, v1

    if-lez v3, :cond_0

    cmp-long v3, p1, v1

    if-lez v3, :cond_0

    .line 597
    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v3

    sub-long/2addr v3, p1

    const-wide/16 v5, 0x3e8

    mul-long v7, p3, v5

    cmp-long v3, v3, v7

    if-gez v3, :cond_0

    .line 598
    mul-long/2addr v5, p3

    add-long/2addr v5, p1

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v1

    sub-long/2addr v5, v1

    .line 599
    .local v5, "retry":J
    sget-object v1, Lcom/sec/internal/ims/im/strategy/AttStrategy;->TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mPhoneId:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "calThrottledPublishRetryDelayTime: throttled. retry in "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, "ms"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 600
    return-wide v5

    .line 603
    .end local v5    # "retry":J
    :cond_0
    return-wide v1
.end method

.method public checkCapability(Ljava/util/Set;J)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    .locals 11
    .param p2, "features"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;J)",
            "Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;"
        }
    .end annotation

    .line 212
    .local p1, "uris":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/strategy/AttStrategy;->getCapDiscModule()Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    move-result-object v6

    .line 213
    .local v6, "capDiscModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    iget v7, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mPhoneId:I

    .line 214
    .local v7, "phoneId":I
    if-nez v6, :cond_0

    .line 215
    sget-object v0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mPhoneId:I

    const-string v2, "checkCapability: capDiscModule is null"

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 216
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_SLM:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v0

    .line 219
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 220
    .local v1, "urisList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    sget-object v2, Lcom/sec/ims/options/CapabilityRefreshType;->ONLY_IF_NOT_FRESH:Lcom/sec/ims/options/CapabilityRefreshType;

    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_OFFLINE_RCS_USER:I

    int-to-long v3, v0

    move-object v0, v6

    move v5, v7

    invoke-virtual/range {v0 .. v5}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilities(Ljava/util/List;Lcom/sec/ims/options/CapabilityRefreshType;JI)[Lcom/sec/ims/options/Capabilities;

    move-result-object v0

    .line 223
    .local v0, "capexList":[Lcom/sec/ims/options/Capabilities;
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/util/ImsUri;

    .line 224
    .local v3, "uri":Lcom/sec/ims/util/ImsUri;
    invoke-direct {p0, v3, v0}, Lcom/sec/internal/ims/im/strategy/AttStrategy;->findMatchingCapabilities(Lcom/sec/ims/util/ImsUri;[Lcom/sec/ims/options/Capabilities;)Lcom/sec/ims/options/Capabilities;

    move-result-object v4

    .line 225
    .local v4, "caps":Lcom/sec/ims/options/Capabilities;
    if-eqz v4, :cond_2

    .line 226
    invoke-virtual {v4}, Lcom/sec/ims/options/Capabilities;->isAvailable()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-virtual {p0, v4, p2, p3}, Lcom/sec/internal/ims/im/strategy/AttStrategy;->hasOneOfFeaturesAvailable(Lcom/sec/ims/options/Capabilities;J)Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_1

    .line 236
    .end local v3    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v4    # "caps":Lcom/sec/ims/options/Capabilities;
    :cond_1
    goto :goto_0

    .line 228
    .restart local v3    # "uri":Lcom/sec/ims/util/ImsUri;
    .restart local v4    # "caps":Lcom/sec/ims/options/Capabilities;
    :cond_2
    :goto_1
    sget-object v2, Lcom/sec/internal/ims/im/strategy/AttStrategy;->TAG:Ljava/lang/String;

    iget v5, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mPhoneId:I

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "checkCapability: No capabilities for "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 229
    invoke-static {}, Lcom/sec/internal/ims/util/IMSLog;->isShipBuild()Z

    move-result v9

    if-eqz v9, :cond_3

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->toStringLimit()Ljava/lang/String;

    move-result-object v9

    goto :goto_2

    :cond_3
    move-object v9, v3

    :goto_2
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 230
    if-nez v4, :cond_4

    const-string v9, ""

    goto :goto_3

    :cond_4
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, ": isAvailable="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Lcom/sec/ims/options/Capabilities;->isAvailable()Z

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    :goto_3
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 228
    invoke-static {v2, v5, v8}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 231
    const/high16 v2, 0x120b0000

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget v8, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mPhoneId:I

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ","

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, ",NOCAP,"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 232
    if-eqz v3, :cond_5

    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->toStringLimit()Ljava/lang/String;

    move-result-object v8

    goto :goto_4

    :cond_5
    const-string/jumbo v8, "xx"

    :goto_4
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 231
    invoke-static {v2, v5}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 234
    new-instance v2, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v5, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_SLM:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v2, v5}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v2

    .line 237
    .end local v3    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v4    # "caps":Lcom/sec/ims/options/Capabilities;
    :cond_6
    new-instance v2, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v3, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NONE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v2, v3}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v2
.end method

.method public checkCapability(Ljava/util/Set;JLcom/sec/internal/ims/im/ChatData$ChatType;Z)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    .locals 4
    .param p2, "capability"    # J
    .param p4, "chatType"    # Lcom/sec/internal/ims/im/ChatData$ChatType;
    .param p5, "isBroadcastMsg"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;J",
            "Lcom/sec/internal/ims/im/ChatData$ChatType;",
            "Z)",
            "Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;"
        }
    .end annotation

    .line 197
    .local p1, "uris":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    sget-object v0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "checkCapability->capability:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ", isBroadcastMsg:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 201
    invoke-static {p4}, Lcom/sec/internal/ims/im/ChatData$ChatType;->isGroupChat(Lcom/sec/internal/ims/im/ChatData$ChatType;)Z

    move-result v0

    if-eqz v0, :cond_0

    if-eqz p5, :cond_0

    .line 202
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_SLM:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v0

    .line 204
    :cond_0
    invoke-static {p4}, Lcom/sec/internal/ims/im/ChatData$ChatType;->isGroupChatIdBasedGroupChat(Lcom/sec/internal/ims/im/ChatData$ChatType;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 205
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NONE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v0

    .line 207
    :cond_1
    invoke-virtual {p0, p1, p2, p3}, Lcom/sec/internal/ims/im/strategy/AttStrategy;->checkCapability(Ljava/util/Set;J)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    move-result-object v0

    return-object v0
.end method

.method public checkMasterSwitchOff(Landroid/content/Context;I)Z
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneId"    # I

    .line 680
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mPhoneId:I

    .line 681
    const-string/jumbo v2, "rcs_phase_version"

    const-string v3, ""

    invoke-static {v0, v1, v2, v3}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 682
    .local v0, "rcsPhaseVersion":Ljava/lang/String;
    const-string v1, "RCS_ATT_PHASE2"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    const-string/jumbo v1, "rcs"

    invoke-static {p1, v1, p2}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    if-eq v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    return v2
.end method

.method public checkNeedParsing(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "number"    # Ljava/lang/String;

    .line 794
    if-eqz p1, :cond_1

    const-string v0, "*67"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "*82"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 795
    :cond_0
    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 796
    sget-object v0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mPhoneId:I

    const-string/jumbo v2, "parsing for special character"

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 798
    :cond_1
    return-object p1
.end method

.method public forceRefreshCapability(Ljava/util/Set;ZLcom/sec/internal/ims/im/ImError;)V
    .locals 10
    .param p2, "remoteOnline"    # Z
    .param p3, "error"    # Lcom/sec/internal/ims/im/ImError;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;Z",
            "Lcom/sec/internal/ims/im/ImError;",
            ")V"
        }
    .end annotation

    .line 400
    .local p1, "uris":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/strategy/AttStrategy;->getCapDiscModule()Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    move-result-object v6

    .line 401
    .local v6, "capDiscModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    iget v7, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mPhoneId:I

    .line 402
    .local v7, "phoneId":I
    if-nez v6, :cond_0

    .line 403
    sget-object v0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mPhoneId:I

    const-string v2, "forceRefreshCapability: capDiscModule is null"

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 404
    return-void

    .line 407
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mPhoneId:I

    const-string v2, "forceRefreshCapability"

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 408
    sget-object v0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "forceRefreshCapability: uris "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 409
    if-eqz p2, :cond_1

    .line 410
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 411
    .local v1, "uriList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    sget-object v2, Lcom/sec/ims/options/CapabilityRefreshType;->ONLY_IF_NOT_FRESH:Lcom/sec/ims/options/CapabilityRefreshType;

    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_FT_SERVICE:I

    sget v3, Lcom/sec/ims/options/Capabilities;->FEATURE_CHAT_CPM:I

    or-int/2addr v0, v3

    int-to-long v3, v0

    move-object v0, v6

    move v5, v7

    invoke-virtual/range {v0 .. v5}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilities(Ljava/util/List;Lcom/sec/ims/options/CapabilityRefreshType;JI)[Lcom/sec/ims/options/Capabilities;

    .line 416
    .end local v1    # "uriList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    :cond_1
    if-eqz p3, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mForceRefreshRemoteCapa:Ljava/util/HashSet;

    invoke-virtual {v0, p3}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 417
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 418
    .local v1, "urilist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    sget-object v2, Lcom/sec/ims/options/CapabilityRefreshType;->ALWAYS_FORCE_REFRESH:Lcom/sec/ims/options/CapabilityRefreshType;

    sget-wide v3, Lcom/sec/ims/options/Capabilities;->FEATURE_CHATBOT_COMMUNICATION:J

    sget-wide v8, Lcom/sec/ims/options/Capabilities;->FEATURE_CHATBOT_STANDALONE_MSG:J

    or-long/2addr v3, v8

    move-object v0, v6

    move v5, v7

    invoke-virtual/range {v0 .. v5}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilities(Ljava/util/List;Lcom/sec/ims/options/CapabilityRefreshType;JI)[Lcom/sec/ims/options/Capabilities;

    .line 422
    .end local v1    # "urilist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    :cond_2
    return-void
.end method

.method public getFtHttpRetryInterval(II)I
    .locals 1
    .param p1, "interval"    # I
    .param p2, "retryCount"    # I

    .line 675
    if-nez p2, :cond_0

    const/4 v0, 0x5

    goto :goto_0

    :cond_0
    const/4 v0, 0x3

    :goto_0
    return v0
.end method

.method public getFtHttpSessionRetryTimer(ILcom/sec/internal/ims/im/ImError;)I
    .locals 3
    .param p1, "retryCount"    # I
    .param p2, "result"    # Lcom/sec/internal/ims/im/ImError;

    .line 643
    sget-object v0, Lcom/sec/internal/ims/im/ImError;->MSRP_UNKNOWN_CONTENT_TYPE:Lcom/sec/internal/ims/im/ImError;

    const/4 v1, -0x1

    if-eq v0, p2, :cond_2

    sget-object v0, Lcom/sec/internal/ims/im/ImError;->MSRP_TRANSACTION_TIMED_OUT:Lcom/sec/internal/ims/im/ImError;

    if-ne v0, p2, :cond_0

    goto :goto_0

    .line 648
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mFtHttpMOSessionRetryTimerList:[I

    array-length v2, v0

    if-ge p1, v2, :cond_1

    .line 649
    aget v0, v0, p1

    return v0

    .line 651
    :cond_1
    return v1

    .line 645
    :cond_2
    :goto_0
    return v1
.end method

.method public getFtMsrpRetryStrategy(ILcom/sec/internal/ims/im/ImError;ILcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;
    .locals 1
    .param p1, "currentRetryCount"    # I
    .param p2, "error"    # Lcom/sec/internal/ims/im/ImError;
    .param p3, "retryAfter"    # I
    .param p4, "newContact"    # Lcom/sec/ims/util/ImsUri;

    .line 316
    const/4 v0, 0x1

    if-ge p1, v0, :cond_4

    .line 317
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededErrorsForFt:Ljava/util/HashSet;

    invoke-virtual {v0, p2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 318
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->RETRY_IMMEDIATE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    return-object v0

    .line 319
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededFT_retryafter:Ljava/util/HashSet;

    invoke-virtual {v0, p2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 320
    if-lez p3, :cond_1

    const/4 v0, 0x4

    if-gt p3, v0, :cond_1

    .line 321
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->RETRY_AFTER:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    return-object v0

    .line 323
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NO_RETRY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    return-object v0

    .line 325
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededFT_changecontact:Ljava/util/HashSet;

    invoke-virtual {v0, p2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 326
    if-eqz p4, :cond_3

    .line 327
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->RETRY_WITH_NEW_CONTACT_HEADER:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    return-object v0

    .line 329
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NO_RETRY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    return-object v0

    .line 333
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NO_RETRY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    return-object v0
.end method

.method public getNextFileTransferAutoResumeTimer(Lcom/sec/internal/ims/im/ImDirection;I)I
    .locals 2
    .param p1, "direction"    # Lcom/sec/internal/ims/im/ImDirection;
    .param p2, "retryCount"    # I

    .line 581
    sget-object v0, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mFtResumeRetryMTTimerList:[I

    array-length v1, v0

    if-ge p2, v1, :cond_0

    .line 582
    aget v0, v0, p2

    return v0

    .line 583
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne p1, v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mFtResumeRetryMOTimerList:[I

    array-length v1, v0

    if-ge p2, v1, :cond_1

    .line 585
    aget v0, v0, p2

    return v0

    .line 587
    :cond_1
    const/4 v0, -0x1

    return v0
.end method

.method public getRetryStrategy(ILcom/sec/internal/ims/im/ImError;ILcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/ChatData$ChatType;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;
    .locals 1
    .param p1, "currentRetryCount"    # I
    .param p2, "error"    # Lcom/sec/internal/ims/im/ImError;
    .param p3, "retryAfter"    # I
    .param p4, "newContact"    # Lcom/sec/ims/util/ImsUri;
    .param p5, "chatType"    # Lcom/sec/internal/ims/im/ChatData$ChatType;

    .line 293
    const/4 v0, 0x1

    if-ge p1, v0, :cond_4

    .line 294
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededErrorsForIm:Ljava/util/HashSet;

    invoke-virtual {v0, p2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 295
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->RETRY_IMMEDIATE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    return-object v0

    .line 296
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededIM_retryafter:Ljava/util/HashSet;

    invoke-virtual {v0, p2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 297
    if-lez p3, :cond_1

    const/4 v0, 0x4

    if-gt p3, v0, :cond_1

    .line 298
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->RETRY_AFTER:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    return-object v0

    .line 300
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NO_RETRY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    return-object v0

    .line 302
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mRetryNeededIM_changecontact:Ljava/util/HashSet;

    invoke-virtual {v0, p2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 303
    if-eqz p4, :cond_3

    .line 304
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->RETRY_WITH_NEW_CONTACT_HEADER:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    return-object v0

    .line 306
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NO_RETRY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    return-object v0

    .line 310
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NO_RETRY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    return-object v0
.end method

.method public getUploadedFileFallbackSLMTech()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    .locals 2

    .line 808
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v0
.end method

.method public getftResumableOption(Lcom/sec/internal/ims/im/CancelReason;ZLcom/sec/internal/ims/im/ImDirection;I)Lcom/sec/internal/ims/im/FtResumableOption;
    .locals 1
    .param p1, "cancelreason"    # Lcom/sec/internal/ims/im/CancelReason;
    .param p2, "isGroup"    # Z
    .param p3, "direction"    # Lcom/sec/internal/ims/im/ImDirection;
    .param p4, "transferMech"    # I

    .line 427
    if-nez p1, :cond_0

    .line 428
    sget-object v0, Lcom/sec/internal/ims/im/FtResumableOption;->NOTRESUMABLE:Lcom/sec/internal/ims/im/FtResumableOption;

    return-object v0

    .line 429
    :cond_0
    if-eqz p2, :cond_1

    .line 430
    invoke-direct {p0, p1, p3}, Lcom/sec/internal/ims/im/strategy/AttStrategy;->getResumableOptionGroupFt(Lcom/sec/internal/ims/im/CancelReason;Lcom/sec/internal/ims/im/ImDirection;)Lcom/sec/internal/ims/im/FtResumableOption;

    move-result-object v0

    return-object v0

    .line 432
    :cond_1
    invoke-direct {p0, p1, p3}, Lcom/sec/internal/ims/im/strategy/AttStrategy;->getResumableOptionSingleFt(Lcom/sec/internal/ims/im/CancelReason;Lcom/sec/internal/ims/im/ImDirection;)Lcom/sec/internal/ims/im/FtResumableOption;

    move-result-object v0

    return-object v0
.end method

.method public handleAttachFileFailure(Lcom/sec/internal/ims/im/ImSession$ClosedReason;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    .locals 2
    .param p1, "close"    # Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    .line 780
    sget-object v0, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->CLOSED_WITH_480_REASON_CODE:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    if-ne p1, v0, :cond_0

    .line 781
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v0

    .line 783
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_SLM:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v0
.end method

.method public handleFtFailure(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/ChatData$ChatType;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    .locals 5
    .param p1, "ftError"    # Lcom/sec/internal/ims/im/ImError;
    .param p2, "chatType"    # Lcom/sec/internal/ims/im/ChatData$ChatType;

    .line 743
    const/4 v0, 0x5

    new-array v0, v0, [Lcom/sec/internal/ims/im/ImError;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->REMOTE_PARTY_DECLINED:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_NO_WARNING_HEADER:Lcom/sec/internal/ims/im/ImError;

    const/4 v3, 0x1

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->REMOTE_PARTY_CANCELED:Lcom/sec/internal/ims/im/ImError;

    const/4 v4, 0x2

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_SERVICE_NOT_AUTHORISED:Lcom/sec/internal/ims/im/ImError;

    const/4 v4, 0x3

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->SESSION_DOESNT_EXIST:Lcom/sec/internal/ims/im/ImError;

    const/4 v4, 0x4

    aput-object v1, v0, v4

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/im/ImError;->isOneOf([Lcom/sec/internal/ims/im/ImError;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 746
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->DISPLAY_ERROR:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v0

    .line 747
    :cond_0
    new-array v0, v3, [Lcom/sec/internal/ims/im/ImError;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_VERSION_NOT_SUPPORTED:Lcom/sec/internal/ims/im/ImError;

    aput-object v1, v0, v2

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/im/ImError;->isOneOf([Lcom/sec/internal/ims/im/ImError;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 748
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    invoke-static {p2}, Lcom/sec/internal/ims/im/ChatData$ChatType;->isGroupChatIdBasedGroupChat(Lcom/sec/internal/ims/im/ChatData$ChatType;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 749
    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->DISPLAY_ERROR:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    goto :goto_0

    :cond_1
    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    :goto_0
    invoke-direct {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    .line 748
    return-object v0

    .line 750
    :cond_2
    new-array v0, v3, [Lcom/sec/internal/ims/im/ImError;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->DEVICE_UNREGISTERED:Lcom/sec/internal/ims/im/ImError;

    aput-object v1, v0, v2

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/im/ImError;->isOneOf([Lcom/sec/internal/ims/im/ImError;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 751
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NONE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v0

    .line 752
    :cond_3
    new-array v0, v3, [Lcom/sec/internal/ims/im/ImError;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->EXCEED_MAXIMUM_RECIPIENTS:Lcom/sec/internal/ims/im/ImError;

    aput-object v1, v0, v2

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/im/ImError;->isOneOf([Lcom/sec/internal/ims/im/ImError;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 753
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->DISPLAY_ERROR:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    sget-object v2, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;->EXCEED_MAXIMUM_RECIPIENTS:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;

    invoke-direct {v0, v1, v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;)V

    return-object v0

    .line 755
    :cond_4
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    invoke-static {p2}, Lcom/sec/internal/ims/im/ChatData$ChatType;->isGroupChatIdBasedGroupChat(Lcom/sec/internal/ims/im/ChatData$ChatType;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 756
    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->DISPLAY_ERROR:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    goto :goto_1

    :cond_5
    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_SLM:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    :goto_1
    invoke-direct {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    .line 755
    return-object v0
.end method

.method public handleFtHttpRequestFailure(Lcom/sec/internal/ims/im/CancelReason;Lcom/sec/internal/ims/im/ImDirection;Z)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    .locals 3
    .param p1, "cancelReason"    # Lcom/sec/internal/ims/im/CancelReason;
    .param p2, "direction"    # Lcom/sec/internal/ims/im/ImDirection;
    .param p3, "isGroup"    # Z

    .line 658
    sget-object v0, Lcom/sec/internal/ims/im/CancelReason;->FORBIDDEN_FT_HTTP:Lcom/sec/internal/ims/im/CancelReason;

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/im/CancelReason;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 660
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/strategy/AttStrategy;->getImModule()Lcom/sec/internal/ims/im/ImModule;

    move-result-object v0

    .line 661
    .local v0, "imModule":Lcom/sec/internal/ims/im/ImModule;
    if-eqz v0, :cond_0

    .line 662
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mReconfigurationTimerList:[J

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImModule;->Reconfiguration([J)V

    .line 664
    :cond_0
    new-instance v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v2, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NONE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v1, v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v1

    .line 666
    .end local v0    # "imModule":Lcom/sec/internal/ims/im/ImModule;
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne p2, v0, :cond_2

    sget-object v0, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/im/CancelReason;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    if-nez p3, :cond_2

    .line 667
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_SLM:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v0

    .line 669
    :cond_2
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NONE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v0
.end method

.method public handleImFailure(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/ChatData$ChatType;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    .locals 6
    .param p1, "imError"    # Lcom/sec/internal/ims/im/ImError;
    .param p2, "chatType"    # Lcom/sec/internal/ims/im/ChatData$ChatType;

    .line 726
    const/4 v0, 0x3

    new-array v1, v0, [Lcom/sec/internal/ims/im/ImError;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->REMOTE_PARTY_DECLINED:Lcom/sec/internal/ims/im/ImError;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_NO_WARNING_HEADER:Lcom/sec/internal/ims/im/ImError;

    const/4 v4, 0x1

    aput-object v2, v1, v4

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->SESSION_DOESNT_EXIST:Lcom/sec/internal/ims/im/ImError;

    const/4 v5, 0x2

    aput-object v2, v1, v5

    invoke-virtual {p1, v1}, Lcom/sec/internal/ims/im/ImError;->isOneOf([Lcom/sec/internal/ims/im/ImError;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 728
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->DISPLAY_ERROR:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v0

    .line 729
    :cond_0
    const/4 v1, 0x4

    new-array v1, v1, [Lcom/sec/internal/ims/im/ImError;

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_VERSION_NOT_SUPPORTED:Lcom/sec/internal/ims/im/ImError;

    aput-object v2, v1, v3

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_SERVICE_NOT_AUTHORISED:Lcom/sec/internal/ims/im/ImError;

    aput-object v2, v1, v4

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->NORMAL_RELEASE_BEARER_UNAVAILABLE:Lcom/sec/internal/ims/im/ImError;

    aput-object v2, v1, v5

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->GROUPCHAT_DISABLED:Lcom/sec/internal/ims/im/ImError;

    aput-object v2, v1, v0

    invoke-virtual {p1, v1}, Lcom/sec/internal/ims/im/ImError;->isOneOf([Lcom/sec/internal/ims/im/ImError;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 731
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    invoke-static {p2}, Lcom/sec/internal/ims/im/ChatData$ChatType;->isGroupChatIdBasedGroupChat(Lcom/sec/internal/ims/im/ChatData$ChatType;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 732
    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->DISPLAY_ERROR:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    goto :goto_0

    :cond_1
    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    :goto_0
    invoke-direct {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    .line 731
    return-object v0

    .line 733
    :cond_2
    new-array v0, v4, [Lcom/sec/internal/ims/im/ImError;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->EXCEED_MAXIMUM_RECIPIENTS:Lcom/sec/internal/ims/im/ImError;

    aput-object v1, v0, v3

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/im/ImError;->isOneOf([Lcom/sec/internal/ims/im/ImError;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 734
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->DISPLAY_ERROR:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    sget-object v2, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;->EXCEED_MAXIMUM_RECIPIENTS:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;

    invoke-direct {v0, v1, v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;)V

    return-object v0

    .line 736
    :cond_3
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    invoke-static {p2}, Lcom/sec/internal/ims/im/ChatData$ChatType;->isGroupChatIdBasedGroupChat(Lcom/sec/internal/ims/im/ChatData$ChatType;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 737
    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->DISPLAY_ERROR:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    goto :goto_1

    :cond_4
    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_SLM:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    :goto_1
    invoke-direct {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    .line 736
    return-object v0
.end method

.method public handlePresenceFailure(Lcom/sec/internal/ims/presence/PresenceFailureReason;Z)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;
    .locals 4
    .param p1, "errorReason"    # Lcom/sec/internal/ims/presence/PresenceFailureReason;
    .param p2, "isPublish"    # Z

    .line 762
    const/4 v0, 0x1

    new-array v1, v0, [Lcom/sec/internal/ims/presence/PresenceFailureReason;

    sget-object v2, Lcom/sec/internal/ims/presence/PresenceFailureReason;->BAD_EVENT:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {p1, v1}, Lcom/sec/internal/ims/presence/PresenceFailureReason;->isOneOf([Lcom/sec/internal/ims/presence/PresenceFailureReason;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 763
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_AT_BAD_EVENT:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    return-object v0

    .line 764
    :cond_0
    new-array v1, v0, [Lcom/sec/internal/ims/presence/PresenceFailureReason;

    sget-object v2, Lcom/sec/internal/ims/presence/PresenceFailureReason;->USER_NOT_FOUND:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    aput-object v2, v1, v3

    invoke-virtual {p1, v1}, Lcom/sec/internal/ims/presence/PresenceFailureReason;->isOneOf([Lcom/sec/internal/ims/presence/PresenceFailureReason;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 765
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_NO_SUBSCRIBE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    return-object v0

    .line 766
    :cond_1
    const/4 v1, 0x2

    new-array v1, v1, [Lcom/sec/internal/ims/presence/PresenceFailureReason;

    sget-object v2, Lcom/sec/internal/ims/presence/PresenceFailureReason;->INTERVAL_TOO_SHORT:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    aput-object v2, v1, v3

    sget-object v2, Lcom/sec/internal/ims/presence/PresenceFailureReason;->INVALID_REQUEST:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    aput-object v2, v1, v0

    invoke-virtual {p1, v1}, Lcom/sec/internal/ims/presence/PresenceFailureReason;->isOneOf([Lcom/sec/internal/ims/presence/PresenceFailureReason;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 767
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_REQUIRE_FULL_PUBLISH:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    return-object v0

    .line 769
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_REQUIRE_RETRY_PUBLISH:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    return-object v0
.end method

.method public handleSendingFtMsrpMessageFailure(Lcom/sec/internal/ims/im/ImError;IILcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/ChatData$ChatType;Z)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    .locals 2
    .param p1, "ftError"    # Lcom/sec/internal/ims/im/ImError;
    .param p2, "currentRetryCount"    # I
    .param p3, "retryAfter"    # I
    .param p4, "newContact"    # Lcom/sec/ims/util/ImsUri;
    .param p5, "chatType"    # Lcom/sec/internal/ims/im/ChatData$ChatType;
    .param p6, "isSlmMessage"    # Z

    .line 186
    invoke-virtual {p0, p2, p1, p3, p4}, Lcom/sec/internal/ims/im/strategy/AttStrategy;->getFtMsrpRetryStrategy(ILcom/sec/internal/ims/im/ImError;ILcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    move-result-object v0

    .line 188
    .local v0, "statusCode":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;
    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NO_RETRY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    if-ne v0, v1, :cond_0

    .line 189
    invoke-virtual {p0, p1, p5}, Lcom/sec/internal/ims/im/strategy/AttStrategy;->handleFtFailure(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/ChatData$ChatType;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    move-result-object v1

    return-object v1

    .line 191
    :cond_0
    new-instance v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v1
.end method

.method public handleSendingMessageFailure(Lcom/sec/internal/ims/im/ImError;IILcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/ChatData$ChatType;ZZZ)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    .locals 7
    .param p1, "imError"    # Lcom/sec/internal/ims/im/ImError;
    .param p2, "currentRetryCount"    # I
    .param p3, "retryAfter"    # I
    .param p4, "newContact"    # Lcom/sec/ims/util/ImsUri;
    .param p5, "chatType"    # Lcom/sec/internal/ims/im/ChatData$ChatType;
    .param p6, "isSlmMessage"    # Z
    .param p7, "hasChatbotUri"    # Z
    .param p8, "isFtHttp"    # Z

    .line 146
    const/4 v0, 0x0

    .line 148
    .local v0, "strategyResponse":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    if-eqz p6, :cond_0

    .line 149
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/strategy/AttStrategy;->handleSlmFailure(Lcom/sec/internal/ims/im/ImError;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    move-result-object v0

    goto :goto_0

    .line 150
    :cond_0
    if-eqz p8, :cond_1

    if-nez p7, :cond_1

    .line 151
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/im/strategy/AttStrategy;->handleSendingFtHttpMessageFailure(Lcom/sec/internal/ims/im/ImError;I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    move-result-object v0

    goto :goto_0

    .line 153
    :cond_1
    move-object v1, p0

    move v2, p2

    move-object v3, p1

    move v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-virtual/range {v1 .. v6}, Lcom/sec/internal/ims/im/strategy/AttStrategy;->getRetryStrategy(ILcom/sec/internal/ims/im/ImError;ILcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/ChatData$ChatType;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    move-result-object v1

    .line 154
    .local v1, "statusCode":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;
    sget-object v2, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NO_RETRY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    if-ne v1, v2, :cond_2

    .line 155
    invoke-virtual {p0, p1, p5}, Lcom/sec/internal/ims/im/strategy/AttStrategy;->handleImFailure(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/ChatData$ChatType;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    move-result-object v0

    goto :goto_0

    .line 157
    :cond_2
    new-instance v2, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    invoke-direct {v2, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    move-object v0, v2

    .line 161
    .end local v1    # "statusCode":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;
    :goto_0
    if-eqz p7, :cond_4

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;->getStatusCode()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_SLM:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    if-eq v1, v2, :cond_3

    .line 162
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;->getStatusCode()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    if-eq v1, v2, :cond_3

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->GONE:Lcom/sec/internal/ims/im/ImError;

    if-eq p1, v1, :cond_3

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->REQUEST_PENDING:Lcom/sec/internal/ims/im/ImError;

    if-ne p1, v1, :cond_4

    .line 164
    :cond_3
    new-instance v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v2, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NO_RETRY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v1, v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v1

    .line 166
    :cond_4
    return-object v0
.end method

.method public handleSessionFailure(Lcom/sec/internal/ims/im/ImError;)Lcom/sec/internal/ims/im/ImSession$ClosedReason;
    .locals 1
    .param p1, "error"    # Lcom/sec/internal/ims/im/ImError;

    .line 838
    sget-object v0, Lcom/sec/internal/ims/im/ImError;->SESSION_DOESNT_EXIST:Lcom/sec/internal/ims/im/ImError;

    if-ne p1, v0, :cond_0

    .line 839
    sget-object v0, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->ALL_PARTICIPANTS_LEFT:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    return-object v0

    .line 841
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->NONE:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    return-object v0
.end method

.method public isCapabilityValidUri(Lcom/sec/ims/util/ImsUri;)Z
    .locals 11
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;

    .line 338
    const-string v0, "US"

    const/4 v1, 0x0

    if-nez p1, :cond_0

    .line 339
    return v1

    .line 342
    :cond_0
    invoke-static {p1}, Lcom/sec/internal/ims/util/ChatbotUriUtil;->hasUriBotPlatform(Lcom/sec/ims/util/ImsUri;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    .line 343
    return v3

    .line 345
    :cond_1
    invoke-static {p1}, Lcom/sec/internal/ims/util/UriUtil;->getMsisdnNumber(Lcom/sec/ims/util/ImsUri;)Ljava/lang/String;

    move-result-object v2

    .line 349
    .local v2, "msdn":Ljava/lang/String;
    invoke-static {}, Lcom/google/i18n/phonenumbers/PhoneNumberUtil;->getInstance()Lcom/google/i18n/phonenumbers/PhoneNumberUtil;

    move-result-object v4

    .line 351
    .local v4, "phoneUtil":Lcom/google/i18n/phonenumbers/PhoneNumberUtil;
    :try_start_0
    invoke-virtual {v4, v2, v0}, Lcom/google/i18n/phonenumbers/PhoneNumberUtil;->parse(Ljava/lang/CharSequence;Ljava/lang/String;)Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;

    move-result-object v5

    .line 352
    .local v5, "phonenumber":Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;
    invoke-virtual {v4, v5}, Lcom/google/i18n/phonenumbers/PhoneNumberUtil;->isPossibleNumber(Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;)Z

    move-result v6

    if-nez v6, :cond_2

    .line 353
    sget-object v0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->TAG:Ljava/lang/String;

    iget v3, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mPhoneId:I

    const-string v6, "isCapabilityValidUri: Impossible phone number"

    invoke-static {v0, v3, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 354
    sget-object v0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "isCapabilityValidUri: msdn "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 355
    return v1

    .line 357
    :cond_2
    invoke-virtual {v5}, Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;->clearCountryCode()Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;

    .line 358
    invoke-virtual {v5}, Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;->getNationalNumber()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v6
    :try_end_0
    .catch Lcom/google/i18n/phonenumbers/NumberParseException; {:try_start_0 .. :try_end_0} :catch_1

    move-object v5, v6

    .line 364
    .local v5, "number":Ljava/lang/String;
    nop

    .line 367
    if-eqz v5, :cond_7

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x3

    if-le v6, v7, :cond_7

    .line 368
    invoke-virtual {v5, v1, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 369
    .local v6, "areaCode":Ljava/lang/String;
    const-string v8, "900"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_6

    invoke-virtual {v6, v1}, Ljava/lang/String;->charAt(I)C

    move-result v8

    const/16 v9, 0x38

    const/4 v10, 0x2

    if-ne v8, v9, :cond_3

    .line 370
    invoke-virtual {v6, v3}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-virtual {v6, v10}, Ljava/lang/String;->charAt(I)C

    move-result v9

    if-ne v8, v9, :cond_3

    goto :goto_1

    .line 374
    :cond_3
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v8

    if-ne v8, v7, :cond_4

    invoke-virtual {v5, v3}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const/16 v8, 0x31

    if-ne v7, v8, :cond_4

    .line 375
    invoke-virtual {v5, v10}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-ne v7, v8, :cond_4

    .line 376
    sget-object v0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->TAG:Ljava/lang/String;

    iget v3, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mPhoneId:I

    const-string v7, "isCapabilityValidUri: X11 contact. invalid request"

    invoke-static {v0, v3, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 377
    return v1

    .line 379
    .end local v6    # "areaCode":Ljava/lang/String;
    :cond_4
    nop

    .line 385
    :try_start_1
    invoke-virtual {v4, v2, v0}, Lcom/google/i18n/phonenumbers/PhoneNumberUtil;->parse(Ljava/lang/CharSequence;Ljava/lang/String;)Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;

    move-result-object v6

    invoke-virtual {v6}, Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;->getCountryCode()I

    move-result v6

    .line 387
    .local v6, "countryCode":I
    if-ne v6, v3, :cond_5

    invoke-static {v2, v0}, Lcom/sec/internal/ims/util/UriUtil;->isShortCode(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 388
    sget-object v0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->TAG:Ljava/lang/String;

    iget v7, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mPhoneId:I

    const-string v8, "isCapabilityValidUri: ShortCode. invalid request"

    invoke-static {v0, v7, v8}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 389
    sget-object v0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "isCapabilityValidUri: ShortCode msdn "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Lcom/google/i18n/phonenumbers/NumberParseException; {:try_start_1 .. :try_end_1} :catch_0

    .line 390
    return v1

    .line 394
    .end local v6    # "countryCode":I
    :cond_5
    goto :goto_0

    .line 392
    :catch_0
    move-exception v0

    .line 393
    .local v0, "e":Lcom/google/i18n/phonenumbers/NumberParseException;
    invoke-virtual {v0}, Lcom/google/i18n/phonenumbers/NumberParseException;->printStackTrace()V

    .line 395
    .end local v0    # "e":Lcom/google/i18n/phonenumbers/NumberParseException;
    :goto_0
    return v3

    .line 371
    .local v6, "areaCode":Ljava/lang/String;
    :cond_6
    :goto_1
    sget-object v0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->TAG:Ljava/lang/String;

    iget v3, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mPhoneId:I

    const-string v7, "isCapabilityValidUri: 900 8YY contact. invalid request"

    invoke-static {v0, v3, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 372
    return v1

    .line 380
    .end local v6    # "areaCode":Ljava/lang/String;
    :cond_7
    return v1

    .line 359
    .end local v5    # "number":Ljava/lang/String;
    :catch_1
    move-exception v0

    .line 360
    .restart local v0    # "e":Lcom/google/i18n/phonenumbers/NumberParseException;
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Not a valid number. NumberParseException was thrown: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 361
    invoke-virtual {v3, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 363
    return v1
.end method

.method public isCloseSessionNeeded(Lcom/sec/internal/ims/im/ImError;)Z
    .locals 3
    .param p1, "imError"    # Lcom/sec/internal/ims/im/ImError;

    .line 703
    const/4 v0, 0x4

    new-array v0, v0, [Lcom/sec/internal/ims/im/ImError;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->REMOTE_PARTY_DECLINED:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_NO_WARNING_HEADER:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_SERVICE_NOT_AUTHORISED:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->EXCEED_MAXIMUM_RECIPIENTS:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/im/ImError;->isOneOf([Lcom/sec/internal/ims/im/ImError;)Z

    move-result v0

    return v0
.end method

.method public isDeleteSessionSupported(Lcom/sec/internal/ims/im/ChatData$ChatType;I)Z
    .locals 1
    .param p1, "chatType"    # Lcom/sec/internal/ims/im/ChatData$ChatType;
    .param p2, "stateId"    # I

    .line 789
    sget-object v0, Lcom/sec/internal/ims/im/ChatData$ChatType;->REGULAR_GROUP_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    if-ne p1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isDisplayBotError()Z
    .locals 1

    .line 803
    const/4 v0, 0x1

    return v0
.end method

.method public isFTHTTPAutoResumeAndCancelPerConnectionChange()Z
    .locals 4

    .line 696
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mPhoneId:I

    .line 697
    const-string/jumbo v2, "rcs_phase_version"

    const-string v3, ""

    invoke-static {v0, v1, v2, v3}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 698
    .local v0, "rcsPhaseVersion":Ljava/lang/String;
    const-string v1, "RCS_ATT_PHASE2"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    return v1
.end method

.method public isFTViaHttp(Lcom/sec/internal/ims/im/ImConfig;Ljava/util/Set;Lcom/sec/internal/ims/im/ChatData$ChatType;)Z
    .locals 4
    .param p1, "imConfig"    # Lcom/sec/internal/ims/im/ImConfig;
    .param p3, "chatType"    # Lcom/sec/internal/ims/im/ChatData$ChatType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/ImConfig;",
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/internal/ims/im/ChatData$ChatType;",
            ")Z"
        }
    .end annotation

    .line 614
    .local p2, "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mPhoneId:I

    .line 615
    const-string/jumbo v2, "rcs_phase_version"

    const-string v3, ""

    invoke-static {v0, v1, v2, v3}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 616
    .local v0, "rcsPhaseVersion":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImConfig;->getFtHttpCsUri()Landroid/net/Uri;

    move-result-object v1

    .line 617
    .local v1, "ftHttpCsUri":Landroid/net/Uri;
    const-string v2, "RCS_ATT_PHASE2"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_3

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 618
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/strategy/AttStrategy;->isFtHttpRegistered()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 622
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/im/ChatData$ChatType;->ONE_TO_ONE_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    if-ne p3, v2, :cond_1

    .line 624
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/im/strategy/AttStrategy;->checkFtHttpCapability(Ljava/util/Set;)Z

    move-result v2

    return v2

    .line 625
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/im/ChatData$ChatType;->REGULAR_GROUP_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    if-ne p3, v2, :cond_2

    .line 627
    const/4 v2, 0x1

    return v2

    .line 630
    :cond_2
    return v3

    .line 619
    :cond_3
    :goto_0
    return v3
.end method

.method public isFtHttpOnlySupported(Z)Z
    .locals 4
    .param p1, "isGroup"    # Z

    .line 636
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mPhoneId:I

    .line 637
    const-string/jumbo v2, "rcs_phase_version"

    const-string v3, ""

    invoke-static {v0, v1, v2, v3}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 638
    .local v0, "rcsPhaseVersion":Ljava/lang/String;
    const-string v1, "RCS_ATT_PHASE2"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public isHTTPUsedForEmptyFtHttpPOST()Z
    .locals 4

    .line 689
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mPhoneId:I

    .line 690
    const-string/jumbo v2, "rcs_phase_version"

    const-string v3, ""

    invoke-static {v0, v1, v2, v3}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 691
    .local v0, "rcsPhaseVersion":Ljava/lang/String;
    const-string v1, "RCS_ATT_PHASE2"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    return v1
.end method

.method public isNeedToReportToRegiGvn(Lcom/sec/internal/ims/im/ImError;I)Z
    .locals 4
    .param p1, "imError"    # Lcom/sec/internal/ims/im/ImError;
    .param p2, "warningCode"    # I

    .line 709
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mPhoneId:I

    .line 710
    const-string/jumbo v2, "rcs_phase_version"

    const-string v3, ""

    invoke-static {v0, v1, v2, v3}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 711
    .local v0, "rcsPhaseVersion":Ljava/lang/String;
    const-string v1, "RCS_ATT_PHASE2"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_NO_WARNING_HEADER:Lcom/sec/internal/ims/im/ImError;

    if-ne p1, v1, :cond_0

    const/4 v1, -0x1

    if-eq p2, v1, :cond_0

    goto :goto_0

    .line 716
    :cond_0
    const/4 v1, 0x2

    new-array v1, v1, [Lcom/sec/internal/ims/im/ImError;

    sget-object v3, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_SERVICE_NOT_AUTHORISED:Lcom/sec/internal/ims/im/ImError;

    aput-object v3, v1, v2

    const/4 v2, 0x1

    sget-object v3, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_NO_WARNING_HEADER:Lcom/sec/internal/ims/im/ImError;

    aput-object v3, v1, v2

    invoke-virtual {p1, v1}, Lcom/sec/internal/ims/im/ImError;->isOneOf([Lcom/sec/internal/ims/im/ImError;)Z

    move-result v1

    return v1

    .line 713
    :cond_1
    :goto_0
    return v2
.end method

.method public isPresenceReadyToRequest(ZZ)Z
    .locals 1
    .param p1, "ownInfoPublished"    # Z
    .param p2, "paralysed"    # Z

    .line 608
    if-eqz p1, :cond_0

    if-nez p2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isSubscribeThrottled(Lcom/sec/internal/ims/presence/PresenceModule$Subscription;JZZ)Z
    .locals 10
    .param p1, "s"    # Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    .param p2, "millis"    # J
    .param p4, "isAvailFetch"    # Z
    .param p5, "isAlwaysForce"    # Z

    .line 513
    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getState()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x5

    if-ne v0, v2, :cond_0

    .line 514
    sget-object v0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mPhoneId:I

    const-string v3, "isSubscribeThrottled: retried subscription"

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 515
    return v1

    .line 518
    :cond_0
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    .line 519
    .local v0, "current":Ljava/util/Date;
    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getTimestamp()Ljava/util/Date;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/Date;->getTime()J

    move-result-wide v4

    sub-long/2addr v2, v4

    .line 521
    .local v2, "offset":J
    const/4 v4, 0x1

    if-eqz p5, :cond_2

    .line 522
    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getState()I

    move-result v5

    if-nez v5, :cond_1

    cmp-long v5, v2, p2

    if-gez v5, :cond_1

    .line 523
    sget-object v1, Lcom/sec/internal/ims/im/strategy/AttStrategy;->TAG:Ljava/lang/String;

    iget v5, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mPhoneId:I

    const-string v6, "isSubscribeThrottled: this Subscription has been already sent"

    invoke-static {v1, v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 524
    return v4

    .line 526
    :cond_1
    sget-object v4, Lcom/sec/internal/ims/im/strategy/AttStrategy;->TAG:Ljava/lang/String;

    iget v5, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mPhoneId:I

    const-string v6, "isSubscribeThrottled: AlwaysForce query"

    invoke-static {v4, v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 527
    return v1

    .line 531
    :cond_2
    sget-object v5, Lcom/sec/internal/ims/im/strategy/AttStrategy;->TAG:Ljava/lang/String;

    iget v6, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mPhoneId:I

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "isSubscribeThrottled: interval from "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 532
    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getTimestamp()Ljava/util/Date;

    move-result-object v8

    invoke-virtual {v8}, Ljava/util/Date;->getTime()J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, " to "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, ", offset "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, " sourceThrottlePublish "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 531
    invoke-static {v5, v6, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 535
    cmp-long v5, v2, p2

    if-gez v5, :cond_3

    move v1, v4

    :cond_3
    return v1
.end method

.method public needRefresh(Lcom/sec/ims/options/Capabilities;Lcom/sec/ims/options/CapabilityRefreshType;JJ)Z
    .locals 4
    .param p1, "capex"    # Lcom/sec/ims/options/Capabilities;
    .param p2, "refreshType"    # Lcom/sec/ims/options/CapabilityRefreshType;
    .param p3, "capInfoExpiry"    # J
    .param p5, "capCacheExpiry"    # J

    .line 541
    sget-object v0, Lcom/sec/ims/options/CapabilityRefreshType;->DISABLED:Lcom/sec/ims/options/CapabilityRefreshType;

    const/4 v1, 0x0

    if-ne p2, v0, :cond_0

    .line 542
    return v1

    .line 545
    :cond_0
    const/4 v0, 0x1

    if-nez p1, :cond_1

    .line 546
    sget-object v1, Lcom/sec/internal/ims/im/strategy/AttStrategy;->TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mPhoneId:I

    const-string v3, "needRefresh: Capability is null"

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 547
    return v0

    .line 548
    :cond_1
    sget v2, Lcom/sec/ims/options/Capabilities;->FEATURE_NOT_UPDATED:I

    invoke-virtual {p1, v2}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 549
    sget-object v1, Lcom/sec/internal/ims/im/strategy/AttStrategy;->TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mPhoneId:I

    const-string v3, "needRefresh: fetch failed capabilities"

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 550
    return v0

    .line 551
    :cond_2
    sget-object v2, Lcom/sec/ims/options/CapabilityRefreshType;->FORCE_REFRESH_UCE:Lcom/sec/ims/options/CapabilityRefreshType;

    if-ne p2, v2, :cond_4

    .line 552
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_NON_RCS_USER:I

    invoke-virtual {p1, v1}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 553
    sget-object v0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mPhoneId:I

    const-string v2, "needRefresh: non capabilitydisovery capable user"

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 554
    invoke-virtual {p1, p3, p4}, Lcom/sec/ims/options/Capabilities;->isExpired(J)Z

    move-result v0

    return v0

    .line 556
    :cond_3
    return v0

    .line 557
    :cond_4
    sget-object v2, Lcom/sec/ims/options/CapabilityRefreshType;->ALWAYS_FORCE_REFRESH:Lcom/sec/ims/options/CapabilityRefreshType;

    if-ne p2, v2, :cond_5

    .line 558
    return v0

    .line 559
    :cond_5
    sget-object v2, Lcom/sec/ims/options/CapabilityRefreshType;->FORCE_REFRESH_SYNC:Lcom/sec/ims/options/CapabilityRefreshType;

    if-ne p2, v2, :cond_6

    .line 560
    return v0

    .line 561
    :cond_6
    sget-object v2, Lcom/sec/ims/options/CapabilityRefreshType;->ONLY_IF_NOT_FRESH:Lcom/sec/ims/options/CapabilityRefreshType;

    if-ne p2, v2, :cond_7

    .line 562
    invoke-virtual {p1, p3, p4}, Lcom/sec/ims/options/Capabilities;->isExpired(J)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 563
    return v0

    .line 564
    :cond_7
    sget-object v2, Lcom/sec/ims/options/CapabilityRefreshType;->ONLY_IF_NOT_FRESH_IN_MSG_CTX:Lcom/sec/ims/options/CapabilityRefreshType;

    if-ne p2, v2, :cond_8

    .line 565
    invoke-virtual {p1, p3, p4}, Lcom/sec/ims/options/Capabilities;->isExpired(J)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 566
    return v0

    .line 568
    :cond_8
    return v1
.end method

.method public needRefresh(Lcom/sec/ims/options/Capabilities;Lcom/sec/ims/options/CapabilityRefreshType;JJJJ)Z
    .locals 7
    .param p1, "capex"    # Lcom/sec/ims/options/Capabilities;
    .param p2, "refreshType"    # Lcom/sec/ims/options/CapabilityRefreshType;
    .param p3, "capInfoExpiry"    # J
    .param p5, "serviceAvailabilityInfoExpiry"    # J
    .param p7, "capCacheExpiry"    # J
    .param p9, "msgCapvalidity"    # J

    .line 574
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    move-wide v5, p7

    invoke-virtual/range {v0 .. v6}, Lcom/sec/internal/ims/im/strategy/AttStrategy;->needRefresh(Lcom/sec/ims/options/Capabilities;Lcom/sec/ims/options/CapabilityRefreshType;JJ)Z

    move-result v0

    return v0
.end method

.method public needToCapabilityCheckForImdn(Z)Z
    .locals 3
    .param p1, "isGroupChat"    # Z

    .line 813
    if-eqz p1, :cond_0

    .line 814
    sget-object v0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/AttStrategy;->mPhoneId:I

    const-string v2, "needToCapabilityCheckForImdn: failed"

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 815
    const/4 v0, 0x0

    return v0

    .line 817
    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public shouldRestartSession(Lcom/sec/internal/ims/im/ImError;)Z
    .locals 3
    .param p1, "error"    # Lcom/sec/internal/ims/im/ImError;

    .line 822
    sget-object v0, Lcom/sec/internal/ims/im/strategy/AttStrategy$1;->$SwitchMap$com$sec$internal$ims$im$ImError:[I

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImError;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v2, 0x2

    if-eq v0, v2, :cond_2

    const/4 v2, 0x3

    if-eq v0, v2, :cond_2

    const/4 v2, 0x4

    if-eq v0, v2, :cond_0

    goto :goto_0

    .line 828
    :cond_0
    const-string v0, "gone_should_endsession"

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/strategy/AttStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 829
    return v1

    .line 832
    :cond_1
    :goto_0
    const/4 v0, 0x0

    return v0

    .line 826
    :cond_2
    return v1
.end method
