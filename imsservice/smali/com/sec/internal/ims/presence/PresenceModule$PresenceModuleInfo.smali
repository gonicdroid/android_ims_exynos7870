.class Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;
.super Ljava/lang/Object;
.source "PresenceModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/presence/PresenceModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PresenceModuleInfo"
.end annotation


# instance fields
.field mAnonymousFetch:Z

.field mBackupPublishTimestamp:J

.field mBadEventExpiry:J

.field mBadEventIntent:Landroid/app/PendingIntent;

.field mBadEventProgress:Z

.field mFirstPublish:Z

.field mHasSocialPresenceSupport:Z

.field mIsLocalConfigUsed:Z

.field mLastBadEventTimestamp:J

.field mLastPublishTimestamp:J

.field mLastSubscribeStatusCode:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

.field mLimitImmediateRetry:Z

.field mLimitReRegistration:Z

.field mMaxUri:I

.field mMno:Lcom/sec/internal/ims/util/Mno;

.field mOldPublishError:Lcom/sec/internal/ims/presence/PresenceFailureReason;

.field mOwnInfoPublished:Z

.field mOwnPresenceInfo:Lcom/sec/ims/presence/PresenceInfo;

.field mParalysed:Z

.field mPollingIntent:Landroid/app/PendingIntent;

.field mPresenceCache:Lcom/sec/internal/ims/presence/SocialPresenceCache;

.field mPublishErrRetry:J

.field mPublishExpBackOffRetryCount:I

.field mPublishNoResponseCount:I

.field mPublishNotProvisionedCount:I

.field mPublishRequestTimeout:I

.field mPublishTimer:J

.field mPublishTimerExtended:J

.field mRcsProfile:Ljava/lang/String;

.field mRegInfo:Lcom/sec/ims/ImsRegistration;

.field mRetryPublishIntent:Landroid/app/PendingIntent;

.field mRetryPublishTimer:J

.field mRlsUri:Lcom/sec/ims/util/ImsUri;

.field mSimCardManager:Lcom/sec/internal/ims/imsservice/SimManager;

.field mSourceThrottlePublish:J

.field mSourceThrottleSubscribe:J

.field mTdelayPulish:J

.field mUsePresence:Z

.field mUseSipUri:Z

.field mUserName:Ljava/lang/String;

.field mUserPwd:Ljava/lang/String;

.field mXcapRootUri:Ljava/lang/String;

.field ongoingPublishErrRetry:Z


# direct methods
.method private constructor <init>()V
    .locals 3

    .line 124
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 148
    const-wide/16 v0, 0x4b0

    iput-wide v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishTimer:J

    .line 150
    const-wide/32 v0, 0x15180

    iput-wide v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishTimerExtended:J

    .line 153
    const/16 v0, 0x64

    iput v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMaxUri:I

    .line 157
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mLastBadEventTimestamp:J

    .line 158
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mBadEventProgress:Z

    .line 159
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mFirstPublish:Z

    .line 164
    const-string v2, ""

    iput-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRcsProfile:Ljava/lang/String;

    .line 167
    iput-wide v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mLastPublishTimestamp:J

    .line 168
    iput-wide v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mBackupPublishTimestamp:J

    .line 172
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    iput-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 173
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->NONE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    iput-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mLastSubscribeStatusCode:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/presence/PresenceModule$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/presence/PresenceModule$1;

    .line 124
    invoke-direct {p0}, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;-><init>()V

    return-void
.end method
