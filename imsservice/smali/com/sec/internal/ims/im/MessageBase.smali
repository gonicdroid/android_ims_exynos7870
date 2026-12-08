.class public abstract Lcom/sec/internal/ims/im/MessageBase;
.super Ljava/util/Observable;
.source "MessageBase.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;,
        Lcom/sec/internal/ims/im/MessageBase$Type;,
        Lcom/sec/internal/ims/im/MessageBase$RoutingType;,
        Lcom/sec/internal/ims/im/MessageBase$MessagingTech;,
        Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;,
        Lcom/sec/internal/ims/im/MessageBase$Status;,
        Lcom/sec/internal/ims/im/MessageBase$Builder;
    }
.end annotation


# static fields
.field public static final FLAG_FT_SMS:I = 0x1

.field public static final FLAG_TEMPORARY:I = 0x2

.field protected static final LOG_TAG:Ljava/lang/String;


# instance fields
.field protected mBody:Ljava/lang/String;

.field protected final mChatId:Ljava/lang/String;

.field private mChatbotMessagingTech:Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

.field protected final mConfig:Lcom/sec/internal/ims/im/ImConfig;

.field protected mContentType:Ljava/lang/String;

.field protected mContributionId:Ljava/lang/String;

.field protected mConversationId:Ljava/lang/String;

.field protected mCurrentRetryCount:I

.field protected mDeliveredTimestamp:J

.field protected mDesiredNotificationStatus:Lcom/sec/internal/ims/im/NotificationStatus;

.field protected mDeviceId:Ljava/lang/String;

.field protected mDeviceName:Ljava/lang/String;

.field protected final mDirection:Lcom/sec/internal/ims/im/ImDirection;

.field protected mDispNotification:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/sec/internal/ims/im/NotificationStatus;",
            ">;"
        }
    .end annotation
.end field

.field protected mDisplayedTimestamp:J

.field protected mExtInfo:Ljava/lang/String;

.field protected mExtraFt:Z

.field protected mFlagMask:I

.field protected mId:I

.field protected final mImdnId:Ljava/lang/String;

.field protected mImdnOriginalTo:Ljava/lang/String;

.field protected mImdnRecRouteList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/im/ImImdnRecRoute;",
            ">;"
        }
    .end annotation
.end field

.field protected final mImsService:Lcom/sec/internal/ims/im/IImServiceInterface;

.field protected final mInsertedTimestamp:J

.field protected mIsBroadcastMsg:Z

.field protected mIsRoutingMsg:Z

.field protected mIsSlmSvcMsg:Z

.field protected mIsVM2TextMsg:Z

.field protected mLastDisplayedTimestamp:J

.field protected mLastNotificationType:Lcom/sec/internal/ims/im/NotificationStatus;

.field protected mMaapTrafficType:Ljava/lang/String;

.field protected mMessagingTech:Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

.field protected mMnoStrategy:Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

.field private final mModule:Lcom/sec/internal/ims/im/IModuleInterface;

.field protected mNetwork:Landroid/net/Network;

.field protected mNotDisplayedCounter:I

.field protected mNotificationParticipant:Lcom/sec/ims/util/ImsUri;

.field protected mNotificationStatus:Lcom/sec/internal/ims/im/NotificationStatus;

.field protected mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

.field protected mReliableMessage:Ljava/lang/String;

.field protected mRemoteUri:Lcom/sec/ims/util/ImsUri;

.field protected mReportMsgParams:Lcom/sec/internal/ims/im/event/SendReportMsgParams;

.field protected mRequestMessageId:Ljava/lang/String;

.field protected mRevocationStatus:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

.field protected mRoutingType:Lcom/sec/internal/ims/im/MessageBase$RoutingType;

.field protected mSentTimestamp:J

.field protected mSimIMSI:Ljava/lang/String;

.field protected final mSlmService:Lcom/sec/internal/ims/im/ISlmServiceInterface;

.field protected mStatus:Lcom/sec/internal/ims/im/MessageBase$Status;

.field protected mSuggestion:Ljava/lang/String;

.field protected final mThumbnailTool:Lcom/sec/internal/ims/util/ThumbnailTool;

.field protected mType:Lcom/sec/internal/ims/im/MessageBase$Type;

.field protected mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

.field protected mUserAlias:Ljava/lang/String;

.field protected mXmsMessage:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 52
    const-class v0, Lcom/sec/internal/ims/im/MessageBase;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method protected constructor <init>(Lcom/sec/internal/ims/im/MessageBase$Builder;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/MessageBase$Builder<",
            "*>;)V"
        }
    .end annotation

    .line 427
    .local p1, "builder":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<*>;"
    invoke-direct {p0}, Ljava/util/Observable;-><init>()V

    .line 88
    sget-object v0, Lcom/sec/internal/ims/im/NotificationStatus;->NONE:Lcom/sec/internal/ims/im/NotificationStatus;

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mNotificationStatus:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 89
    sget-object v0, Lcom/sec/internal/ims/im/NotificationStatus;->NONE:Lcom/sec/internal/ims/im/NotificationStatus;

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mDesiredNotificationStatus:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 90
    sget-object v0, Lcom/sec/internal/ims/im/NotificationStatus;->NONE:Lcom/sec/internal/ims/im/NotificationStatus;

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mLastNotificationType:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 107
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$RoutingType;->NONE:Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mRoutingType:Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    .line 119
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->NONE:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mRevocationStatus:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    .line 122
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;->UNKNOWN:Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mChatbotMessagingTech:Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

    .line 428
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$000(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/internal/ims/im/IModuleInterface;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 429
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$000(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/internal/ims/im/IModuleInterface;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/internal/ims/im/IModuleInterface;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 430
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$100(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 431
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$200(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/internal/ims/im/ISlmServiceInterface;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 432
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$300(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 433
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$400(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 435
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$000(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/internal/ims/im/IModuleInterface;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mModule:Lcom/sec/internal/ims/im/IModuleInterface;

    .line 436
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$100(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mImsService:Lcom/sec/internal/ims/im/IImServiceInterface;

    .line 437
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$200(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/internal/ims/im/ISlmServiceInterface;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mSlmService:Lcom/sec/internal/ims/im/ISlmServiceInterface;

    .line 438
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$300(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 439
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$500(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/internal/ims/util/ThumbnailTool;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mThumbnailTool:Lcom/sec/internal/ims/util/ThumbnailTool;

    .line 440
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$400(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    .line 441
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$600(Lcom/sec/internal/ims/im/MessageBase$Builder;)I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mId:I

    .line 442
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$700(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mChatId:Ljava/lang/String;

    .line 443
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$800(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mImdnId:Ljava/lang/String;

    .line 444
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$900(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mImdnOriginalTo:Ljava/lang/String;

    .line 445
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$1000(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mImdnRecRouteList:Ljava/util/List;

    .line 446
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$1100(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/internal/ims/im/MessageBase$Type;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mType:Lcom/sec/internal/ims/im/MessageBase$Type;

    .line 447
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$1200(Lcom/sec/internal/ims/im/MessageBase$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mIsSlmSvcMsg:Z

    .line 448
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$1300(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mBody:Ljava/lang/String;

    .line 449
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$1400(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mSuggestion:Ljava/lang/String;

    .line 450
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$1500(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mContentType:Ljava/lang/String;

    .line 451
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$1600(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/internal/ims/im/MessageBase$Status;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mStatus:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 452
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$1700(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    .line 453
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$1800(Lcom/sec/internal/ims/im/MessageBase$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mInsertedTimestamp:J

    .line 454
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$1900(Lcom/sec/internal/ims/im/MessageBase$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mSentTimestamp:J

    .line 455
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$2000(Lcom/sec/internal/ims/im/MessageBase$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mDeliveredTimestamp:J

    .line 456
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$2100(Lcom/sec/internal/ims/im/MessageBase$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mDisplayedTimestamp:J

    .line 457
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$2200(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mRemoteUri:Lcom/sec/ims/util/ImsUri;

    .line 458
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$2300(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mUserAlias:Ljava/lang/String;

    .line 459
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$2400(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mDispNotification:Ljava/util/Set;

    .line 460
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$2500(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/internal/ims/im/NotificationStatus;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mNotificationStatus:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 461
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$2600(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/internal/ims/im/NotificationStatus;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mDesiredNotificationStatus:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 462
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$2700(Lcom/sec/internal/ims/im/MessageBase$Builder;)I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mNotDisplayedCounter:I

    .line 463
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$2800(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mRequestMessageId:Ljava/lang/String;

    .line 464
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$2900(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    .line 465
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$3000(Lcom/sec/internal/ims/im/MessageBase$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mIsBroadcastMsg:Z

    .line 466
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$3100(Lcom/sec/internal/ims/im/MessageBase$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mIsVM2TextMsg:Z

    .line 467
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$3200(Lcom/sec/internal/ims/im/MessageBase$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mIsRoutingMsg:Z

    .line 468
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$3300(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mRoutingType:Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    .line 469
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$3400(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mDeviceName:Ljava/lang/String;

    .line 470
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$3500(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mReliableMessage:Ljava/lang/String;

    .line 471
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$3600(Lcom/sec/internal/ims/im/MessageBase$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mExtraFt:Z

    .line 472
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$3700(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mXmsMessage:Ljava/lang/String;

    .line 473
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$3800(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mMnoStrategy:Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    .line 474
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$3900(Lcom/sec/internal/ims/im/MessageBase$Builder;)Landroid/net/Network;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mNetwork:Landroid/net/Network;

    .line 475
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$4000(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mExtInfo:Ljava/lang/String;

    .line 476
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$4100(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mConversationId:Ljava/lang/String;

    .line 477
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$4200(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mContributionId:Ljava/lang/String;

    .line 478
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$4300(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mDeviceId:Ljava/lang/String;

    .line 479
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$4400(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mSimIMSI:Ljava/lang/String;

    .line 480
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$4500(Lcom/sec/internal/ims/im/MessageBase$Builder;)I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mFlagMask:I

    .line 481
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$4600(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mRevocationStatus:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    .line 482
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$4700(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mMaapTrafficType:Ljava/lang/String;

    .line 483
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$Builder;->access$4800(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mMessagingTech:Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    .line 484
    return-void
.end method

.method private getParticipantsNetworkPreferredUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;
    .locals 10
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;

    .line 865
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->NAME:Ljava/lang/String;

    .line 866
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 868
    .local v0, "discoveryModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    const/4 v1, 0x0

    .line 869
    .local v1, "uriToUse":Lcom/sec/ims/util/ImsUri;
    const/4 v2, 0x0

    .line 870
    .local v2, "caps":Lcom/sec/ims/options/Capabilities;
    invoke-virtual {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilitiesCache()Lcom/sec/internal/ims/options/CapabilitiesCache;

    move-result-object v3

    .line 871
    .local v3, "cacheList":Lcom/sec/internal/ims/options/CapabilitiesCache;
    if-eqz v3, :cond_0

    .line 872
    invoke-virtual {v3, p1}, Lcom/sec/internal/ims/options/CapabilitiesCache;->get(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/options/Capabilities;

    move-result-object v2

    .line 874
    :cond_0
    if-nez v2, :cond_1

    .line 875
    iget-object v4, p0, Lcom/sec/internal/ims/im/MessageBase;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    sget-object v5, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    invoke-virtual {v4, v5, p1}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    goto :goto_2

    .line 877
    :cond_1
    invoke-virtual {v2}, Lcom/sec/ims/options/Capabilities;->getPAssertedId()Ljava/util/List;

    move-result-object v4

    .line 879
    .local v4, "identities":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    const/4 v5, 0x0

    .line 880
    .local v5, "domain":Ljava/lang/String;
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/ims/util/ImsUri;

    .line 881
    .local v7, "remoteUri":Lcom/sec/ims/util/ImsUri;
    invoke-virtual {v7}, Lcom/sec/ims/util/ImsUri;->getUriType()Lcom/sec/ims/util/ImsUri$UriType;

    move-result-object v8

    sget-object v9, Lcom/sec/ims/util/ImsUri$UriType;->SIP_URI:Lcom/sec/ims/util/ImsUri$UriType;

    if-ne v8, v9, :cond_2

    .line 882
    invoke-virtual {v7}, Lcom/sec/ims/util/ImsUri;->getHost()Ljava/lang/String;

    move-result-object v5

    .line 883
    goto :goto_1

    .line 885
    .end local v7    # "remoteUri":Lcom/sec/ims/util/ImsUri;
    :cond_2
    goto :goto_0

    .line 887
    :cond_3
    :goto_1
    iget-object v6, p0, Lcom/sec/internal/ims/im/MessageBase;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    sget-object v7, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    invoke-virtual {v6, v7, p1, v5}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    .line 890
    .end local v4    # "identities":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .end local v5    # "domain":Ljava/lang/String;
    :goto_2
    return-object v1
.end method

.method public static getType(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Type;
    .locals 1
    .param p0, "contentType"    # Ljava/lang/String;

    .line 521
    if-eqz p0, :cond_1

    .line 522
    const-string v0, "application/vnd.gsma.rcspushlocation+xml"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 523
    const-string v0, "application/vnd.gsma.rcspulllocation+xml"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 524
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$Type;->LOCATION:Lcom/sec/internal/ims/im/MessageBase$Type;

    return-object v0

    .line 527
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$Type;->TEXT:Lcom/sec/internal/ims/im/MessageBase$Type;

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 5
    .param p1, "obj"    # Ljava/lang/Object;

    .line 1358
    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    .line 1359
    return v0

    .line 1361
    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    .line 1362
    return v1

    .line 1364
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    .line 1365
    return v1

    .line 1367
    :cond_2
    move-object v2, p1

    check-cast v2, Lcom/sec/internal/ims/im/MessageBase;

    .line 1368
    .local v2, "other":Lcom/sec/internal/ims/im/MessageBase;
    iget-object v3, p0, Lcom/sec/internal/ims/im/MessageBase;->mChatId:Ljava/lang/String;

    if-nez v3, :cond_3

    .line 1369
    iget-object v3, v2, Lcom/sec/internal/ims/im/MessageBase;->mChatId:Ljava/lang/String;

    if-eqz v3, :cond_4

    .line 1370
    return v1

    .line 1372
    :cond_3
    iget-object v4, v2, Lcom/sec/internal/ims/im/MessageBase;->mChatId:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 1373
    return v1

    .line 1375
    :cond_4
    iget v3, p0, Lcom/sec/internal/ims/im/MessageBase;->mId:I

    iget v4, v2, Lcom/sec/internal/ims/im/MessageBase;->mId:I

    if-ne v3, v4, :cond_5

    goto :goto_0

    :cond_5
    move v0, v1

    :goto_0
    return v0
.end method

.method public getBody()Ljava/lang/String;
    .locals 1

    .line 505
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mBody:Ljava/lang/String;

    return-object v0
.end method

.method public getChatId()Ljava/lang/String;
    .locals 1

    .line 535
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mChatId:Ljava/lang/String;

    return-object v0
.end method

.method public getChatbotMessagingTech()Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;
    .locals 1

    .line 788
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mChatbotMessagingTech:Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

    return-object v0
.end method

.method public getContentType()Ljava/lang/String;
    .locals 1

    .line 513
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mContentType:Ljava/lang/String;

    return-object v0
.end method

.method protected getContext()Landroid/content/Context;
    .locals 1

    .line 487
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mModule:Lcom/sec/internal/ims/im/IModuleInterface;

    invoke-interface {v0}, Lcom/sec/internal/ims/im/IModuleInterface;->getContext()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method public getContributionId()Ljava/lang/String;
    .locals 1

    .line 832
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mContributionId:Ljava/lang/String;

    return-object v0
.end method

.method public getConversationId()Ljava/lang/String;
    .locals 1

    .line 828
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mConversationId:Ljava/lang/String;

    return-object v0
.end method

.method public getCurrentRetryCount()I
    .locals 1

    .line 1037
    iget v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mCurrentRetryCount:I

    return v0
.end method

.method public getDeliveredTimestamp()J
    .locals 2

    .line 563
    iget-wide v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mDeliveredTimestamp:J

    return-wide v0
.end method

.method public getDesiredNotificationStatus()Lcom/sec/internal/ims/im/NotificationStatus;
    .locals 1

    .line 599
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mDesiredNotificationStatus:Lcom/sec/internal/ims/im/NotificationStatus;

    return-object v0
.end method

.method public getDeviceId()Ljava/lang/String;
    .locals 1

    .line 836
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mDeviceId:Ljava/lang/String;

    return-object v0
.end method

.method public getDeviceName()Ljava/lang/String;
    .locals 1

    .line 735
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mDeviceName:Ljava/lang/String;

    return-object v0
.end method

.method public getDirection()Lcom/sec/internal/ims/im/ImDirection;
    .locals 1

    .line 583
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    return-object v0
.end method

.method public getDisplayedTimestamp()Ljava/lang/Long;
    .locals 2

    .line 567
    iget-wide v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mDisplayedTimestamp:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public getDispositionNotification()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/sec/internal/ims/im/NotificationStatus;",
            ">;"
        }
    .end annotation

    .line 591
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mDispNotification:Ljava/util/Set;

    return-object v0
.end method

.method public getExtInfo()Ljava/lang/String;
    .locals 1

    .line 611
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mExtInfo:Ljava/lang/String;

    return-object v0
.end method

.method public getExtraFt()Z
    .locals 1

    .line 751
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mExtraFt:Z

    return v0
.end method

.method public getFlagMask()I
    .locals 1

    .line 796
    iget v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mFlagMask:I

    return v0
.end method

.method public getId()I
    .locals 1

    .line 497
    iget v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mId:I

    return v0
.end method

.method public getImdnId()Ljava/lang/String;
    .locals 1

    .line 539
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mImdnId:Ljava/lang/String;

    return-object v0
.end method

.method public getImdnOriginalTo()Ljava/lang/String;
    .locals 1

    .line 543
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mImdnOriginalTo:Ljava/lang/String;

    return-object v0
.end method

.method public getImdnRecRouteList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/im/ImImdnRecRoute;",
            ">;"
        }
    .end annotation

    .line 547
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mImdnRecRouteList:Ljava/util/List;

    return-object v0
.end method

.method public getInsertedTimestamp()J
    .locals 2

    .line 555
    iget-wide v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mInsertedTimestamp:J

    return-wide v0
.end method

.method public getIsSlmSvcMsg()Z
    .locals 1

    .line 531
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mIsSlmSvcMsg:Z

    return v0
.end method

.method public getLastDisplayedTimestamp()Ljava/lang/Long;
    .locals 2

    .line 571
    iget-wide v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mLastDisplayedTimestamp:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public getLastNotificationType()Lcom/sec/internal/ims/im/NotificationStatus;
    .locals 1

    .line 603
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mLastNotificationType:Lcom/sec/internal/ims/im/NotificationStatus;

    return-object v0
.end method

.method public getMaapTrafficType()Ljava/lang/String;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 856
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mMaapTrafficType:Ljava/lang/String;

    return-object v0
.end method

.method public getMessagingTech()Lcom/sec/internal/ims/im/MessageBase$MessagingTech;
    .locals 1

    .line 780
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mMessagingTech:Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    return-object v0
.end method

.method public getNewDate(J)Ljava/util/Date;
    .locals 3
    .param p1, "timeStamp"    # J

    .line 1399
    new-instance v0, Ljava/util/Date;

    const-wide/16 v1, 0x0

    cmp-long v1, p1, v1

    if-nez v1, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    goto :goto_0

    :cond_0
    move-wide v1, p1

    :goto_0
    invoke-direct {v0, v1, v2}, Ljava/util/Date;-><init>(J)V

    return-object v0
.end method

.method public getNewImdnData(Lcom/sec/internal/ims/im/NotificationStatus;)Lcom/sec/internal/ims/im/event/SendImdnParams$ImdnData;
    .locals 7
    .param p1, "status"    # Lcom/sec/internal/ims/im/NotificationStatus;

    .line 714
    new-instance v6, Lcom/sec/internal/ims/im/event/SendImdnParams$ImdnData;

    iget-object v2, p0, Lcom/sec/internal/ims/im/MessageBase;->mImdnId:Ljava/lang/String;

    iget-wide v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mSentTimestamp:J

    .line 715
    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/im/MessageBase;->getNewDate(J)Ljava/util/Date;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/im/MessageBase;->mImdnRecRouteList:Ljava/util/List;

    iget-object v5, p0, Lcom/sec/internal/ims/im/MessageBase;->mImdnOriginalTo:Ljava/lang/String;

    move-object v0, v6

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/im/event/SendImdnParams$ImdnData;-><init>(Lcom/sec/internal/ims/im/NotificationStatus;Ljava/lang/String;Ljava/util/Date;Ljava/util/List;Ljava/lang/String;)V

    .line 714
    return-object v6
.end method

.method public getNotDisplayedCounter()I
    .locals 1

    .line 607
    iget v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mNotDisplayedCounter:I

    return v0
.end method

.method public getNotificationParticipant()Lcom/sec/ims/util/ImsUri;
    .locals 1

    .line 615
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mNotificationParticipant:Lcom/sec/ims/util/ImsUri;

    return-object v0
.end method

.method public getNotificationStatus()Lcom/sec/internal/ims/im/NotificationStatus;
    .locals 1

    .line 595
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mNotificationStatus:Lcom/sec/internal/ims/im/NotificationStatus;

    return-object v0
.end method

.method public getOwnIMSI()Ljava/lang/String;
    .locals 1

    .line 840
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mSimIMSI:Ljava/lang/String;

    return-object v0
.end method

.method public getPreferredLineUri()Lcom/sec/ims/util/ImsUri;
    .locals 1

    .line 619
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    return-object v0
.end method

.method public getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .locals 1

    .line 1312
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mMnoStrategy:Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    return-object v0
.end method

.method public getReliableMessage()Ljava/lang/String;
    .locals 1

    .line 743
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mReliableMessage:Ljava/lang/String;

    return-object v0
.end method

.method public getRemoteUri()Lcom/sec/ims/util/ImsUri;
    .locals 1

    .line 575
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mRemoteUri:Lcom/sec/ims/util/ImsUri;

    return-object v0
.end method

.method public getReportMsgParams()Lcom/sec/internal/ims/im/event/SendReportMsgParams;
    .locals 1

    .line 824
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mReportMsgParams:Lcom/sec/internal/ims/im/event/SendReportMsgParams;

    return-object v0
.end method

.method public getRequestMessageId()Ljava/lang/String;
    .locals 1

    .line 680
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mRequestMessageId:Ljava/lang/String;

    return-object v0
.end method

.method public getRevocationStatus()Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;
    .locals 1

    .line 800
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mRevocationStatus:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    return-object v0
.end method

.method public getRoutingType()Lcom/sec/internal/ims/im/MessageBase$RoutingType;
    .locals 1

    .line 731
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mRoutingType:Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    return-object v0
.end method

.method public getSentTimestamp()J
    .locals 2

    .line 559
    iget-wide v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mSentTimestamp:J

    return-wide v0
.end method

.method public abstract getServiceTag()Ljava/lang/String;
.end method

.method public getStatus()Lcom/sec/internal/ims/im/MessageBase$Status;
    .locals 1

    .line 587
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mStatus:Lcom/sec/internal/ims/im/MessageBase$Status;

    return-object v0
.end method

.method public getSuggestion()Ljava/lang/String;
    .locals 1

    .line 509
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mSuggestion:Ljava/lang/String;

    return-object v0
.end method

.method public getType()Lcom/sec/internal/ims/im/MessageBase$Type;
    .locals 1

    .line 517
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mType:Lcom/sec/internal/ims/im/MessageBase$Type;

    return-object v0
.end method

.method public getUserAlias()Ljava/lang/String;
    .locals 1

    .line 579
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mUserAlias:Ljava/lang/String;

    return-object v0
.end method

.method public getXmsMessage()Ljava/lang/String;
    .locals 1

    .line 808
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mXmsMessage:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 4

    .line 1349
    const/16 v0, 0x1f

    .line 1350
    .local v0, "prime":I
    const/4 v1, 0x1

    .line 1351
    .local v1, "result":I
    mul-int v2, v0, v1

    iget-object v3, p0, Lcom/sec/internal/ims/im/MessageBase;->mChatId:Ljava/lang/String;

    if-nez v3, :cond_0

    const/4 v3, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_0
    add-int/2addr v2, v3

    .line 1352
    .end local v1    # "result":I
    .local v2, "result":I
    mul-int v1, v0, v2

    iget v3, p0, Lcom/sec/internal/ims/im/MessageBase;->mId:I

    add-int/2addr v1, v3

    .line 1353
    .end local v2    # "result":I
    .restart local v1    # "result":I
    return v1
.end method

.method public incrementRetryCount()V
    .locals 1

    .line 1041
    iget v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mCurrentRetryCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mCurrentRetryCount:I

    .line 1042
    return-void
.end method

.method public isBroadcastMsg()Z
    .locals 1

    .line 719
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mIsBroadcastMsg:Z

    return v0
.end method

.method public isDeliveredNotificationRequired()Z
    .locals 2

    .line 698
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    sget-object v1, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mDispNotification:Ljava/util/Set;

    sget-object v1, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isDisplayedNotificationRequired()Z
    .locals 2

    .line 703
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    sget-object v1, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mDispNotification:Ljava/util/Set;

    sget-object v1, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isFtSms()Z
    .locals 2

    .line 760
    iget v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mFlagMask:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public isIncoming()Z
    .locals 2

    .line 816
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    sget-object v1, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isOutgoing()Z
    .locals 2

    .line 812
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    sget-object v1, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isRoutingMsg()Z
    .locals 1

    .line 727
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mIsRoutingMsg:Z

    return v0
.end method

.method public isTemporary()Z
    .locals 2

    .line 768
    iget v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mFlagMask:I

    const/4 v1, 0x2

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isVM2TextMsg()Z
    .locals 1

    .line 723
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mIsVM2TextMsg:Z

    return v0
.end method

.method protected isWifiConnected()Z
    .locals 1

    .line 491
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mModule:Lcom/sec/internal/ims/im/IModuleInterface;

    invoke-interface {v0}, Lcom/sec/internal/ims/im/IModuleInterface;->isWifiConnected()Z

    move-result v0

    return v0
.end method

.method public onImdnNotificationReceived(Lcom/sec/internal/ims/im/event/ImdnNotificationEvent;)V
    .locals 4
    .param p1, "event"    # Lcom/sec/internal/ims/im/event/ImdnNotificationEvent;

    .line 962
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    sget-object v1, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    if-eq v0, v1, :cond_0

    .line 963
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Incoming message received imdn notification, ignore."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 964
    return-void

    .line 967
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$1;->$SwitchMap$com$sec$internal$ims$im$NotificationStatus:[I

    iget-object v1, p1, Lcom/sec/internal/ims/im/event/ImdnNotificationEvent;->mStatus:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/NotificationStatus;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_9

    const/4 v2, 0x2

    if-eq v0, v2, :cond_5

    const/4 v1, 0x3

    if-eq v0, v1, :cond_3

    const/4 v1, 0x4

    if-eq v0, v1, :cond_1

    goto/16 :goto_0

    .line 1017
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mNotificationStatus:Lcom/sec/internal/ims/im/NotificationStatus;

    sget-object v1, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    if-eq v0, v1, :cond_a

    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mNotificationStatus:Lcom/sec/internal/ims/im/NotificationStatus;

    sget-object v1, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    if-ne v0, v1, :cond_2

    .line 1019
    goto/16 :goto_0

    .line 1021
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/im/NotificationStatus;->INTERWORKING_MMS:Lcom/sec/internal/ims/im/NotificationStatus;

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mNotificationStatus:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 1022
    sget-object v0, Lcom/sec/internal/ims/im/NotificationStatus;->INTERWORKING_MMS:Lcom/sec/internal/ims/im/NotificationStatus;

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mLastNotificationType:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 1023
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/ImdnNotificationEvent;->mCpimDate:Ljava/util/Date;

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/im/MessageBase;->setDeliveredTimestamp(J)V

    .line 1024
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->NONE:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/MessageBase;->setRevocationStatus(Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;)V

    .line 1025
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    iget-object v1, p1, Lcom/sec/internal/ims/im/event/ImdnNotificationEvent;->mRemoteUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/UriGenerator;->normalize(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mNotificationParticipant:Lcom/sec/ims/util/ImsUri;

    .line 1026
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/MessageBase;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 1027
    goto/16 :goto_0

    .line 1003
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mNotificationStatus:Lcom/sec/internal/ims/im/NotificationStatus;

    sget-object v1, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    if-eq v0, v1, :cond_a

    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mNotificationStatus:Lcom/sec/internal/ims/im/NotificationStatus;

    sget-object v1, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    if-ne v0, v1, :cond_4

    .line 1005
    goto/16 :goto_0

    .line 1007
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/im/NotificationStatus;->INTERWORKING_SMS:Lcom/sec/internal/ims/im/NotificationStatus;

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mNotificationStatus:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 1008
    sget-object v0, Lcom/sec/internal/ims/im/NotificationStatus;->INTERWORKING_SMS:Lcom/sec/internal/ims/im/NotificationStatus;

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mLastNotificationType:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 1009
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/ImdnNotificationEvent;->mCpimDate:Ljava/util/Date;

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/im/MessageBase;->setDeliveredTimestamp(J)V

    .line 1010
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->NONE:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/MessageBase;->setRevocationStatus(Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;)V

    .line 1011
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    iget-object v1, p1, Lcom/sec/internal/ims/im/event/ImdnNotificationEvent;->mRemoteUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/UriGenerator;->normalize(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mNotificationParticipant:Lcom/sec/ims/util/ImsUri;

    .line 1012
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/MessageBase;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 1013
    goto/16 :goto_0

    .line 978
    :cond_5
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mNotificationStatus:Lcom/sec/internal/ims/im/NotificationStatus;

    sget-object v2, Lcom/sec/internal/ims/im/NotificationStatus;->NONE:Lcom/sec/internal/ims/im/NotificationStatus;

    if-ne v0, v2, :cond_6

    .line 979
    sget-object v0, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mNotificationStatus:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 980
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->NONE:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/MessageBase;->setRevocationStatus(Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;)V

    .line 981
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/ImdnNotificationEvent;->mCpimDate:Ljava/util/Date;

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Lcom/sec/internal/ims/im/MessageBase;->setDeliveredTimestamp(J)V

    .line 984
    :cond_6
    sget-object v0, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mLastNotificationType:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 985
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/ImdnNotificationEvent;->mCpimDate:Ljava/util/Date;

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/sec/internal/ims/im/MessageBase;->mLastDisplayedTimestamp:J

    .line 986
    iget v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mNotDisplayedCounter:I

    if-lez v0, :cond_7

    .line 987
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onImdnNotificationReceived: Decrease mNotDisplayedCounter "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/im/MessageBase;->mNotDisplayedCounter:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 989
    iget v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mNotDisplayedCounter:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mNotDisplayedCounter:I

    .line 992
    :cond_7
    iget v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mNotDisplayedCounter:I

    if-nez v0, :cond_8

    .line 993
    sget-object v0, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mNotificationStatus:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 994
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/ImdnNotificationEvent;->mCpimDate:Ljava/util/Date;

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/im/MessageBase;->setDisplayedTimestamp(J)V

    .line 997
    :cond_8
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    iget-object v1, p1, Lcom/sec/internal/ims/im/event/ImdnNotificationEvent;->mRemoteUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/UriGenerator;->normalize(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mNotificationParticipant:Lcom/sec/ims/util/ImsUri;

    .line 998
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/MessageBase;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 1000
    goto :goto_0

    .line 969
    :cond_9
    sget-object v0, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mNotificationStatus:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 970
    sget-object v0, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mLastNotificationType:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 971
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/ImdnNotificationEvent;->mCpimDate:Ljava/util/Date;

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/im/MessageBase;->setDeliveredTimestamp(J)V

    .line 972
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->NONE:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/MessageBase;->setRevocationStatus(Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;)V

    .line 973
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    iget-object v1, p1, Lcom/sec/internal/ims/im/event/ImdnNotificationEvent;->mRemoteUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/UriGenerator;->normalize(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mNotificationParticipant:Lcom/sec/ims/util/ImsUri;

    .line 974
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/MessageBase;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 975
    nop

    .line 1034
    :cond_a
    :goto_0
    return-void
.end method

.method protected onSendDeliveredNotificationDone()V
    .locals 2

    .line 952
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mNotificationStatus:Lcom/sec/internal/ims/im/NotificationStatus;

    sget-object v1, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    if-eq v0, v1, :cond_0

    .line 953
    sget-object v0, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/MessageBase;->updateNotificationStatus(Lcom/sec/internal/ims/im/NotificationStatus;)V

    .line 955
    :cond_0
    return-void
.end method

.method protected onSendDisplayedNotificationDone()V
    .locals 1

    .line 958
    sget-object v0, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/MessageBase;->updateNotificationStatus(Lcom/sec/internal/ims/im/NotificationStatus;)V

    .line 959
    return-void
.end method

.method public onSendMessageDone(Lcom/sec/internal/ims/im/event/Result;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;)V
    .locals 0
    .param p1, "result"    # Lcom/sec/internal/ims/im/event/Result;
    .param p2, "strategyResponse"    # Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    .line 861
    return-void
.end method

.method protected sendDeliveredNotification(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;Ljava/lang/String;Z)V
    .locals 17
    .param p1, "rawHandle"    # Ljava/lang/Object;
    .param p2, "conversationId"    # Ljava/lang/String;
    .param p3, "contributionId"    # Ljava/lang/String;
    .param p4, "onComplete"    # Landroid/os/Message;
    .param p5, "ownImsi"    # Ljava/lang/String;
    .param p6, "isGroupchat"    # Z

    .line 895
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/sec/internal/ims/im/MessageBase;->mRemoteUri:Lcom/sec/ims/util/ImsUri;

    if-nez v1, :cond_0

    .line 896
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/MessageBase;->onSendDeliveredNotificationDone()V

    .line 897
    return-void

    .line 899
    :cond_0
    iget-object v1, v0, Lcom/sec/internal/ims/im/MessageBase;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    sget-object v2, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    iget-object v3, v0, Lcom/sec/internal/ims/im/MessageBase;->mRemoteUri:Lcom/sec/ims/util/ImsUri;

    .line 900
    invoke-direct {v0, v3}, Lcom/sec/internal/ims/im/MessageBase;->getParticipantsNetworkPreferredUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    .line 899
    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    .line 901
    .local v1, "remoteUri":Lcom/sec/ims/util/ImsUri;
    const/4 v2, 0x0

    .line 902
    .local v2, "prefUri":Lcom/sec/ims/util/ImsUri;
    iget-object v3, v0, Lcom/sec/internal/ims/im/MessageBase;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    if-eqz v3, :cond_1

    sget-object v4, Lcom/sec/ims/util/ImsUri;->EMPTY:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v3, v4}, Lcom/sec/ims/util/ImsUri;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 903
    iget-object v3, v0, Lcom/sec/internal/ims/im/MessageBase;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    sget-object v4, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    iget-object v5, v0, Lcom/sec/internal/ims/im/MessageBase;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    .line 904
    invoke-direct {v0, v5}, Lcom/sec/internal/ims/im/MessageBase;->getParticipantsNetworkPreferredUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v5

    .line 903
    invoke-virtual {v3, v4, v5}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    .line 906
    :cond_1
    new-instance v3, Lcom/sec/internal/ims/im/event/SendImdnParams;

    iget-object v7, v0, Lcom/sec/internal/ims/im/MessageBase;->mChatId:Ljava/lang/String;

    .line 907
    iget-object v4, v0, Lcom/sec/internal/ims/im/MessageBase;->mConversationId:Ljava/lang/String;

    if-nez v4, :cond_2

    move-object/from16 v8, p2

    goto :goto_0

    :cond_2
    move-object v8, v4

    .line 908
    :goto_0
    iget-object v4, v0, Lcom/sec/internal/ims/im/MessageBase;->mContributionId:Ljava/lang/String;

    if-nez v4, :cond_3

    move-object/from16 v9, p3

    goto :goto_1

    :cond_3
    move-object v9, v4

    :goto_1
    iget-object v12, v0, Lcom/sec/internal/ims/im/MessageBase;->mDeviceId:Ljava/lang/String;

    sget-object v4, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 910
    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/im/MessageBase;->getNewImdnData(Lcom/sec/internal/ims/im/NotificationStatus;)Lcom/sec/internal/ims/im/event/SendImdnParams$ImdnData;

    move-result-object v14

    new-instance v16, Ljava/util/Date;

    invoke-direct/range {v16 .. v16}, Ljava/util/Date;-><init>()V

    move-object v4, v3

    move-object/from16 v5, p1

    move-object v6, v1

    move-object/from16 v10, p5

    move-object/from16 v11, p4

    move-object v13, v2

    move/from16 v15, p6

    invoke-direct/range {v4 .. v16}, Lcom/sec/internal/ims/im/event/SendImdnParams;-><init>(Ljava/lang/Object;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/event/SendImdnParams$ImdnData;ZLjava/util/Date;)V

    .line 911
    .local v3, "params":Lcom/sec/internal/ims/im/event/SendImdnParams;
    iget-boolean v4, v0, Lcom/sec/internal/ims/im/MessageBase;->mIsSlmSvcMsg:Z

    if-eqz v4, :cond_5

    .line 912
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/MessageBase;->isVM2TextMsg()Z

    move-result v4

    if-eqz v4, :cond_4

    .line 913
    invoke-static {}, Lcom/sec/internal/ims/util/ImExtensionMNOHeadersHelper;->addVM2TextHeaders()Ljava/util/Map;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/event/SendImdnParams;->addImExtensionMNOHeaders(Ljava/util/Map;)V

    .line 915
    :cond_4
    iget-object v4, v0, Lcom/sec/internal/ims/im/MessageBase;->mSlmService:Lcom/sec/internal/ims/im/ISlmServiceInterface;

    invoke-interface {v4, v3}, Lcom/sec/internal/ims/im/ISlmServiceInterface;->sendSlmDeliveredNotification(Lcom/sec/internal/ims/im/event/SendImdnParams;)V

    goto :goto_2

    .line 917
    :cond_5
    iget-object v4, v0, Lcom/sec/internal/ims/im/MessageBase;->mImsService:Lcom/sec/internal/ims/im/IImServiceInterface;

    invoke-interface {v4, v3}, Lcom/sec/internal/ims/im/IImServiceInterface;->sendDeliveredNotification(Lcom/sec/internal/ims/im/event/SendImdnParams;)V

    .line 919
    :goto_2
    return-void
.end method

.method protected sendDisplayedNotification(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;Ljava/lang/String;Z)V
    .locals 17
    .param p1, "rawHandle"    # Ljava/lang/Object;
    .param p2, "conversationId"    # Ljava/lang/String;
    .param p3, "contributionId"    # Ljava/lang/String;
    .param p4, "onComplete"    # Landroid/os/Message;
    .param p5, "ownImsi"    # Ljava/lang/String;
    .param p6, "isGroupchat"    # Z

    .line 923
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/sec/internal/ims/im/MessageBase;->mRemoteUri:Lcom/sec/ims/util/ImsUri;

    if-nez v1, :cond_0

    .line 924
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/MessageBase;->onSendDisplayedNotificationDone()V

    .line 925
    return-void

    .line 927
    :cond_0
    iget-object v1, v0, Lcom/sec/internal/ims/im/MessageBase;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    sget-object v2, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    iget-object v3, v0, Lcom/sec/internal/ims/im/MessageBase;->mRemoteUri:Lcom/sec/ims/util/ImsUri;

    .line 928
    invoke-direct {v0, v3}, Lcom/sec/internal/ims/im/MessageBase;->getParticipantsNetworkPreferredUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    .line 927
    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    .line 929
    .local v1, "remoteUri":Lcom/sec/ims/util/ImsUri;
    const/4 v2, 0x0

    .line 930
    .local v2, "prefUri":Lcom/sec/ims/util/ImsUri;
    iget-object v3, v0, Lcom/sec/internal/ims/im/MessageBase;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    if-eqz v3, :cond_1

    sget-object v4, Lcom/sec/ims/util/ImsUri;->EMPTY:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v3, v4}, Lcom/sec/ims/util/ImsUri;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 931
    iget-object v3, v0, Lcom/sec/internal/ims/im/MessageBase;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    sget-object v4, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    iget-object v5, v0, Lcom/sec/internal/ims/im/MessageBase;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    .line 932
    invoke-direct {v0, v5}, Lcom/sec/internal/ims/im/MessageBase;->getParticipantsNetworkPreferredUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v5

    .line 931
    invoke-virtual {v3, v4, v5}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    .line 936
    :cond_1
    new-instance v3, Lcom/sec/internal/ims/im/event/SendImdnParams;

    iget-object v7, v0, Lcom/sec/internal/ims/im/MessageBase;->mChatId:Ljava/lang/String;

    .line 937
    iget-object v4, v0, Lcom/sec/internal/ims/im/MessageBase;->mConversationId:Ljava/lang/String;

    if-nez v4, :cond_2

    move-object/from16 v8, p2

    goto :goto_0

    :cond_2
    move-object v8, v4

    .line 938
    :goto_0
    iget-object v4, v0, Lcom/sec/internal/ims/im/MessageBase;->mContributionId:Ljava/lang/String;

    if-nez v4, :cond_3

    move-object/from16 v9, p3

    goto :goto_1

    :cond_3
    move-object v9, v4

    :goto_1
    iget-object v12, v0, Lcom/sec/internal/ims/im/MessageBase;->mDeviceId:Ljava/lang/String;

    sget-object v4, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 940
    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/im/MessageBase;->getNewImdnData(Lcom/sec/internal/ims/im/NotificationStatus;)Lcom/sec/internal/ims/im/event/SendImdnParams$ImdnData;

    move-result-object v14

    new-instance v16, Ljava/util/Date;

    invoke-direct/range {v16 .. v16}, Ljava/util/Date;-><init>()V

    move-object v4, v3

    move-object/from16 v5, p1

    move-object v6, v1

    move-object/from16 v10, p5

    move-object/from16 v11, p4

    move-object v13, v2

    move/from16 v15, p6

    invoke-direct/range {v4 .. v16}, Lcom/sec/internal/ims/im/event/SendImdnParams;-><init>(Ljava/lang/Object;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/event/SendImdnParams$ImdnData;ZLjava/util/Date;)V

    .line 941
    .local v3, "params":Lcom/sec/internal/ims/im/event/SendImdnParams;
    iget-boolean v4, v0, Lcom/sec/internal/ims/im/MessageBase;->mIsSlmSvcMsg:Z

    if-eqz v4, :cond_5

    .line 942
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/MessageBase;->isVM2TextMsg()Z

    move-result v4

    if-eqz v4, :cond_4

    .line 943
    invoke-static {}, Lcom/sec/internal/ims/util/ImExtensionMNOHeadersHelper;->addVM2TextHeaders()Ljava/util/Map;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/event/SendImdnParams;->addImExtensionMNOHeaders(Ljava/util/Map;)V

    .line 945
    :cond_4
    iget-object v4, v0, Lcom/sec/internal/ims/im/MessageBase;->mSlmService:Lcom/sec/internal/ims/im/ISlmServiceInterface;

    invoke-interface {v4, v3}, Lcom/sec/internal/ims/im/ISlmServiceInterface;->sendSlmDisplayedNotification(Lcom/sec/internal/ims/im/event/SendImdnParams;)V

    goto :goto_2

    .line 947
    :cond_5
    iget-object v4, v0, Lcom/sec/internal/ims/im/MessageBase;->mImsService:Lcom/sec/internal/ims/im/IImServiceInterface;

    invoke-interface {v4, v3}, Lcom/sec/internal/ims/im/IImServiceInterface;->sendDisplayedNotification(Lcom/sec/internal/ims/im/event/SendImdnParams;)V

    .line 949
    :goto_2
    return-void
.end method

.method public sendMessageRevokeRequest(Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;Ljava/lang/String;)V
    .locals 13
    .param p1, "conversationId"    # Ljava/lang/String;
    .param p2, "contributionId"    # Ljava/lang/String;
    .param p3, "onComplete"    # Landroid/os/Message;
    .param p4, "ownImsi"    # Ljava/lang/String;

    .line 1380
    move-object v0, p0

    iget-object v1, v0, Lcom/sec/internal/ims/im/MessageBase;->mRemoteUri:Lcom/sec/ims/util/ImsUri;

    if-nez v1, :cond_0

    .line 1381
    sget-object v1, Lcom/sec/internal/ims/im/MessageBase;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "remote uri is null"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1382
    return-void

    .line 1385
    :cond_0
    iget-object v1, v0, Lcom/sec/internal/ims/im/MessageBase;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    sget-object v2, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    iget-object v3, v0, Lcom/sec/internal/ims/im/MessageBase;->mRemoteUri:Lcom/sec/ims/util/ImsUri;

    .line 1386
    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v3

    .line 1385
    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    .line 1387
    .local v1, "remoteUri":Lcom/sec/ims/util/ImsUri;
    const/4 v2, 0x0

    .line 1388
    .local v2, "prefUri":Lcom/sec/ims/util/ImsUri;
    iget-object v3, v0, Lcom/sec/internal/ims/im/MessageBase;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    if-eqz v3, :cond_1

    sget-object v5, Lcom/sec/ims/util/ImsUri;->EMPTY:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v3, v5}, Lcom/sec/ims/util/ImsUri;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 1389
    iget-object v3, v0, Lcom/sec/internal/ims/im/MessageBase;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    sget-object v5, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    iget-object v6, v0, Lcom/sec/internal/ims/im/MessageBase;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    .line 1390
    invoke-virtual {v6}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v6

    .line 1389
    invoke-virtual {v3, v5, v6, v4}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    .line 1392
    :cond_1
    new-instance v3, Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;

    iget-object v7, v0, Lcom/sec/internal/ims/im/MessageBase;->mImdnId:Ljava/lang/String;

    move-object v5, v3

    move-object v6, v1

    move-object v8, v2

    move-object/from16 v9, p3

    move-object v10, p1

    move-object v11, p2

    move-object/from16 v12, p4

    invoke-direct/range {v5 .. v12}, Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;-><init>(Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Landroid/os/Message;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1395
    .local v3, "params":Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;
    iget-object v4, v0, Lcom/sec/internal/ims/im/MessageBase;->mImsService:Lcom/sec/internal/ims/im/IImServiceInterface;

    invoke-interface {v4, v3}, Lcom/sec/internal/ims/im/IImServiceInterface;->sendMessageRevokeRequest(Lcom/sec/internal/ims/im/event/SendMessageRevokeParams;)V

    .line 1396
    return-void
.end method

.method public setChatbotMessagingTech(Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;)V
    .locals 0
    .param p1, "chatbotMessagingTech"    # Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

    .line 792
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase;->mChatbotMessagingTech:Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

    .line 793
    return-void
.end method

.method public setDeliveredTimestamp(J)V
    .locals 0
    .param p1, "time"    # J

    .line 651
    iput-wide p1, p0, Lcom/sec/internal/ims/im/MessageBase;->mDeliveredTimestamp:J

    .line 652
    return-void
.end method

.method public setDesiredNotificationStatus(Lcom/sec/internal/ims/im/NotificationStatus;)V
    .locals 0
    .param p1, "status"    # Lcom/sec/internal/ims/im/NotificationStatus;

    .line 669
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase;->mDesiredNotificationStatus:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 670
    return-void
.end method

.method public setDeviceName(Ljava/lang/String;)V
    .locals 0
    .param p1, "deviceName"    # Ljava/lang/String;

    .line 739
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase;->mDeviceName:Ljava/lang/String;

    .line 740
    return-void
.end method

.method public setDisplayedTimestamp(J)V
    .locals 0
    .param p1, "time"    # J

    .line 665
    iput-wide p1, p0, Lcom/sec/internal/ims/im/MessageBase;->mDisplayedTimestamp:J

    .line 666
    return-void
.end method

.method public setExtraFt(Z)V
    .locals 0
    .param p1, "extraFt"    # Z

    .line 755
    iput-boolean p1, p0, Lcom/sec/internal/ims/im/MessageBase;->mExtraFt:Z

    .line 756
    return-void
.end method

.method public setFtSms(Z)V
    .locals 1
    .param p1, "ftSms"    # Z

    .line 764
    iget v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mFlagMask:I

    if-eqz p1, :cond_0

    or-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    and-int/lit8 v0, v0, -0x2

    :goto_0
    iput v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mFlagMask:I

    .line 765
    return-void
.end method

.method public setId(I)V
    .locals 0
    .param p1, "id"    # I

    .line 501
    iput p1, p0, Lcom/sec/internal/ims/im/MessageBase;->mId:I

    .line 502
    return-void
.end method

.method public setImdnRecRouteList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/im/ImImdnRecRoute;",
            ">;)V"
        }
    .end annotation

    .line 551
    .local p1, "imdnRecRouteList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ImImdnRecRoute;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase;->mImdnRecRouteList:Ljava/util/List;

    .line 552
    return-void
.end method

.method public setMessagingTech(Lcom/sec/internal/ims/im/MessageBase$MessagingTech;)V
    .locals 0
    .param p1, "messagingTech"    # Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    .line 784
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase;->mMessagingTech:Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    .line 785
    return-void
.end method

.method public setNetwork(Landroid/net/Network;)V
    .locals 0
    .param p1, "network"    # Landroid/net/Network;

    .line 627
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase;->mNetwork:Landroid/net/Network;

    .line 628
    return-void
.end method

.method public setPreferredLineUri(Lcom/sec/ims/util/ImsUri;)V
    .locals 0
    .param p1, "preferredUri"    # Lcom/sec/ims/util/ImsUri;

    .line 623
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    .line 624
    return-void
.end method

.method public setReliableMessage(Ljava/lang/String;)V
    .locals 0
    .param p1, "reliableMessage"    # Ljava/lang/String;

    .line 747
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase;->mReliableMessage:Ljava/lang/String;

    .line 748
    return-void
.end method

.method public setRevocationStatus(Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;)V
    .locals 0
    .param p1, "status"    # Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    .line 804
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase;->mRevocationStatus:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    .line 805
    return-void
.end method

.method public setSentTimestamp(J)V
    .locals 0
    .param p1, "time"    # J

    .line 647
    iput-wide p1, p0, Lcom/sec/internal/ims/im/MessageBase;->mSentTimestamp:J

    .line 648
    return-void
.end method

.method public setSlmSvcMsg(Z)V
    .locals 0
    .param p1, "isSlmSvcMsg"    # Z

    .line 776
    iput-boolean p1, p0, Lcom/sec/internal/ims/im/MessageBase;->mIsSlmSvcMsg:Z

    .line 777
    return-void
.end method

.method public setSpamInfo(Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;I)V
    .locals 1
    .param p1, "spamFrom"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "spamTo"    # Lcom/sec/ims/util/ImsUri;
    .param p3, "spamDate"    # Ljava/lang/String;
    .param p4, "spamMsgId"    # I

    .line 820
    new-instance v0, Lcom/sec/internal/ims/im/event/SendReportMsgParams;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/sec/internal/ims/im/event/SendReportMsgParams;-><init>(Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mReportMsgParams:Lcom/sec/internal/ims/im/event/SendReportMsgParams;

    .line 821
    return-void
.end method

.method public setStatus(Lcom/sec/internal/ims/im/MessageBase$Status;)V
    .locals 0
    .param p1, "status"    # Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 631
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase;->mStatus:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 632
    return-void
.end method

.method public setTemporary(Z)V
    .locals 1
    .param p1, "isTemporary"    # Z

    .line 772
    iget v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mFlagMask:I

    if-eqz p1, :cond_0

    or-int/lit8 v0, v0, 0x2

    goto :goto_0

    :cond_0
    and-int/lit8 v0, v0, -0x3

    :goto_0
    iput v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mFlagMask:I

    .line 773
    return-void
.end method

.method public toList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/im/MessageBase;",
            ">;"
        }
    .end annotation

    .line 708
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 709
    .local v0, "l":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 710
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 1317
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MessageBase{mId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mChatId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mChatId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mImdnId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mImdnId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mImdnOriginalTo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mImdnOriginalTo:Ljava/lang/String;

    .line 1318
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mImdnRecRouteList="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mImdnRecRouteList:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mBody="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mBody:Ljava/lang/String;

    .line 1319
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mSuggestion="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mSuggestion:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mContentType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mContentType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mType:Lcom/sec/internal/ims/im/MessageBase$Type;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mIsSlmSvcMsg="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mIsSlmSvcMsg:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mStatus="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mStatus:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mInsertedTimestamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mInsertedTimestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mSentTimestamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mSentTimestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mDeliveredTimestamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mDeliveredTimestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mDisplayedTimestamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mDisplayedTimestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mRemoteUri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mRemoteUri:Lcom/sec/ims/util/ImsUri;

    .line 1326
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mDirection="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mUserAlias="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mUserAlias:Ljava/lang/String;

    .line 1327
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mCurrentRetryCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mCurrentRetryCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mDispNotification="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mDispNotification:Ljava/util/Set;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mDesiredNotificationStatus="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/MessageBase;->mDesiredNotificationStatus:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mDesiredNotificationStatus:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mLastNotificationType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mLastNotificationType:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mNotDisplayedCounter="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mNotDisplayedCounter:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mRequestMessageId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mRequestMessageId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mExtInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mExtInfo:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mNotificationParticipant="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mNotificationParticipant:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mPreferredLineUri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    .line 1336
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mIsVM2TextMsg="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mIsVM2TextMsg:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mIsBroadcastMsg="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mIsBroadcastMsg:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mIsRoutingMsg="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mIsRoutingMsg:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mDeviceName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mDeviceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mReliableMessage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mReliableMessage:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mExtraFt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mExtraFt:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mXmsMessage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mXmsMessage:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mRcsStrategy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mMnoStrategy:Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mNetwork="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mNetwork:Landroid/net/Network;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mSimIMSI="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mSimIMSI:Ljava/lang/String;

    .line 1341
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mMaapTrafficType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mMaapTrafficType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mMessagingTech="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/MessageBase;->mMessagingTech:Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1317
    return-object v0
.end method

.method public triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V
    .locals 0
    .param p1, "action"    # Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    .line 1307
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase;->setChanged()V

    .line 1308
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/MessageBase;->notifyObservers(Ljava/lang/Object;)V

    .line 1309
    return-void
.end method

.method public updateDeliveredTimestamp(J)V
    .locals 1
    .param p1, "time"    # J

    .line 655
    iput-wide p1, p0, Lcom/sec/internal/ims/im/MessageBase;->mDeliveredTimestamp:J

    .line 656
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/MessageBase;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 657
    return-void
.end method

.method public updateDesiredNotificationStatus(Lcom/sec/internal/ims/im/NotificationStatus;)V
    .locals 1
    .param p1, "status"    # Lcom/sec/internal/ims/im/NotificationStatus;

    .line 673
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mDesiredNotificationStatus:Lcom/sec/internal/ims/im/NotificationStatus;

    if-eq v0, p1, :cond_0

    .line 674
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase;->mDesiredNotificationStatus:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 675
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/MessageBase;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 677
    :cond_0
    return-void
.end method

.method public updateDisplayedTimestamp(J)V
    .locals 1
    .param p1, "time"    # J

    .line 660
    iput-wide p1, p0, Lcom/sec/internal/ims/im/MessageBase;->mDisplayedTimestamp:J

    .line 661
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/MessageBase;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 662
    return-void
.end method

.method public updateExtInfo(Ljava/lang/String;)V
    .locals 1
    .param p1, "extinfo"    # Ljava/lang/String;

    .line 642
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase;->mExtInfo:Ljava/lang/String;

    .line 643
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/MessageBase;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 644
    return-void
.end method

.method public updateNotificationStatus(Lcom/sec/internal/ims/im/NotificationStatus;)V
    .locals 1
    .param p1, "status"    # Lcom/sec/internal/ims/im/NotificationStatus;

    .line 684
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mNotificationStatus:Lcom/sec/internal/ims/im/NotificationStatus;

    if-eq p1, v0, :cond_0

    .line 685
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase;->mNotificationStatus:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 686
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/MessageBase;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 688
    :cond_0
    return-void
.end method

.method public updateOwnIMSI(Ljava/lang/String;)V
    .locals 1
    .param p1, "imsi"    # Ljava/lang/String;

    .line 844
    if-eqz p1, :cond_0

    const-string v0, ""

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mSimIMSI:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 845
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase;->mSimIMSI:Ljava/lang/String;

    .line 846
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/MessageBase;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 848
    :cond_0
    return-void
.end method

.method public updateRevocationStatus(Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;)V
    .locals 1
    .param p1, "status"    # Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    .line 691
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mRevocationStatus:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    if-eq p1, v0, :cond_0

    .line 692
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase;->mRevocationStatus:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    .line 693
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/MessageBase;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 695
    :cond_0
    return-void
.end method

.method public updateStatus(Lcom/sec/internal/ims/im/MessageBase$Status;)V
    .locals 1
    .param p1, "status"    # Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 635
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase;->mStatus:Lcom/sec/internal/ims/im/MessageBase$Status;

    if-eq v0, p1, :cond_0

    .line 636
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase;->mStatus:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 637
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/MessageBase;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 639
    :cond_0
    return-void
.end method
