.class public Lcom/sec/internal/ims/im/ImConfig;
.super Ljava/lang/Object;
.source "ImConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/im/ImConfig$ChatbotMsgTechConfig;,
        Lcom/sec/internal/ims/im/ImConfig$SlmAuth;,
        Lcom/sec/internal/ims/im/ImConfig$MessagingUX;,
        Lcom/sec/internal/ims/im/ImConfig$FtMech;,
        Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;,
        Lcom/sec/internal/ims/im/ImConfig$ImSessionStart;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "ImConfig"

.field public static final UNDEFINED_MAX_SIZE_FILE_TR_INCOMING:J = -0x1L

.field private static sInstances:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/sec/internal/ims/im/ImConfig;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private m1ToManySelectedTech:I

.field private mAutAccept:Z

.field private mAutAcceptGroupChat:Z

.field private mCallComposerTimerIdle:I

.field private mCbftHTTPCSURI:Landroid/net/Uri;

.field private mCfsTrigger:Z

.field private mChatEnabled:Z

.field private mChatRevokeTimer:I

.field private mChatbotMsgTech:Lcom/sec/internal/ims/im/ImConfig$ChatbotMsgTechConfig;

.field private mConfFctyUri:Lcom/sec/ims/util/ImsUri;

.field private mDeferredMsgFuncUri:Lcom/sec/ims/util/ImsUri;

.field private mDisplayNotificationSwitch:I

.field private mEnableFtAutoResumable:Z

.field private mEnableGroupChatListRetrieve:Z

.field private mExploderUri:Lcom/sec/ims/util/ImsUri;

.field private mExtAttImMSRPFtMaxSize:J

.field private mExtAttImSlmMaxRecipients:I

.field private mFirstMsgInvite:Z

.field private mFtAutAccept:Z

.field private mFtAutAcceptOriginalConfig:Z

.field private mFtCancelMemoryFull:Z

.field private mFtCapAlwaysOn:Z

.field private mFtDefaultMech:Lcom/sec/internal/ims/im/ImConfig$FtMech;

.field private mFtEnabled:Z

.field private mFtFallbackAllFail:Z

.field private mFtFbDefault:I

.field private mFtHTTPExtraCSURI:Landroid/net/Uri;

.field private mFtHttpCapAlwaysOn:Z

.field private mFtHttpCsPwd:Ljava/lang/String;

.field private mFtHttpCsUri:Landroid/net/Uri;

.field private mFtHttpCsUser:Ljava/lang/String;

.field private mFtHttpDLUrl:Ljava/lang/String;

.field private mFtHttpEnabled:Z

.field private mFtHttpFallback:I

.field private mFtHttpTrustAllCerts:Z

.field private mFtMax1ToManyRecipients:I

.field private mFtStAndFwEnabled:Z

.field private mFtThumb:Z

.field private mFtWarnSize:J

.field private mGlsPullEnabled:Z

.field private mGlsPushEnabled:Z

.field private mGroupChatEnabled:Z

.field private mGroupChatFullStandFwd:Z

.field private mGroupChatOnlyFStandFwd:Z

.field private mImCapAlwaysOn:Z

.field private mImCapNonRcs:Z

.field private mImIncludeDeclinedUser:Z

.field private mImIncludeSubjectHeader:Z

.field private mImMsgTech:Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;

.field private mImSessionStart:Lcom/sec/internal/ims/im/ImConfig$ImSessionStart;

.field private mImWarnIw:Z

.field private mImWarnSf:Z

.field private mIsAggrImdnSupported:Z

.field private mIsFullSFGroupChat:Z

.field private mIsGroupChatAutoRejoin:Z

.field private mIsParticipantBasedClosedGroupChat:Z

.field private mJoynIntegratedMessaging:Z

.field private mLegacyLatching:Z

.field private mMax1ToManyRecipients:I

.field private mMaxAdhocGroupSize:I

.field private mMaxConcurrentSession:I

.field private mMaxSize:J

.field private mMaxSize1To1:J

.field private mMaxSize1ToM:J

.field private mMaxSizeExtraFileTr:J

.field private mMaxSizeFileTr:J

.field private mMaxSizeFileTrIncoming:J

.field private mMessagingUX:Lcom/sec/internal/ims/im/ImConfig$MessagingUX;

.field private mMsgCapValidityTime:I

.field private mMsgFbDefault:I

.field private mMultiMediaChat:Z

.field private mPagerModeLimit:I

.field private final mPhoneId:I

.field private mPresSrvCap:Z

.field private mPublicAccountAddr:Ljava/lang/String;

.field private mRcsProfile:Ljava/lang/String;

.field private mReconnectGuardTimer:I

.field private mRespondDisplay:Z

.field private mServiceAvailabilityInfoExpiry:I

.field private mSlmAuth:Lcom/sec/internal/ims/im/ImConfig$SlmAuth;

.field private mSlmMaxMsgSize:J

.field private mSmsFallbackAuth:Z

.field private mTelephony:Lcom/sec/internal/ims/util/os/ITelephonyManager;

.field private mTimerIdle:I

.field private mUserAgent:Ljava/lang/String;

.field private mUserAlias:Ljava/lang/String;

.field private mUserAliasEnabled:Z

.field private mfThttpDefaultPdn:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 51
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/im/ImConfig;->sInstances:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>(I)V
    .locals 1
    .param p1, "phoneId"    # I

    .line 214
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    const-string v0, ""

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mRcsProfile:Ljava/lang/String;

    .line 215
    iput p1, p0, Lcom/sec/internal/ims/im/ImConfig;->mPhoneId:I

    .line 216
    return-void
.end method

.method private decrypt(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "data"    # Ljava/lang/String;

    .line 510
    if-eqz p1, :cond_0

    .line 511
    :try_start_0
    new-instance v0, Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([B)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 513
    :catch_0
    move-exception v0

    .line 514
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    const-string v1, "ImConfig"

    const-string v2, "Failed to decrypt the data"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 515
    return-object p1

    .line 516
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    :cond_0
    nop

    .line 517
    const/4 v0, 0x0

    return-object v0
.end method

.method private getImCapAlwaysOn(Landroid/content/Context;Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;)Z
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "data"    # Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;

    .line 892
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mRcsProfile:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mPhoneId:I

    invoke-static {p1, v0, v1}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->isUp2NonTransitional(Landroid/content/Context;Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 894
    const/4 v0, 0x1

    return v0

    .line 896
    :cond_0
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "imcapalwayson"

    invoke-virtual {p2, v1, v0}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readBool(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public static declared-synchronized getInstance(I)Lcom/sec/internal/ims/im/ImConfig;
    .locals 4
    .param p0, "phoneId"    # I

    const-class v0, Lcom/sec/internal/ims/im/ImConfig;

    monitor-enter v0

    .line 54
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/im/ImConfig;->sInstances:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/ImConfig;

    .line 55
    .local v1, "config":Lcom/sec/internal/ims/im/ImConfig;
    if-nez v1, :cond_0

    .line 56
    new-instance v2, Lcom/sec/internal/ims/im/ImConfig;

    invoke-direct {v2, p0}, Lcom/sec/internal/ims/im/ImConfig;-><init>(I)V

    move-object v1, v2

    .line 57
    sget-object v2, Lcom/sec/internal/ims/im/ImConfig;->sInstances:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 59
    :cond_0
    monitor-exit v0

    return-object v1

    .line 53
    .end local v1    # "config":Lcom/sec/internal/ims/im/ImConfig;
    .end local p0    # "phoneId":I
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private getSipUserAgent(Landroid/content/Context;)Ljava/lang/String;
    .locals 11
    .param p1, "context"    # Landroid/content/Context;

    .line 761
    iget v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mPhoneId:I

    .line 762
    const-string/jumbo v1, "user_agent"

    const-string v2, ""

    invoke-static {p1, v0, v1, v2}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 763
    .local v0, "userAgent":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 764
    return-object v0

    .line 767
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mRcsProfile:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/config/ConfigContract$BUILD;->getTerminalModel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 768
    .local v1, "model":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImConfig;->mRcsProfile:Ljava/lang/String;

    invoke-static {v2}, Lcom/sec/internal/ims/config/ConfigContract$BUILD;->getTerminalSwVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 769
    .local v2, "version":Ljava/lang/String;
    iget v3, p0, Lcom/sec/internal/ims/im/ImConfig;->mPhoneId:I

    .line 770
    const-string/jumbo v4, "rcs_client_version"

    const-string v5, "6.0"

    invoke-static {p1, v3, v4, v5}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 772
    .local v3, "clientVersion":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->get()Ljava/lang/String;

    move-result-object v4

    const-string v5, "VOD"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 773
    const-string v3, "4.1"

    .line 776
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->get()Ljava/lang/String;

    move-result-object v4

    const-string v5, "DTM"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x3

    if-nez v4, :cond_4

    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->get()Ljava/lang/String;

    move-result-object v4

    const-string v6, "DTR"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    .line 777
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->get()Ljava/lang/String;

    move-result-object v4

    const-string v6, "SFR"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->get()Ljava/lang/String;

    move-result-object v4

    const-string v6, "TMZ"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_1

    .line 781
    :cond_2
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v5, :cond_3

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v5

    .line 782
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    .line 781
    invoke-virtual {v2, v4, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    .line 782
    :cond_3
    move-object v4, v2

    :goto_0
    move-object v2, v4

    goto :goto_3

    .line 778
    :cond_4
    :goto_1
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v6, 0x8

    if-le v4, v6, :cond_5

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v6

    .line 779
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    .line 778
    invoke-virtual {v2, v4, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    goto :goto_2

    .line 779
    :cond_5
    move-object v4, v2

    :goto_2
    move-object v2, v4

    .line 785
    :goto_3
    iget v4, p0, Lcom/sec/internal/ims/im/ImConfig;->mPhoneId:I

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v4

    .line 786
    .local v4, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-virtual {v4}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v6

    const/4 v7, 0x2

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-eqz v6, :cond_a

    .line 787
    const-string v6, ""

    .line 788
    .local v6, "omcCode":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isSKTOmcCode()Z

    move-result v10

    if-eqz v10, :cond_6

    .line 789
    const-string v6, "SKT"

    goto :goto_4

    .line 790
    :cond_6
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isKTTOmcCode()Z

    move-result v10

    if-eqz v10, :cond_7

    .line 791
    const-string v6, "KT"

    goto :goto_4

    .line 792
    :cond_7
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isLGTOmcCode()Z

    move-result v10

    if-eqz v10, :cond_8

    .line 793
    const-string v6, "LGU"

    goto :goto_4

    .line 794
    :cond_8
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isKorOpenOmcCode()Z

    move-result v10

    if-eqz v10, :cond_9

    .line 795
    const-string v6, "OMD"

    .line 798
    :cond_9
    :goto_4
    new-array v5, v5, [Ljava/lang/Object;

    aput-object v1, v5, v9

    aput-object v2, v5, v8

    aput-object v6, v5, v7

    const-string v7, "TTA-RCS/1.0 %s/%s Device_Type/RCS_Android_Phone %s"

    invoke-static {v7, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    return-object v5

    .line 800
    .end local v6    # "omcCode":Ljava/lang/String;
    :cond_a
    new-array v5, v5, [Ljava/lang/Object;

    aput-object v1, v5, v9

    aput-object v2, v5, v8

    aput-object v3, v5, v7

    const-string v6, "IM-client/OMA1.0 Samsung/%s-%s Samsung-RCS/%s"

    invoke-static {v6, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    return-object v5
.end method

.method private initRcsConfiguration(Landroid/content/Context;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    .line 236
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mRcsProfile:Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/ims/settings/ImsProfile;->isRcsUpProfile(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 237
    const/16 v0, 0x64

    iput v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mMaxAdhocGroupSize:I

    .line 238
    const/16 v0, 0x3c

    iput v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mServiceAvailabilityInfoExpiry:I

    goto :goto_0

    .line 240
    :cond_0
    iget v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mPhoneId:I

    const/16 v1, 0xa

    .line 241
    const-string v2, "max_adhoc_group_size"

    invoke-static {p1, v0, v2, v1}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getInt(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mMaxAdhocGroupSize:I

    .line 242
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mServiceAvailabilityInfoExpiry:I

    .line 244
    :goto_0
    return-void
.end method

.method private loadGlobalSettings(Landroid/content/Context;)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;

    .line 247
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImConfig;->getSipUserAgent(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mUserAgent:Ljava/lang/String;

    .line 248
    iget v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mPhoneId:I

    .line 249
    const/4 v1, 0x0

    const-string v2, "closed_group_chat"

    invoke-static {p1, v0, v2, v1}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mIsParticipantBasedClosedGroupChat:Z

    .line 250
    iget v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mPhoneId:I

    .line 251
    const-string v2, "full_sf_group_chat"

    invoke-static {p1, v0, v2, v1}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mIsFullSFGroupChat:Z

    .line 252
    iget v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mPhoneId:I

    .line 253
    const-string v2, "aggr_imdn_supported"

    invoke-static {p1, v0, v2, v1}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mIsAggrImdnSupported:Z

    .line 254
    iget v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mPhoneId:I

    .line 255
    const-string v2, "enable_group_chat_list_retrieve"

    invoke-static {p1, v0, v2, v1}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mEnableGroupChatListRetrieve:Z

    .line 256
    iget v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mPhoneId:I

    .line 257
    const-string v2, "fthttp_trust_all_certs"

    invoke-static {p1, v0, v2, v1}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpTrustAllCerts:Z

    .line 258
    iget v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mPhoneId:I

    .line 259
    const-string v2, "ft_cancel_memory_full"

    invoke-static {p1, v0, v2, v1}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtCancelMemoryFull:Z

    .line 260
    iget v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mPhoneId:I

    .line 261
    const-string v2, "ft_fallback_all_fail"

    invoke-static {p1, v0, v2, v1}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtFallbackAllFail:Z

    .line 262
    iget v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mPhoneId:I

    .line 263
    const-string/jumbo v2, "rcs_im_include_declined_user"

    invoke-static {p1, v0, v2, v1}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mImIncludeDeclinedUser:Z

    .line 264
    iget v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mPhoneId:I

    .line 265
    const-string/jumbo v2, "rcs_im_include_subject_header"

    invoke-static {p1, v0, v2, v1}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mImIncludeSubjectHeader:Z

    .line 266
    iget v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mPhoneId:I

    .line 267
    const-string v2, "enable_ft_auto_resumable"

    invoke-static {p1, v0, v2, v1}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mEnableFtAutoResumable:Z

    .line 268
    iget v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mPhoneId:I

    .line 269
    const-string v2, "fthttp_over_default_pdn"

    invoke-static {p1, v0, v2, v1}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mfThttpDefaultPdn:Z

    .line 270
    iget v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mPhoneId:I

    .line 271
    const-string/jumbo v2, "rcs_groupchat_auto_rejoin"

    const/4 v3, 0x1

    invoke-static {p1, v0, v2, v3}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mIsGroupChatAutoRejoin:Z

    .line 272
    iget v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mPhoneId:I

    .line 273
    const-string/jumbo v2, "pager_mode_size_limit"

    invoke-static {p1, v0, v2, v1}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getInt(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mPagerModeLimit:I

    .line 274
    return-void
.end method

.method private loadRcsConfiguration(Landroid/content/Context;Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;)V
    .locals 13
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "data"    # Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;

    .line 280
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "ChatAuth"

    invoke-virtual {p2, v3, v2}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readBool(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    iput-boolean v3, p0, Lcom/sec/internal/ims/im/ImConfig;->mChatEnabled:Z

    .line 281
    iget-boolean v3, p0, Lcom/sec/internal/ims/im/ImConfig;->mChatEnabled:Z

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v4, "GroupChatAuth"

    invoke-virtual {p2, v4, v3}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readBool(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    iput-boolean v3, p0, Lcom/sec/internal/ims/im/ImConfig;->mGroupChatEnabled:Z

    .line 282
    const-string v3, "ftAuth"

    invoke-virtual {p2, v3, v2}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readBool(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    iput-boolean v3, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtEnabled:Z

    .line 283
    const/4 v3, 0x0

    const-string v4, "ftHTTPCSURI"

    invoke-virtual {p2, v4, v3}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readUri(Ljava/lang/String;Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v4

    iput-object v4, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpCsUri:Landroid/net/Uri;

    .line 284
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImConfig;->mRcsProfile:Ljava/lang/String;

    iget v5, p0, Lcom/sec/internal/ims/im/ImConfig;->mPhoneId:I

    invoke-static {p1, p2, v4, v5}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->getFtDefaultTech(Landroid/content/Context;Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;Ljava/lang/String;I)Lcom/sec/internal/ims/im/ImConfig$FtMech;

    move-result-object v4

    iput-object v4, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtDefaultMech:Lcom/sec/internal/ims/im/ImConfig$FtMech;

    .line 285
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpCsUri:Landroid/net/Uri;

    const/4 v5, 0x1

    if-eqz v4, :cond_0

    invoke-virtual {v4}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    const-string v6, ""

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    iget-object v4, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtDefaultMech:Lcom/sec/internal/ims/im/ImConfig$FtMech;

    sget-object v6, Lcom/sec/internal/ims/im/ImConfig$FtMech;->HTTP:Lcom/sec/internal/ims/im/ImConfig$FtMech;

    if-ne v4, v6, :cond_0

    move v4, v5

    goto :goto_0

    :cond_0
    move v4, v0

    :goto_0
    iput-boolean v4, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpEnabled:Z

    .line 287
    const-string/jumbo v4, "standaloneMsgAuth"

    invoke-virtual {p2, v4, v1}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 288
    .local v4, "slmAuth":I
    invoke-static {}, Lcom/sec/internal/ims/im/ImConfig$SlmAuth;->values()[Lcom/sec/internal/ims/im/ImConfig$SlmAuth;

    move-result-object v6

    aget-object v6, v6, v4

    iput-object v6, p0, Lcom/sec/internal/ims/im/ImConfig;->mSlmAuth:Lcom/sec/internal/ims/im/ImConfig$SlmAuth;

    .line 289
    const-string/jumbo v6, "smsfallbackauth"

    invoke-virtual {p2, v6, v2}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readBool(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    iput-boolean v6, p0, Lcom/sec/internal/ims/im/ImConfig;->mSmsFallbackAuth:Z

    .line 290
    const-string v6, "geolocPushAuth"

    invoke-virtual {p2, v6, v2}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readBool(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    iput-boolean v6, p0, Lcom/sec/internal/ims/im/ImConfig;->mGlsPushEnabled:Z

    .line 291
    const-string v6, "geolocPullAuth"

    invoke-virtual {p2, v6, v1}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-eqz v6, :cond_1

    move v0, v5

    :cond_1
    iput-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mGlsPullEnabled:Z

    .line 292
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v6, "ChatbotMsgTech"

    invoke-virtual {p2, v6, v0}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 293
    .local v0, "chatbotMsgTech":I
    invoke-static {}, Lcom/sec/internal/ims/im/ImConfig$ChatbotMsgTechConfig;->values()[Lcom/sec/internal/ims/im/ImConfig$ChatbotMsgTechConfig;

    move-result-object v6

    aget-object v6, v6, v0

    iput-object v6, p0, Lcom/sec/internal/ims/im/ImConfig;->mChatbotMsgTech:Lcom/sec/internal/ims/im/ImConfig$ChatbotMsgTechConfig;

    .line 298
    const-string/jumbo v6, "pres-srv-cap"

    invoke-virtual {p2, v6, v2}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readBool(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    iput-boolean v6, p0, Lcom/sec/internal/ims/im/ImConfig;->mPresSrvCap:Z

    .line 299
    iget v6, p0, Lcom/sec/internal/ims/im/ImConfig;->mMaxAdhocGroupSize:I

    .line 300
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 299
    const-string v7, "max_adhoc_group_size"

    invoke-virtual {p2, v7, v6}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    iput v6, p0, Lcom/sec/internal/ims/im/ImConfig;->mMaxAdhocGroupSize:I

    .line 301
    const-string v6, "conf-fcty-uri"

    invoke-virtual {p2, v6, v3}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readImsUri(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    iput-object v6, p0, Lcom/sec/internal/ims/im/ImConfig;->mConfFctyUri:Lcom/sec/ims/util/ImsUri;

    .line 302
    const-string v6, "exploder-uri"

    invoke-virtual {p2, v6, v3}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readImsUri(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    iput-object v6, p0, Lcom/sec/internal/ims/im/ImConfig;->mExploderUri:Lcom/sec/ims/util/ImsUri;

    .line 303
    const-string v6, "deferred-msg-func-uri"

    invoke-virtual {p2, v6, v3}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readImsUri(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    iput-object v6, p0, Lcom/sec/internal/ims/im/ImConfig;->mDeferredMsgFuncUri:Lcom/sec/ims/util/ImsUri;

    .line 305
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/im/ImConfig;->getImCapAlwaysOn(Landroid/content/Context;Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;)Z

    move-result v6

    iput-boolean v6, p0, Lcom/sec/internal/ims/im/ImConfig;->mImCapAlwaysOn:Z

    .line 306
    const-string v6, "imWarnSF"

    invoke-virtual {p2, v6, v2}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readBool(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    iput-boolean v6, p0, Lcom/sec/internal/ims/im/ImConfig;->mImWarnSf:Z

    .line 307
    nop

    .line 308
    nop

    .line 307
    const-string v6, "GroupChatFullStandFwd"

    invoke-virtual {p2, v6, v2}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readBool(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    iput-boolean v6, p0, Lcom/sec/internal/ims/im/ImConfig;->mGroupChatFullStandFwd:Z

    .line 309
    nop

    .line 310
    nop

    .line 309
    const-string v6, "GroupChatOnlyFStandFwd"

    invoke-virtual {p2, v6, v2}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readBool(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    iput-boolean v6, p0, Lcom/sec/internal/ims/im/ImConfig;->mGroupChatOnlyFStandFwd:Z

    .line 311
    const-string v6, "imCapNonRCS"

    invoke-virtual {p2, v6, v2}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readBool(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    iput-boolean v6, p0, Lcom/sec/internal/ims/im/ImConfig;->mImCapNonRcs:Z

    .line 312
    const-string v6, "imwarniw"

    invoke-virtual {p2, v6, v2}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readBool(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    iput-boolean v6, p0, Lcom/sec/internal/ims/im/ImConfig;->mImWarnIw:Z

    .line 313
    const-string v6, "autaccept"

    invoke-virtual {p2, v6, v2}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readBool(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    iput-boolean v6, p0, Lcom/sec/internal/ims/im/ImConfig;->mAutAccept:Z

    .line 314
    const-string v6, "imsessionstart"

    invoke-virtual {p2, v6, v1}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 315
    .local v6, "imSessStartValIdx":I
    invoke-static {}, Lcom/sec/internal/ims/im/ImConfig$ImSessionStart;->values()[Lcom/sec/internal/ims/im/ImConfig$ImSessionStart;

    move-result-object v7

    aget-object v7, v7, v6

    iput-object v7, p0, Lcom/sec/internal/ims/im/ImConfig;->mImSessionStart:Lcom/sec/internal/ims/im/ImConfig$ImSessionStart;

    .line 316
    nop

    .line 317
    nop

    .line 316
    const-string v7, "autacceptgroupchat"

    invoke-virtual {p2, v7, v2}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readBool(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    iput-boolean v7, p0, Lcom/sec/internal/ims/im/ImConfig;->mAutAcceptGroupChat:Z

    .line 318
    const-string v7, "firstMessageInvite"

    invoke-virtual {p2, v7, v2}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readBool(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    iput-boolean v7, p0, Lcom/sec/internal/ims/im/ImConfig;->mFirstMsgInvite:Z

    .line 319
    const-string v7, "TimerIdle"

    invoke-virtual {p2, v7, v1}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    iput v7, p0, Lcom/sec/internal/ims/im/ImConfig;->mTimerIdle:I

    .line 320
    nop

    .line 321
    nop

    .line 320
    const-string v7, "maxConcurrentSession"

    invoke-virtual {p2, v7, v1}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    iput v7, p0, Lcom/sec/internal/ims/im/ImConfig;->mMaxConcurrentSession:I

    .line 322
    const-string v7, "multiMediaChat"

    invoke-virtual {p2, v7, v2}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readBool(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    iput-boolean v7, p0, Lcom/sec/internal/ims/im/ImConfig;->mMultiMediaChat:Z

    .line 323
    const-wide/16 v7, 0x0

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const-string v10, "maxsize1to1"

    invoke-virtual {p2, v10, v9}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readLong(Ljava/lang/String;Ljava/lang/Long;)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    iput-wide v9, p0, Lcom/sec/internal/ims/im/ImConfig;->mMaxSize1To1:J

    .line 324
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const-string v10, "maxsize1tom"

    invoke-virtual {p2, v10, v9}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readLong(Ljava/lang/String;Ljava/lang/Long;)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    iput-wide v9, p0, Lcom/sec/internal/ims/im/ImConfig;->mMaxSize1ToM:J

    .line 325
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const-string v10, "MaxSizeStandalone"

    invoke-virtual {p2, v10, v9}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readLong(Ljava/lang/String;Ljava/lang/Long;)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    iput-wide v9, p0, Lcom/sec/internal/ims/im/ImConfig;->mSlmMaxMsgSize:J

    .line 326
    iget-object v9, p0, Lcom/sec/internal/ims/im/ImConfig;->mRcsProfile:Ljava/lang/String;

    iget v10, p0, Lcom/sec/internal/ims/im/ImConfig;->mPhoneId:I

    invoke-static {p1, p2, v9, v10}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->getImMsgTech(Landroid/content/Context;Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;Ljava/lang/String;I)Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;

    move-result-object v9

    iput-object v9, p0, Lcom/sec/internal/ims/im/ImConfig;->mImMsgTech:Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;

    .line 331
    const-string v9, "ftHTTPCSUser"

    invoke-virtual {p2, v9, v3}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpCsUser:Ljava/lang/String;

    .line 332
    const-string v9, "ftHTTPCSPwd"

    invoke-virtual {p2, v9, v3}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpCsPwd:Ljava/lang/String;

    .line 333
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const-string v10, "MaxSizeFileTr"

    invoke-virtual {p2, v10, v9}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readLong(Ljava/lang/String;Ljava/lang/Long;)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    iput-wide v9, p0, Lcom/sec/internal/ims/im/ImConfig;->mMaxSizeFileTr:J

    .line 334
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const-string v10, "ftWarnSize"

    invoke-virtual {p2, v10, v9}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readLong(Ljava/lang/String;Ljava/lang/Long;)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    iput-wide v9, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtWarnSize:J

    .line 335
    const-string v9, "ftThumb"

    invoke-virtual {p2, v9, v2}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readBool(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    iput-boolean v9, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtThumb:Z

    .line 336
    const-string v9, "ftStAndFwEnabled"

    invoke-virtual {p2, v9, v2}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readBool(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    iput-boolean v9, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtStAndFwEnabled:Z

    .line 337
    const-string v9, "ftCapalwaysON"

    invoke-virtual {p2, v9, v2}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readBool(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    iput-boolean v9, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtCapAlwaysOn:Z

    .line 338
    const-string v9, "ftautaccept"

    invoke-virtual {p2, v9, v2}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readBool(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    iput-boolean v9, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtAutAccept:Z

    .line 339
    iget-boolean v9, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtAutAccept:Z

    iput-boolean v9, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtAutAcceptOriginalConfig:Z

    .line 340
    const-string v9, "ftHTTPDLURI"

    invoke-virtual {p2, v9, v3}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpDLUrl:Ljava/lang/String;

    .line 345
    const/16 v9, 0xb4

    .line 346
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 345
    const-string v10, "callComposerTimerIdle"

    invoke-virtual {p2, v10, v9}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    iput v9, p0, Lcom/sec/internal/ims/im/ImConfig;->mCallComposerTimerIdle:I

    .line 351
    const-string/jumbo v9, "root/application/1/serviceproviderext/joyn/ux/messagingUX"

    invoke-static {p1, v9}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readBoolParamWithPath(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    iput-boolean v9, p0, Lcom/sec/internal/ims/im/ImConfig;->mJoynIntegratedMessaging:Z

    .line 353
    const/16 v9, 0x1e

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string v10, "msgcapvalidity"

    invoke-virtual {p2, v10, v9}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    iput v9, p0, Lcom/sec/internal/ims/im/ImConfig;->mMsgCapValidityTime:I

    .line 358
    iget-boolean v9, p0, Lcom/sec/internal/ims/im/ImConfig;->mImCapAlwaysOn:Z

    .line 359
    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    .line 358
    const-string v10, "ftHTTPCapAlwaysOn"

    invoke-virtual {p2, v10, v9}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readBool(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    iput-boolean v9, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpCapAlwaysOn:Z

    .line 365
    const-string v9, "ChatRevokeTimer"

    invoke-virtual {p2, v9, v1}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    iput v9, p0, Lcom/sec/internal/ims/im/ImConfig;->mChatRevokeTimer:I

    .line 375
    nop

    .line 376
    const-wide/16 v9, -0x1

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    .line 375
    const-string v12, "MaxSizeFileTrIncoming"

    invoke-virtual {p2, v12, v11}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readLong(Ljava/lang/String;Ljava/lang/Long;)Ljava/lang/Long;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    iput-wide v11, p0, Lcom/sec/internal/ims/im/ImConfig;->mMaxSizeFileTrIncoming:J

    .line 377
    iget-wide v11, p0, Lcom/sec/internal/ims/im/ImConfig;->mMaxSizeFileTrIncoming:J

    cmp-long v9, v11, v9

    if-nez v9, :cond_2

    .line 378
    iget-wide v9, p0, Lcom/sec/internal/ims/im/ImConfig;->mMaxSizeFileTr:J

    iput-wide v9, p0, Lcom/sec/internal/ims/im/ImConfig;->mMaxSizeFileTrIncoming:J

    .line 385
    :cond_2
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    const-string v8, "MaxSize"

    invoke-virtual {p2, v8, v7}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readLong(Ljava/lang/String;Ljava/lang/Long;)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    iput-wide v7, p0, Lcom/sec/internal/ims/im/ImConfig;->mMaxSize:J

    .line 386
    const-string v7, "ftHTTPFallback"

    invoke-virtual {p2, v7, v1}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    iput v7, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpFallback:I

    .line 391
    const-string/jumbo v7, "publicaccount/Addr"

    invoke-virtual {p2, v7, v3}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, p0, Lcom/sec/internal/ims/im/ImConfig;->mPublicAccountAddr:Ljava/lang/String;

    .line 392
    const-string v7, "MaxSizeExtraFileTr"

    invoke-virtual {p2, v7, v1}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    int-to-long v7, v7

    iput-wide v7, p0, Lcom/sec/internal/ims/im/ImConfig;->mMaxSizeExtraFileTr:J

    .line 393
    const-string v7, "ftHTTPExtraCSURI"

    invoke-virtual {p2, v7, v3}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readUri(Ljava/lang/String;Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v7

    iput-object v7, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHTTPExtraCSURI:Landroid/net/Uri;

    .line 394
    const-string v7, "cbftHTTPCSURI"

    invoke-virtual {p2, v7, v3}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readUri(Ljava/lang/String;Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v3

    iput-object v3, p0, Lcom/sec/internal/ims/im/ImConfig;->mCbftHTTPCSURI:Landroid/net/Uri;

    .line 399
    const-string v3, "messagingUX"

    invoke-virtual {p2, v3, v1}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-nez v3, :cond_3

    .line 400
    sget-object v3, Lcom/sec/internal/ims/im/ImConfig$MessagingUX;->SEAMLESS:Lcom/sec/internal/ims/im/ImConfig$MessagingUX;

    goto :goto_1

    :cond_3
    sget-object v3, Lcom/sec/internal/ims/im/ImConfig$MessagingUX;->INTEGRATED:Lcom/sec/internal/ims/im/ImConfig$MessagingUX;

    :goto_1
    iput-object v3, p0, Lcom/sec/internal/ims/im/ImConfig;->mMessagingUX:Lcom/sec/internal/ims/im/ImConfig$MessagingUX;

    .line 401
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string/jumbo v5, "userAliasAuth"

    invoke-virtual {p2, v5, v3}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readBool(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    iput-boolean v3, p0, Lcom/sec/internal/ims/im/ImConfig;->mUserAliasEnabled:Z

    .line 402
    const-string v3, "msgFBDefault"

    invoke-virtual {p2, v3, v1}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iput v3, p0, Lcom/sec/internal/ims/im/ImConfig;->mMsgFbDefault:I

    .line 403
    nop

    .line 404
    nop

    .line 403
    const-string/jumbo v3, "reconnectGuardTimer"

    invoke-virtual {p2, v3, v1}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iput v3, p0, Lcom/sec/internal/ims/im/ImConfig;->mReconnectGuardTimer:I

    .line 405
    const-string v3, "cfsTrigger"

    invoke-virtual {p2, v3, v2}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readBool(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    iput-boolean v2, p0, Lcom/sec/internal/ims/im/ImConfig;->mCfsTrigger:Z

    .line 406
    nop

    .line 407
    nop

    .line 406
    const-string v2, "max1toManyRecipients"

    invoke-virtual {p2, v2, v1}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iput v2, p0, Lcom/sec/internal/ims/im/ImConfig;->mMax1ToManyRecipients:I

    .line 408
    nop

    .line 409
    nop

    .line 408
    const-string v2, "1toManySelectedTech"

    invoke-virtual {p2, v2, v1}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iput v2, p0, Lcom/sec/internal/ims/im/ImConfig;->m1ToManySelectedTech:I

    .line 410
    nop

    .line 411
    nop

    .line 410
    const-string v2, "displayNotificationSwitch"

    invoke-virtual {p2, v2, v1}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iput v2, p0, Lcom/sec/internal/ims/im/ImConfig;->mDisplayNotificationSwitch:I

    .line 412
    nop

    .line 413
    nop

    .line 412
    const-string v2, "ftMax1ToManyRecipients"

    invoke-virtual {p2, v2, v1}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iput v2, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtMax1ToManyRecipients:I

    .line 414
    const-string v2, "ftFBDefault"

    invoke-virtual {p2, v2, v1}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtFbDefault:I

    .line 415
    iget v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mServiceAvailabilityInfoExpiry:I

    .line 417
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 415
    const-string/jumbo v2, "serviceAvailabilityInfoExpiry"

    invoke-virtual {p2, v2, v1}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mServiceAvailabilityInfoExpiry:I

    .line 423
    const-string/jumbo v1, "root/application/1/im/ext/att/slmMaxRecipients"

    invoke-static {p1, v1}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readStringParamWithPath(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 425
    .local v1, "extAttImSlmMaxRecipients":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 427
    :try_start_0
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/sec/internal/ims/im/ImConfig;->mExtAttImSlmMaxRecipients:I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 430
    goto :goto_2

    .line 428
    :catch_0
    move-exception v2

    .line 429
    .local v2, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {v2}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .line 432
    .end local v2    # "e":Ljava/lang/NumberFormatException;
    :cond_4
    :goto_2
    const-string/jumbo v2, "root/application/1/im/ext/att/MSRPFtMaxSize"

    invoke-static {p1, v2}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readStringParamWithPath(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 434
    .local v2, "extAttImMSRPFtMaxSize":Ljava/lang/String;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_5

    .line 436
    :try_start_1
    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    iput-wide v7, p0, Lcom/sec/internal/ims/im/ImConfig;->mExtAttImMSRPFtMaxSize:J
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    .line 439
    goto :goto_3

    .line 437
    :catch_1
    move-exception v3

    .line 438
    .local v3, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {v3}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .line 441
    .end local v3    # "e":Ljava/lang/NumberFormatException;
    :cond_5
    :goto_3
    return-void
.end method

.method private updateRcsConfiguration(Landroid/content/Context;Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;)V
    .locals 10
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "data"    # Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;

    .line 445
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mRcsProfile:Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/ims/settings/ImsProfile;->isRcsUpProfile(Ljava/lang/String;)Z

    move-result v0

    const/16 v1, 0x78

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "reconnectGuardTimer"

    const-string v3, "ftHTTPCapAlwaysOn"

    const-string v4, ""

    const/4 v5, 0x1

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    const/4 v7, 0x0

    if-eqz v0, :cond_5

    .line 446
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mRcsProfile:Ljava/lang/String;

    iget v8, p0, Lcom/sec/internal/ims/im/ImConfig;->mPhoneId:I

    invoke-static {p1, v0, v8}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->isUp2NonTransitional(Landroid/content/Context;Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 447
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtEnabled:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpCsUri:Landroid/net/Uri;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    move v0, v5

    goto :goto_0

    :cond_0
    move v0, v7

    :goto_0
    iput-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpEnabled:Z

    .line 448
    iput-boolean v7, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtEnabled:Z

    goto :goto_2

    .line 450
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpCsUri:Landroid/net/Uri;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtDefaultMech:Lcom/sec/internal/ims/im/ImConfig$FtMech;

    sget-object v8, Lcom/sec/internal/ims/im/ImConfig$FtMech;->HTTP:Lcom/sec/internal/ims/im/ImConfig$FtMech;

    if-ne v0, v8, :cond_2

    move v0, v5

    goto :goto_1

    :cond_2
    move v0, v7

    :goto_1
    iput-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpEnabled:Z

    .line 452
    :goto_2
    iget-wide v8, p0, Lcom/sec/internal/ims/im/ImConfig;->mMaxSize:J

    iput-wide v8, p0, Lcom/sec/internal/ims/im/ImConfig;->mMaxSize1To1:J

    .line 453
    iput-wide v8, p0, Lcom/sec/internal/ims/im/ImConfig;->mMaxSize1ToM:J

    .line 454
    nop

    .line 455
    nop

    .line 454
    invoke-virtual {p2, v2, v1}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mReconnectGuardTimer:I

    .line 457
    nop

    .line 458
    const-string v0, "legacy_latching"

    invoke-static {p1, v7, v0, v7}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mLegacyLatching:Z

    .line 462
    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v8, "firstMessageInvite"

    invoke-virtual {p2, v8, v0}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readBool(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 463
    .local v0, "inInvite":Z
    iget-object v8, p0, Lcom/sec/internal/ims/im/ImConfig;->mImMsgTech:Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;

    sget-object v9, Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;->SIMPLE_IM:Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;

    if-eq v8, v9, :cond_4

    if-eqz v0, :cond_3

    goto :goto_3

    :cond_3
    move v5, v7

    :cond_4
    :goto_3
    iput-boolean v5, p0, Lcom/sec/internal/ims/im/ImConfig;->mFirstMsgInvite:Z

    .line 464
    iput-boolean v7, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtEnabled:Z

    .line 465
    iput-boolean v7, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtThumb:Z

    .end local v0    # "inInvite":Z
    goto :goto_4

    .line 466
    :cond_5
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mRcsProfile:Ljava/lang/String;

    const-string v5, "joyn_cpr"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 467
    nop

    .line 468
    nop

    .line 467
    invoke-virtual {p2, v3, v6}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readBool(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpCapAlwaysOn:Z

    goto :goto_5

    .line 466
    :cond_6
    :goto_4
    nop

    .line 472
    :goto_5
    iget v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mPhoneId:I

    .line 473
    const-string v5, "mnoname"

    invoke-static {p1, v0, v5, v4}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 474
    .local v0, "name":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getConfigModule()Lcom/sec/internal/ims/config/ConfigModule;

    move-result-object v4

    .line 475
    .local v4, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    iget v5, p0, Lcom/sec/internal/ims/im/ImConfig;->mPhoneId:I

    invoke-static {p1, v5}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsServerType(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v5

    .line 476
    .local v5, "rcsAs":Ljava/lang/String;
    iget v8, p0, Lcom/sec/internal/ims/im/ImConfig;->mPhoneId:I

    invoke-static {p1, v8, v7}, Lcom/sec/internal/ims/config/ImsUtil;->getAutoconfigSourceWithFeature(Landroid/content/Context;II)I

    move-result v7

    .line 478
    .local v7, "autoConfigSource":I
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "name:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ", rcs_local_config_server:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "ImConfig"

    invoke-static {v9, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 480
    sget-object v8, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v8}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_7

    .line 481
    nop

    .line 482
    nop

    .line 481
    invoke-virtual {p2, v2, v1}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mReconnectGuardTimer:I

    goto/16 :goto_6

    .line 483
    :cond_7
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 484
    nop

    .line 485
    nop

    .line 484
    invoke-virtual {p2, v3, v6}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readBool(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    iput-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpCapAlwaysOn:Z

    goto :goto_6

    .line 486
    :cond_8
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9

    const-string v1, "jibe"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_9

    .line 491
    const/4 v1, 0x2

    if-eq v7, v1, :cond_a

    const/4 v1, 0x3

    if-eq v7, v1, :cond_a

    .line 493
    const-string v1, "Decrypt FT data for ATT"

    invoke-static {v9, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 494
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpCsUser:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImConfig;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpCsUser:Ljava/lang/String;

    .line 495
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpCsPwd:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImConfig;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpCsPwd:Ljava/lang/String;

    .line 496
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpCsUri:Landroid/net/Uri;

    if-eqz v1, :cond_a

    .line 497
    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImConfig;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpCsUri:Landroid/net/Uri;

    goto :goto_6

    .line 500
    :cond_9
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 501
    if-nez v7, :cond_a

    .line 502
    const-string/jumbo v1, "remote server"

    invoke-static {v9, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 503
    sget-object v1, Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;->CPM:Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;

    iput-object v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mImMsgTech:Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;

    .line 506
    :cond_a
    :goto_6
    return-void
.end method


# virtual methods
.method public getCallComposerTimerIdle()I
    .locals 1

    .line 610
    iget v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mCallComposerTimerIdle:I

    return v0
.end method

.method public getCbftHTTPCSURI()Landroid/net/Uri;
    .locals 1

    .line 813
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mCbftHTTPCSURI:Landroid/net/Uri;

    return-object v0
.end method

.method public getChatEnabled()Z
    .locals 1

    .line 542
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mChatEnabled:Z

    return v0
.end method

.method public getChatRevokeTimer()I
    .locals 1

    .line 875
    iget v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mChatRevokeTimer:I

    return v0
.end method

.method public getChatbotMsgTech()Lcom/sec/internal/ims/im/ImConfig$ChatbotMsgTechConfig;
    .locals 1

    .line 888
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mChatbotMsgTech:Lcom/sec/internal/ims/im/ImConfig$ChatbotMsgTechConfig;

    return-object v0
.end method

.method public getEnableFtAutoResumable()Z
    .locals 1

    .line 848
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mEnableFtAutoResumable:Z

    return v0
.end method

.method public getFtCancelMemoryFull()Z
    .locals 1

    .line 821
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtCancelMemoryFull:Z

    return v0
.end method

.method public getFtDefaultMech()Lcom/sec/internal/ims/im/ImConfig$FtMech;
    .locals 1

    .line 676
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtDefaultMech:Lcom/sec/internal/ims/im/ImConfig$FtMech;

    return-object v0
.end method

.method public getFtEnabled()Z
    .locals 1

    .line 550
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtEnabled:Z

    return v0
.end method

.method public getFtFallbackAllFail()Z
    .locals 1

    .line 825
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtFallbackAllFail:Z

    return v0
.end method

.method public getFtHTTPExtraCSURI()Landroid/net/Uri;
    .locals 1

    .line 809
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHTTPExtraCSURI:Landroid/net/Uri;

    return-object v0
.end method

.method public getFtHttpCsPwd()Ljava/lang/String;
    .locals 1

    .line 672
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpCsPwd:Ljava/lang/String;

    return-object v0
.end method

.method public getFtHttpCsUri()Landroid/net/Uri;
    .locals 1

    .line 650
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpCsUri:Landroid/net/Uri;

    return-object v0
.end method

.method public getFtHttpCsUser()Ljava/lang/String;
    .locals 2

    .line 659
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->get()Ljava/lang/String;

    move-result-object v0

    const-string v1, "VZW"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->get()Ljava/lang/String;

    move-result-object v0

    const-string v1, "VPP"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpCsUser:Ljava/lang/String;

    .line 660
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mTelephony:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    if-eqz v0, :cond_2

    .line 661
    invoke-interface {v0}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getMsisdn()Ljava/lang/String;

    move-result-object v0

    .line 662
    .local v0, "msisdn":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 663
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mTelephony:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v1}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getLine1Number()Ljava/lang/String;

    move-result-object v0

    .line 666
    :cond_1
    return-object v0

    .line 668
    .end local v0    # "msisdn":Ljava/lang/String;
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpCsUser:Ljava/lang/String;

    return-object v0
.end method

.method public getFtHttpDLUrl()Ljava/lang/String;
    .locals 1

    .line 654
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpDLUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getFtHttpEnabled()Z
    .locals 1

    .line 554
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpEnabled:Z

    return v0
.end method

.method public getFtWarnSize()J
    .locals 4

    .line 626
    iget-wide v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtWarnSize:J

    const-wide/16 v2, 0x400

    mul-long/2addr v0, v2

    return-wide v0
.end method

.method public getGlsPullEnabled()Z
    .locals 1

    .line 562
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mGlsPullEnabled:Z

    return v0
.end method

.method public getGlsPushEnabled()Z
    .locals 1

    .line 558
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mGlsPushEnabled:Z

    return v0
.end method

.method public getGroupChatEnabled()Z
    .locals 1

    .line 546
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mGroupChatEnabled:Z

    return v0
.end method

.method public getImIncludeSubjectHeader()Z
    .locals 1

    .line 829
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mImIncludeSubjectHeader:Z

    return v0
.end method

.method public getImMsgTech()Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;
    .locals 1

    .line 570
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mImMsgTech:Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;

    return-object v0
.end method

.method public getImSessionStart()Lcom/sec/internal/ims/im/ImConfig$ImSessionStart;
    .locals 1

    .line 594
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mImSessionStart:Lcom/sec/internal/ims/im/ImConfig$ImSessionStart;

    return-object v0
.end method

.method public getLegacyLatching()Z
    .locals 1

    .line 880
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mLegacyLatching:Z

    return v0
.end method

.method public getMaxAdhocGroupSize()I
    .locals 1

    .line 684
    iget v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mMaxAdhocGroupSize:I

    return v0
.end method

.method public getMaxConcurrentSession()I
    .locals 1

    .line 614
    iget v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mMaxConcurrentSession:I

    return v0
.end method

.method public getMaxSize1To1()J
    .locals 2

    .line 618
    iget-wide v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mMaxSize1To1:J

    return-wide v0
.end method

.method public getMaxSize1ToM()J
    .locals 2

    .line 622
    iget-wide v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mMaxSize1ToM:J

    return-wide v0
.end method

.method public getMaxSizeExtraFileTr()J
    .locals 4

    .line 805
    iget-wide v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mMaxSizeExtraFileTr:J

    const-wide/16 v2, 0x400

    mul-long/2addr v0, v2

    return-wide v0
.end method

.method public getMaxSizeFileTr()J
    .locals 4

    .line 630
    iget-wide v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mMaxSizeFileTr:J

    const-wide/16 v2, 0x400

    mul-long/2addr v0, v2

    return-wide v0
.end method

.method public getMaxSizeFileTrIncoming()J
    .locals 4

    .line 634
    iget-wide v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mMaxSizeFileTrIncoming:J

    const-wide/16 v2, 0x400

    mul-long/2addr v0, v2

    return-wide v0
.end method

.method public getMsgCapValidityTime()I
    .locals 1

    .line 757
    iget v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mMsgCapValidityTime:I

    return v0
.end method

.method public getPagerModeLimit()I
    .locals 1

    .line 884
    iget v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mPagerModeLimit:I

    return v0
.end method

.method public getPhoneId()I
    .locals 1

    .line 534
    iget v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mPhoneId:I

    return v0
.end method

.method public getRcsProfile()Ljava/lang/String;
    .locals 1

    .line 538
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mRcsProfile:Ljava/lang/String;

    return-object v0
.end method

.method public getReconnectGuardTimer()I
    .locals 1

    .line 865
    iget v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mReconnectGuardTimer:I

    return v0
.end method

.method public getRespondDisplay()Z
    .locals 2

    .line 835
    invoke-static {}, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->isSupportTapi()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 836
    invoke-static {}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->getInstance()Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    move-result-object v0

    .line 837
    .local v0, "rcsSetting":Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;
    if-eqz v0, :cond_0

    .line 838
    nop

    .line 839
    const-string v1, "ChatRespondToDisplayReports"

    invoke-virtual {v0, v1}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->readParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 838
    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mRespondDisplay:Z

    .line 841
    .end local v0    # "rcsSetting":Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;
    :cond_0
    goto :goto_0

    .line 842
    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mRespondDisplay:Z

    .line 844
    :goto_0
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mRespondDisplay:Z

    return v0
.end method

.method public getSlmAuth()Lcom/sec/internal/ims/im/ImConfig$SlmAuth;
    .locals 1

    .line 566
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mSlmAuth:Lcom/sec/internal/ims/im/ImConfig$SlmAuth;

    return-object v0
.end method

.method public getSlmMaxMsgSize()J
    .locals 2

    .line 688
    iget-wide v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mSlmMaxMsgSize:J

    return-wide v0
.end method

.method public getTimerIdle()I
    .locals 1

    .line 606
    iget v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mTimerIdle:I

    return v0
.end method

.method public getUserAgent()Ljava/lang/String;
    .locals 1

    .line 722
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mUserAgent:Ljava/lang/String;

    return-object v0
.end method

.method public declared-synchronized getUserAlias()Ljava/lang/String;
    .locals 1

    monitor-enter p0

    .line 727
    :try_start_0
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mUserAliasEnabled:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mUserAlias:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 728
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mUserAlias:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 730
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImConfig;
    :cond_0
    :try_start_1
    const-string v0, ""
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    .line 726
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public getUserAliasEnabled()Z
    .locals 1

    .line 860
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mUserAliasEnabled:Z

    return v0
.end method

.method public declared-synchronized getUserAliasFromPreference(Landroid/content/Context;)Ljava/lang/String;
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    monitor-enter p0

    .line 735
    :try_start_0
    invoke-static {}, Lcom/sec/internal/ims/im/ImUserPreference;->getInstance()Lcom/sec/internal/ims/im/ImUserPreference;

    move-result-object v0

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImConfig;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lcom/sec/internal/ims/im/ImUserPreference;->getUserAlias(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .end local p0    # "this":Lcom/sec/internal/ims/im/ImConfig;
    .end local p1    # "context":Landroid/content/Context;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public isAggrImdnSupported()Z
    .locals 1

    .line 700
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mIsAggrImdnSupported:Z

    return v0
.end method

.method public isAutAccept()Z
    .locals 1

    .line 590
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mAutAccept:Z

    return v0
.end method

.method public isAutAcceptGroupChat()Z
    .locals 1

    .line 598
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mAutAcceptGroupChat:Z

    return v0
.end method

.method public isCfsTrigger()Z
    .locals 1

    .line 870
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mCfsTrigger:Z

    return v0
.end method

.method public isEnableGroupChatListRetrieve()Z
    .locals 1

    .line 704
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mEnableGroupChatListRetrieve:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mConfFctyUri:Lcom/sec/ims/util/ImsUri;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isFirstMsgInvite()Z
    .locals 1

    .line 602
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mFirstMsgInvite:Z

    return v0
.end method

.method public isFtAutAccept()Z
    .locals 1

    .line 646
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtAutAccept:Z

    return v0
.end method

.method public isFtHttpCapAlwaysOn()Z
    .locals 1

    .line 680
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpCapAlwaysOn:Z

    return v0
.end method

.method public isFtHttpOverDefaultPdn()Z
    .locals 1

    .line 852
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mfThttpDefaultPdn:Z

    return v0
.end method

.method public isFtHttpTrustAllCerts()Z
    .locals 1

    .line 817
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpTrustAllCerts:Z

    return v0
.end method

.method public isFtStAndFwEnabled()Z
    .locals 1

    .line 642
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtStAndFwEnabled:Z

    return v0
.end method

.method public isFtThumb()Z
    .locals 1

    .line 638
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtThumb:Z

    return v0
.end method

.method public isFullSFGroupChat()Z
    .locals 1

    .line 696
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mIsFullSFGroupChat:Z

    return v0
.end method

.method public isGroupChatAutoRejoin()Z
    .locals 1

    .line 856
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mIsGroupChatAutoRejoin:Z

    return v0
.end method

.method public isGroupChatFullStandFwd()Z
    .locals 1

    .line 582
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mGroupChatFullStandFwd:Z

    return v0
.end method

.method public isImCapAlwaysOn()Z
    .locals 1

    .line 574
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mImCapAlwaysOn:Z

    return v0
.end method

.method public isImWarnSf()Z
    .locals 1

    .line 578
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mImWarnSf:Z

    return v0
.end method

.method public isJoynIntegratedMessaging()Z
    .locals 1

    .line 753
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mJoynIntegratedMessaging:Z

    return v0
.end method

.method public isParticipantBasedClosedGroupChat()Z
    .locals 1

    .line 692
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mIsParticipantBasedClosedGroupChat:Z

    return v0
.end method

.method public isSmsFallbackAuth()Z
    .locals 1

    .line 586
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mSmsFallbackAuth:Z

    return v0
.end method

.method public load(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "rcsProfile"    # Ljava/lang/String;
    .param p3, "isRoaming"    # Z

    .line 219
    iget v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mPhoneId:I

    .line 220
    const-string/jumbo v1, "root/*"

    invoke-static {p1, v1, v0}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->getConfigData(Landroid/content/Context;Ljava/lang/String;I)Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;

    move-result-object v0

    .line 222
    .local v0, "configData":Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;
    iput-object p2, p0, Lcom/sec/internal/ims/im/ImConfig;->mRcsProfile:Ljava/lang/String;

    .line 223
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImConfig;->initRcsConfiguration(Landroid/content/Context;)V

    .line 224
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImConfig;->loadGlobalSettings(Landroid/content/Context;)V

    .line 225
    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/im/ImConfig;->loadRcsConfiguration(Landroid/content/Context;Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;)V

    .line 226
    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/im/ImConfig;->updateRcsConfiguration(Landroid/content/Context;Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;)V

    .line 227
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImConfig;->loadUserAlias(Landroid/content/Context;)V

    .line 230
    invoke-static {}, Lcom/sec/internal/ims/im/ImUserPreference;->getInstance()Lcom/sec/internal/ims/im/ImUserPreference;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/im/ImUserPreference;->getFtAutAccept(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {p0, p1, v1, p3}, Lcom/sec/internal/ims/im/ImConfig;->setFtAutAccept(Landroid/content/Context;IZ)V

    .line 231
    sget-object v1, Lcom/sec/internal/tapi/service/defaultconst/ImDefaultConst;->DEFAULT_CHAT_RESPOND_TO_DISPLAY_REPORTS:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    iput-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mRespondDisplay:Z

    .line 232
    invoke-static {p1}, Lcom/sec/internal/ims/util/os/TelephonyManagerWrapper;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/os/ITelephonyManager;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mTelephony:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    .line 233
    return-void
.end method

.method public loadUserAlias(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 526
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mUserAliasEnabled:Z

    if-eqz v0, :cond_0

    .line 527
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImConfig;->getUserAliasFromPreference(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mUserAlias:Ljava/lang/String;

    goto :goto_0

    .line 529
    :cond_0
    const-string v0, ""

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mUserAlias:Ljava/lang/String;

    .line 531
    :goto_0
    return-void
.end method

.method public setFtAutAccept(Landroid/content/Context;IZ)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "ftAutAccept"    # I
    .param p3, "isRoaming"    # Z

    .line 708
    invoke-static {}, Lcom/sec/internal/ims/im/ImUserPreference;->getInstance()Lcom/sec/internal/ims/im/ImUserPreference;

    move-result-object v0

    .line 709
    .local v0, "userPreference":Lcom/sec/internal/ims/im/ImUserPreference;
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ImUserPreference;->getFtAutAccept(Landroid/content/Context;)I

    move-result v1

    if-eq v1, p2, :cond_0

    .line 710
    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/im/ImUserPreference;->setFtAutAccept(Landroid/content/Context;I)V

    .line 713
    :cond_0
    const/4 v1, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne p2, v1, :cond_2

    .line 714
    if-nez p3, :cond_1

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtAutAcceptOriginalConfig:Z

    if-eqz v1, :cond_1

    move v2, v3

    :cond_1
    iput-boolean v2, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtAutAccept:Z

    goto :goto_0

    .line 716
    :cond_2
    const/4 v1, 0x2

    if-eq p2, v1, :cond_3

    if-ne p2, v3, :cond_4

    if-nez p3, :cond_4

    :cond_3
    move v2, v3

    :cond_4
    iput-boolean v2, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtAutAccept:Z

    .line 719
    :goto_0
    return-void
.end method

.method public declared-synchronized setUserAlias(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "alias"    # Ljava/lang/String;

    monitor-enter p0

    .line 739
    :try_start_0
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mUserAliasEnabled:Z

    if-eqz v0, :cond_1

    .line 740
    if-nez p2, :cond_0

    .line 741
    const-string v0, ""

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImConfig;->mUserAlias:Ljava/lang/String;

    goto :goto_0

    .line 743
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImConfig;
    :cond_0
    iput-object p2, p0, Lcom/sec/internal/ims/im/ImConfig;->mUserAlias:Ljava/lang/String;

    goto :goto_0

    .line 746
    :cond_1
    const-string v0, "ImConfig"

    const-string v1, "alias disabled"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 748
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/im/ImUserPreference;->getInstance()Lcom/sec/internal/ims/im/ImUserPreference;

    move-result-object v0

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImConfig;->getPhoneId()I

    move-result v1

    .line 749
    if-nez p2, :cond_2

    const-string v2, ""

    goto :goto_1

    :cond_2
    move-object v2, p2

    .line 748
    :goto_1
    invoke-virtual {v0, p1, v1, v2}, Lcom/sec/internal/ims/im/ImUserPreference;->setUserAlias(Landroid/content/Context;ILjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 750
    monitor-exit p0

    return-void

    .line 738
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "alias":Ljava/lang/String;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 901
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ImConfig(phoneId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")[mRcsProfile="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mRcsProfile:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mChatEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mChatEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mGroupChatEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mGroupChatEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mFtEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mFtHttpCsUri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpCsUri:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mFtHttpCsUser="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpCsUser:Ljava/lang/String;

    .line 906
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mFtHttpCsPwd="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpCsPwd:Ljava/lang/String;

    .line 907
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mFtHttpDLUrl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpDLUrl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mFtHttpEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mSlmAuth="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mSlmAuth:Lcom/sec/internal/ims/im/ImConfig$SlmAuth;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mSmsFallbackAuth="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mSmsFallbackAuth:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mGlsPushEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mGlsPushEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mGlsPullEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mGlsPullEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mPresSrvCap="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mPresSrvCap:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mMaxAdhocGroupSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mMaxAdhocGroupSize:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mConfFctyUri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mConfFctyUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mExploderUri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mExploderUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mDeferredMsgFuncUri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mDeferredMsgFuncUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mImCapAlwaysOn="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mImCapAlwaysOn:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mImWarnSf="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mImWarnSf:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mGroupChatFullStandFwd="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mGroupChatFullStandFwd:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mGroupChatOnlyFStandFwd="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mGroupChatOnlyFStandFwd:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mImCapNonRcs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mImCapNonRcs:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mImWarnIw="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mImWarnIw:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mAutAccept="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mAutAccept:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mImSessionStart="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mImSessionStart:Lcom/sec/internal/ims/im/ImConfig$ImSessionStart;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mAutAcceptGroupChat="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mAutAcceptGroupChat:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mFirstMsgInvite="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mFirstMsgInvite:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mTimerIdle="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mTimerIdle:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mMaxConcurrentSession="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mMaxConcurrentSession:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mMultiMediaChat="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mMultiMediaChat:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mMaxSize1To1="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mMaxSize1To1:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mMaxSize1ToM="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mMaxSize1ToM:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mSlmMaxMsgSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mSlmMaxMsgSize:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mImMsgTech="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mImMsgTech:Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mChatbotMsgTech="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mChatbotMsgTech:Lcom/sec/internal/ims/im/ImConfig$ChatbotMsgTechConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mMaxSizeFileTr="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mMaxSizeFileTr:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mFtWarnSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtWarnSize:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mFtThumb="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtThumb:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mFtStAndFwEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtStAndFwEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mFtCapAlwaysOn="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtCapAlwaysOn:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mFtAutAccept="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtAutAccept:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mFtDefaultMech="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtDefaultMech:Lcom/sec/internal/ims/im/ImConfig$FtMech;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mJoynIntegratedMessaging="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mJoynIntegratedMessaging:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mMsgCapValidityTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mMsgCapValidityTime:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mFtHttpCapAlwaysOn="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpCapAlwaysOn:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mChatRevokeTimer="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mChatRevokeTimer:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mMaxSizeFileTrIncoming="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mMaxSizeFileTrIncoming:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mMaxSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mMaxSize:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mFtHttpFallback="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpFallback:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mMessagingUX="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mMessagingUX:Lcom/sec/internal/ims/im/ImConfig$MessagingUX;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mUserAliasEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mUserAliasEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mMsgFbDefault="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mMsgFbDefault:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mReconnectGuardTimer="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mReconnectGuardTimer:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mCfsTrigger="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mCfsTrigger:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mMax1ToManyRecipients="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mMax1ToManyRecipients:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", m1ToManySelectedTech="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/im/ImConfig;->m1ToManySelectedTech:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mDisplayNotificationSwitch="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mDisplayNotificationSwitch:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mFtMax1ToManyRecipients="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtMax1ToManyRecipients:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mFtFbDefault="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtFbDefault:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mServiceAvailabilityInfoExpiry="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mServiceAvailabilityInfoExpiry:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mPublicAccountAddr="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mPublicAccountAddr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mMaxSizeExtraFileTr="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mMaxSizeExtraFileTr:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mFtHTTPExtraCSURI="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHTTPExtraCSURI:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mCbftHTTPCSURI="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mCbftHTTPCSURI:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mIsClosedGroupChat="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mIsParticipantBasedClosedGroupChat:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mIsFullSFGroupChat="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mIsFullSFGroupChat:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mIsAggrImdnSupported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mIsAggrImdnSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mUserAgent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mUserAgent:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mUserAlias="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mUserAlias:Ljava/lang/String;

    .line 970
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mFtHttpTrustAllCerts="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtHttpTrustAllCerts:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mFtCancelMemoryFull="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtCancelMemoryFull:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mFtFallbackAllFail="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mFtFallbackAllFail:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mRespondDisplay="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mRespondDisplay:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mEnableGroupChatListRetrieve="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mEnableGroupChatListRetrieve:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mImIncludeDeclinedUser="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mImIncludeDeclinedUser:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mImIncludeSubjectHeader="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mImIncludeSubjectHeader:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mEnableFtAutoResumable="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mEnableFtAutoResumable:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mLegacyLatching="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mLegacyLatching:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mIsGroupChatAutoRejoin="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mIsGroupChatAutoRejoin:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mExtAttImSlmMaxRecipients="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mExtAttImSlmMaxRecipients:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mExtAttImMSRPFtMaxSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mExtAttImMSRPFtMaxSize:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mfThttpDefaultPdn="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mfThttpDefaultPdn:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mPagerModeLimit="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/im/ImConfig;->mPagerModeLimit:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 901
    return-object v0
.end method
