.class public final Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;
.super Lcom/sec/internal/ims/im/strategy/DefaultRCSMnoStrategy;
.source "BmcUPStrategy.java"


# static fields
.field private static final SUBSCRIBE_THROTTLED_T1_TIMER:J = 0x3L

.field private static final TAG:Ljava/lang/String;


# instance fields
.field protected final MAX_RETRY_COUNT:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 53
    const-class v0, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneId"    # I

    .line 59
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/im/strategy/DefaultRCSMnoStrategy;-><init>(Landroid/content/Context;I)V

    .line 56
    const/4 v0, 0x1

    iput v0, p0, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->MAX_RETRY_COUNT:I

    .line 60
    return-void
.end method

.method private handleSlmFailure(Lcom/sec/internal/ims/im/ImError;I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    .locals 4
    .param p1, "error"    # Lcom/sec/internal/ims/im/ImError;
    .param p2, "currentRetryCount"    # I

    .line 244
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    .line 245
    .local v0, "statusCode":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;
    sget-object v1, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy$1;->$SwitchMap$com$sec$internal$ims$im$ImError:[I

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImError;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x1

    if-eq v1, v2, :cond_0

    const/4 v3, 0x2

    if-eq v1, v3, :cond_0

    const/4 v3, 0x3

    if-eq v1, v3, :cond_0

    const/4 v3, 0x4

    if-eq v1, v3, :cond_0

    .line 252
    if-ge p2, v2, :cond_1

    .line 253
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->RETRY_IMMEDIATE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    goto :goto_0

    .line 250
    :cond_0
    nop

    .line 257
    :cond_1
    :goto_0
    new-instance v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v1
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

    .line 273
    .local p1, "uris":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->getCapDiscModule()Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    move-result-object v0

    .line 274
    .local v0, "capDiscModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    iget v1, p0, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->mPhoneId:I

    .line 275
    .local v1, "phoneId":I
    if-nez v0, :cond_0

    .line 276
    sget-object v2, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->TAG:Ljava/lang/String;

    iget v3, p0, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->mPhoneId:I

    const-string v4, "checkCapability: capDiscModule is null"

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 277
    new-instance v2, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v3, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_SLM:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v2, v3}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v2

    .line 280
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

    .line 281
    .local v3, "uri":Lcom/sec/ims/util/ImsUri;
    sget-object v4, Lcom/sec/ims/options/CapabilityRefreshType;->ONLY_IF_NOT_FRESH:Lcom/sec/ims/options/CapabilityRefreshType;

    invoke-virtual {v0, v3, v4, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilities(Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/options/CapabilityRefreshType;I)Lcom/sec/ims/options/Capabilities;

    move-result-object v4

    .line 283
    .local v4, "caps":Lcom/sec/ims/options/Capabilities;
    if-eqz v4, :cond_2

    .line 284
    invoke-virtual {v4}, Lcom/sec/ims/options/Capabilities;->isAvailable()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-virtual {p0, v4, p2, p3}, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->hasOneOfFeaturesAvailable(Lcom/sec/ims/options/Capabilities;J)Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_1

    .line 294
    .end local v3    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v4    # "caps":Lcom/sec/ims/options/Capabilities;
    :cond_1
    goto :goto_0

    .line 286
    .restart local v3    # "uri":Lcom/sec/ims/util/ImsUri;
    .restart local v4    # "caps":Lcom/sec/ims/options/Capabilities;
    :cond_2
    :goto_1
    sget-object v2, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->TAG:Ljava/lang/String;

    iget v5, p0, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->mPhoneId:I

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "checkCapability: No capabilities for "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 287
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

    .line 288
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

    .line 286
    invoke-static {v2, v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 289
    const/high16 v2, 0x120b0000

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget v6, p0, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->mPhoneId:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ","

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, ",NOCAP,"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 290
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

    .line 289
    invoke-static {v2, v5}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 292
    new-instance v2, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v5, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_SLM:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v2, v5}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v2

    .line 296
    .end local v3    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v4    # "caps":Lcom/sec/ims/options/Capabilities;
    :cond_6
    new-instance v2, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v3, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NONE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v2, v3}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v2
.end method

.method public checkCapability(Ljava/util/Set;JLcom/sec/internal/ims/im/ChatData$ChatType;Z)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    .locals 2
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

    .line 264
    .local p1, "uris":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    sget-object v0, Lcom/sec/internal/ims/im/ChatData$ChatType;->REGULAR_GROUP_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    if-eq p4, v0, :cond_1

    sget-object v0, Lcom/sec/internal/ims/im/ChatData$ChatType;->CLOSED_GROUP_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    if-ne p4, v0, :cond_0

    goto :goto_0

    .line 268
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->checkCapability(Ljava/util/Set;J)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    move-result-object v0

    return-object v0

    .line 265
    :cond_1
    :goto_0
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NONE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v0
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

    .line 131
    .local p1, "uris":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->getCapDiscModule()Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    move-result-object v0

    .line 132
    .local v0, "capDiscModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    iget v1, p0, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->mPhoneId:I

    .line 133
    .local v1, "phoneId":I
    if-nez v0, :cond_0

    .line 134
    sget-object v2, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->TAG:Ljava/lang/String;

    iget v3, p0, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->mPhoneId:I

    const-string v4, "forceRefreshCapability: capDiscModule is null"

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 135
    return-void

    .line 138
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "forceRefreshCapability: uris "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 139
    if-eqz p2, :cond_1

    .line 140
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/util/ImsUri;

    .line 141
    .local v3, "uri":Lcom/sec/ims/util/ImsUri;
    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v4

    sget v5, Lcom/sec/ims/options/Capabilities;->FEATURE_FT_HTTP:I

    sget v6, Lcom/sec/ims/options/Capabilities;->FEATURE_CHAT_CPM:I

    or-int/2addr v5, v6

    int-to-long v5, v5

    invoke-virtual {v0, v4, v5, v6, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilities(Ljava/lang/String;JI)Lcom/sec/ims/options/Capabilities;

    .line 143
    .end local v3    # "uri":Lcom/sec/ims/util/ImsUri;
    goto :goto_0

    .line 145
    :cond_1
    return-void
.end method

.method public getThrottledDelay(J)J
    .locals 2
    .param p1, "delay"    # J

    .line 352
    const-wide/16 v0, 0x3

    return-wide v0
.end method

.method public handleImFailure(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/ChatData$ChatType;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    .locals 6
    .param p1, "imError"    # Lcom/sec/internal/ims/im/ImError;
    .param p2, "chatType"    # Lcom/sec/internal/ims/im/ChatData$ChatType;

    .line 318
    const/4 v0, 0x6

    new-array v0, v0, [Lcom/sec/internal/ims/im/ImError;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_DO_NOT_SEND_THIS_MESSAGE:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_UNKNOWN_CONTENT_TYPE:Lcom/sec/internal/ims/im/ImError;

    const/4 v3, 0x1

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_PARAMETERS_OUT_OF_BOUND:Lcom/sec/internal/ims/im/ImError;

    const/4 v4, 0x2

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_SESSION_DOES_NOT_EXIST:Lcom/sec/internal/ims/im/ImError;

    const/4 v5, 0x3

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_SESSION_ON_OTHER_CONNECTION:Lcom/sec/internal/ims/im/ImError;

    const/4 v5, 0x4

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_UNKNOWN_ERROR:Lcom/sec/internal/ims/im/ImError;

    const/4 v5, 0x5

    aput-object v1, v0, v5

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/im/ImError;->isOneOf([Lcom/sec/internal/ims/im/ImError;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 320
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NONE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v0

    .line 321
    :cond_0
    new-array v0, v3, [Lcom/sec/internal/ims/im/ImError;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_TRANSACTION_TIMED_OUT:Lcom/sec/internal/ims/im/ImError;

    aput-object v1, v0, v2

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/im/ImError;->isOneOf([Lcom/sec/internal/ims/im/ImError;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 322
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v0

    .line 323
    :cond_1
    new-array v0, v4, [Lcom/sec/internal/ims/im/ImError;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_ACTION_NOT_ALLOWED:Lcom/sec/internal/ims/im/ImError;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->REMOTE_PARTY_DECLINED:Lcom/sec/internal/ims/im/ImError;

    aput-object v1, v0, v3

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/im/ImError;->isOneOf([Lcom/sec/internal/ims/im/ImError;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 324
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->DISPLAY_ERROR:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v0

    .line 326
    :cond_2
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->isSlmEnabledInAutoconfig()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 327
    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_SLM:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    goto :goto_0

    :cond_3
    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    :goto_0
    invoke-direct {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    .line 326
    return-object v0
.end method

.method public handlePresenceFailure(Lcom/sec/internal/ims/presence/PresenceFailureReason;Z)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;
    .locals 7
    .param p1, "errorReason"    # Lcom/sec/internal/ims/presence/PresenceFailureReason;
    .param p2, "isPublish"    # Z

    .line 333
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

    .line 335
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_NO_SUBSCRIBE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    return-object v0

    .line 336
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

    .line 338
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_REQUIRE_FULL_PUBLISH:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    return-object v0

    .line 340
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_REQUIRE_RETRY_PUBLISH:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    return-object v0
.end method

.method public handleSendingMessageFailure(Lcom/sec/internal/ims/im/ImError;IILcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/ChatData$ChatType;ZZ)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    .locals 2
    .param p1, "imError"    # Lcom/sec/internal/ims/im/ImError;
    .param p2, "currentRetryCount"    # I
    .param p3, "retryAfter"    # I
    .param p4, "newContact"    # Lcom/sec/ims/util/ImsUri;
    .param p5, "chatType"    # Lcom/sec/internal/ims/im/ChatData$ChatType;
    .param p6, "isSlmMessage"    # Z
    .param p7, "isFtHttp"    # Z

    .line 233
    invoke-static {p5}, Lcom/sec/internal/ims/im/ChatData$ChatType;->isGroupChatIdBasedGroupChat(Lcom/sec/internal/ims/im/ChatData$ChatType;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 234
    if-eqz p6, :cond_0

    .line 235
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->handleSlmFailure(Lcom/sec/internal/ims/im/ImError;I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    move-result-object v0

    return-object v0

    .line 237
    :cond_0
    invoke-virtual {p0, p1, p5}, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->handleImFailure(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/ChatData$ChatType;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    move-result-object v0

    return-object v0

    .line 240
    :cond_1
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NONE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v0
.end method

.method public isCapabilityValidUri(Lcom/sec/ims/util/ImsUri;)Z
    .locals 11
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;

    .line 69
    const-string v0, "US"

    const/4 v1, 0x0

    if-nez p1, :cond_0

    .line 70
    return v1

    .line 73
    :cond_0
    invoke-static {p1}, Lcom/sec/internal/ims/util/ChatbotUriUtil;->hasUriBotPlatform(Lcom/sec/ims/util/ImsUri;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    .line 74
    return v3

    .line 76
    :cond_1
    invoke-static {p1}, Lcom/sec/internal/ims/util/UriUtil;->getMsisdnNumber(Lcom/sec/ims/util/ImsUri;)Ljava/lang/String;

    move-result-object v2

    .line 80
    .local v2, "msdn":Ljava/lang/String;
    invoke-static {}, Lcom/google/i18n/phonenumbers/PhoneNumberUtil;->getInstance()Lcom/google/i18n/phonenumbers/PhoneNumberUtil;

    move-result-object v4

    .line 82
    .local v4, "phoneUtil":Lcom/google/i18n/phonenumbers/PhoneNumberUtil;
    :try_start_0
    invoke-virtual {v4, v2, v0}, Lcom/google/i18n/phonenumbers/PhoneNumberUtil;->parse(Ljava/lang/CharSequence;Ljava/lang/String;)Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;

    move-result-object v5

    .line 83
    .local v5, "phonenumber":Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;
    invoke-virtual {v4, v5}, Lcom/google/i18n/phonenumbers/PhoneNumberUtil;->isPossibleNumber(Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;)Z

    move-result v6

    if-nez v6, :cond_2

    .line 84
    sget-object v0, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->TAG:Ljava/lang/String;

    iget v3, p0, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->mPhoneId:I

    const-string v6, "isCapabilityValidUri: Impossible phone number"

    invoke-static {v0, v3, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 85
    sget-object v0, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "isCapabilityValidUri: msdn "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    return v1

    .line 88
    :cond_2
    invoke-virtual {v5}, Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;->clearCountryCode()Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;

    .line 89
    invoke-virtual {v5}, Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;->getNationalNumber()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v6
    :try_end_0
    .catch Lcom/google/i18n/phonenumbers/NumberParseException; {:try_start_0 .. :try_end_0} :catch_1

    move-object v5, v6

    .line 95
    .local v5, "number":Ljava/lang/String;
    nop

    .line 98
    if-eqz v5, :cond_7

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x3

    if-le v6, v7, :cond_7

    .line 99
    invoke-virtual {v5, v1, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 100
    .local v6, "areaCode":Ljava/lang/String;
    const-string v8, "900"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_6

    invoke-virtual {v6, v1}, Ljava/lang/String;->charAt(I)C

    move-result v8

    const/16 v9, 0x38

    const/4 v10, 0x2

    if-ne v8, v9, :cond_3

    .line 101
    invoke-virtual {v6, v3}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-virtual {v6, v10}, Ljava/lang/String;->charAt(I)C

    move-result v9

    if-ne v8, v9, :cond_3

    goto :goto_1

    .line 105
    :cond_3
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v8

    if-ne v8, v7, :cond_4

    invoke-virtual {v5, v3}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const/16 v8, 0x31

    if-ne v7, v8, :cond_4

    .line 106
    invoke-virtual {v5, v10}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-ne v7, v8, :cond_4

    .line 107
    sget-object v0, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->TAG:Ljava/lang/String;

    iget v3, p0, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->mPhoneId:I

    const-string v7, "isCapabilityValidUri: X11 contact. invalid request"

    invoke-static {v0, v3, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 108
    return v1

    .line 110
    .end local v6    # "areaCode":Ljava/lang/String;
    :cond_4
    nop

    .line 116
    :try_start_1
    invoke-virtual {v4, v2, v0}, Lcom/google/i18n/phonenumbers/PhoneNumberUtil;->parse(Ljava/lang/CharSequence;Ljava/lang/String;)Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;

    move-result-object v6

    invoke-virtual {v6}, Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;->getCountryCode()I

    move-result v6

    .line 118
    .local v6, "countryCode":I
    if-ne v6, v3, :cond_5

    invoke-static {v2, v0}, Lcom/sec/internal/ims/util/UriUtil;->isShortCode(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 119
    sget-object v0, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->TAG:Ljava/lang/String;

    iget v7, p0, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->mPhoneId:I

    const-string v8, "isCapabilityValidUri: ShortCode. invalid request"

    invoke-static {v0, v7, v8}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 120
    sget-object v0, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "isCapabilityValidUri: ShortCode msdn "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Lcom/google/i18n/phonenumbers/NumberParseException; {:try_start_1 .. :try_end_1} :catch_0

    .line 121
    return v1

    .line 125
    .end local v6    # "countryCode":I
    :cond_5
    goto :goto_0

    .line 123
    :catch_0
    move-exception v0

    .line 124
    .local v0, "e":Lcom/google/i18n/phonenumbers/NumberParseException;
    invoke-virtual {v0}, Lcom/google/i18n/phonenumbers/NumberParseException;->printStackTrace()V

    .line 126
    .end local v0    # "e":Lcom/google/i18n/phonenumbers/NumberParseException;
    :goto_0
    return v3

    .line 102
    .local v6, "areaCode":Ljava/lang/String;
    :cond_6
    :goto_1
    sget-object v0, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->TAG:Ljava/lang/String;

    iget v3, p0, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->mPhoneId:I

    const-string v7, "isCapabilityValidUri: 900 8YY contact. invalid request"

    invoke-static {v0, v3, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 103
    return v1

    .line 111
    .end local v6    # "areaCode":Ljava/lang/String;
    :cond_7
    return v1

    .line 90
    .end local v5    # "number":Ljava/lang/String;
    :catch_1
    move-exception v0

    .line 91
    .restart local v0    # "e":Lcom/google/i18n/phonenumbers/NumberParseException;
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Not a valid number. NumberParseException was thrown: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 92
    invoke-virtual {v3, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 94
    return v1
.end method

.method public isCustomizedFeature(J)Z
    .locals 1
    .param p1, "featureCapability"    # J

    .line 306
    const/4 v0, 0x0

    return v0
.end method

.method public isFirstMsgInvite(Z)Z
    .locals 1
    .param p1, "isFirstMsgInvite"    # Z

    .line 346
    const/4 v0, 0x0

    return v0
.end method

.method public isFtHttpOnlySupported(Z)Z
    .locals 1
    .param p1, "isGroup"    # Z

    .line 64
    const/4 v0, 0x1

    return v0
.end method

.method public isPresenceReadyToRequest(ZZ)Z
    .locals 1
    .param p1, "ownInfoPublished"    # Z
    .param p2, "paralysed"    # Z

    .line 202
    if-eqz p1, :cond_0

    if-nez p2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isRevocationAvailableMessage(Lcom/sec/internal/ims/im/MessageBase;)Z
    .locals 1
    .param p1, "message"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 301
    const/4 v0, 0x1

    return v0
.end method

.method public isSubscribeThrottled(Lcom/sec/internal/ims/presence/PresenceModule$Subscription;JZZ)Z
    .locals 9
    .param p1, "s"    # Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    .param p2, "millis"    # J
    .param p4, "isAvailFetch"    # Z
    .param p5, "isAlwaysForce"    # Z

    .line 208
    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getState()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x5

    if-ne v0, v2, :cond_0

    .line 209
    sget-object v0, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->mPhoneId:I

    const-string v3, "isSubscribeThrottled: retried subscription"

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 210
    return v1

    .line 213
    :cond_0
    if-eqz p5, :cond_1

    .line 214
    sget-object v0, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->mPhoneId:I

    const-string v3, "isSubscribeThrottled: isAlwaysForce true"

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 215
    return v1

    .line 218
    :cond_1
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    .line 219
    .local v0, "current":Ljava/util/Date;
    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getTimestamp()Ljava/util/Date;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/Date;->getTime()J

    move-result-wide v4

    sub-long/2addr v2, v4

    .line 221
    .local v2, "offset":J
    sget-object v4, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->TAG:Ljava/lang/String;

    iget v5, p0, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->mPhoneId:I

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "isSubscribeThrottled: interval from "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getTimestamp()Ljava/util/Date;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/Date;->getTime()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, " to "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 222
    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, ", offset "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, " sourceThrottlePublish "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 221
    invoke-static {v4, v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 225
    cmp-long v4, v2, p2

    if-gez v4, :cond_2

    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method public needCapabilitiesUpdate(Lcom/sec/internal/ims/options/CapExResult;Lcom/sec/ims/options/Capabilities;JJ)Z
    .locals 7
    .param p1, "result"    # Lcom/sec/internal/ims/options/CapExResult;
    .param p2, "capex"    # Lcom/sec/ims/options/Capabilities;
    .param p3, "features"    # J
    .param p5, "cacheInfoExpiry"    # J

    .line 182
    const/4 v0, 0x1

    if-eqz p2, :cond_4

    sget-object v1, Lcom/sec/internal/ims/options/CapExResult;->USER_NOT_FOUND:Lcom/sec/internal/ims/options/CapExResult;

    if-ne p1, v1, :cond_0

    goto :goto_1

    .line 187
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/options/CapExResult;->UNCLASSIFIED_ERROR:Lcom/sec/internal/ims/options/CapExResult;

    const/4 v2, 0x0

    if-ne p1, v1, :cond_1

    .line 188
    sget-object v0, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->mPhoneId:I

    const-string v3, "needCapabilitiesUpdate: UNCLASSIFIED_ERROR. do not change anything"

    invoke-static {v0, v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 189
    return v2

    .line 192
    :cond_1
    invoke-virtual {p2}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v3

    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_NOT_UPDATED:I

    int-to-long v5, v1

    cmp-long v1, v3, v5

    if-nez v1, :cond_2

    .line 193
    sget-object v1, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->mPhoneId:I

    const-string v3, "needCapabilitiesUpdate: Capability is not_updated"

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 194
    return v0

    .line 197
    :cond_2
    sget-object v1, Lcom/sec/internal/ims/options/CapExResult;->FAILURE:Lcom/sec/internal/ims/options/CapExResult;

    if-eq p1, v1, :cond_3

    goto :goto_0

    :cond_3
    move v0, v2

    :goto_0
    return v0

    .line 183
    :cond_4
    :goto_1
    sget-object v1, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->mPhoneId:I

    const-string v3, "needCapabilitiesUpdate: Capability is null"

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 184
    return v0
.end method

.method public needRefresh(Lcom/sec/ims/options/Capabilities;Lcom/sec/ims/options/CapabilityRefreshType;JJ)Z
    .locals 4
    .param p1, "capex"    # Lcom/sec/ims/options/Capabilities;
    .param p2, "refreshType"    # Lcom/sec/ims/options/CapabilityRefreshType;
    .param p3, "capInfoExpiry"    # J
    .param p5, "capCacheExpiry"    # J

    .line 150
    sget-object v0, Lcom/sec/ims/options/CapabilityRefreshType;->DISABLED:Lcom/sec/ims/options/CapabilityRefreshType;

    const/4 v1, 0x0

    if-ne p2, v0, :cond_0

    .line 151
    return v1

    .line 153
    :cond_0
    const/4 v0, 0x1

    if-nez p1, :cond_1

    .line 154
    sget-object v1, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->mPhoneId:I

    const-string v3, "needRefresh: Capability is null"

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 155
    return v0

    .line 156
    :cond_1
    sget v2, Lcom/sec/ims/options/Capabilities;->FEATURE_NOT_UPDATED:I

    invoke-virtual {p1, v2}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 157
    sget-object v1, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->mPhoneId:I

    const-string v3, "needRefresh: fetch failed capabilities"

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 158
    return v0

    .line 159
    :cond_2
    sget-object v2, Lcom/sec/ims/options/CapabilityRefreshType;->FORCE_REFRESH_UCE:Lcom/sec/ims/options/CapabilityRefreshType;

    if-ne p2, v2, :cond_3

    .line 160
    return v0

    .line 161
    :cond_3
    sget-object v2, Lcom/sec/ims/options/CapabilityRefreshType;->ALWAYS_FORCE_REFRESH:Lcom/sec/ims/options/CapabilityRefreshType;

    if-ne p2, v2, :cond_4

    .line 162
    return v0

    .line 163
    :cond_4
    sget-object v2, Lcom/sec/ims/options/CapabilityRefreshType;->ONLY_IF_NOT_FRESH:Lcom/sec/ims/options/CapabilityRefreshType;

    if-ne p2, v2, :cond_5

    .line 164
    invoke-virtual {p1, p3, p4}, Lcom/sec/ims/options/Capabilities;->isExpired(J)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 165
    return v0

    .line 166
    :cond_5
    sget-object v2, Lcom/sec/ims/options/CapabilityRefreshType;->ONLY_IF_NOT_FRESH_IN_MSG_CTX:Lcom/sec/ims/options/CapabilityRefreshType;

    if-ne p2, v2, :cond_6

    .line 167
    invoke-virtual {p1, p3, p4}, Lcom/sec/ims/options/Capabilities;->isExpired(J)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 168
    return v0

    .line 170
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

    .line 176
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    move-wide v5, p7

    invoke-virtual/range {v0 .. v6}, Lcom/sec/internal/ims/im/strategy/BmcUPStrategy;->needRefresh(Lcom/sec/ims/options/Capabilities;Lcom/sec/ims/options/CapabilityRefreshType;JJ)Z

    move-result v0

    return v0
.end method

.method public needStopAutoRejoin(Lcom/sec/internal/ims/im/ImError;)Z
    .locals 3
    .param p1, "imError"    # Lcom/sec/internal/ims/im/ImError;

    .line 311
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
