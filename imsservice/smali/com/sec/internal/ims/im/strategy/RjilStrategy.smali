.class public final Lcom/sec/internal/ims/im/strategy/RjilStrategy;
.super Lcom/sec/internal/ims/im/strategy/DefaultRCSMnoStrategy;
.source "RjilStrategy.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 27
    const-class v0, Lcom/sec/internal/ims/im/strategy/RjilStrategy;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/im/strategy/RjilStrategy;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneId"    # I

    .line 30
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/im/strategy/DefaultRCSMnoStrategy;-><init>(Landroid/content/Context;I)V

    .line 31
    return-void
.end method


# virtual methods
.method public isFTViaHttp(Lcom/sec/internal/ims/im/ImConfig;Ljava/util/Set;Lcom/sec/internal/ims/im/ChatData$ChatType;)Z
    .locals 2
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

    .line 36
    .local p2, "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImConfig;->getFtDefaultMech()Lcom/sec/internal/ims/im/ImConfig$FtMech;

    move-result-object v0

    .line 37
    .local v0, "ftMech":Lcom/sec/internal/ims/im/ImConfig$FtMech;
    sget-object v1, Lcom/sec/internal/ims/im/ImConfig$FtMech;->HTTP:Lcom/sec/internal/ims/im/ImConfig$FtMech;

    if-ne v0, v1, :cond_1

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/strategy/RjilStrategy;->isFtHttpRegistered()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 38
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImConfig;->isFtHttpCapAlwaysOn()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {p3}, Lcom/sec/internal/ims/im/ChatData$ChatType;->isGroupChatIdBasedGroupChat(Lcom/sec/internal/ims/im/ChatData$ChatType;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 39
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/im/strategy/RjilStrategy;->checkFtHttpCapability(Ljava/util/Set;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 37
    :goto_0
    return v1
.end method

.method public needCapabilitiesUpdate(Lcom/sec/internal/ims/options/CapExResult;Lcom/sec/ims/options/Capabilities;JJ)Z
    .locals 4
    .param p1, "result"    # Lcom/sec/internal/ims/options/CapExResult;
    .param p2, "capex"    # Lcom/sec/ims/options/Capabilities;
    .param p3, "features"    # J
    .param p5, "cacheInfoExpiry"    # J

    .line 45
    const/4 v0, 0x1

    if-eqz p2, :cond_4

    sget-object v1, Lcom/sec/internal/ims/options/CapExResult;->USER_NOT_FOUND:Lcom/sec/internal/ims/options/CapExResult;

    if-ne p1, v1, :cond_0

    goto :goto_2

    .line 50
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/options/CapExResult;->UNCLASSIFIED_ERROR:Lcom/sec/internal/ims/options/CapExResult;

    const/4 v2, 0x0

    if-eq p1, v1, :cond_3

    sget-object v1, Lcom/sec/internal/ims/options/CapExResult;->FORBIDDEN_403:Lcom/sec/internal/ims/options/CapExResult;

    if-ne p1, v1, :cond_1

    goto :goto_1

    .line 55
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/options/CapExResult;->FAILURE:Lcom/sec/internal/ims/options/CapExResult;

    if-eq p1, v1, :cond_2

    goto :goto_0

    :cond_2
    move v0, v2

    :goto_0
    return v0

    .line 51
    :cond_3
    :goto_1
    sget-object v0, Lcom/sec/internal/ims/im/strategy/RjilStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/RjilStrategy;->mPhoneId:I

    const-string v3, "needCapabilitiesUpdate: do not change anything"

    invoke-static {v0, v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 52
    return v2

    .line 46
    :cond_4
    :goto_2
    sget-object v1, Lcom/sec/internal/ims/im/strategy/RjilStrategy;->TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/im/strategy/RjilStrategy;->mPhoneId:I

    const-string v3, "needCapabilitiesUpdate: Capability is null"

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 47
    return v0
.end method

.method public needStopAutoRejoin(Lcom/sec/internal/ims/im/ImError;)Z
    .locals 3
    .param p1, "imError"    # Lcom/sec/internal/ims/im/ImError;

    .line 102
    const/16 v0, 0x9

    new-array v0, v0, [Lcom/sec/internal/ims/im/ImError;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->REMOTE_USER_INVALID:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_RETRY_FALLBACK:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_SERVICE_NOT_AUTHORISED:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_VERSION_NOT_SUPPORTED:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_RESTART_GC_CLOSED:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_SIZE_EXCEEDED:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x5

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_ANONYMITY_NOT_ALLOWED:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x6

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_NO_DESTINATIONS:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x7

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_NO_WARNING_HEADER:Lcom/sec/internal/ims/im/ImError;

    const/16 v2, 0x8

    aput-object v1, v0, v2

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/im/ImError;->isOneOf([Lcom/sec/internal/ims/im/ImError;)Z

    move-result v0

    return v0
.end method

.method public updateAvailableFeatures(Lcom/sec/ims/options/Capabilities;JLcom/sec/internal/ims/options/CapExResult;)J
    .locals 4
    .param p1, "capex"    # Lcom/sec/ims/options/Capabilities;
    .param p2, "features"    # J
    .param p4, "result"    # Lcom/sec/internal/ims/options/CapExResult;

    .line 81
    if-nez p1, :cond_0

    .line 82
    sget-object v0, Lcom/sec/internal/ims/im/strategy/RjilStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/RjilStrategy;->mPhoneId:I

    const-string/jumbo v2, "updateAvailableFeatures: capex is null."

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 83
    return-wide p2

    .line 85
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/strategy/RjilStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/RjilStrategy;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "updateAvailableFeatures:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 87
    sget-object v0, Lcom/sec/internal/ims/options/CapExResult;->USER_UNAVAILABLE:Lcom/sec/internal/ims/options/CapExResult;

    if-ne p4, v0, :cond_2

    .line 88
    invoke-virtual {p1}, Lcom/sec/ims/options/Capabilities;->isAvailable()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 89
    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_OFFLINE_RCS_USER:I

    int-to-long p2, v0

    goto :goto_0

    .line 91
    :cond_1
    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_NON_RCS_USER:I

    int-to-long p2, v0

    .line 95
    :cond_2
    :goto_0
    sget-object v0, Lcom/sec/internal/ims/im/strategy/RjilStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/RjilStrategy;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "updateAvailableFeatures: mAvailableFeatures "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 97
    return-wide p2
.end method

.method public updateFeatures(Lcom/sec/ims/options/Capabilities;JLcom/sec/internal/ims/options/CapExResult;)J
    .locals 5
    .param p1, "capex"    # Lcom/sec/ims/options/Capabilities;
    .param p2, "features"    # J
    .param p4, "result"    # Lcom/sec/internal/ims/options/CapExResult;

    .line 60
    if-eqz p1, :cond_2

    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_NOT_UPDATED:I

    .line 61
    invoke-virtual {p1, v0}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v0

    if-nez v0, :cond_2

    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_NON_RCS_USER:I

    .line 62
    invoke-virtual {p1, v0}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v0

    if-nez v0, :cond_2

    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_NON_RCS_USER:I

    int-to-long v0, v0

    cmp-long v0, p2, v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 66
    :cond_0
    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_NOT_UPDATED:I

    int-to-long v0, v0

    cmp-long v0, p2, v0

    if-nez v0, :cond_1

    .line 67
    sget-object v0, Lcom/sec/internal/ims/im/strategy/RjilStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/RjilStrategy;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "updateFeatures: feature is NOT_UPDATED, remains previous features "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    invoke-virtual {p1}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/sec/ims/options/Capabilities;->dumpFeature(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 67
    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 69
    invoke-virtual {p1}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v0

    return-wide v0

    .line 72
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/im/strategy/RjilStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/RjilStrategy;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "updateFeatures: updated features "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 73
    invoke-virtual {p1}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v3

    or-long/2addr v3, p2

    invoke-static {v3, v4}, Lcom/sec/ims/options/Capabilities;->dumpFeature(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 72
    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 76
    invoke-virtual {p1}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v0

    or-long/2addr v0, p2

    return-wide v0

    .line 64
    :cond_2
    :goto_0
    sget-object v0, Lcom/sec/internal/ims/im/strategy/RjilStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/RjilStrategy;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "updateFeatures: set features "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2, p3}, Lcom/sec/ims/options/Capabilities;->dumpFeature(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 65
    return-wide p2
.end method
