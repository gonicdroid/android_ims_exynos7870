.class public Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;
.super Ljava/lang/Object;
.source "NSDSConfigHelper.java"


# static fields
.field protected static final ADD_HUNT_GROUP_URL:Ljava/lang/String; = "/phone20/huntgroupManagement/v1/lines/%s/huntgroup/%s"

.field protected static final AKA_AUTH_REQUEST_URL:Ljava/lang/String; = "/phone20/authManagement/v1/device/akaRequest"

.field protected static final AKA_CHALLENGE_REQUEST_URL:Ljava/lang/String; = "/phone20/authManagement/v1/device/akaChallenge"

.field private static final ENTITLEMENT_CONFIG_DATABASE_NAME:Ljava/lang/String; = "entitlement_config.db"

.field protected static final GET_LINE_ATTRIBUTES_URL:Ljava/lang/String; = "/phone20/lineManagement/v1/lines/%s"

.field protected static final GET_LINE_TYPE_URL:Ljava/lang/String; = "/phone20/lineManagement/v1/lines/type/%s"

.field protected static final GET_SERVICE_ATTRIBUTES_URL:Ljava/lang/String; = "/phone20/lines/v1/services"

.field protected static final GET_TRN_URL:Ljava/lang/String; = "/phone20/thirdpartycall/v1/imrn"

.field public static final KEY_CLIENT_ID:Ljava/lang/String; = "IAMOAuthClientIDNSDS"

.field public static final KEY_CLIENT_ID_SERVICE:Ljava/lang/String; = "IAMOAuthClientIDService"

.field public static final KEY_CNSMW_BLOWFISH_ENC_TEXT:Ljava/lang/String; = "bfEncText"

.field public static final KEY_CNSMW_URI:Ljava/lang/String; = "CNSMW_URI_"

.field public static final KEY_CONFIG_MUST_USE_FIRST_TIME:Ljava/lang/String; = "mustUseFirstTime"

.field public static final KEY_CONFIG_MUST_USE_FOR_UPDATE:Ljava/lang/String; = "mustUseForUpdate"

.field public static final KEY_CONFIG_REFRESH_ON_POWERUP:Ljava/lang/String; = "configRefreshOnPowerUp"

.field public static final KEY_CONFIG_REFRESH_SIM_SWAP:Ljava/lang/String; = "configRefreshSIMSwap"

.field public static final KEY_CONFIG_REFRESH_TIME:Ljava/lang/String; = "configRefreshTime"

.field public static final KEY_ENTITLEMENT_SERVER_REDIRECT_URI:Ljava/lang/String; = "entitlement_server_redirect_URI"

.field public static final KEY_ENTITLEMENT_SERVER_TOKEN_URI:Ljava/lang/String; = "entitlement_server_token_URI"

.field public static final KEY_GCM_EVT_LST_MSG_SENDER_ID:Ljava/lang/String; = "GCM_Sender_ID_Event_List"

.field public static final KEY_GCM_PUSH_MSG_SENDER_ID:Ljava/lang/String; = "GCM_Sender_ID"

.field public static final KEY_IAMConsumerProfileURI:Ljava/lang/String; = "IAMOConsumerProfileURI"

.field public static final KEY_IAM_OAUTH_REQUIRED:Ljava/lang/String; = "IAMOAuthRequired"

.field public static final KEY_IAM_REDIRECT_SIGNUP_URL:Ljava/lang/String; = "IAMRedirectSignUpURL"

.field public static final KEY_IAM_REDIRECT_URI:Ljava/lang/String; = "IAMRedirectURL"

.field public static final KEY_JANSKY_DISABLED_TEXT:Ljava/lang/String; = "JanskyDisabledText"

.field public static final KEY_JANSKY_ENABLED_TEXT:Ljava/lang/String; = "JanskyEnabledText"

.field public static final KEY_JANSKY_SERVICE:Ljava/lang/String; = "jansky_service"

.field public static final KEY_MSTORE_FQDN:Ljava/lang/String; = "mStore_FQDN"

.field public static final KEY_OAUTH_CLIENT_ID_NSDS_SCOPE:Ljava/lang/String; = "IAMOAuthClientIDNSDSScope"

.field public static final KEY_OAUTH_CLIENT_ID_SERVICE_SCOPE:Ljava/lang/String; = "IAMOAuthClientIDServiceScope"

.field public static final KEY_TRN_TIMEOUT:Ljava/lang/String; = "TRN_Timeout_"

.field public static final KEY_URL_ENTITLEMENT_SERVER:Ljava/lang/String; = "entitlement_server_FQDN"

.field public static final KEY_URL_TMO_LOGIN_PAGE:Ljava/lang/String; = "urlTmoLoginPage"

.field public static final KEY_URL_TMO_SIGNUP_PAGE:Ljava/lang/String; = "urlTmoSignUpPage"

.field public static final KEY_USE_PHONE20_WHILE_ROAMING_DOMESTIC:Ljava/lang/String; = "usePhone20whileRoamingDomestic"

.field public static final KEY_USE_PHONE20_WHILE_ROAMING_INTERNATIONAL:Ljava/lang/String; = "usePhone20whileRoamingInternational"

.field public static final KEY_WSG_ADD_HUNT_GROUP_URL:Ljava/lang/String; = "wsgAddHuntGroupUrl"

.field public static final KEY_WSG_AKA_AUTH_REQUEST_URL:Ljava/lang/String; = "wsgAkaRequestUrl"

.field public static final KEY_WSG_AKA_CHALLENGE_REQUEST_URL:Ljava/lang/String; = "wsgAkaChallengeRequestUrl"

.field public static final KEY_WSG_GET_LINE_ATTRIBUTES_URL:Ljava/lang/String; = "getLineAttributesUrl"

.field public static final KEY_WSG_GET_LINE_TYPE_URL:Ljava/lang/String; = "getLineTypeUrl"

.field public static final KEY_WSG_GET_SERVICE_ATTRIBUTES_URL:Ljava/lang/String; = "wsgGetServiceAttributesUrl"

.field public static final KEY_WSG_GET_TRN_URL:Ljava/lang/String; = "trnUrl"

.field public static final KEY_WSG_REMOVE_HUNT_GROUP_URL:Ljava/lang/String; = "wsgRemoveHuntGroupUrl"

.field public static final KEY_WSG_URI:Ljava/lang/String; = "WSG_URI"

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final NSDS_DATABASE_NAME:Ljava/lang/String; = "ericsson_nsds.db"

.field protected static final REMOVE_HUNT_GROUP_URL:Ljava/lang/String; = "/phone20/huntgroupManagement/v1/lines/%s/huntgroup/%s"

.field private static sDataMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 34
    const-class v0, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->LOG_TAG:Ljava/lang/String;

    .line 100
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->sDataMap:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addCnsMwValuesToMap(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;Ljava/util/Map;)V
    .locals 5
    .param p0, "janskyConfig"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 184
    .local p1, "dataMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;->mCnsMw:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig$CnsMw;

    iget-object v0, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig$CnsMw;->mBlowfishEncText:Ljava/lang/String;

    const-string v1, "bfEncText"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 186
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;->mCnsMw:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig$CnsMw;

    iget-object v0, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig$CnsMw;->mUrls:Ljava/util/List;

    .line 187
    .local v0, "cnsMwUrls":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig$CnsMw$Url;>;"
    if-eqz v0, :cond_0

    .line 188
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig$CnsMw$Url;

    .line 189
    .local v2, "cnsUrl":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig$CnsMw$Url;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "CNSMW_URI_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig$CnsMw$Url;->mName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 190
    .local v3, "key_cnsmw_uri":Ljava/lang/String;
    iget-object v4, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig$CnsMw$Url;->mUri:Ljava/lang/String;

    invoke-interface {p1, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 191
    .end local v2    # "cnsUrl":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig$CnsMw$Url;
    .end local v3    # "key_cnsmw_uri":Ljava/lang/String;
    goto :goto_0

    .line 193
    :cond_0
    return-void
.end method

.method private static addDerivedConfigToMap()V
    .locals 5

    .line 248
    sget-object v0, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->sDataMap:Ljava/util/Map;

    const-string v1, "entitlement_server_FQDN"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 249
    .local v0, "entitlmentServerUrl":Ljava/lang/String;
    if-eqz v0, :cond_0

    .line 250
    const-string v2, "generic_devices"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 251
    sget-object v2, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->sDataMap:Ljava/util/Map;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "/generic_devices"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 254
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->sDataMap:Ljava/util/Map;

    const-string v2, "WSG_URI"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->addWsgUrlsToDataMap(Ljava/lang/String;)V

    .line 256
    sget-object v1, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->sDataMap:Ljava/util/Map;

    invoke-static {}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getTmoUrlLoginPage()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "urlTmoLoginPage"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 257
    sget-object v1, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->sDataMap:Ljava/util/Map;

    invoke-static {}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getTmoUrlSignUpPage()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "urlTmoSignUpPage"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 258
    return-void
.end method

.method private static addJanskyTextToMap(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;Ljava/util/Map;)V
    .locals 5
    .param p0, "janskyConfig"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 154
    .local p1, "dataMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;->mJanksyText:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig$JanskyText;

    if-eqz v0, :cond_1

    .line 155
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;->mJanksyText:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig$JanskyText;

    iget-object v0, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig$JanskyText;->mTypes:Ljava/util/List;

    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->emptyIfNull(Ljava/lang/Iterable;)Ljava/lang/Iterable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig$JanskyText$Type;

    .line 156
    .local v1, "type":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig$JanskyText$Type;
    sget-object v2, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "addJanskyTextToMap: isEnabled "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig$JanskyText$Type;->mName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " context "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig$JanskyText$Type;->mDescription:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 158
    iget-object v2, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig$JanskyText$Type;->mName:Ljava/lang/String;

    if-eqz v2, :cond_0

    iget-object v2, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig$JanskyText$Type;->mName:Ljava/lang/String;

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "enabled"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 159
    iget-object v2, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig$JanskyText$Type;->mDescription:Ljava/lang/String;

    const-string v3, "JanskyEnabledText"

    invoke-interface {p1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 161
    :cond_0
    iget-object v2, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig$JanskyText$Type;->mDescription:Ljava/lang/String;

    const-string v3, "JanskyDisabledText"

    invoke-interface {p1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 163
    .end local v1    # "type":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig$JanskyText$Type;
    :goto_1
    goto :goto_0

    .line 165
    :cond_1
    return-void
.end method

.method private static addWsgTRNTimeoutToMap(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;Ljava/util/Map;)V
    .locals 5
    .param p0, "janskyConfig"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 176
    .local p1, "dataMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;->mGetTRNTimeout:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$GetTRNTimeout;

    iget-object v0, v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$GetTRNTimeout;->rats:Ljava/util/List;

    .line 177
    .local v0, "rats":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$RAT;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$RAT;

    .line 178
    .local v2, "rat":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$RAT;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "TRN_Timeout_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$RAT;->type:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 179
    .local v3, "keyTrnTimeoutRatType":Ljava/lang/String;
    iget-object v4, v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$RAT;->timeout:Ljava/lang/String;

    invoke-interface {p1, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 180
    .end local v2    # "rat":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$RAT;
    .end local v3    # "keyTrnTimeoutRatType":Ljava/lang/String;
    goto :goto_0

    .line 181
    :cond_0
    return-void
.end method

.method private static addWsgUrlsToDataMap(Ljava/lang/String;)V
    .locals 4
    .param p0, "wsgBaseUri"    # Ljava/lang/String;

    .line 216
    sget-object v0, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->sDataMap:Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/phone20/thirdpartycall/v1/imrn"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "trnUrl"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 217
    sget-object v0, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->sDataMap:Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/phone20/huntgroupManagement/v1/lines/%s/huntgroup/%s"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v3, "wsgAddHuntGroupUrl"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 218
    sget-object v0, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->sDataMap:Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "wsgRemoveHuntGroupUrl"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 219
    sget-object v0, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->sDataMap:Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/phone20/authManagement/v1/device/akaRequest"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "wsgAkaRequestUrl"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 220
    sget-object v0, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->sDataMap:Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/phone20/authManagement/v1/device/akaChallenge"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "wsgAkaChallengeRequestUrl"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 221
    sget-object v0, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->sDataMap:Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/phone20/lineManagement/v1/lines/%s"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "getLineAttributesUrl"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 222
    sget-object v0, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->sDataMap:Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/phone20/lineManagement/v1/lines/type/%s"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "getLineTypeUrl"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 223
    sget-object v0, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->sDataMap:Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/phone20/lines/v1/services"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "wsgGetServiceAttributesUrl"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 224
    return-void
.end method

.method public static checkMigrateDB(Landroid/content/Context;)Z
    .locals 6
    .param p0, "context"    # Landroid/content/Context;

    .line 361
    const-string v0, "migrated"

    .line 362
    .local v0, "migrated":Ljava/lang/String;
    const-string v1, "migrate_to_ce"

    const-string v2, "000"

    const-string v3, "entitlement.config"

    invoke-static {p0, v3, v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->getInDe(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 364
    .local v4, "migrateToCe":Ljava/lang/String;
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "migrated"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 365
    const/4 v1, 0x1

    return v1

    .line 368
    :cond_0
    const-string v5, "migrating"

    invoke-static {p0, v3, v2, v1, v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->saveInDe(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 373
    const/4 v1, 0x0

    return v1
.end method

.method public static declared-synchronized clear()V
    .locals 2

    const-class v0, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;

    monitor-enter v0

    .line 168
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->sDataMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 169
    monitor-exit v0

    return-void

    .line 167
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static emptyIfNull(Ljava/lang/Iterable;)Ljava/lang/Iterable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Iterable<",
            "TT;>;)",
            "Ljava/lang/Iterable<",
            "TT;>;"
        }
    .end annotation

    .line 172
    .local p0, "iterable":Ljava/lang/Iterable;, "Ljava/lang/Iterable<TT;>;"
    if-nez p0, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, p0

    :goto_0
    return-object v0
.end method

.method private static getBooleanValue(Ljava/lang/String;)Z
    .locals 5
    .param p0, "value"    # Ljava/lang/String;

    .line 307
    const/4 v0, 0x0

    .line 309
    .local v0, "retValue":Z
    :try_start_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 310
    const-string v1, "1"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v1

    .line 314
    :cond_0
    goto :goto_0

    .line 312
    :catch_0
    move-exception v1

    .line 313
    .local v1, "nfe":Ljava/lang/NumberFormatException;
    sget-object v2, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Invalid confifg value:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 315
    .end local v1    # "nfe":Ljava/lang/NumberFormatException;
    :goto_0
    return v0
.end method

.method public static getCnsMwUriKeyName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "operation"    # Ljava/lang/String;

    .line 212
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CNSMW_URI_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getCnsUrl(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "operation"    # Ljava/lang/String;
    .param p2, "imsi"    # Ljava/lang/String;

    .line 284
    if-nez p1, :cond_0

    .line 285
    sget-object v0, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getCnsUrl: operation is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 287
    :cond_0
    invoke-static {p1}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getCnsMwUriKeyName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 288
    .local v0, "cnsUrlKey":Ljava/lang/String;
    invoke-static {p0, p2, v0}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getConfigValue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static getConfigRefreshOnPowerUp(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "imsi"    # Ljava/lang/String;

    .line 292
    const-string v0, "configRefreshOnPowerUp"

    const-string v1, "0"

    invoke-static {p0, p1, v0, v1}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getConfigValue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getBooleanValue(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static getConfigServer(Landroid/content/Context;I)Ljava/lang/String;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "phoneId"    # I

    .line 388
    nop

    .line 389
    const-string/jumbo v0, "support_configserver"

    const-string v1, ""

    invoke-static {p0, p1, v0, v1}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 388
    return-object v0
.end method

.method public static declared-synchronized getConfigValue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "imsi"    # Ljava/lang/String;
    .param p2, "key"    # Ljava/lang/String;

    const-class v0, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;

    monitor-enter v0

    .line 227
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->sDataMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 228
    invoke-static {p0, p1}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->loadConfigFromDb(Landroid/content/Context;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    .line 229
    .local v1, "dbDataMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 230
    sget-object v2, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->sDataMap:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 231
    invoke-static {}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->addDerivedConfigToMap()V

    .line 235
    .end local v1    # "dbDataMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->sDataMap:Ljava/util/Map;

    invoke-interface {v1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    .line 226
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "imsi":Ljava/lang/String;
    .end local p2    # "key":Ljava/lang/String;
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized getConfigValue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "imsi"    # Ljava/lang/String;
    .param p2, "key"    # Ljava/lang/String;
    .param p3, "defValue"    # Ljava/lang/String;

    const-class v0, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;

    monitor-enter v0

    .line 239
    :try_start_0
    invoke-static {p0, p1, p2}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getConfigValue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 240
    .local v1, "retValue":Ljava/lang/String;
    if-nez v1, :cond_0

    .line 241
    move-object v1, p3

    .line 243
    :cond_0
    monitor-exit v0

    return-object v1

    .line 238
    .end local v1    # "retValue":Ljava/lang/String;
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "imsi":Ljava/lang/String;
    .end local p2    # "key":Ljava/lang/String;
    .end local p3    # "defValue":Ljava/lang/String;
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized getDataMap(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration;)Ljava/util/Map;
    .locals 6
    .param p0, "deviceConfig"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-class v0, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;

    monitor-enter v0

    .line 107
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->sDataMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 109
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration;->mJanskyConfig:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;

    .line 110
    .local v1, "janskyConfig":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 115
    .local v2, "dataMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v3, "configRefreshTime"

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration;->mConfigInfo:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$ConfigInfo;

    iget-object v4, v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$ConfigInfo;->mConfigRefreshTime:Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    const-string v3, "mustUseFirstTime"

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration;->mConfigInfo:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$ConfigInfo;

    iget-boolean v4, v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$ConfigInfo;->mMustUseFirstTime:Z

    const/4 v5, 0x1

    if-ne v4, v5, :cond_0

    const-string v4, "1"

    goto :goto_0

    :cond_0
    const-string v4, "0"

    :goto_0
    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 117
    const-string v3, "mustUseForUpdate"

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration;->mConfigInfo:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$ConfigInfo;

    iget-boolean v4, v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$ConfigInfo;->mMustUseForUpdate:Z

    if-ne v4, v5, :cond_1

    const-string v4, "1"

    goto :goto_1

    :cond_1
    const-string v4, "0"

    :goto_1
    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 118
    const-string v3, "configRefreshOnPowerUp"

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration;->mConfigInfo:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$ConfigInfo;

    iget-boolean v4, v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$ConfigInfo;->mConfigRefreshOnPowerUp:Z

    if-ne v4, v5, :cond_2

    const-string v4, "1"

    goto :goto_2

    :cond_2
    const-string v4, "0"

    :goto_2
    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 119
    const-string v3, "configRefreshSIMSwap"

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration;->mConfigInfo:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$ConfigInfo;

    iget-boolean v4, v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$ConfigInfo;->mConfigRefreshSIMSwap:Z

    if-ne v4, v5, :cond_3

    const-string v4, "1"

    goto :goto_3

    :cond_3
    const-string v4, "0"

    :goto_3
    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 124
    const-string v3, "entitlement_server_FQDN"

    iget-object v4, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;->mEntitlementServerUri:Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 125
    const-string v3, "entitlement_server_token_URI"

    iget-object v4, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;->mEntitlemenServerTokenUri:Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    const-string v3, "entitlement_server_redirect_URI"

    iget-object v4, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;->mEntitlemenServerRedirectUri:Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 127
    const-string v3, "IAMRedirectURL"

    iget-object v4, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;->mIAMRedirectURL:Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 128
    const-string v3, "IAMRedirectSignUpURL"

    iget-object v4, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;->mIAMRedirectSignUpURL:Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 129
    const-string v3, "IAMOAuthClientIDNSDS"

    iget-object v4, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;->mClientId:Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 130
    const-string v3, "IAMOAuthClientIDService"

    iget-object v4, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;->mOAuthClientIdService:Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    const-string v3, "WSG_URI"

    iget-object v4, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;->mWsgUri:Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 132
    const-string v3, "jansky_service"

    iget-boolean v4, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;->mJanskyService:Z

    if-ne v4, v5, :cond_4

    const-string v4, "1"

    goto :goto_4

    :cond_4
    const-string v4, "0"

    :goto_4
    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 134
    const-string v3, "IAMOAuthRequired"

    iget-boolean v4, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;->mIAMOAuthRequired:Z

    if-ne v4, v5, :cond_5

    const-string v4, "1"

    goto :goto_5

    :cond_5
    const-string v4, "0"

    :goto_5
    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 135
    const-string v3, "GCM_Sender_ID"

    iget-object v4, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;->mGcmSenderId:Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 136
    const-string v3, "mStore_FQDN"

    iget-object v4, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;->mMstoreUri:Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 137
    const-string/jumbo v3, "usePhone20whileRoamingDomestic"

    iget-boolean v4, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;->mUsePhone20whileRoamingDomestic:Z

    if-ne v4, v5, :cond_6

    const-string v4, "1"

    goto :goto_6

    :cond_6
    const-string v4, "0"

    :goto_6
    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 138
    const-string/jumbo v3, "usePhone20whileRoamingInternational"

    iget-boolean v4, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;->mUsePhone20whileRoamingInternational:Z

    if-ne v4, v5, :cond_7

    const-string v4, "1"

    goto :goto_7

    :cond_7
    const-string v4, "0"

    :goto_7
    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 139
    const-string v3, "IAMOAuthClientIDNSDSScope"

    iget-object v4, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;->mIAMOauthClientIdNsdsScope:Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 140
    const-string v3, "IAMOAuthClientIDServiceScope"

    iget-object v4, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;->mIAMOauthClientIdServiceScope:Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 141
    const-string v3, "IAMOConsumerProfileURI"

    iget-object v4, v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;->mIAMConsumerProfileURI:Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 146
    invoke-static {v1, v2}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->addWsgTRNTimeoutToMap(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;Ljava/util/Map;)V

    .line 147
    invoke-static {v1, v2}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->addCnsMwValuesToMap(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;Ljava/util/Map;)V

    .line 148
    invoke-static {v1, v2}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->addJanskyTextToMap(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;Ljava/util/Map;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 150
    monitor-exit v0

    return-object v2

    .line 106
    .end local v1    # "janskyConfig":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration$JanskyConfig;
    .end local v2    # "dataMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local p0    # "deviceConfig":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/DeviceConfiguration;
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static getJanskyService(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "imsi"    # Ljava/lang/String;

    .line 300
    const-string v0, "Jansky"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/sec/internal/ims/entitlement/util/EntCscFeatureDetector;->checkVSimFeatureEnabled(Landroid/content/Context;Ljava/lang/String;I)Z

    move-result v0

    const-string v1, "0"

    if-eqz v0, :cond_0

    .line 301
    const-string v0, "jansky_service"

    invoke-static {p0, p1, v0, v1}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getConfigValue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 303
    :cond_0
    return-object v1
.end method

.method private static getTmoUrlLoginPage()Ljava/lang/String;
    .locals 3

    .line 196
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->sDataMap:Ljava/util/Map;

    const-string v2, "IAMRedirectURL"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "?client_id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->sDataMap:Ljava/util/Map;

    .line 197
    const-string v2, "IAMOAuthClientIDNSDS"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&response_type=code&scope="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->sDataMap:Ljava/util/Map;

    .line 199
    const-string v2, "IAMOAuthClientIDNSDSScope"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&redirect_uri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->sDataMap:Ljava/util/Map;

    .line 200
    const-string v2, "entitlement_server_redirect_URI"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 196
    return-object v0
.end method

.method private static getTmoUrlSignUpPage()Ljava/lang/String;
    .locals 3

    .line 204
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->sDataMap:Ljava/util/Map;

    const-string v2, "IAMRedirectSignUpURL"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "?client_id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->sDataMap:Ljava/util/Map;

    .line 205
    const-string v2, "IAMOAuthClientIDNSDS"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&response_type=code&scope="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->sDataMap:Ljava/util/Map;

    .line 207
    const-string v2, "IAMOAuthClientIDNSDSScope"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&redirect_uri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->sDataMap:Ljava/util/Map;

    .line 208
    const-string v2, "entitlement_server_redirect_URI"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 204
    return-object v0
.end method

.method public static isInternalStorageEncrypted(Landroid/content/Context;)Z
    .locals 5
    .param p0, "context"    # Landroid/content/Context;

    .line 320
    nop

    .line 321
    const-string v0, "device_policy"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/admin/DevicePolicyManager;

    .line 322
    .local v0, "dpm":Landroid/app/admin/DevicePolicyManager;
    invoke-virtual {v0}, Landroid/app/admin/DevicePolicyManager;->getStorageEncryptionStatus()I

    move-result v1

    .line 323
    .local v1, "status":I
    sget-object v2, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isInternalStorageEncrypted : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 324
    const/4 v2, 0x3

    if-eq v1, v2, :cond_1

    const/4 v2, 0x5

    if-eq v1, v2, :cond_1

    const/4 v2, 0x4

    if-ne v1, v2, :cond_0

    goto :goto_0

    .line 330
    :cond_0
    const/4 v2, 0x0

    return v2

    .line 327
    :cond_1
    :goto_0
    sget-object v2, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->LOG_TAG:Ljava/lang/String;

    const-string v3, "User is locked by FBE"

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 328
    const/4 v2, 0x1

    return v2
.end method

.method public static isJanskyServiceEnabled(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "imsi"    # Ljava/lang/String;

    .line 296
    const-string v0, "jansky_service"

    const-string v1, "0"

    invoke-static {p0, p1, v0, v1}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getConfigValue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getBooleanValue(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static isUserUnlocked(Landroid/content/Context;)Z
    .locals 2
    .param p0, "context"    # Landroid/content/Context;

    .line 334
    if-eqz p0, :cond_1

    .line 335
    const-class v0, Landroid/os/UserManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    .line 336
    .local v0, "mUsermanager":Landroid/os/UserManager;
    invoke-virtual {v0}, Landroid/os/UserManager;->isUserUnlocked()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 337
    const/4 v1, 0x1

    return v1

    .line 339
    .end local v0    # "mUsermanager":Landroid/os/UserManager;
    :cond_0
    goto :goto_0

    .line 340
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->LOG_TAG:Ljava/lang/String;

    const-string v1, "context is null"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 342
    :goto_0
    sget-object v0, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->LOG_TAG:Ljava/lang/String;

    const-string v1, "User is lock"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 343
    const/4 v0, 0x0

    return v0
.end method

.method public static isWFCAutoOnEnabled(Landroid/content/Context;I)Z
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "phoneId"    # I

    .line 393
    nop

    .line 394
    const-string/jumbo v0, "wfc_auto_on"

    const/4 v1, 0x0

    invoke-static {p0, p1, v0, v1}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v0

    .line 393
    return v0
.end method

.method protected static loadConfigFromDb(Landroid/content/Context;Ljava/lang/String;)Ljava/util/Map;
    .locals 12
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "imsi"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 261
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 263
    .local v0, "dataMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :try_start_0
    const-string/jumbo v1, "pname"

    const-string/jumbo v2, "pvalue"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v5

    .line 264
    .local v5, "projection":[Ljava/lang/String;
    const-string v6, "imsi = ?"

    .line 265
    .local v6, "selection":Ljava/lang/String;
    const/4 v1, 0x1

    new-array v7, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v7, v2

    .line 266
    .local v7, "selectionArgs":[Ljava/lang/String;
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$NsdsConfigs;->CONTENT_URI:Landroid/net/Uri;

    const/4 v8, 0x0

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 268
    .local v3, "cursor":Landroid/database/Cursor;
    if-eqz v3, :cond_0

    .line 269
    :goto_0
    :try_start_1
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 270
    invoke-interface {v3, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 271
    .local v4, "key":Ljava/lang/String;
    invoke-interface {v3, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 272
    .local v8, "value":Ljava/lang/String;
    invoke-interface {v0, v4, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 273
    sget-object v9, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Key:"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, " Value:"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 274
    .end local v4    # "key":Ljava/lang/String;
    .end local v8    # "value":Ljava/lang/String;
    goto :goto_0

    .line 266
    :catchall_0
    move-exception v1

    .end local v0    # "dataMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v3    # "cursor":Landroid/database/Cursor;
    .end local v5    # "projection":[Ljava/lang/String;
    .end local v6    # "selection":Ljava/lang/String;
    .end local v7    # "selectionArgs":[Ljava/lang/String;
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "imsi":Ljava/lang/String;
    :try_start_2
    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 276
    .restart local v0    # "dataMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v3    # "cursor":Landroid/database/Cursor;
    .restart local v5    # "projection":[Ljava/lang/String;
    .restart local v6    # "selection":Ljava/lang/String;
    .restart local v7    # "selectionArgs":[Ljava/lang/String;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "imsi":Ljava/lang/String;
    :catchall_1
    move-exception v2

    :try_start_3
    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v4

    :try_start_4
    invoke-virtual {v1, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "dataMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "imsi":Ljava/lang/String;
    :goto_1
    throw v2

    .restart local v0    # "dataMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "imsi":Ljava/lang/String;
    :cond_0
    if-eqz v3, :cond_1

    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_4 .. :try_end_4} :catch_0

    .line 279
    .end local v3    # "cursor":Landroid/database/Cursor;
    .end local v5    # "projection":[Ljava/lang/String;
    .end local v6    # "selection":Ljava/lang/String;
    .end local v7    # "selectionArgs":[Ljava/lang/String;
    :cond_1
    goto :goto_2

    .line 277
    :catch_0
    move-exception v1

    .line 278
    .local v1, "sqe":Landroid/database/sqlite/SQLiteException;
    sget-object v2, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "!!!Could not load nsds config from db"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteException;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 280
    .end local v1    # "sqe":Landroid/database/sqlite/SQLiteException;
    :goto_2
    return-object v0
.end method

.method public static migrateDBToCe(Landroid/content/Context;)V
    .locals 4
    .param p0, "context"    # Landroid/content/Context;

    .line 347
    sget-object v0, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Migrate entitlement DB/SP"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 348
    const-string v0, "ericsson_nsds.db"

    invoke-static {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->migrationToCe(Landroid/content/Context;Ljava/lang/String;)Z

    .line 349
    const-string v0, "entitlement_config.db"

    invoke-static {p0, v0}, Lcom/sec/internal/ims/entitlement/config/persist/EntitlementConfigDBHelper;->migrationToCe(Landroid/content/Context;Ljava/lang/String;)Z

    .line 350
    invoke-static {p0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->migrationToCe(Landroid/content/Context;)Z

    .line 352
    const-string v0, "entitlement.config"

    const-string v1, "000"

    const-string v2, "migrate_to_ce"

    const-string v3, "migrated"

    invoke-static {p0, v0, v1, v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->saveInDe(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 357
    invoke-static {p0}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->reconnectDB(Landroid/content/Context;)V

    .line 358
    return-void
.end method

.method public static reconnectDB(Landroid/content/Context;)V
    .locals 6
    .param p0, "context"    # Landroid/content/Context;

    .line 377
    invoke-virtual {p0}, Landroid/content/Context;->createCredentialProtectedStorageContext()Landroid/content/Context;

    move-result-object v0

    .line 378
    .local v0, "ceContext":Landroid/content/Context;
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt;->AUTHORITY_URI:Landroid/net/Uri;

    const-string/jumbo v2, "reconnect_db"

    invoke-static {v1, v2}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 380
    .local v1, "nsds_uri":Landroid/net/Uri;
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    const/4 v5, 0x0

    invoke-virtual {v3, v1, v4, v5, v5}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 382
    sget-object v3, Lcom/sec/internal/ims/entitlement/config/contracts/EntitlementConfigContract;->AUTHORITY_URI:Landroid/net/Uri;

    invoke-static {v3, v2}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 384
    .local v2, "config_uri":Landroid/net/Uri;
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    invoke-virtual {v3, v2, v4, v5, v5}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 385
    return-void
.end method
