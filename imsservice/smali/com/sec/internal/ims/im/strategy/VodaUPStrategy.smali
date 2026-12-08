.class public final Lcom/sec/internal/ims/im/strategy/VodaUPStrategy;
.super Lcom/sec/internal/ims/im/strategy/DefaultUPMnoStrategy;
.source "VodaUPStrategy.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 32
    const-class v0, Lcom/sec/internal/ims/im/strategy/VodaUPStrategy;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/im/strategy/VodaUPStrategy;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneId"    # I

    .line 35
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/im/strategy/DefaultUPMnoStrategy;-><init>(Landroid/content/Context;I)V

    .line 36
    return-void
.end method


# virtual methods
.method public getFileNameLengthLimitInServer()I
    .locals 1

    .line 98
    const/16 v0, 0xfa

    return v0
.end method

.method public handleImFailure(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/ChatData$ChatType;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    .locals 3
    .param p1, "imError"    # Lcom/sec/internal/ims/im/ImError;
    .param p2, "chatType"    # Lcom/sec/internal/ims/im/ChatData$ChatType;

    .line 103
    const/4 v0, 0x7

    new-array v0, v0, [Lcom/sec/internal/ims/im/ImError;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_TRANSACTION_TIMED_OUT:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_DO_NOT_SEND_THIS_MESSAGE:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_UNKNOWN_CONTENT_TYPE:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_PARAMETERS_OUT_OF_BOUND:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_SESSION_DOES_NOT_EXIST:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_SESSION_ON_OTHER_CONNECTION:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x5

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_UNKNOWN_ERROR:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x6

    aput-object v1, v0, v2

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/im/ImError;->isOneOf([Lcom/sec/internal/ims/im/ImError;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 105
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NONE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v0

    .line 107
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/strategy/VodaUPStrategy;->isSlmEnabled()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 108
    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_SLM:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    goto :goto_0

    :cond_1
    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    :goto_0
    invoke-direct {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    .line 107
    return-object v0
.end method

.method public handlePresenceFailure(Lcom/sec/internal/ims/presence/PresenceFailureReason;Z)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;
    .locals 7
    .param p1, "errorReason"    # Lcom/sec/internal/ims/presence/PresenceFailureReason;
    .param p2, "isPublish"    # Z

    .line 114
    const/4 v0, 0x5

    new-array v0, v0, [Lcom/sec/internal/ims/presence/PresenceFailureReason;

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceFailureReason;->USER_NOT_FOUND:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceFailureReason;->DOES_NOT_EXIST_ANYWHERE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const/4 v3, 0x1

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceFailureReason;->METHOD_NOT_ALLOWED:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const/4 v4, 0x2

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceFailureReason;->USER_NOT_REGISTERED:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const/4 v5, 0x3

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceFailureReason;->USER_NOT_PROVISIONED:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const/4 v6, 0x4

    aput-object v1, v0, v6

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/presence/PresenceFailureReason;->isOneOf([Lcom/sec/internal/ims/presence/PresenceFailureReason;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 117
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_NO_SUBSCRIBE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    return-object v0

    .line 118
    :cond_0
    new-array v0, v6, [Lcom/sec/internal/ims/presence/PresenceFailureReason;

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceFailureReason;->INTERVAL_TOO_SHORT:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceFailureReason;->INVALID_REQUEST:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceFailureReason;->REQUEST_TIMEOUT_RETRY:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceFailureReason;->CONDITIONAL_REQUEST_FAILED:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    aput-object v1, v0, v5

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/presence/PresenceFailureReason;->isOneOf([Lcom/sec/internal/ims/presence/PresenceFailureReason;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 121
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_REQUIRE_FULL_PUBLISH:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    return-object v0

    .line 123
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_REQUIRE_RETRY_PUBLISH:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    return-object v0
.end method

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

    .line 41
    .local p2, "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImConfig;->getFtDefaultMech()Lcom/sec/internal/ims/im/ImConfig$FtMech;

    move-result-object v0

    .line 42
    .local v0, "ftMech":Lcom/sec/internal/ims/im/ImConfig$FtMech;
    sget-object v1, Lcom/sec/internal/ims/im/ImConfig$FtMech;->HTTP:Lcom/sec/internal/ims/im/ImConfig$FtMech;

    if-ne v0, v1, :cond_1

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/strategy/VodaUPStrategy;->isFtHttpRegistered()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p3}, Lcom/sec/internal/ims/im/ChatData$ChatType;->isGroupChatIdBasedGroupChat(Lcom/sec/internal/ims/im/ChatData$ChatType;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 43
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/im/strategy/VodaUPStrategy;->checkFtHttpCapability(Ljava/util/Set;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/im/strategy/VodaUPStrategy;->checkUserAvailableOffline(Ljava/util/Set;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 42
    :goto_0
    return v1
.end method

.method public isSupportRevokeMessageFor486Response()Z
    .locals 1

    .line 85
    const/4 v0, 0x1

    return v0
.end method

.method public needCapabilitiesUpdate(Lcom/sec/internal/ims/options/CapExResult;Lcom/sec/ims/options/Capabilities;JJ)Z
    .locals 4
    .param p1, "result"    # Lcom/sec/internal/ims/options/CapExResult;
    .param p2, "capex"    # Lcom/sec/ims/options/Capabilities;
    .param p3, "features"    # J
    .param p5, "cacheInfoExpiry"    # J

    .line 49
    const/4 v0, 0x1

    if-eqz p2, :cond_4

    sget-object v1, Lcom/sec/internal/ims/options/CapExResult;->USER_NOT_FOUND:Lcom/sec/internal/ims/options/CapExResult;

    if-ne p1, v1, :cond_0

    goto :goto_2

    .line 54
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/options/CapExResult;->UNCLASSIFIED_ERROR:Lcom/sec/internal/ims/options/CapExResult;

    const/4 v2, 0x0

    if-eq p1, v1, :cond_3

    sget-object v1, Lcom/sec/internal/ims/options/CapExResult;->FORBIDDEN_403:Lcom/sec/internal/ims/options/CapExResult;

    if-ne p1, v1, :cond_1

    goto :goto_1

    .line 59
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/options/CapExResult;->FAILURE:Lcom/sec/internal/ims/options/CapExResult;

    if-eq p1, v1, :cond_2

    goto :goto_0

    :cond_2
    move v0, v2

    :goto_0
    return v0

    .line 55
    :cond_3
    :goto_1
    sget-object v0, Lcom/sec/internal/ims/im/strategy/VodaUPStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/VodaUPStrategy;->mPhoneId:I

    const-string v3, "needCapabilitiesUpdate: do not change anything"

    invoke-static {v0, v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 56
    return v2

    .line 50
    :cond_4
    :goto_2
    sget-object v1, Lcom/sec/internal/ims/im/strategy/VodaUPStrategy;->TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/im/strategy/VodaUPStrategy;->mPhoneId:I

    const-string v3, "needCapabilitiesUpdate: Capability is null"

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 51
    return v0
.end method

.method public updateAvailableFeatures(Lcom/sec/ims/options/Capabilities;JLcom/sec/internal/ims/options/CapExResult;)J
    .locals 4
    .param p1, "capex"    # Lcom/sec/ims/options/Capabilities;
    .param p2, "features"    # J
    .param p4, "result"    # Lcom/sec/internal/ims/options/CapExResult;

    .line 64
    if-nez p1, :cond_0

    .line 65
    sget-object v0, Lcom/sec/internal/ims/im/strategy/VodaUPStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/VodaUPStrategy;->mPhoneId:I

    const-string/jumbo v2, "updateAvailableFeatures: capex is null."

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 66
    return-wide p2

    .line 68
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/strategy/VodaUPStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/VodaUPStrategy;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "updateAvailableFeatures:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 70
    sget-object v0, Lcom/sec/internal/ims/options/CapExResult;->USER_UNAVAILABLE:Lcom/sec/internal/ims/options/CapExResult;

    if-ne p4, v0, :cond_2

    .line 71
    invoke-virtual {p1}, Lcom/sec/ims/options/Capabilities;->isAvailable()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 72
    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_OFFLINE_RCS_USER:I

    int-to-long p2, v0

    goto :goto_0

    .line 74
    :cond_1
    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_NON_RCS_USER:I

    int-to-long p2, v0

    .line 78
    :cond_2
    :goto_0
    sget-object v0, Lcom/sec/internal/ims/im/strategy/VodaUPStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/VodaUPStrategy;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "updateAvailableFeatures: mAvailableFeatures "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 80
    return-wide p2
.end method
