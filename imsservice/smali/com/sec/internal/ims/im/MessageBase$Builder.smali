.class public abstract Lcom/sec/internal/ims/im/MessageBase$Builder;
.super Ljava/lang/Object;
.source "MessageBase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/MessageBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/sec/internal/ims/im/MessageBase$Builder<",
        "TT;>;>",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private mBody:Ljava/lang/String;

.field private mChatId:Ljava/lang/String;

.field private mConfig:Lcom/sec/internal/ims/im/ImConfig;

.field private mContentType:Ljava/lang/String;

.field private mContributionId:Ljava/lang/String;

.field private mConversationId:Ljava/lang/String;

.field private mDeliveredTimestamp:J

.field private mDesiredNotificationStatus:Lcom/sec/internal/ims/im/NotificationStatus;

.field private mDeviceId:Ljava/lang/String;

.field private mDeviceName:Ljava/lang/String;

.field private mDirection:Lcom/sec/internal/ims/im/ImDirection;

.field private final mDispNotification:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/sec/internal/ims/im/NotificationStatus;",
            ">;"
        }
    .end annotation
.end field

.field private mDisplayedTimestamp:J

.field private mExtInfo:Ljava/lang/String;

.field private mExtraFt:Z

.field private mFlagMask:I

.field private mId:I

.field private mImdnId:Ljava/lang/String;

.field private mImdnOriginalTo:Ljava/lang/String;

.field private mImdnRecRouteList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/im/ImImdnRecRoute;",
            ">;"
        }
    .end annotation
.end field

.field private mImsService:Lcom/sec/internal/ims/im/IImServiceInterface;

.field private mInsertedTimestamp:J

.field private mIsBroadcastMsg:Z

.field private mIsRoutingMsg:Z

.field private mIsSlmSvcMsg:Z

.field private mIsVM2TextMsg:Z

.field private mMaapTraficType:Ljava/lang/String;

.field private mMessagingTech:Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

.field private mMnoStrategy:Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

.field private mModule:Lcom/sec/internal/ims/im/IModuleInterface;

.field private mNetwork:Landroid/net/Network;

.field private mNotDisplayedCounter:I

.field private mNotificationStatus:Lcom/sec/internal/ims/im/NotificationStatus;

.field private mPreferredUri:Lcom/sec/ims/util/ImsUri;

.field private mReliableMessage:Ljava/lang/String;

.field private mRemoteUri:Lcom/sec/ims/util/ImsUri;

.field private mRequestMessageId:Ljava/lang/String;

.field private mRevocationStatus:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

.field private mRoutingType:Lcom/sec/internal/ims/im/MessageBase$RoutingType;

.field private mSentTimestamp:J

.field private mSimIMSI:Ljava/lang/String;

.field private mSlmService:Lcom/sec/internal/ims/im/ISlmServiceInterface;

.field private mStatus:Lcom/sec/internal/ims/im/MessageBase$Status;

.field private mSuggestion:Ljava/lang/String;

.field private mThumbnailTool:Lcom/sec/internal/ims/util/ThumbnailTool;

.field private mType:Lcom/sec/internal/ims/im/MessageBase$Type;

.field private mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

.field private mUserAlias:Ljava/lang/String;

.field private mXmsMessage:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 124
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 149
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mDispNotification:Ljava/util/Set;

    .line 150
    sget-object v0, Lcom/sec/internal/ims/im/NotificationStatus;->NONE:Lcom/sec/internal/ims/im/NotificationStatus;

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mNotificationStatus:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 151
    sget-object v0, Lcom/sec/internal/ims/im/NotificationStatus;->NONE:Lcom/sec/internal/ims/im/NotificationStatus;

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mDesiredNotificationStatus:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 171
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->NONE:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mRevocationStatus:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    .line 173
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;->NORMAL:Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mMessagingTech:Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/internal/ims/im/IModuleInterface;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mModule:Lcom/sec/internal/ims/im/IModuleInterface;

    return-object v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/internal/ims/im/IImServiceInterface;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mImsService:Lcom/sec/internal/ims/im/IImServiceInterface;

    return-object v0
.end method

.method static synthetic access$1000(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/util/List;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mImdnRecRouteList:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$1100(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/internal/ims/im/MessageBase$Type;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mType:Lcom/sec/internal/ims/im/MessageBase$Type;

    return-object v0
.end method

.method static synthetic access$1200(Lcom/sec/internal/ims/im/MessageBase$Builder;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mIsSlmSvcMsg:Z

    return v0
.end method

.method static synthetic access$1300(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mBody:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1400(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mSuggestion:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1500(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mContentType:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1600(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/internal/ims/im/MessageBase$Status;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mStatus:Lcom/sec/internal/ims/im/MessageBase$Status;

    return-object v0
.end method

.method static synthetic access$1700(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/internal/ims/im/ImDirection;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    return-object v0
.end method

.method static synthetic access$1800(Lcom/sec/internal/ims/im/MessageBase$Builder;)J
    .locals 2
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-wide v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mInsertedTimestamp:J

    return-wide v0
.end method

.method static synthetic access$1900(Lcom/sec/internal/ims/im/MessageBase$Builder;)J
    .locals 2
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-wide v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mSentTimestamp:J

    return-wide v0
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/internal/ims/im/ISlmServiceInterface;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mSlmService:Lcom/sec/internal/ims/im/ISlmServiceInterface;

    return-object v0
.end method

.method static synthetic access$2000(Lcom/sec/internal/ims/im/MessageBase$Builder;)J
    .locals 2
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-wide v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mDeliveredTimestamp:J

    return-wide v0
.end method

.method static synthetic access$2100(Lcom/sec/internal/ims/im/MessageBase$Builder;)J
    .locals 2
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-wide v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mDisplayedTimestamp:J

    return-wide v0
.end method

.method static synthetic access$2200(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/ims/util/ImsUri;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mRemoteUri:Lcom/sec/ims/util/ImsUri;

    return-object v0
.end method

.method static synthetic access$2300(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mUserAlias:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2400(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/util/Set;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mDispNotification:Ljava/util/Set;

    return-object v0
.end method

.method static synthetic access$2500(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/internal/ims/im/NotificationStatus;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mNotificationStatus:Lcom/sec/internal/ims/im/NotificationStatus;

    return-object v0
.end method

.method static synthetic access$2600(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/internal/ims/im/NotificationStatus;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mDesiredNotificationStatus:Lcom/sec/internal/ims/im/NotificationStatus;

    return-object v0
.end method

.method static synthetic access$2700(Lcom/sec/internal/ims/im/MessageBase$Builder;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mNotDisplayedCounter:I

    return v0
.end method

.method static synthetic access$2800(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mRequestMessageId:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2900(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/ims/util/ImsUri;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mPreferredUri:Lcom/sec/ims/util/ImsUri;

    return-object v0
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/internal/ims/im/ImConfig;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    return-object v0
.end method

.method static synthetic access$3000(Lcom/sec/internal/ims/im/MessageBase$Builder;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mIsBroadcastMsg:Z

    return v0
.end method

.method static synthetic access$3100(Lcom/sec/internal/ims/im/MessageBase$Builder;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mIsVM2TextMsg:Z

    return v0
.end method

.method static synthetic access$3200(Lcom/sec/internal/ims/im/MessageBase$Builder;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mIsRoutingMsg:Z

    return v0
.end method

.method static synthetic access$3300(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/internal/ims/im/MessageBase$RoutingType;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mRoutingType:Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    return-object v0
.end method

.method static synthetic access$3400(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mDeviceName:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$3500(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mReliableMessage:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$3600(Lcom/sec/internal/ims/im/MessageBase$Builder;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mExtraFt:Z

    return v0
.end method

.method static synthetic access$3700(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mXmsMessage:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$3800(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mMnoStrategy:Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    return-object v0
.end method

.method static synthetic access$3900(Lcom/sec/internal/ims/im/MessageBase$Builder;)Landroid/net/Network;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mNetwork:Landroid/net/Network;

    return-object v0
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/internal/ims/util/UriGenerator;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    return-object v0
.end method

.method static synthetic access$4000(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mExtInfo:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$4100(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mConversationId:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$4200(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mContributionId:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$4300(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mDeviceId:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$4400(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mSimIMSI:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$4500(Lcom/sec/internal/ims/im/MessageBase$Builder;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mFlagMask:I

    return v0
.end method

.method static synthetic access$4600(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mRevocationStatus:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    return-object v0
.end method

.method static synthetic access$4700(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mMaapTraficType:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$4800(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/internal/ims/im/MessageBase$MessagingTech;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mMessagingTech:Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    return-object v0
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/im/MessageBase$Builder;)Lcom/sec/internal/ims/util/ThumbnailTool;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mThumbnailTool:Lcom/sec/internal/ims/util/ThumbnailTool;

    return-object v0
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/im/MessageBase$Builder;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mId:I

    return v0
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mChatId:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$800(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mImdnId:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$900(Lcom/sec/internal/ims/im/MessageBase$Builder;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mImdnOriginalTo:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public body(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "body"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .line 317
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mBody:Ljava/lang/String;

    .line 318
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public chatId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "chatId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .line 213
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mChatId:Ljava/lang/String;

    .line 214
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public config(Lcom/sec/internal/ims/im/ImConfig;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "config"    # Lcom/sec/internal/ims/im/ImConfig;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/ImConfig;",
            ")TT;"
        }
    .end annotation

    .line 198
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 199
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public contentType(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "contentType"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .line 235
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mContentType:Ljava/lang/String;

    .line 236
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public contributionId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "contributionId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .line 387
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mContributionId:Ljava/lang/String;

    .line 388
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public conversationId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "conversationId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .line 392
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mConversationId:Ljava/lang/String;

    .line 393
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public deliveredTimestamp(J)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "deliveredTimestamp"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)TT;"
        }
    .end annotation

    .line 265
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-wide p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mDeliveredTimestamp:J

    .line 266
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public desiredNotificationStatus(Lcom/sec/internal/ims/im/NotificationStatus;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "desiredNotificationStatus"    # Lcom/sec/internal/ims/im/NotificationStatus;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/NotificationStatus;",
            ")TT;"
        }
    .end annotation

    .line 302
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mDesiredNotificationStatus:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 303
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public deviceId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "deviceId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .line 397
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mDeviceId:Ljava/lang/String;

    .line 398
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public deviceName(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "deviceName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .line 352
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mDeviceName:Ljava/lang/String;

    .line 353
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public direction(Lcom/sec/internal/ims/im/ImDirection;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "direction"    # Lcom/sec/internal/ims/im/ImDirection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/ImDirection;",
            ")TT;"
        }
    .end annotation

    .line 280
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    .line 281
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public dispNotification(Ljava/util/Set;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/sec/internal/ims/im/NotificationStatus;",
            ">;)TT;"
        }
    .end annotation

    .line 290
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    .local p1, "dispNotification":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/NotificationStatus;>;"
    if-eqz p1, :cond_0

    .line 291
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mDispNotification:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 293
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public displayedTimestamp(J)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "displayedTimestamp"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)TT;"
        }
    .end annotation

    .line 270
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-wide p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mDisplayedTimestamp:J

    .line 271
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public extinfo(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "extinfo"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .line 382
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mExtInfo:Ljava/lang/String;

    .line 383
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public extraFt(Z)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "extraFt"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)TT;"
        }
    .end annotation

    .line 362
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-boolean p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mExtraFt:Z

    .line 363
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public flagMask(I)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "flagMask"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 407
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mFlagMask:I

    .line 408
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public id(I)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "id"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 208
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mId:I

    .line 209
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public imdnId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "imdnId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .line 218
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mImdnId:Ljava/lang/String;

    .line 219
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public imdnIdOriginalTo(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "imdnOrigToHdr"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .line 223
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mImdnOriginalTo:Ljava/lang/String;

    .line 224
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public imdnRecordRouteList(Ljava/util/List;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/im/ImImdnRecRoute;",
            ">;)TT;"
        }
    .end annotation

    .line 228
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    .local p1, "imdnRecRouteList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ImImdnRecRoute;>;"
    if-eqz p1, :cond_0

    .line 229
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mImdnRecRouteList:Ljava/util/List;

    .line 231
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public imsService(Lcom/sec/internal/ims/im/IImServiceInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "imsService"    # Lcom/sec/internal/ims/im/IImServiceInterface;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/IImServiceInterface;",
            ")TT;"
        }
    .end annotation

    .line 183
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mImsService:Lcom/sec/internal/ims/im/IImServiceInterface;

    .line 184
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public insertedTimestamp(J)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "insertedTimestamp"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)TT;"
        }
    .end annotation

    .line 260
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-wide p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mInsertedTimestamp:J

    .line 261
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public isBroadcastMsg(Z)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "isBroadcastMsg"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)TT;"
        }
    .end annotation

    .line 332
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-boolean p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mIsBroadcastMsg:Z

    .line 333
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public isRoutingMsg(Z)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "isRoutingMsg"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)TT;"
        }
    .end annotation

    .line 342
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-boolean p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mIsRoutingMsg:Z

    .line 343
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public isSlmSvcMsg(Z)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "isSlm"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)TT;"
        }
    .end annotation

    .line 245
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-boolean p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mIsSlmSvcMsg:Z

    .line 246
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public isVM2TextMsg(Z)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "isVM2TextMsg"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)TT;"
        }
    .end annotation

    .line 337
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-boolean p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mIsVM2TextMsg:Z

    .line 338
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public maapTrafficType(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "maapTrafficType"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .line 417
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mMaapTraficType:Ljava/lang/String;

    .line 418
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public messagingTech(Lcom/sec/internal/ims/im/MessageBase$MessagingTech;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "messagingTech"    # Lcom/sec/internal/ims/im/MessageBase$MessagingTech;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/MessageBase$MessagingTech;",
            ")TT;"
        }
    .end annotation

    .line 422
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mMessagingTech:Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    .line 423
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public mnoStrategy(Lcom/sec/internal/ims/im/strategy/IMnoStrategy;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "mnoStrategy"    # Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/strategy/IMnoStrategy;",
            ")TT;"
        }
    .end annotation

    .line 372
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mMnoStrategy:Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    .line 373
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public module(Lcom/sec/internal/ims/im/IModuleInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "module"    # Lcom/sec/internal/ims/im/IModuleInterface;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/IModuleInterface;",
            ")TT;"
        }
    .end annotation

    .line 178
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mModule:Lcom/sec/internal/ims/im/IModuleInterface;

    .line 179
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public network(Landroid/net/Network;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "network"    # Landroid/net/Network;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Network;",
            ")TT;"
        }
    .end annotation

    .line 377
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mNetwork:Landroid/net/Network;

    .line 378
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public notDisplayedCounter(I)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "notDisplayedCounter"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 307
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mNotDisplayedCounter:I

    .line 308
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public notificationStatus(Lcom/sec/internal/ims/im/NotificationStatus;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "notificationStatus"    # Lcom/sec/internal/ims/im/NotificationStatus;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/NotificationStatus;",
            ")TT;"
        }
    .end annotation

    .line 297
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mNotificationStatus:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 298
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public preferredUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "preferredUri"    # Lcom/sec/ims/util/ImsUri;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/ims/util/ImsUri;",
            ")TT;"
        }
    .end annotation

    .line 327
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mPreferredUri:Lcom/sec/ims/util/ImsUri;

    .line 328
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public reliableMessage(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "reliableMessage"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .line 357
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mReliableMessage:Ljava/lang/String;

    .line 358
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public remoteUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "remoteUri"    # Lcom/sec/ims/util/ImsUri;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/ims/util/ImsUri;",
            ")TT;"
        }
    .end annotation

    .line 275
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mRemoteUri:Lcom/sec/ims/util/ImsUri;

    .line 276
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public requestMessageId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "requestMessageId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .line 312
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mRequestMessageId:Ljava/lang/String;

    .line 313
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public revocationStatus(Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "revocationStatus"    # Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;",
            ")TT;"
        }
    .end annotation

    .line 412
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mRevocationStatus:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    .line 413
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public routingType(Lcom/sec/internal/ims/im/MessageBase$RoutingType;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "routingType"    # Lcom/sec/internal/ims/im/MessageBase$RoutingType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/MessageBase$RoutingType;",
            ")TT;"
        }
    .end annotation

    .line 347
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mRoutingType:Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    .line 348
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method protected abstract self()Lcom/sec/internal/ims/im/MessageBase$Builder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation
.end method

.method public sentTimestamp(J)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "sentTimestamp"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)TT;"
        }
    .end annotation

    .line 255
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-wide p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mSentTimestamp:J

    .line 256
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public simIMSI(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "simIMSI"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .line 402
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mSimIMSI:Ljava/lang/String;

    .line 403
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public slmService(Lcom/sec/internal/ims/im/ISlmServiceInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "slmService"    # Lcom/sec/internal/ims/im/ISlmServiceInterface;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/ISlmServiceInterface;",
            ")TT;"
        }
    .end annotation

    .line 188
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mSlmService:Lcom/sec/internal/ims/im/ISlmServiceInterface;

    .line 189
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public status(Lcom/sec/internal/ims/im/MessageBase$Status;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "status"    # Lcom/sec/internal/ims/im/MessageBase$Status;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/MessageBase$Status;",
            ")TT;"
        }
    .end annotation

    .line 250
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mStatus:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 251
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public suggestion(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "suggestion"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .line 322
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mSuggestion:Ljava/lang/String;

    .line 323
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public thumbnailTool(Lcom/sec/internal/ims/util/ThumbnailTool;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "tool"    # Lcom/sec/internal/ims/util/ThumbnailTool;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/util/ThumbnailTool;",
            ")TT;"
        }
    .end annotation

    .line 203
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mThumbnailTool:Lcom/sec/internal/ims/util/ThumbnailTool;

    .line 204
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public type(Lcom/sec/internal/ims/im/MessageBase$Type;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "type"    # Lcom/sec/internal/ims/im/MessageBase$Type;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/MessageBase$Type;",
            ")TT;"
        }
    .end annotation

    .line 240
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mType:Lcom/sec/internal/ims/im/MessageBase$Type;

    .line 241
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public uriGenerator(Lcom/sec/internal/ims/util/UriGenerator;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "uriGenerator"    # Lcom/sec/internal/ims/util/UriGenerator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/util/UriGenerator;",
            ")TT;"
        }
    .end annotation

    .line 193
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    .line 194
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public userAlias(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "userAlias"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .line 285
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mUserAlias:Ljava/lang/String;

    .line 286
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method

.method public xmsMessage(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;
    .locals 1
    .param p1, "xmsMessage"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .line 367
    .local p0, "this":Lcom/sec/internal/ims/im/MessageBase$Builder;, "Lcom/sec/internal/ims/im/MessageBase$Builder<TT;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/MessageBase$Builder;->mXmsMessage:Ljava/lang/String;

    .line 368
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    return-object v0
.end method
