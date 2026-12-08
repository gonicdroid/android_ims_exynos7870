.class public final Lcom/sec/internal/ims/im/strategy/CmccStrategy;
.super Lcom/sec/internal/ims/im/strategy/DefaultRCSMnoStrategy;
.source "CmccStrategy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/im/strategy/CmccStrategy$FtCancelReasonResumableOptionCodeMap;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final MAX_RETRY_COUNT:I

.field private final RETRY_AFTER_MAX:I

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

.field private final mRetryNeededFT_retryafter:Ljava/util/HashSet;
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


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 28
    const-class v0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneId"    # I

    .line 37
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/im/strategy/DefaultRCSMnoStrategy;-><init>(Landroid/content/Context;I)V

    .line 29
    const/4 v0, 0x1

    iput v0, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->MAX_RETRY_COUNT:I

    .line 30
    const/4 v0, 0x4

    iput v0, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->RETRY_AFTER_MAX:I

    .line 31
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mRetryNeededErrorsForIm:Ljava/util/HashSet;

    .line 32
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mRetryNeededIM_retryafter:Ljava/util/HashSet;

    .line 33
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mRetryNeededErrorsForFt:Ljava/util/HashSet;

    .line 34
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mRetryNeededFT_retryafter:Ljava/util/HashSet;

    .line 38
    invoke-direct {p0}, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->init()V

    .line 39
    return-void
.end method

.method private getResumableOptionGroupFt(Lcom/sec/internal/ims/im/CancelReason;Lcom/sec/internal/ims/im/ImDirection;)Lcom/sec/internal/ims/im/FtResumableOption;
    .locals 4
    .param p1, "cancelreason"    # Lcom/sec/internal/ims/im/CancelReason;
    .param p2, "direction"    # Lcom/sec/internal/ims/im/ImDirection;

    .line 209
    sget-object v0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getResumableOptionGroupFt, cancelreason: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/CancelReason;->getId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " direction:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 210
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 209
    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 211
    sget-object v0, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne p2, v0, :cond_1

    sget-object v0, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_REMOTE:Lcom/sec/internal/ims/im/CancelReason;

    if-eq p1, v0, :cond_0

    sget-object v0, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    if-ne p1, v0, :cond_1

    .line 214
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/FtResumableOption;->MANUALLY_RESUMABLE_ONLY:Lcom/sec/internal/ims/im/FtResumableOption;

    return-object v0

    .line 215
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_REMOTE:Lcom/sec/internal/ims/im/CancelReason;

    if-ne p1, v0, :cond_2

    .line 216
    sget-object v0, Lcom/sec/internal/ims/im/FtResumableOption;->NOTRESUMABLE:Lcom/sec/internal/ims/im/FtResumableOption;

    return-object v0

    .line 217
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_USER:Lcom/sec/internal/ims/im/CancelReason;

    if-ne p1, v0, :cond_3

    .line 218
    sget-object v0, Lcom/sec/internal/ims/im/FtResumableOption;->MANUALLY_RESUMABLE_ONLY:Lcom/sec/internal/ims/im/FtResumableOption;

    return-object v0

    .line 219
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    if-eq p1, v0, :cond_5

    sget-object v0, Lcom/sec/internal/ims/im/CancelReason;->DEVICE_UNREGISTERED:Lcom/sec/internal/ims/im/CancelReason;

    if-ne p1, v0, :cond_4

    goto :goto_0

    .line 225
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/im/FtResumableOption;->MANUALLY_RESUMABLE_ONLY:Lcom/sec/internal/ims/im/FtResumableOption;

    return-object v0

    .line 221
    :cond_5
    :goto_0
    sget-object v0, Lcom/sec/internal/ims/im/FtResumableOption;->MANUALLY_AUTOMATICALLY_RESUMABLE:Lcom/sec/internal/ims/im/FtResumableOption;

    return-object v0
.end method

.method private getResumableOptionSingleFt(Lcom/sec/internal/ims/im/CancelReason;Lcom/sec/internal/ims/im/ImDirection;)Lcom/sec/internal/ims/im/FtResumableOption;
    .locals 4
    .param p1, "cancelreason"    # Lcom/sec/internal/ims/im/CancelReason;
    .param p2, "direction"    # Lcom/sec/internal/ims/im/ImDirection;

    .line 196
    sget-object v0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getResumableOptionSingleFt, cancelreason: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/CancelReason;->getId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " direction:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 197
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 196
    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 198
    nop

    .line 199
    invoke-static {p1}, Lcom/sec/internal/ims/im/strategy/CmccStrategy$FtCancelReasonResumableOptionCodeMap;->translateCancelReason(Lcom/sec/internal/ims/im/CancelReason;)Lcom/sec/internal/ims/im/FtResumableOption;

    move-result-object v0

    .line 200
    .local v0, "resumeOption":Lcom/sec/internal/ims/im/FtResumableOption;
    if-nez v0, :cond_0

    .line 201
    sget-object v1, Lcom/sec/internal/ims/im/FtResumableOption;->NOTRESUMABLE:Lcom/sec/internal/ims/im/FtResumableOption;

    return-object v1

    .line 203
    :cond_0
    return-object v0
.end method

.method private init()V
    .locals 2

    .line 42
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mRetryNeededIM_retryafter:Ljava/util/HashSet;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->SERVICE_UNAVAILABLE:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 43
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mRetryNeededIM_retryafter:Ljava/util/HashSet;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->NETWORK_ERROR:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 44
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mRetryNeededIM_retryafter:Ljava/util/HashSet;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->DEDICATED_BEARER_ERROR:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 45
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mRetryNeededIM_retryafter:Ljava/util/HashSet;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->TRANSACTION_DOESNT_EXIST:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 46
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mRetryNeededErrorsForIm:Ljava/util/HashSet;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_REQUEST_UNINTELLIGIBLE:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 47
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mRetryNeededErrorsForIm:Ljava/util/HashSet;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_TRANSACTION_TIMED_OUT:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 48
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mRetryNeededErrorsForIm:Ljava/util/HashSet;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_DO_NOT_SEND_THIS_MESSAGE:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 49
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mRetryNeededErrorsForIm:Ljava/util/HashSet;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_UNKNOWN_CONTENT_TYPE:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 50
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mRetryNeededErrorsForIm:Ljava/util/HashSet;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_PARAMETERS_OUT_OF_BOUND:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 51
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mRetryNeededErrorsForIm:Ljava/util/HashSet;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_SESSION_DOES_NOT_EXIST:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 52
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mRetryNeededErrorsForIm:Ljava/util/HashSet;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_UNKNOWN_METHOD:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 53
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mRetryNeededErrorsForIm:Ljava/util/HashSet;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_SESSION_ON_OTHER_CONNECTION:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 54
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mRetryNeededErrorsForIm:Ljava/util/HashSet;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_UNKNOWN_ERROR:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 56
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mRetryNeededFT_retryafter:Ljava/util/HashSet;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->NETWORK_ERROR:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 57
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mRetryNeededFT_retryafter:Ljava/util/HashSet;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->DEDICATED_BEARER_ERROR:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 58
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mRetryNeededFT_retryafter:Ljava/util/HashSet;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->TRANSACTION_DOESNT_EXIST:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 59
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mRetryNeededFT_retryafter:Ljava/util/HashSet;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->NORMAL_RELEASE:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 60
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mRetryNeededErrorsForFt:Ljava/util/HashSet;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_REQUEST_UNINTELLIGIBLE:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 61
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mRetryNeededErrorsForFt:Ljava/util/HashSet;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_TRANSACTION_TIMED_OUT:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 62
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mRetryNeededErrorsForFt:Ljava/util/HashSet;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_DO_NOT_SEND_THIS_MESSAGE:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 63
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mRetryNeededErrorsForFt:Ljava/util/HashSet;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_UNKNOWN_CONTENT_TYPE:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 64
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mRetryNeededErrorsForFt:Ljava/util/HashSet;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_PARAMETERS_OUT_OF_BOUND:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 65
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mRetryNeededErrorsForFt:Ljava/util/HashSet;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_SESSION_DOES_NOT_EXIST:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 66
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mRetryNeededErrorsForFt:Ljava/util/HashSet;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_UNKNOWN_METHOD:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 67
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mRetryNeededErrorsForFt:Ljava/util/HashSet;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_SESSION_ON_OTHER_CONNECTION:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 68
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mRetryNeededErrorsForFt:Ljava/util/HashSet;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_UNKNOWN_ERROR:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 69
    return-void
.end method


# virtual methods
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

    .line 102
    .local p1, "uris":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    sget-object v0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "checkCapability->capability:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ",isBroadcastMsg:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 105
    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_FT_SERVICE:I

    int-to-long v0, v0

    cmp-long v0, p2, v0

    if-nez v0, :cond_0

    .line 106
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NONE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v0

    .line 107
    :cond_0
    if-nez p5, :cond_2

    invoke-static {p4}, Lcom/sec/internal/ims/im/ChatData$ChatType;->isGroupChat(Lcom/sec/internal/ims/im/ChatData$ChatType;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 111
    :cond_1
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NONE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v0

    .line 108
    :cond_2
    :goto_0
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_SLM:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v0
.end method

.method public getErrorReasonForStrategyResponse(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;)Ljava/lang/String;
    .locals 4
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;
    .param p2, "strategyResponse"    # Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    .line 339
    if-eqz p2, :cond_4

    .line 340
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;->getStatusCode()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    if-eq v0, v1, :cond_0

    .line 341
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;->getStatusCode()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY_CFS:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    if-ne v0, v1, :cond_4

    .line 342
    :cond_0
    if-eqz p1, :cond_3

    .line 343
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getType()Lcom/sec/internal/ims/im/MessageBase$Type;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Type;->TEXT:Lcom/sec/internal/ims/im/MessageBase$Type;

    if-eq v0, v1, :cond_1

    .line 344
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getType()Lcom/sec/internal/ims/im/MessageBase$Type;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Type;->TEXT_PUBLICACCOUNT:Lcom/sec/internal/ims/im/MessageBase$Type;

    if-ne v0, v1, :cond_3

    .line 345
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getBody()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 346
    const/4 v0, 0x0

    .line 348
    .local v0, "length":I
    :try_start_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getBody()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "utf-8"

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    array-length v1, v1
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v1

    .line 351
    goto :goto_0

    .line 349
    :catch_0
    move-exception v1

    .line 350
    .local v1, "e":Ljava/io/UnsupportedEncodingException;
    invoke-virtual {v1}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    .line 353
    .end local v1    # "e":Ljava/io/UnsupportedEncodingException;
    :goto_0
    const/16 v1, 0x384

    if-le v0, v1, :cond_2

    .line 354
    sget-object v1, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mPhoneId:I

    const-string v3, "getErrorReasonForStrategyResponse(), > 900"

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 355
    const-string v1, ""

    return-object v1

    .line 357
    :cond_2
    sget-object v1, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mPhoneId:I

    const-string v3, "getErrorReasonForStrategyResponse(), <= 900"

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 358
    sget-object v1, Lcom/sec/internal/ims/im/ImErrorReason;->FRAMEWORK_ERROR_FALLBACKFAILED:Lcom/sec/internal/ims/im/ImErrorReason;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImErrorReason;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 361
    .end local v0    # "length":I
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/im/ImErrorReason;->FRAMEWORK_ERROR_FALLBACKFAILED:Lcom/sec/internal/ims/im/ImErrorReason;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImErrorReason;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 364
    :cond_4
    const/4 v0, 0x0

    return-object v0
.end method

.method public getFtMsrpRetryStrategy(ILcom/sec/internal/ims/im/ImError;ILcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;
    .locals 1
    .param p1, "currentRetryCount"    # I
    .param p2, "error"    # Lcom/sec/internal/ims/im/ImError;
    .param p3, "retryAfter"    # I
    .param p4, "newContact"    # Lcom/sec/ims/util/ImsUri;

    .line 134
    const/4 v0, 0x1

    if-ge p1, v0, :cond_2

    .line 135
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mRetryNeededErrorsForFt:Ljava/util/HashSet;

    invoke-virtual {v0, p2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 136
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->RETRY_IMMEDIATE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    return-object v0

    .line 137
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mRetryNeededFT_retryafter:Ljava/util/HashSet;

    invoke-virtual {v0, p2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 138
    if-lez p3, :cond_1

    const/4 v0, 0x4

    if-gt p3, v0, :cond_1

    .line 139
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->RETRY_AFTER:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    return-object v0

    .line 140
    :cond_1
    if-gtz p3, :cond_2

    .line 141
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->RETRY_AFTER_SESSION:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    return-object v0

    .line 145
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NO_RETRY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    return-object v0
.end method

.method public getMsgRoutingType(Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/util/ImsUri;Z)Lcom/sec/internal/ims/im/MessageBase$RoutingType;
    .locals 6
    .param p1, "requestUri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "pAssertedId"    # Lcom/sec/ims/util/ImsUri;
    .param p3, "sender"    # Lcom/sec/ims/util/ImsUri;
    .param p4, "receiver"    # Lcom/sec/ims/util/ImsUri;
    .param p5, "isGroupChat"    # Z

    .line 301
    sget-object v0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getMsgRoutingType->requestUri:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", pAssertedId:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", sender:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", receiver:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", isGroupChat:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 304
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$RoutingType;->NONE:Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    .line 306
    .local v0, "routingType":Lcom/sec/internal/ims/im/MessageBase$RoutingType;
    const/4 v1, 0x0

    .line 307
    .local v1, "requestNumber":Ljava/lang/String;
    if-eqz p1, :cond_0

    .line 308
    invoke-virtual {p1}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v1

    .line 311
    :cond_0
    if-eqz p5, :cond_3

    .line 312
    invoke-virtual {p3}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v2

    .line 313
    .local v2, "senderNumber":Ljava/lang/String;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 314
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 315
    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 316
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$RoutingType;->SENT:Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    goto :goto_0

    .line 318
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$RoutingType;->RECEIVED:Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    .line 321
    .end local v2    # "senderNumber":Ljava/lang/String;
    :cond_2
    :goto_0
    goto :goto_1

    .line 322
    :cond_3
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_5

    if-eqz p2, :cond_5

    .line 323
    invoke-virtual {p2}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_5

    .line 324
    invoke-virtual {p2}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 325
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$RoutingType;->SENT:Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    goto :goto_1

    .line 327
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$RoutingType;->RECEIVED:Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    .line 332
    :cond_5
    :goto_1
    sget-object v2, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->TAG:Ljava/lang/String;

    iget v3, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mPhoneId:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getMsgRoutingType routingType:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 333
    return-object v0
.end method

.method public getRetryStrategy(ILcom/sec/internal/ims/im/ImError;ILcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/ChatData$ChatType;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;
    .locals 1
    .param p1, "currentRetryCount"    # I
    .param p2, "error"    # Lcom/sec/internal/ims/im/ImError;
    .param p3, "retryAfter"    # I
    .param p4, "newContact"    # Lcom/sec/ims/util/ImsUri;
    .param p5, "chatType"    # Lcom/sec/internal/ims/im/ChatData$ChatType;

    .line 117
    const/4 v0, 0x1

    if-ge p1, v0, :cond_2

    .line 118
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mRetryNeededErrorsForIm:Ljava/util/HashSet;

    invoke-virtual {v0, p2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 119
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->RETRY_IMMEDIATE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    return-object v0

    .line 120
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mRetryNeededIM_retryafter:Ljava/util/HashSet;

    invoke-virtual {v0, p2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 121
    if-lez p3, :cond_1

    const/4 v0, 0x4

    if-gt p3, v0, :cond_1

    .line 122
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->RETRY_AFTER:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    return-object v0

    .line 123
    :cond_1
    if-gtz p3, :cond_2

    .line 124
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->RETRY_AFTER_SESSION:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    return-object v0

    .line 128
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NO_RETRY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    return-object v0
.end method

.method public getftResumableOption(Lcom/sec/internal/ims/im/CancelReason;ZLcom/sec/internal/ims/im/ImDirection;I)Lcom/sec/internal/ims/im/FtResumableOption;
    .locals 1
    .param p1, "cancelreason"    # Lcom/sec/internal/ims/im/CancelReason;
    .param p2, "isGroup"    # Z
    .param p3, "direction"    # Lcom/sec/internal/ims/im/ImDirection;
    .param p4, "transferMech"    # I

    .line 185
    if-nez p1, :cond_0

    .line 186
    sget-object v0, Lcom/sec/internal/ims/im/FtResumableOption;->NOTRESUMABLE:Lcom/sec/internal/ims/im/FtResumableOption;

    return-object v0

    .line 187
    :cond_0
    if-eqz p2, :cond_1

    .line 188
    invoke-direct {p0, p1, p3}, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->getResumableOptionGroupFt(Lcom/sec/internal/ims/im/CancelReason;Lcom/sec/internal/ims/im/ImDirection;)Lcom/sec/internal/ims/im/FtResumableOption;

    move-result-object v0

    return-object v0

    .line 190
    :cond_1
    invoke-direct {p0, p1, p3}, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->getResumableOptionSingleFt(Lcom/sec/internal/ims/im/CancelReason;Lcom/sec/internal/ims/im/ImDirection;)Lcom/sec/internal/ims/im/FtResumableOption;

    move-result-object v0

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

    .line 92
    invoke-virtual {p0, p2, p1, p3, p4}, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->getFtMsrpRetryStrategy(ILcom/sec/internal/ims/im/ImError;ILcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    move-result-object v0

    .line 93
    .local v0, "statusCode":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;
    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NO_RETRY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    if-ne v0, v1, :cond_0

    .line 94
    invoke-virtual {p0, p1, p5}, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->handleFtFailure(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/ChatData$ChatType;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    move-result-object v1

    return-object v1

    .line 96
    :cond_0
    new-instance v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v1
.end method

.method public handleSendingMessageFailure(Lcom/sec/internal/ims/im/ImError;IILcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/ChatData$ChatType;ZZ)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    .locals 6
    .param p1, "imError"    # Lcom/sec/internal/ims/im/ImError;
    .param p2, "currentRetryCount"    # I
    .param p3, "retryAfter"    # I
    .param p4, "newContact"    # Lcom/sec/ims/util/ImsUri;
    .param p5, "chatType"    # Lcom/sec/internal/ims/im/ChatData$ChatType;
    .param p6, "isSlmMessage"    # Z
    .param p7, "isFtHttp"    # Z

    .line 76
    if-eqz p6, :cond_0

    .line 77
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->handleSlmFailure(Lcom/sec/internal/ims/im/ImError;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    move-result-object v0

    return-object v0

    .line 79
    :cond_0
    move-object v0, p0

    move v1, p2

    move-object v2, p1

    move v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->getRetryStrategy(ILcom/sec/internal/ims/im/ImError;ILcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/ChatData$ChatType;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    move-result-object v0

    .line 81
    .local v0, "statusCode":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;
    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NO_RETRY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    if-ne v0, v1, :cond_1

    .line 82
    invoke-virtual {p0, p1, p5}, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->handleImFailure(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/ChatData$ChatType;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    move-result-object v1

    return-object v1

    .line 84
    :cond_1
    new-instance v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v1
.end method

.method public isCustomizedFeature(J)Z
    .locals 2
    .param p1, "featureCapability"    # J

    .line 294
    sget-wide v0, Lcom/sec/ims/options/Capabilities;->FEATURE_PUBLIC_MSG:J

    cmp-long v0, v0, p1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isDeleteSessionSupported(Lcom/sec/internal/ims/im/ChatData$ChatType;I)Z
    .locals 1
    .param p1, "chatType"    # Lcom/sec/internal/ims/im/ChatData$ChatType;
    .param p2, "stateId"    # I

    .line 369
    sget-object v0, Lcom/sec/internal/ims/im/ChatData$ChatType;->REGULAR_GROUP_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    if-ne p1, v0, :cond_1

    sget-object v0, Lcom/sec/internal/ims/im/ChatData$State;->NONE:Lcom/sec/internal/ims/im/ChatData$State;

    .line 370
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ChatData$State;->getId()I

    move-result v0

    if-eq p2, v0, :cond_1

    sget-object v0, Lcom/sec/internal/ims/im/ChatData$State;->CLOSED_BY_USER:Lcom/sec/internal/ims/im/ChatData$State;

    .line 371
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ChatData$State;->getId()I

    move-result v0

    if-ne p2, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 369
    :goto_1
    return v0
.end method

.method public isSubscribeThrottled(Lcom/sec/internal/ims/presence/PresenceModule$Subscription;JZZ)Z
    .locals 3
    .param p1, "s"    # Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    .param p2, "millis"    # J
    .param p4, "isAvailFetch"    # Z
    .param p5, "isAlwaysForce"    # Z

    .line 232
    sget-object v0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mPhoneId:I

    const-string v2, "isSubscribeThrottled"

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 233
    const/4 v0, 0x0

    return v0
.end method

.method public needCapabilitiesUpdate(Lcom/sec/internal/ims/options/CapExResult;Lcom/sec/ims/options/Capabilities;JJ)Z
    .locals 4
    .param p1, "result"    # Lcom/sec/internal/ims/options/CapExResult;
    .param p2, "capex"    # Lcom/sec/ims/options/Capabilities;
    .param p3, "features"    # J
    .param p5, "cacheInfoExpiry"    # J

    .line 274
    const/4 v0, 0x1

    if-nez p2, :cond_0

    .line 275
    sget-object v1, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mPhoneId:I

    const-string v3, "needCapabilitiesUpdate: Capability is null"

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 276
    return v0

    .line 279
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/options/CapExResult;->FAILURE:Lcom/sec/internal/ims/options/CapExResult;

    if-eq p1, v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public needPoll(Lcom/sec/ims/options/Capabilities;J)Z
    .locals 7
    .param p1, "capex"    # Lcom/sec/ims/options/Capabilities;
    .param p2, "capInfoExpiry"    # J

    .line 284
    sget-object v2, Lcom/sec/ims/options/CapabilityRefreshType;->ONLY_IF_NOT_FRESH:Lcom/sec/ims/options/CapabilityRefreshType;

    const-wide/16 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-wide v3, p2

    invoke-virtual/range {v0 .. v6}, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->needRefresh(Lcom/sec/ims/options/Capabilities;Lcom/sec/ims/options/CapabilityRefreshType;JJ)Z

    move-result v0

    return v0
.end method

.method public needRefresh(Lcom/sec/ims/options/Capabilities;Lcom/sec/ims/options/CapabilityRefreshType;JJ)Z
    .locals 4
    .param p1, "capex"    # Lcom/sec/ims/options/Capabilities;
    .param p2, "refreshType"    # Lcom/sec/ims/options/CapabilityRefreshType;
    .param p3, "capInfoExpiry"    # J
    .param p5, "capCacheExpiry"    # J

    .line 240
    sget-object v0, Lcom/sec/ims/options/CapabilityRefreshType;->DISABLED:Lcom/sec/ims/options/CapabilityRefreshType;

    const/4 v1, 0x0

    if-ne p2, v0, :cond_0

    .line 241
    return v1

    .line 244
    :cond_0
    const/4 v0, 0x1

    if-nez p1, :cond_1

    .line 245
    sget-object v1, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mPhoneId:I

    const-string v3, "needRefresh: Capability is null"

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 246
    return v0

    .line 247
    :cond_1
    sget v2, Lcom/sec/ims/options/Capabilities;->FEATURE_NOT_UPDATED:I

    invoke-virtual {p1, v2}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 248
    sget-object v1, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->mPhoneId:I

    const-string v3, "needRefresh: fetch failed capabilities"

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 249
    return v0

    .line 250
    :cond_2
    sget-object v2, Lcom/sec/ims/options/CapabilityRefreshType;->FORCE_REFRESH_UCE:Lcom/sec/ims/options/CapabilityRefreshType;

    if-ne p2, v2, :cond_3

    .line 251
    return v0

    .line 252
    :cond_3
    sget-object v2, Lcom/sec/ims/options/CapabilityRefreshType;->ALWAYS_FORCE_REFRESH:Lcom/sec/ims/options/CapabilityRefreshType;

    if-ne p2, v2, :cond_4

    .line 253
    return v0

    .line 254
    :cond_4
    sget-object v2, Lcom/sec/ims/options/CapabilityRefreshType;->ONLY_IF_NOT_FRESH:Lcom/sec/ims/options/CapabilityRefreshType;

    if-ne p2, v2, :cond_5

    invoke-virtual {p1, p3, p4}, Lcom/sec/ims/options/Capabilities;->isExpired(J)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 256
    return v0

    .line 257
    :cond_5
    sget-object v2, Lcom/sec/ims/options/CapabilityRefreshType;->ONLY_IF_NOT_FRESH_IN_MSG_CTX:Lcom/sec/ims/options/CapabilityRefreshType;

    if-ne p2, v2, :cond_6

    .line 258
    invoke-virtual {p1, p3, p4}, Lcom/sec/ims/options/Capabilities;->isExpired(J)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 259
    return v0

    .line 261
    :cond_6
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

    .line 268
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    move-wide v5, p7

    invoke-virtual/range {v0 .. v6}, Lcom/sec/internal/ims/im/strategy/CmccStrategy;->needRefresh(Lcom/sec/ims/options/Capabilities;Lcom/sec/ims/options/CapabilityRefreshType;JJ)Z

    move-result v0

    return v0
.end method

.method public updateFeatures(Lcom/sec/ims/options/Capabilities;JLcom/sec/internal/ims/options/CapExResult;)J
    .locals 0
    .param p1, "capex"    # Lcom/sec/ims/options/Capabilities;
    .param p2, "features"    # J
    .param p4, "result"    # Lcom/sec/internal/ims/options/CapExResult;

    .line 289
    return-wide p2
.end method
