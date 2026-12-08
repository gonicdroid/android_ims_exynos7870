.class public final Lcom/sec/internal/ims/im/strategy/BmcStrategy;
.super Lcom/sec/internal/ims/im/strategy/DefaultRCSMnoStrategy;
.source "BmcStrategy.java"


# static fields
.field private static final SUBSCRIBE_THROTTLED_T1_TIMER:J = 0x3L

.field private static final TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 32
    const-class v0, Lcom/sec/internal/ims/im/strategy/BmcStrategy;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/im/strategy/BmcStrategy;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneId"    # I

    .line 37
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/im/strategy/DefaultRCSMnoStrategy;-><init>(Landroid/content/Context;I)V

    .line 38
    return-void
.end method


# virtual methods
.method public checkCapability(Ljava/util/Set;J)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    .locals 9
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

    .line 42
    .local p1, "uris":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/strategy/BmcStrategy;->getCapDiscModule()Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    move-result-object v0

    .line 43
    .local v0, "capDiscModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    iget v1, p0, Lcom/sec/internal/ims/im/strategy/BmcStrategy;->mPhoneId:I

    .line 44
    .local v1, "phoneId":I
    if-nez v0, :cond_0

    .line 45
    sget-object v2, Lcom/sec/internal/ims/im/strategy/BmcStrategy;->TAG:Ljava/lang/String;

    iget v3, p0, Lcom/sec/internal/ims/im/strategy/BmcStrategy;->mPhoneId:I

    const-string v4, "checkCapability: capDiscModule is null"

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 46
    new-instance v2, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v3, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_SLM:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v2, v3}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v2

    .line 49
    :cond_0
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/util/ImsUri;

    .line 50
    .local v3, "uri":Lcom/sec/ims/util/ImsUri;
    sget-object v4, Lcom/sec/ims/options/CapabilityRefreshType;->ONLY_IF_NOT_FRESH:Lcom/sec/ims/options/CapabilityRefreshType;

    invoke-virtual {v0, v3, v4, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilities(Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/options/CapabilityRefreshType;I)Lcom/sec/ims/options/Capabilities;

    move-result-object v4

    .line 52
    .local v4, "caps":Lcom/sec/ims/options/Capabilities;
    if-eqz v4, :cond_2

    .line 53
    invoke-virtual {v4}, Lcom/sec/ims/options/Capabilities;->isAvailable()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-virtual {p0, v4, p2, p3}, Lcom/sec/internal/ims/im/strategy/BmcStrategy;->hasOneOfFeaturesAvailable(Lcom/sec/ims/options/Capabilities;J)Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_1

    .line 63
    .end local v3    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v4    # "caps":Lcom/sec/ims/options/Capabilities;
    :cond_1
    goto :goto_0

    .line 55
    .restart local v3    # "uri":Lcom/sec/ims/util/ImsUri;
    .restart local v4    # "caps":Lcom/sec/ims/options/Capabilities;
    :cond_2
    :goto_1
    sget-object v2, Lcom/sec/internal/ims/im/strategy/BmcStrategy;->TAG:Ljava/lang/String;

    iget v5, p0, Lcom/sec/internal/ims/im/strategy/BmcStrategy;->mPhoneId:I

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "checkCapability: No capabilities for "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    invoke-static {}, Lcom/sec/internal/ims/util/IMSLog;->isShipBuild()Z

    move-result v7

    if-eqz v7, :cond_3

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->toStringLimit()Ljava/lang/String;

    move-result-object v7

    goto :goto_2

    :cond_3
    move-object v7, v3

    :goto_2
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 57
    if-nez v4, :cond_4

    const-string v7, ""

    goto :goto_3

    :cond_4
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, ": isAvailable="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Lcom/sec/ims/options/Capabilities;->isAvailable()Z

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    :goto_3
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 55
    invoke-static {v2, v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 58
    const/high16 v2, 0x120b0000

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget v6, p0, Lcom/sec/internal/ims/im/strategy/BmcStrategy;->mPhoneId:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ","

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, ",NOCAP,"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    if-eqz v3, :cond_5

    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->toStringLimit()Ljava/lang/String;

    move-result-object v6

    goto :goto_4

    :cond_5
    const-string/jumbo v6, "xx"

    :goto_4
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 58
    invoke-static {v2, v5}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 61
    new-instance v2, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v5, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_SLM:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v2, v5}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v2

    .line 65
    .end local v3    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v4    # "caps":Lcom/sec/ims/options/Capabilities;
    :cond_6
    new-instance v2, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v3, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NONE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v2, v3}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v2
.end method

.method public forceRefreshCapability(Ljava/util/Set;ZLcom/sec/internal/ims/im/ImError;)V
    .locals 7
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

    .line 130
    .local p1, "uris":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/strategy/BmcStrategy;->getCapDiscModule()Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    move-result-object v0

    .line 131
    .local v0, "capDiscModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    iget v1, p0, Lcom/sec/internal/ims/im/strategy/BmcStrategy;->mPhoneId:I

    .line 132
    .local v1, "phoneId":I
    if-nez v0, :cond_0

    .line 133
    sget-object v2, Lcom/sec/internal/ims/im/strategy/BmcStrategy;->TAG:Ljava/lang/String;

    iget v3, p0, Lcom/sec/internal/ims/im/strategy/BmcStrategy;->mPhoneId:I

    const-string v4, "forceRefreshCapability: capDiscModule is null"

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 134
    return-void

    .line 137
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/im/strategy/BmcStrategy;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "forceRefreshCapability: uris "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 138
    if-eqz p2, :cond_1

    .line 139
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/util/ImsUri;

    .line 140
    .local v3, "uri":Lcom/sec/ims/util/ImsUri;
    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v4

    sget v5, Lcom/sec/ims/options/Capabilities;->FEATURE_FT_HTTP:I

    sget v6, Lcom/sec/ims/options/Capabilities;->FEATURE_CHAT_CPM:I

    or-int/2addr v5, v6

    int-to-long v5, v5

    invoke-virtual {v0, v4, v5, v6, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilities(Ljava/lang/String;JI)Lcom/sec/ims/options/Capabilities;

    .line 142
    .end local v3    # "uri":Lcom/sec/ims/util/ImsUri;
    goto :goto_0

    .line 144
    :cond_1
    return-void
.end method

.method public getThrottledDelay(J)J
    .locals 2
    .param p1, "delay"    # J

    .line 225
    const-wide/16 v0, 0x3

    return-wide v0
.end method

.method public handlePresenceFailure(Lcom/sec/internal/ims/presence/PresenceFailureReason;Z)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;
    .locals 7
    .param p1, "errorReason"    # Lcom/sec/internal/ims/presence/PresenceFailureReason;
    .param p2, "isPublish"    # Z

    .line 211
    const/4 v0, 0x5

    new-array v0, v0, [Lcom/sec/internal/ims/presence/PresenceFailureReason;

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceFailureReason;->USER_NOT_FOUND:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceFailureReason;->METHOD_NOT_ALLOWED:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const/4 v3, 0x1

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceFailureReason;->USER_NOT_REGISTERED:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const/4 v4, 0x2

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceFailureReason;->USER_NOT_PROVISIONED:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const/4 v5, 0x3

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceFailureReason;->FORBIDDEN:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const/4 v6, 0x4

    aput-object v1, v0, v6

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/presence/PresenceFailureReason;->isOneOf([Lcom/sec/internal/ims/presence/PresenceFailureReason;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 213
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_NO_SUBSCRIBE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    return-object v0

    .line 214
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

    .line 216
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_REQUIRE_FULL_PUBLISH:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    return-object v0

    .line 218
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_REQUIRE_RETRY_PUBLISH:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    return-object v0
.end method

.method public isCapabilityValidUri(Lcom/sec/ims/util/ImsUri;)Z
    .locals 11
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;

    .line 70
    const-string v0, "US"

    const/4 v1, 0x0

    if-nez p1, :cond_0

    .line 71
    return v1

    .line 74
    :cond_0
    invoke-static {p1}, Lcom/sec/internal/ims/util/UriUtil;->getMsisdnNumber(Lcom/sec/ims/util/ImsUri;)Ljava/lang/String;

    move-result-object v2

    .line 78
    .local v2, "msdn":Ljava/lang/String;
    invoke-static {}, Lcom/google/i18n/phonenumbers/PhoneNumberUtil;->getInstance()Lcom/google/i18n/phonenumbers/PhoneNumberUtil;

    move-result-object v3

    .line 80
    .local v3, "phoneUtil":Lcom/google/i18n/phonenumbers/PhoneNumberUtil;
    :try_start_0
    invoke-virtual {v3, v2, v0}, Lcom/google/i18n/phonenumbers/PhoneNumberUtil;->parse(Ljava/lang/CharSequence;Ljava/lang/String;)Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;

    move-result-object v4

    .line 81
    .local v4, "phonenumber":Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;
    invoke-virtual {v3, v4}, Lcom/google/i18n/phonenumbers/PhoneNumberUtil;->isPossibleNumber(Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 82
    sget-object v0, Lcom/sec/internal/ims/im/strategy/BmcStrategy;->TAG:Ljava/lang/String;

    iget v5, p0, Lcom/sec/internal/ims/im/strategy/BmcStrategy;->mPhoneId:I

    const-string v6, "isCapabilityValidUri: Impossible phone number"

    invoke-static {v0, v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 83
    sget-object v0, Lcom/sec/internal/ims/im/strategy/BmcStrategy;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "isCapabilityValidUri: msdn "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    return v1

    .line 86
    :cond_1
    invoke-virtual {v4}, Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;->clearCountryCode()Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;

    .line 87
    invoke-virtual {v4}, Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;->getNationalNumber()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5
    :try_end_0
    .catch Lcom/google/i18n/phonenumbers/NumberParseException; {:try_start_0 .. :try_end_0} :catch_1

    move-object v4, v5

    .line 93
    .local v4, "number":Ljava/lang/String;
    nop

    .line 96
    if-eqz v4, :cond_6

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x3

    if-le v5, v6, :cond_6

    .line 97
    invoke-virtual {v4, v1, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 98
    .local v5, "areaCode":Ljava/lang/String;
    const-string v7, "900"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_5

    invoke-virtual {v5, v1}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const/16 v8, 0x38

    const/4 v9, 0x2

    const/4 v10, 0x1

    if-ne v7, v8, :cond_2

    .line 99
    invoke-virtual {v5, v10}, Ljava/lang/String;->charAt(I)C

    move-result v7

    invoke-virtual {v5, v9}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-ne v7, v8, :cond_2

    goto :goto_1

    .line 103
    :cond_2
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    if-ne v7, v6, :cond_3

    invoke-virtual {v4, v10}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x31

    if-ne v6, v7, :cond_3

    .line 104
    invoke-virtual {v4, v9}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-ne v6, v7, :cond_3

    .line 105
    sget-object v0, Lcom/sec/internal/ims/im/strategy/BmcStrategy;->TAG:Ljava/lang/String;

    iget v6, p0, Lcom/sec/internal/ims/im/strategy/BmcStrategy;->mPhoneId:I

    const-string v7, "isCapabilityValidUri: X11 contact. invalid request"

    invoke-static {v0, v6, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 106
    return v1

    .line 108
    .end local v5    # "areaCode":Ljava/lang/String;
    :cond_3
    nop

    .line 114
    :try_start_1
    invoke-virtual {v3, v2, v0}, Lcom/google/i18n/phonenumbers/PhoneNumberUtil;->parse(Ljava/lang/CharSequence;Ljava/lang/String;)Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;

    move-result-object v5

    invoke-virtual {v5}, Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;->getCountryCode()I

    move-result v5

    .line 116
    .local v5, "countryCode":I
    if-ne v5, v10, :cond_4

    invoke-static {v2, v0}, Lcom/sec/internal/ims/util/UriUtil;->isShortCode(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 117
    sget-object v0, Lcom/sec/internal/ims/im/strategy/BmcStrategy;->TAG:Ljava/lang/String;

    iget v6, p0, Lcom/sec/internal/ims/im/strategy/BmcStrategy;->mPhoneId:I

    const-string v7, "isCapabilityValidUri: ShortCode. invalid request"

    invoke-static {v0, v6, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 118
    sget-object v0, Lcom/sec/internal/ims/im/strategy/BmcStrategy;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "isCapabilityValidUri: ShortCode msdn "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Lcom/google/i18n/phonenumbers/NumberParseException; {:try_start_1 .. :try_end_1} :catch_0

    .line 119
    return v1

    .line 123
    .end local v5    # "countryCode":I
    :cond_4
    goto :goto_0

    .line 121
    :catch_0
    move-exception v0

    .line 122
    .local v0, "e":Lcom/google/i18n/phonenumbers/NumberParseException;
    invoke-virtual {v0}, Lcom/google/i18n/phonenumbers/NumberParseException;->printStackTrace()V

    .line 124
    .end local v0    # "e":Lcom/google/i18n/phonenumbers/NumberParseException;
    :goto_0
    return v10

    .line 100
    .local v5, "areaCode":Ljava/lang/String;
    :cond_5
    :goto_1
    sget-object v0, Lcom/sec/internal/ims/im/strategy/BmcStrategy;->TAG:Ljava/lang/String;

    iget v6, p0, Lcom/sec/internal/ims/im/strategy/BmcStrategy;->mPhoneId:I

    const-string v7, "isCapabilityValidUri: 900 8YY contact. invalid request"

    invoke-static {v0, v6, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 101
    return v1

    .line 109
    .end local v5    # "areaCode":Ljava/lang/String;
    :cond_6
    return v1

    .line 88
    .end local v4    # "number":Ljava/lang/String;
    :catch_1
    move-exception v0

    .line 89
    .restart local v0    # "e":Lcom/google/i18n/phonenumbers/NumberParseException;
    sget-object v4, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Not a valid number. NumberParseException was thrown: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 90
    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 92
    return v1
.end method

.method public isCloseSessionNeeded(Lcom/sec/internal/ims/im/ImError;)Z
    .locals 3
    .param p1, "imError"    # Lcom/sec/internal/ims/im/ImError;

    .line 206
    const/4 v0, 0x2

    new-array v0, v0, [Lcom/sec/internal/ims/im/ImError;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_ACTION_NOT_ALLOWED:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->REMOTE_PARTY_DECLINED:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/im/ImError;->isOneOf([Lcom/sec/internal/ims/im/ImError;)Z

    move-result v0

    return v0
.end method

.method public isPresenceReadyToRequest(ZZ)Z
    .locals 1
    .param p1, "ownInfoPublished"    # Z
    .param p2, "paralysed"    # Z

    .line 201
    if-eqz p1, :cond_0

    if-nez p2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public needCapabilitiesUpdate(Lcom/sec/internal/ims/options/CapExResult;Lcom/sec/ims/options/Capabilities;JJ)Z
    .locals 7
    .param p1, "result"    # Lcom/sec/internal/ims/options/CapExResult;
    .param p2, "capex"    # Lcom/sec/ims/options/Capabilities;
    .param p3, "features"    # J
    .param p5, "cacheInfoExpiry"    # J

    .line 181
    const/4 v0, 0x1

    if-eqz p2, :cond_4

    sget-object v1, Lcom/sec/internal/ims/options/CapExResult;->USER_NOT_FOUND:Lcom/sec/internal/ims/options/CapExResult;

    if-ne p1, v1, :cond_0

    goto :goto_1

    .line 186
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/options/CapExResult;->UNCLASSIFIED_ERROR:Lcom/sec/internal/ims/options/CapExResult;

    const/4 v2, 0x0

    if-ne p1, v1, :cond_1

    .line 187
    sget-object v0, Lcom/sec/internal/ims/im/strategy/BmcStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/BmcStrategy;->mPhoneId:I

    const-string v3, "needCapabilitiesUpdate: UNCLASSIFIED_ERROR. do not change anything"

    invoke-static {v0, v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 188
    return v2

    .line 191
    :cond_1
    invoke-virtual {p2}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v3

    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_NOT_UPDATED:I

    int-to-long v5, v1

    cmp-long v1, v3, v5

    if-nez v1, :cond_2

    .line 192
    sget-object v1, Lcom/sec/internal/ims/im/strategy/BmcStrategy;->TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/im/strategy/BmcStrategy;->mPhoneId:I

    const-string v3, "needCapabilitiesUpdate: Capability is not_updated"

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 193
    return v0

    .line 196
    :cond_2
    sget-object v1, Lcom/sec/internal/ims/options/CapExResult;->FAILURE:Lcom/sec/internal/ims/options/CapExResult;

    if-eq p1, v1, :cond_3

    goto :goto_0

    :cond_3
    move v0, v2

    :goto_0
    return v0

    .line 182
    :cond_4
    :goto_1
    sget-object v1, Lcom/sec/internal/ims/im/strategy/BmcStrategy;->TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/im/strategy/BmcStrategy;->mPhoneId:I

    const-string v3, "needCapabilitiesUpdate: Capability is null"

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 183
    return v0
.end method

.method public needRefresh(Lcom/sec/ims/options/Capabilities;Lcom/sec/ims/options/CapabilityRefreshType;JJ)Z
    .locals 4
    .param p1, "capex"    # Lcom/sec/ims/options/Capabilities;
    .param p2, "refreshType"    # Lcom/sec/ims/options/CapabilityRefreshType;
    .param p3, "capInfoExpiry"    # J
    .param p5, "capCacheExpiry"    # J

    .line 149
    sget-object v0, Lcom/sec/ims/options/CapabilityRefreshType;->DISABLED:Lcom/sec/ims/options/CapabilityRefreshType;

    const/4 v1, 0x0

    if-ne p2, v0, :cond_0

    .line 150
    return v1

    .line 152
    :cond_0
    const/4 v0, 0x1

    if-nez p1, :cond_1

    .line 153
    sget-object v1, Lcom/sec/internal/ims/im/strategy/BmcStrategy;->TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/im/strategy/BmcStrategy;->mPhoneId:I

    const-string v3, "needRefresh: Capability is null"

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 154
    return v0

    .line 155
    :cond_1
    sget v2, Lcom/sec/ims/options/Capabilities;->FEATURE_NOT_UPDATED:I

    invoke-virtual {p1, v2}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 156
    sget-object v1, Lcom/sec/internal/ims/im/strategy/BmcStrategy;->TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/im/strategy/BmcStrategy;->mPhoneId:I

    const-string v3, "needRefresh: fetch failed capabilities"

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 157
    return v0

    .line 158
    :cond_2
    sget-object v2, Lcom/sec/ims/options/CapabilityRefreshType;->FORCE_REFRESH_UCE:Lcom/sec/ims/options/CapabilityRefreshType;

    if-ne p2, v2, :cond_3

    .line 159
    return v0

    .line 160
    :cond_3
    sget-object v2, Lcom/sec/ims/options/CapabilityRefreshType;->ALWAYS_FORCE_REFRESH:Lcom/sec/ims/options/CapabilityRefreshType;

    if-ne p2, v2, :cond_4

    .line 161
    return v0

    .line 162
    :cond_4
    sget-object v2, Lcom/sec/ims/options/CapabilityRefreshType;->ONLY_IF_NOT_FRESH:Lcom/sec/ims/options/CapabilityRefreshType;

    if-ne p2, v2, :cond_5

    .line 163
    invoke-virtual {p1, p3, p4}, Lcom/sec/ims/options/Capabilities;->isExpired(J)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 164
    return v0

    .line 165
    :cond_5
    sget-object v2, Lcom/sec/ims/options/CapabilityRefreshType;->ONLY_IF_NOT_FRESH_IN_MSG_CTX:Lcom/sec/ims/options/CapabilityRefreshType;

    if-ne p2, v2, :cond_6

    .line 166
    invoke-virtual {p1, p3, p4}, Lcom/sec/ims/options/Capabilities;->isExpired(J)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 167
    return v0

    .line 169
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

    .line 175
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    move-wide v5, p7

    invoke-virtual/range {v0 .. v6}, Lcom/sec/internal/ims/im/strategy/BmcStrategy;->needRefresh(Lcom/sec/ims/options/Capabilities;Lcom/sec/ims/options/CapabilityRefreshType;JJ)Z

    move-result v0

    return v0
.end method
