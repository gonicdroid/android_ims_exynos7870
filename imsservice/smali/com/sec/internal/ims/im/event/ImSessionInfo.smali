.class public Lcom/sec/internal/ims/im/event/ImSessionInfo;
.super Ljava/lang/Object;
.source "ImSessionInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;,
        Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;,
        Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;
    }
.end annotation


# instance fields
.field public mContributionId:Ljava/lang/String;

.field public mConversationId:Ljava/lang/String;

.field public mDirection:Lcom/sec/internal/ims/im/ImDirection;

.field public mInReplyToContributionId:Ljava/lang/String;

.field public mIsInviteForBye:Z

.field public mLastProvisionalResponse:Lcom/sec/internal/ims/im/ImError;

.field public mPrevExtendRawHandle:Ljava/lang/Object;

.field public mRawHandle:Ljava/lang/Object;

.field public mReceivedMessageIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public mSdpContentType:Ljava/lang/String;

.field public mSessionType:Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;

.field public mSessionUri:Lcom/sec/ims/util/ImsUri;

.field public mStartingReason:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

.field public mState:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;Lcom/sec/internal/ims/im/ImDirection;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 9
    .param p1, "state"    # Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;
    .param p2, "direction"    # Lcom/sec/internal/ims/im/ImDirection;
    .param p3, "sessionUri"    # Lcom/sec/ims/util/ImsUri;
    .param p4, "contributionId"    # Ljava/lang/String;
    .param p5, "conversationId"    # Ljava/lang/String;
    .param p6, "inReplyToContributionId"    # Ljava/lang/String;
    .param p7, "sdpContentType"    # Ljava/lang/String;

    .line 79
    const/4 v1, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object v7, p6

    move-object/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lcom/sec/internal/ims/im/event/ImSessionInfo;-><init>(Ljava/lang/Object;Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;Lcom/sec/internal/ims/im/ImDirection;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;Lcom/sec/internal/ims/im/ImDirection;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "rawHandle"    # Ljava/lang/Object;
    .param p2, "state"    # Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;
    .param p3, "direction"    # Lcom/sec/internal/ims/im/ImDirection;
    .param p4, "sessionUri"    # Lcom/sec/ims/util/ImsUri;
    .param p5, "contributionId"    # Ljava/lang/String;
    .param p6, "conversationId"    # Ljava/lang/String;
    .param p7, "inReplyToContributionId"    # Ljava/lang/String;
    .param p8, "sdpContentType"    # Ljava/lang/String;

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    sget-object v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->INITIAL:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    iput-object v0, p0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mState:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    .line 56
    sget-object v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->NORMAL:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    iput-object v0, p0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mStartingReason:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    .line 57
    sget-object v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;->NORMAL:Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;

    iput-object v0, p0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mSessionType:Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;

    .line 60
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mReceivedMessageIds:Ljava/util/Set;

    .line 66
    iput-object p1, p0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mRawHandle:Ljava/lang/Object;

    .line 67
    iput-object p2, p0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mState:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    .line 68
    iput-object p3, p0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    .line 69
    iput-object p4, p0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mSessionUri:Lcom/sec/ims/util/ImsUri;

    .line 70
    iput-object p5, p0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mContributionId:Ljava/lang/String;

    .line 71
    iput-object p6, p0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mConversationId:Ljava/lang/String;

    .line 72
    iput-object p7, p0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mInReplyToContributionId:Ljava/lang/String;

    .line 73
    iput-object p8, p0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mSdpContentType:Ljava/lang/String;

    .line 74
    return-void
.end method


# virtual methods
.method public isSnFSession()Z
    .locals 2

    .line 84
    iget-object v0, p0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mSessionType:Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;

    sget-object v1, Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;->SNF_SESSION:Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mSessionType:Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;

    sget-object v1, Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;->SNF_NOTIFICATION_SESSION:Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 90
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ImSessionInfo [mRawHandle="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mState:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mDirection="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mSessionUri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mSessionUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mContributionId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mContributionId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mConversationId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mConversationId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mInReplyToContributionId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mInReplyToContributionId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mPrevExtendRawHandle="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mPrevExtendRawHandle:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mSdpContentType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mSdpContentType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mStartingReason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mStartingReason:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mSessionType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mSessionType:Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mIsInviteForBye="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mIsInviteForBye:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
