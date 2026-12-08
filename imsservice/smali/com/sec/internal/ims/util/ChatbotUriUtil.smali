.class public Lcom/sec/internal/ims/util/ChatbotUriUtil;
.super Ljava/lang/Object;
.source "ChatbotUriUtil.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    return-void
.end method

.method public static hasChatbotRoleSession(Lcom/sec/ims/util/ImsUri;)Z
    .locals 1
    .param p0, "uri"    # Lcom/sec/ims/util/ImsUri;

    .line 90
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sec/internal/ims/im/ImCache;->isChatbotRoleUri(Lcom/sec/ims/util/ImsUri;)Z

    move-result v0

    return v0
.end method

.method public static hasChatbotUri(Ljava/util/Collection;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)Z"
        }
    .end annotation

    .line 63
    .local p0, "uris":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/ims/util/ImsUri;>;"
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimSlotPriority()I

    move-result v0

    invoke-static {p0, v0}, Lcom/sec/internal/ims/util/ChatbotUriUtil;->hasChatbotUri(Ljava/util/Collection;I)Z

    move-result v0

    return v0
.end method

.method public static hasChatbotUri(Ljava/util/Collection;I)Z
    .locals 8
    .param p1, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;I)Z"
        }
    .end annotation

    .line 39
    .local p0, "uris":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/ims/util/ImsUri;>;"
    if-eqz p0, :cond_4

    .line 40
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    .line 41
    .local v0, "stub":Lcom/sec/internal/ims/imsservice/ImsServiceStub;
    const/4 v1, 0x0

    .line 42
    .local v1, "capModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    if-eqz v0, :cond_0

    .line 43
    sget-object v2, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->NAME:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v2

    move-object v1, v2

    check-cast v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 46
    :cond_0
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/util/ImsUri;

    .line 47
    .local v3, "uri":Lcom/sec/ims/util/ImsUri;
    invoke-static {v3}, Lcom/sec/internal/ims/util/ChatbotUriUtil;->hasUriBotPlatform(Lcom/sec/ims/util/ImsUri;)Z

    move-result v4

    const/4 v5, 0x1

    if-nez v4, :cond_3

    invoke-static {v3}, Lcom/sec/internal/ims/util/ChatbotUriUtil;->hasChatbotRoleSession(Lcom/sec/ims/util/ImsUri;)Z

    move-result v4

    if-nez v4, :cond_3

    invoke-static {v3}, Lcom/sec/internal/ims/util/ChatbotUriUtil;->isKnownBotServiceId(Lcom/sec/ims/util/ImsUri;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    .line 50
    :cond_1
    if-eqz v1, :cond_2

    .line 51
    sget-object v4, Lcom/sec/ims/options/CapabilityRefreshType;->DISABLED:Lcom/sec/ims/options/CapabilityRefreshType;

    invoke-virtual {v1, v3, v4, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilities(Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/options/CapabilityRefreshType;I)Lcom/sec/ims/options/Capabilities;

    move-result-object v4

    .line 53
    .local v4, "capabilities":Lcom/sec/ims/options/Capabilities;
    if-eqz v4, :cond_2

    sget-wide v6, Lcom/sec/ims/options/Capabilities;->FEATURE_CHATBOT_ROLE:J

    invoke-virtual {v4, v6, v7}, Lcom/sec/ims/options/Capabilities;->hasFeature(J)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 54
    return v5

    .line 57
    .end local v3    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v4    # "capabilities":Lcom/sec/ims/options/Capabilities;
    :cond_2
    goto :goto_0

    .line 48
    .restart local v3    # "uri":Lcom/sec/ims/util/ImsUri;
    :cond_3
    :goto_1
    return v5

    .line 59
    .end local v0    # "stub":Lcom/sec/internal/ims/imsservice/ImsServiceStub;
    .end local v1    # "capModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    .end local v3    # "uri":Lcom/sec/ims/util/ImsUri;
    :cond_4
    const/4 v0, 0x0

    return v0
.end method

.method public static hasUriBotPlatform(Lcom/sec/ims/util/ImsUri;)Z
    .locals 12
    .param p0, "uri"    # Lcom/sec/ims/util/ImsUri;

    .line 67
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    .line 68
    .local v0, "stub":Lcom/sec/internal/ims/imsservice/ImsServiceStub;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 69
    .local v1, "mContext":Landroid/content/Context;
    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    .line 70
    .local v3, "isBotServiceId":Ljava/lang/Boolean;
    invoke-virtual {p0}, Lcom/sec/ims/util/ImsUri;->getUriType()Lcom/sec/ims/util/ImsUri$UriType;

    move-result-object v4

    sget-object v5, Lcom/sec/ims/util/ImsUri$UriType;->SIP_URI:Lcom/sec/ims/util/ImsUri$UriType;

    const/4 v6, 0x1

    if-ne v4, v5, :cond_0

    move v4, v6

    goto :goto_0

    :cond_0
    move v4, v2

    :goto_0
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    .line 71
    .local v4, "isSipUriType":Ljava/lang/Boolean;
    nop

    .line 72
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimSlotPriority()I

    move-result v5

    .line 71
    const-string v7, "bot_service_id_prefix_list"

    const-string v8, ""

    invoke-static {v1, v5, v7, v8}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 75
    .local v5, "botServiceIdPrefixList":Ljava/lang/String;
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_2

    .line 76
    const-string v7, ","

    invoke-virtual {v5, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    array-length v8, v7

    move v9, v2

    :goto_1
    if-ge v9, v8, :cond_2

    aget-object v10, v7, v9

    .line 77
    .local v10, "idPrefix":Ljava/lang/String;
    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v11

    if-eqz v11, :cond_1

    invoke-virtual {p0}, Lcom/sec/ims/util/ImsUri;->getHost()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_1

    .line 78
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    .line 79
    goto :goto_2

    .line 76
    .end local v10    # "idPrefix":Ljava/lang/String;
    :cond_1
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 84
    :cond_2
    :goto_2
    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-eqz v7, :cond_3

    .line 85
    invoke-virtual {p0}, Lcom/sec/ims/util/ImsUri;->getHost()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_3

    .line 86
    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-eqz v7, :cond_3

    move v2, v6

    goto :goto_3

    :cond_3
    nop

    .line 84
    :goto_3
    return v2
.end method

.method public static isChatbotUri(Lcom/sec/ims/util/ImsUri;I)Z
    .locals 1
    .param p0, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p1, "phoneId"    # I

    .line 25
    invoke-static {p0}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/sec/internal/ims/util/ChatbotUriUtil;->hasChatbotUri(Ljava/util/Collection;I)Z

    move-result v0

    return v0
.end method

.method public static isKnownBotServiceId(Lcom/sec/ims/util/ImsUri;)Z
    .locals 2
    .param p0, "uri"    # Lcom/sec/ims/util/ImsUri;

    .line 94
    if-eqz p0, :cond_0

    invoke-static {}, Lcom/sec/internal/ims/options/BotServiceIdTranslator;->getInstance()Lcom/sec/internal/ims/options/BotServiceIdTranslator;

    move-result-object v0

    invoke-virtual {p0}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/options/BotServiceIdTranslator;->contains(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
