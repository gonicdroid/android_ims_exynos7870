.class public Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
.super Ljava/lang/Object;
.source "PresenceModule.java"

# interfaces
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/presence/PresenceModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Subscription"
.end annotation


# static fields
.field public static final EXPIRED:I = 0x2

.field public static final FAILED:I = 0x6

.field public static final FETCH_DONE:I = 0x4

.field public static final ONLINE:I = 0x1

.field public static final REQUESTED:I = 0x0

.field public static final RETRIED:I = 0x5


# instance fields
.field private mDropUris:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;"
        }
    .end annotation
.end field

.field private mExpiry:I

.field private mId:Ljava/lang/String;

.field private mPhoneid:I

.field private mRetryCount:I

.field private mSingleFetch:Z

.field private mState:I

.field private mTimestamp:Ljava/util/Date;

.field private mType:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

.field private mUriList:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 2923
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2924
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mUriList:Ljava/util/Set;

    .line 2925
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mDropUris:Ljava/util/Set;

    .line 2926
    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateSubscriptionId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mId:Ljava/lang/String;

    .line 2927
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mState:I

    .line 2929
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mTimestamp:Ljava/util/Date;

    .line 2931
    iput v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mExpiry:I

    .line 2933
    sget-object v1, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;->REQUEST_TYPE_NONE:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    iput-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mType:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    .line 2935
    iput v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mRetryCount:I

    .line 2937
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mSingleFetch:Z

    .line 2938
    return-void
.end method


# virtual methods
.method public addDropUriAll(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)V"
        }
    .end annotation

    .line 2965
    .local p1, "uris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mDropUris:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 2966
    return-void
.end method

.method public addUri(Lcom/sec/ims/util/ImsUri;)V
    .locals 1
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;

    .line 2945
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mUriList:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2946
    return-void
.end method

.method public addUriAll(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)V"
        }
    .end annotation

    .line 2949
    .local p1, "uris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mUriList:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 2950
    return-void
.end method

.method public clone()Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 3077
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 2903
    invoke-virtual {p0}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->clone()Lcom/sec/internal/ims/presence/PresenceModule$Subscription;

    move-result-object v0

    return-object v0
.end method

.method public contains(Lcom/sec/ims/util/ImsUri;)Z
    .locals 1
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;

    .line 2957
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mUriList:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public containsDropUri(Lcom/sec/ims/util/ImsUri;)Z
    .locals 1
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;

    .line 2973
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mDropUris:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public getDropUris()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;"
        }
    .end annotation

    .line 2961
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mDropUris:Ljava/util/Set;

    return-object v0
.end method

.method public getExpiry()I
    .locals 1

    .line 2981
    iget v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mExpiry:I

    return v0
.end method

.method public getPhoneid()I
    .locals 1

    .line 2989
    iget v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mPhoneid:I

    return v0
.end method

.method public getRequestType()Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;
    .locals 1

    .line 3053
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mType:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    return-object v0
.end method

.method public getRetryCount()I
    .locals 1

    .line 3057
    iget v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mRetryCount:I

    return v0
.end method

.method public getState()I
    .locals 1

    .line 3005
    iget v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mState:I

    return v0
.end method

.method public getSubscriptionId()Ljava/lang/String;
    .locals 1

    .line 2997
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mId:Ljava/lang/String;

    return-object v0
.end method

.method public getTimestamp()Ljava/util/Date;
    .locals 1

    .line 3013
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mTimestamp:Ljava/util/Date;

    return-object v0
.end method

.method public getUriList()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;"
        }
    .end annotation

    .line 2941
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mUriList:Ljava/util/Set;

    return-object v0
.end method

.method public isExpired()Z
    .locals 9

    .line 3036
    iget v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mState:I

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-eq v0, v2, :cond_2

    const/4 v3, 0x4

    if-ne v0, v3, :cond_0

    goto :goto_0

    .line 3040
    :cond_0
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    .line 3041
    .local v0, "current":Ljava/util/Date;
    iget v3, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mState:I

    const/4 v4, 0x5

    if-eq v3, v4, :cond_1

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v3

    iget-object v5, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mTimestamp:Ljava/util/Date;

    invoke-virtual {v5}, Ljava/util/Date;->getTime()J

    move-result-wide v5

    sub-long/2addr v3, v5

    iget v5, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mExpiry:I

    int-to-long v5, v5

    const-wide/16 v7, 0x3e8

    mul-long/2addr v5, v7

    cmp-long v3, v3, v5

    if-ltz v3, :cond_1

    .line 3042
    iput v2, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mState:I

    .line 3043
    return v1

    .line 3045
    :cond_1
    const/4 v1, 0x0

    return v1

    .line 3037
    .end local v0    # "current":Ljava/util/Date;
    :cond_2
    :goto_0
    return v1
.end method

.method public isLongLivedSubscription()Z
    .locals 6

    .line 3065
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    .line 3066
    .local v0, "current":Ljava/util/Date;
    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v1

    iget-object v3, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mTimestamp:Ljava/util/Date;

    invoke-virtual {v3}, Ljava/util/Date;->getTime()J

    move-result-wide v3

    sub-long/2addr v1, v3

    .line 3068
    .local v1, "offset":J
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isLongLivedSubscription: interval from "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mTimestamp:Ljava/util/Date;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " to "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3069
    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ", offset "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 3068
    const-string v4, "PresenceModule"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3072
    const-wide/16 v3, 0xbb8

    cmp-long v3, v1, v3

    if-lez v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    return v3
.end method

.method public isSingleFetch()Z
    .locals 1

    .line 3032
    iget-boolean v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mSingleFetch:Z

    return v0
.end method

.method public remove(Lcom/sec/ims/util/ImsUri;)V
    .locals 1
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;

    .line 2953
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mUriList:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 2954
    return-void
.end method

.method public removeDropUri(Lcom/sec/ims/util/ImsUri;)V
    .locals 1
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;

    .line 2969
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mDropUris:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 2970
    return-void
.end method

.method public retrySubcription()V
    .locals 1

    .line 3061
    iget v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mRetryCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mRetryCount:I

    .line 3062
    return-void
.end method

.method public setExpiry(I)V
    .locals 0
    .param p1, "expiry"    # I

    .line 2977
    iput p1, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mExpiry:I

    .line 2978
    return-void
.end method

.method public setPhoneid(I)V
    .locals 0
    .param p1, "phoneid"    # I

    .line 2985
    iput p1, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mPhoneid:I

    .line 2986
    return-void
.end method

.method public setRequestType(Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;)V
    .locals 0
    .param p1, "type"    # Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    .line 3049
    iput-object p1, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mType:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    .line 3050
    return-void
.end method

.method public setSingleFetch(Z)V
    .locals 0
    .param p1, "singleFetch"    # Z

    .line 3027
    iput-boolean p1, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mSingleFetch:Z

    .line 3028
    return-void
.end method

.method public updateState(I)V
    .locals 0
    .param p1, "state"    # I

    .line 3001
    iput p1, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mState:I

    .line 3002
    return-void
.end method

.method public updateTimestamp()V
    .locals 1

    .line 3009
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->mTimestamp:Ljava/util/Date;

    .line 3010
    return-void
.end method
