.class public Lcom/sec/internal/ims/im/ImSession$Builder;
.super Ljava/lang/Object;
.source "ImSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/ImSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private mAcceptTypes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mAcceptWrappedTypes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mChatData:Lcom/sec/internal/ims/im/ChatData;

.field private mChatId:Ljava/lang/String;

.field private mChatType:Lcom/sec/internal/ims/im/ChatData$ChatType;

.field private mConfig:Lcom/sec/internal/ims/im/ImConfig;

.field private mContributionId:Ljava/lang/String;

.field private mConversationId:Ljava/lang/String;

.field private mDirection:Lcom/sec/internal/ims/im/ImDirection;

.field private mGetter:Lcom/sec/internal/ims/im/IGetter;

.field private mIconPath:Ljava/lang/String;

.field private mImsService:Lcom/sec/internal/ims/im/IImServiceInterface;

.field private mListener:Lcom/sec/internal/ims/im/ImSessionListener;

.field private mLooper:Landroid/os/Looper;

.field private final mNeedToRevokeMessages:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mOwnGroupAlias:Ljava/lang/String;

.field private mOwnIMSI:Ljava/lang/String;

.field private mOwnNumber:Ljava/lang/String;

.field private final mParticipants:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/sec/ims/util/ImsUri;",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            ">;"
        }
    .end annotation
.end field

.field private final mParticipantsUri:Ljava/util/Set;
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "UseSparseArrays"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;"
        }
    .end annotation
.end field

.field private mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

.field private mRawHandle:Ljava/lang/Object;

.field private mRequestMessageId:Ljava/lang/String;

.field private mSdpContentType:Ljava/lang/String;

.field private mServiceId:Ljava/lang/String;

.field private mSessionType:Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;

.field private mSlmService:Lcom/sec/internal/ims/im/ISlmServiceInterface;

.field private mSubject:Ljava/lang/String;

.field private mThreadId:I

.field private mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 307
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 317
    const/4 v0, -0x1

    iput v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mThreadId:I

    .line 318
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mParticipantsUri:Ljava/util/Set;

    .line 321
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mParticipants:Ljava/util/Map;

    .line 327
    sget-object v0, Lcom/sec/internal/ims/im/ImDirection;->IRRELEVANT:Lcom/sec/internal/ims/im/ImDirection;

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    .line 338
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mAcceptTypes:Ljava/util/List;

    .line 339
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mAcceptWrappedTypes:Ljava/util/List;

    .line 340
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mNeedToRevokeMessages:Ljava/util/Map;

    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/im/ImSession$Builder;)Lcom/sec/internal/ims/im/ChatData;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession$Builder;

    .line 307
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    return-object v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/im/ImSession$Builder;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession$Builder;

    .line 307
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mChatId:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1000(Lcom/sec/internal/ims/im/ImSession$Builder;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession$Builder;

    .line 307
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mSubject:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1100(Lcom/sec/internal/ims/im/ImSession$Builder;)Lcom/sec/internal/ims/im/ChatData$ChatType;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession$Builder;

    .line 307
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mChatType:Lcom/sec/internal/ims/im/ChatData$ChatType;

    return-object v0
.end method

.method static synthetic access$1200(Lcom/sec/internal/ims/im/ImSession$Builder;)Lcom/sec/internal/ims/im/ImDirection;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession$Builder;

    .line 307
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    return-object v0
.end method

.method static synthetic access$1300(Lcom/sec/internal/ims/im/ImSession$Builder;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession$Builder;

    .line 307
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mConversationId:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1400(Lcom/sec/internal/ims/im/ImSession$Builder;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession$Builder;

    .line 307
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mContributionId:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1500(Lcom/sec/internal/ims/im/ImSession$Builder;)Lcom/sec/ims/util/ImsUri;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession$Builder;

    .line 307
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    return-object v0
.end method

.method static synthetic access$1600(Lcom/sec/internal/ims/im/ImSession$Builder;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession$Builder;

    .line 307
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mOwnIMSI:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1700(Lcom/sec/internal/ims/im/ImSession$Builder;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession$Builder;

    .line 307
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mIconPath:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1800(Lcom/sec/internal/ims/im/ImSession$Builder;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession$Builder;

    .line 307
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mParticipants:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$1900(Lcom/sec/internal/ims/im/ImSession$Builder;)Ljava/util/Set;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession$Builder;

    .line 307
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mParticipantsUri:Ljava/util/Set;

    return-object v0
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/im/ImSession$Builder;)Landroid/os/Looper;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession$Builder;

    .line 307
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mLooper:Landroid/os/Looper;

    return-object v0
.end method

.method static synthetic access$2000(Lcom/sec/internal/ims/im/ImSession$Builder;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession$Builder;

    .line 307
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mSdpContentType:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2100(Lcom/sec/internal/ims/im/ImSession$Builder;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession$Builder;

    .line 307
    iget v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mThreadId:I

    return v0
.end method

.method static synthetic access$2200(Lcom/sec/internal/ims/im/ImSession$Builder;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession$Builder;

    .line 307
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mRequestMessageId:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2300(Lcom/sec/internal/ims/im/ImSession$Builder;)Ljava/lang/Object;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession$Builder;

    .line 307
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mRawHandle:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$2400(Lcom/sec/internal/ims/im/ImSession$Builder;)Lcom/sec/internal/ims/im/IGetter;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession$Builder;

    .line 307
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mGetter:Lcom/sec/internal/ims/im/IGetter;

    return-object v0
.end method

.method static synthetic access$2500(Lcom/sec/internal/ims/im/ImSession$Builder;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession$Builder;

    .line 307
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mServiceId:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2600(Lcom/sec/internal/ims/im/ImSession$Builder;)Ljava/util/List;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession$Builder;

    .line 307
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mAcceptTypes:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$2700(Lcom/sec/internal/ims/im/ImSession$Builder;)Ljava/util/List;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession$Builder;

    .line 307
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mAcceptWrappedTypes:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$2800(Lcom/sec/internal/ims/im/ImSession$Builder;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession$Builder;

    .line 307
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mNeedToRevokeMessages:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/im/ImSession$Builder;)Lcom/sec/internal/ims/im/ImSessionListener;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession$Builder;

    .line 307
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    return-object v0
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/im/ImSession$Builder;)Lcom/sec/internal/ims/im/ImConfig;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession$Builder;

    .line 307
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    return-object v0
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/im/ImSession$Builder;)Lcom/sec/internal/ims/im/IImServiceInterface;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession$Builder;

    .line 307
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mImsService:Lcom/sec/internal/ims/im/IImServiceInterface;

    return-object v0
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/im/ImSession$Builder;)Lcom/sec/internal/ims/im/ISlmServiceInterface;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession$Builder;

    .line 307
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mSlmService:Lcom/sec/internal/ims/im/ISlmServiceInterface;

    return-object v0
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/im/ImSession$Builder;)Lcom/sec/internal/ims/util/UriGenerator;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession$Builder;

    .line 307
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    return-object v0
.end method

.method static synthetic access$800(Lcom/sec/internal/ims/im/ImSession$Builder;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession$Builder;

    .line 307
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mOwnNumber:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$900(Lcom/sec/internal/ims/im/ImSession$Builder;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession$Builder;

    .line 307
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mOwnGroupAlias:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public acceptTypes(Ljava/util/List;)Lcom/sec/internal/ims/im/ImSession$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/sec/internal/ims/im/ImSession$Builder;"
        }
    .end annotation

    .line 478
    .local p1, "acceptTypes":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mAcceptTypes:Ljava/util/List;

    .line 479
    return-object p0
.end method

.method public acceptWrappedTypes(Ljava/util/List;)Lcom/sec/internal/ims/im/ImSession$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/sec/internal/ims/im/ImSession$Builder;"
        }
    .end annotation

    .line 483
    .local p1, "acceptTypes":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mAcceptWrappedTypes:Ljava/util/List;

    .line 484
    return-object p0
.end method

.method public build()Lcom/sec/internal/ims/im/ImSession;
    .locals 3

    .line 493
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mLooper:Landroid/os/Looper;

    invoke-static {v0}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 494
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    invoke-static {v0}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 495
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mGetter:Lcom/sec/internal/ims/im/IGetter;

    invoke-static {v0}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 496
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mImsService:Lcom/sec/internal/ims/im/IImServiceInterface;

    invoke-static {v0}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 497
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mSlmService:Lcom/sec/internal/ims/im/ISlmServiceInterface;

    invoke-static {v0}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 498
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-static {v0}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 500
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mChatId:Ljava/lang/String;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 501
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "mChatId is null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 504
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mChatType:Lcom/sec/internal/ims/im/ChatData$ChatType;

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    if-nez v0, :cond_5

    .line 505
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mParticipantsUri:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mParticipants:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    add-int/2addr v0, v1

    const/4 v1, 0x1

    if-gt v0, v1, :cond_3

    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mSessionType:Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;

    sget-object v2, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;->CONFERENCE:Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;

    if-ne v0, v2, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :cond_3
    :goto_1
    move v0, v1

    .line 507
    .local v0, "isGroupChat":Z
    if-eqz v0, :cond_4

    sget-object v1, Lcom/sec/internal/ims/im/ChatData$ChatType;->REGULAR_GROUP_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    goto :goto_2

    .line 508
    :cond_4
    sget-object v1, Lcom/sec/internal/ims/im/ChatData$ChatType;->ONE_TO_ONE_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    :goto_2
    iput-object v1, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mChatType:Lcom/sec/internal/ims/im/ChatData$ChatType;

    .line 511
    .end local v0    # "isGroupChat":Z
    :cond_5
    new-instance v0, Lcom/sec/internal/ims/im/ImSession;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/im/ImSession;-><init>(Lcom/sec/internal/ims/im/ImSession$Builder;)V

    return-object v0
.end method

.method public chatData(Lcom/sec/internal/ims/im/ChatData;)Lcom/sec/internal/ims/im/ImSession$Builder;
    .locals 0
    .param p1, "chatData"    # Lcom/sec/internal/ims/im/ChatData;

    .line 378
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    .line 379
    return-object p0
.end method

.method public chatId(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;

    .line 373
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mChatId:Ljava/lang/String;

    .line 374
    return-object p0
.end method

.method public chatType(Lcom/sec/internal/ims/im/ChatData$ChatType;)Lcom/sec/internal/ims/im/ImSession$Builder;
    .locals 0
    .param p1, "chatType"    # Lcom/sec/internal/ims/im/ChatData$ChatType;

    .line 383
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mChatType:Lcom/sec/internal/ims/im/ChatData$ChatType;

    .line 384
    return-object p0
.end method

.method public config(Lcom/sec/internal/ims/im/ImConfig;)Lcom/sec/internal/ims/im/ImSession$Builder;
    .locals 0
    .param p1, "config"    # Lcom/sec/internal/ims/im/ImConfig;

    .line 363
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 364
    return-object p0
.end method

.method public contributionId(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;
    .locals 0
    .param p1, "contributionId"    # Ljava/lang/String;

    .line 403
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mContributionId:Ljava/lang/String;

    .line 404
    return-object p0
.end method

.method public conversationId(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;
    .locals 0
    .param p1, "conversationId"    # Ljava/lang/String;

    .line 408
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mConversationId:Ljava/lang/String;

    .line 409
    return-object p0
.end method

.method public direction(Lcom/sec/internal/ims/im/ImDirection;)Lcom/sec/internal/ims/im/ImSession$Builder;
    .locals 0
    .param p1, "direction"    # Lcom/sec/internal/ims/im/ImDirection;

    .line 458
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    .line 459
    return-object p0
.end method

.method public getter(Lcom/sec/internal/ims/im/IGetter;)Lcom/sec/internal/ims/im/ImSession$Builder;
    .locals 0
    .param p1, "getter"    # Lcom/sec/internal/ims/im/IGetter;

    .line 468
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mGetter:Lcom/sec/internal/ims/im/IGetter;

    .line 469
    return-object p0
.end method

.method public iconPath(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;
    .locals 0
    .param p1, "iconPath"    # Ljava/lang/String;

    .line 423
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mIconPath:Ljava/lang/String;

    .line 424
    return-object p0
.end method

.method public imsService(Lcom/sec/internal/ims/im/IImServiceInterface;)Lcom/sec/internal/ims/im/ImSession$Builder;
    .locals 0
    .param p1, "imsService"    # Lcom/sec/internal/ims/im/IImServiceInterface;

    .line 353
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mImsService:Lcom/sec/internal/ims/im/IImServiceInterface;

    .line 354
    return-object p0
.end method

.method public listener(Lcom/sec/internal/ims/im/ImSessionListener;)Lcom/sec/internal/ims/im/ImSession$Builder;
    .locals 0
    .param p1, "listener"    # Lcom/sec/internal/ims/im/ImSessionListener;

    .line 343
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    .line 344
    return-object p0
.end method

.method public looper(Landroid/os/Looper;)Lcom/sec/internal/ims/im/ImSession$Builder;
    .locals 0
    .param p1, "looper"    # Landroid/os/Looper;

    .line 348
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mLooper:Landroid/os/Looper;

    .line 349
    return-object p0
.end method

.method public needToRevokeMessages(Ljava/util/Map;)Lcom/sec/internal/ims/im/ImSession$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;)",
            "Lcom/sec/internal/ims/im/ImSession$Builder;"
        }
    .end annotation

    .line 488
    .local p1, "needToRevokeMessages":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mNeedToRevokeMessages:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 489
    return-object p0
.end method

.method public ownGroupAlias(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;
    .locals 0
    .param p1, "alias"    # Ljava/lang/String;

    .line 443
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mOwnGroupAlias:Ljava/lang/String;

    .line 444
    return-object p0
.end method

.method public ownPhoneNum(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;
    .locals 0
    .param p1, "ownNum"    # Ljava/lang/String;

    .line 433
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mOwnNumber:Ljava/lang/String;

    .line 434
    return-object p0
.end method

.method public ownSimIMSI(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;
    .locals 0
    .param p1, "imsi"    # Ljava/lang/String;

    .line 438
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mOwnIMSI:Ljava/lang/String;

    .line 439
    return-object p0
.end method

.method public participants(Ljava/util/Map;)Lcom/sec/internal/ims/im/ImSession$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Lcom/sec/ims/util/ImsUri;",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            ">;)",
            "Lcom/sec/internal/ims/im/ImSession$Builder;"
        }
    .end annotation

    .line 398
    .local p1, "participants":Ljava/util/Map;, "Ljava/util/Map<Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/ImParticipant;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mParticipants:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 399
    return-object p0
.end method

.method public participantsUri(Ljava/util/Collection;)Lcom/sec/internal/ims/im/ImSession$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)",
            "Lcom/sec/internal/ims/im/ImSession$Builder;"
        }
    .end annotation

    .line 393
    .local p1, "participants":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/ims/util/ImsUri;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mParticipantsUri:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 394
    return-object p0
.end method

.method public preferredLineUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/ImSession$Builder;
    .locals 0
    .param p1, "preferredLineUri"    # Lcom/sec/ims/util/ImsUri;

    .line 463
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    .line 464
    return-object p0
.end method

.method public rawHandle(Ljava/lang/Object;)Lcom/sec/internal/ims/im/ImSession$Builder;
    .locals 0
    .param p1, "rawHandle"    # Ljava/lang/Object;

    .line 413
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mRawHandle:Ljava/lang/Object;

    .line 414
    return-object p0
.end method

.method public requestMessageId(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;
    .locals 0
    .param p1, "requestMessageId"    # Ljava/lang/String;

    .line 453
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mRequestMessageId:Ljava/lang/String;

    .line 454
    return-object p0
.end method

.method public sdpContentType(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;
    .locals 0
    .param p1, "sdpContentType"    # Ljava/lang/String;

    .line 448
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mSdpContentType:Ljava/lang/String;

    .line 449
    return-object p0
.end method

.method public serviceId(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;
    .locals 0
    .param p1, "serviceId"    # Ljava/lang/String;

    .line 473
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mServiceId:Ljava/lang/String;

    .line 474
    return-object p0
.end method

.method public sessionType(Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;)Lcom/sec/internal/ims/im/ImSession$Builder;
    .locals 0
    .param p1, "type"    # Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;

    .line 388
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mSessionType:Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;

    .line 389
    return-object p0
.end method

.method public slmService(Lcom/sec/internal/ims/im/ISlmServiceInterface;)Lcom/sec/internal/ims/im/ImSession$Builder;
    .locals 0
    .param p1, "slmService"    # Lcom/sec/internal/ims/im/ISlmServiceInterface;

    .line 358
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mSlmService:Lcom/sec/internal/ims/im/ISlmServiceInterface;

    .line 359
    return-object p0
.end method

.method public subject(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;
    .locals 0
    .param p1, "subject"    # Ljava/lang/String;

    .line 418
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mSubject:Ljava/lang/String;

    .line 419
    return-object p0
.end method

.method public threadId(I)Lcom/sec/internal/ims/im/ImSession$Builder;
    .locals 0
    .param p1, "threadId"    # I

    .line 428
    iput p1, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mThreadId:I

    .line 429
    return-object p0
.end method

.method public uriGenerator(Lcom/sec/internal/ims/util/UriGenerator;)Lcom/sec/internal/ims/im/ImSession$Builder;
    .locals 0
    .param p1, "uriGenerator"    # Lcom/sec/internal/ims/util/UriGenerator;

    .line 368
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession$Builder;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    .line 369
    return-object p0
.end method
