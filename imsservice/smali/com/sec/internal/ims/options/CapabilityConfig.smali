.class public Lcom/sec/internal/ims/options/CapabilityConfig;
.super Ljava/lang/Object;
.source "CapabilityConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/options/CapabilityConfig$Builder;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "CapabilityConfig"


# instance fields
.field private mAllowedPrefixes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/util/regex/Pattern;",
            ">;"
        }
    .end annotation
.end field

.field protected mCapCacheExpiry:I

.field protected mCapDiscCommonStack:Z

.field protected mCapInfoExpiry:I

.field mContext:Landroid/content/Context;

.field protected mDefaultDisc:I

.field protected mDisableInitialScan:Z

.field protected mIsAvailable:Z

.field protected mIsLocalConfigUsed:Z

.field protected mIsPollingPeriodUpdated:Z

.field protected mIsSupportExpCapInfoExpiry:Z

.field protected mLastSeenActive:Z

.field protected mMsgcapvalidity:I

.field protected mNonRCScapInfoExpiry:I

.field protected mPhoneId:I

.field protected mPollListSubExpiry:I

.field protected mPollingPeriod:I

.field protected mPollingRate:I

.field protected mPollingRatePeriod:J

.field protected mRcsProfile:Ljava/lang/String;

.field protected mServiceAvailabilityInfoExpiry:I

.field protected mServiceType:I


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneId"    # I

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    .line 46
    iput v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mServiceType:I

    .line 47
    const/16 v1, 0xa

    iput v1, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingRate:I

    .line 48
    const-wide/16 v1, 0xa

    iput-wide v1, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingRatePeriod:J

    .line 49
    const/16 v1, 0x78

    iput v1, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingPeriod:I

    .line 50
    const/4 v1, 0x3

    iput v1, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollListSubExpiry:I

    .line 51
    const/16 v1, 0x3c

    iput v1, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mCapInfoExpiry:I

    .line 52
    iput v1, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mNonRCScapInfoExpiry:I

    .line 53
    const v2, 0x76a700

    iput v2, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mCapCacheExpiry:I

    .line 54
    iput v1, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mServiceAvailabilityInfoExpiry:I

    .line 55
    const/16 v1, 0x1e

    iput v1, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mMsgcapvalidity:I

    .line 56
    iput v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mDefaultDisc:I

    .line 57
    iput-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mCapDiscCommonStack:Z

    .line 58
    iput-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mIsLocalConfigUsed:Z

    .line 59
    iput-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mIsPollingPeriodUpdated:Z

    .line 60
    iput-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mIsAvailable:Z

    .line 61
    iput-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mDisableInitialScan:Z

    .line 62
    iput-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mLastSeenActive:Z

    .line 63
    iput-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mIsSupportExpCapInfoExpiry:Z

    .line 64
    const-string v0, ""

    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mRcsProfile:Ljava/lang/String;

    .line 65
    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mAllowedPrefixes:Ljava/util/Set;

    .line 68
    iput-object p1, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mContext:Landroid/content/Context;

    .line 69
    iput p2, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    .line 70
    return-void
.end method

.method public constructor <init>(Lcom/sec/internal/ims/options/CapabilityConfig$Builder;)V
    .locals 3
    .param p1, "builder"    # Lcom/sec/internal/ims/options/CapabilityConfig$Builder;

    .line 528
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    .line 46
    iput v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mServiceType:I

    .line 47
    const/16 v1, 0xa

    iput v1, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingRate:I

    .line 48
    const-wide/16 v1, 0xa

    iput-wide v1, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingRatePeriod:J

    .line 49
    const/16 v1, 0x78

    iput v1, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingPeriod:I

    .line 50
    const/4 v1, 0x3

    iput v1, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollListSubExpiry:I

    .line 51
    const/16 v1, 0x3c

    iput v1, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mCapInfoExpiry:I

    .line 52
    iput v1, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mNonRCScapInfoExpiry:I

    .line 53
    const v2, 0x76a700

    iput v2, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mCapCacheExpiry:I

    .line 54
    iput v1, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mServiceAvailabilityInfoExpiry:I

    .line 55
    const/16 v1, 0x1e

    iput v1, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mMsgcapvalidity:I

    .line 56
    iput v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mDefaultDisc:I

    .line 57
    iput-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mCapDiscCommonStack:Z

    .line 58
    iput-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mIsLocalConfigUsed:Z

    .line 59
    iput-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mIsPollingPeriodUpdated:Z

    .line 60
    iput-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mIsAvailable:Z

    .line 61
    iput-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mDisableInitialScan:Z

    .line 62
    iput-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mLastSeenActive:Z

    .line 63
    iput-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mIsSupportExpCapInfoExpiry:Z

    .line 64
    const-string v0, ""

    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mRcsProfile:Ljava/lang/String;

    .line 65
    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mAllowedPrefixes:Ljava/util/Set;

    .line 529
    iget v0, p1, Lcom/sec/internal/ims/options/CapabilityConfig$Builder;->capInfoExpiry:I

    iput v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mCapInfoExpiry:I

    .line 530
    iget v0, p1, Lcom/sec/internal/ims/options/CapabilityConfig$Builder;->capCacheExpiry:I

    iput v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mCapCacheExpiry:I

    .line 531
    iget v0, p1, Lcom/sec/internal/ims/options/CapabilityConfig$Builder;->pollingPeriod:I

    iput v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingPeriod:I

    .line 532
    iget v0, p1, Lcom/sec/internal/ims/options/CapabilityConfig$Builder;->pollingRate:I

    iput v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingRate:I

    .line 533
    iget-wide v0, p1, Lcom/sec/internal/ims/options/CapabilityConfig$Builder;->pollingRatePeriod:J

    iput-wide v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingRatePeriod:J

    .line 534
    iget v0, p1, Lcom/sec/internal/ims/options/CapabilityConfig$Builder;->defaultDisc:I

    iput v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mDefaultDisc:I

    .line 535
    iget-boolean v0, p1, Lcom/sec/internal/ims/options/CapabilityConfig$Builder;->isAvailable:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mIsAvailable:Z

    .line 536
    iget-boolean v0, p1, Lcom/sec/internal/ims/options/CapabilityConfig$Builder;->isLastseenAvailable:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mLastSeenActive:Z

    .line 537
    return-void
.end method

.method private notifyDefaultDiscChange()V
    .locals 4

    .line 449
    iget v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    const-string v1, "CapabilityConfig"

    const-string v2, "notifyDefaultDiscChange"

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 450
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 451
    .local v0, "contentResolver":Landroid/content/ContentResolver;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/sec/internal/ims/config/ConfigContract;->AUTO_CONFIGURATION_URI:Landroid/net/Uri;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "root/application/1/capdiscovery/defaultdisc"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 453
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/sec/internal/ims/config/ConfigContract;->AUTO_CONFIGURATION_URI:Landroid/net/Uri;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string/jumbo v3, "parameter/defaultdisc"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 455
    return-void
.end method


# virtual methods
.method public getCapAllowedPrefixes()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/util/regex/Pattern;",
            ">;"
        }
    .end annotation

    .line 415
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mAllowedPrefixes:Ljava/util/Set;

    return-object v0
.end method

.method public getCapCacheExpiry()J
    .locals 2

    .line 355
    iget v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mCapCacheExpiry:I

    int-to-long v0, v0

    return-wide v0
.end method

.method public getCapInfoExpiry()I
    .locals 1

    .line 347
    iget v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mCapInfoExpiry:I

    return v0
.end method

.method public getDefaultDisc()I
    .locals 1

    .line 431
    iget v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mDefaultDisc:I

    return v0
.end method

.method getDefaultDisc(I)I
    .locals 3
    .param p1, "phoneId"    # I

    .line 443
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mContext:Landroid/content/Context;

    .line 444
    const-string v1, "defaultdisc"

    invoke-static {v1, p1}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    .line 445
    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 443
    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readIntParam(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getIsSupportExpCapInfoExpiry()Z
    .locals 1

    .line 427
    iget-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mIsSupportExpCapInfoExpiry:Z

    return v0
.end method

.method public getMsgcapvalidity()J
    .locals 2

    .line 379
    iget v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mMsgcapvalidity:I

    int-to-long v0, v0

    return-wide v0
.end method

.method public getNonRCScapInfoExpiry()I
    .locals 1

    .line 351
    iget v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mNonRCScapInfoExpiry:I

    return v0
.end method

.method public getPollListSubExpiry()I
    .locals 1

    .line 367
    iget v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollListSubExpiry:I

    return v0
.end method

.method public getPollingPeriod()I
    .locals 1

    .line 363
    iget v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingPeriod:I

    return v0
.end method

.method public getPollingRate()I
    .locals 1

    .line 371
    iget v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingRate:I

    return v0
.end method

.method public getPollingRatePeriod()J
    .locals 2

    .line 375
    iget-wide v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingRatePeriod:J

    return-wide v0
.end method

.method public getRcsProfile()Ljava/lang/String;
    .locals 1

    .line 419
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mRcsProfile:Ljava/lang/String;

    return-object v0
.end method

.method public getServiceAvailabilityInfoExpiry()I
    .locals 1

    .line 423
    iget v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mServiceAvailabilityInfoExpiry:I

    return v0
.end method

.method public isAvailable()Z
    .locals 1

    .line 407
    iget-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mIsAvailable:Z

    return v0
.end method

.method public isDisableInitialScan()Z
    .locals 1

    .line 359
    iget-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mDisableInitialScan:Z

    return v0
.end method

.method public isLastSeenActive()Z
    .locals 1

    .line 391
    iget-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mLastSeenActive:Z

    return v0
.end method

.method public isPollingPeriodUpdated()Z
    .locals 1

    .line 383
    iget-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mIsPollingPeriodUpdated:Z

    return v0
.end method

.method public load()V
    .locals 22

    .line 73
    move-object/from16 v1, p0

    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v2

    .line 74
    .local v2, "rm":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    const-string v3, "CapabilityConfig"

    if-nez v2, :cond_0

    .line 75
    iget v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    const-string v4, "load: registrationManager is null"

    invoke-static {v3, v0, v4}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 76
    return-void

    .line 79
    :cond_0
    const/4 v0, 0x0

    iput v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mServiceType:I

    .line 80
    iget v4, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    sget-object v5, Lcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;->RCS:Lcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;

    invoke-virtual {v2, v4, v5}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getImsProfile(ILcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    .line 81
    .local v4, "profile":Lcom/sec/ims/settings/ImsProfile;
    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eqz v4, :cond_2

    .line 82
    const-string/jumbo v7, "presence"

    invoke-virtual {v4, v7}, Lcom/sec/ims/settings/ImsProfile;->hasService(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 83
    iput v5, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mServiceType:I

    goto :goto_0

    .line 84
    :cond_1
    const-string/jumbo v7, "options"

    invoke-virtual {v4, v7}, Lcom/sec/ims/settings/ImsProfile;->hasService(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 85
    iput v6, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mServiceType:I

    .line 89
    :cond_2
    :goto_0
    iget v7, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mServiceType:I

    if-nez v7, :cond_3

    .line 90
    iget v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    const-string v5, "load: mServiceType is zero"

    invoke-static {v3, v0, v5}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 91
    return-void

    .line 93
    :cond_3
    iget v7, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "load: mServiceType: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mServiceType:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v3, v7, v8}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 99
    iget-object v7, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mContext:Landroid/content/Context;

    iget v8, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    .line 100
    const-string/jumbo v9, "root/*"

    invoke-static {v7, v9, v8}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->getConfigData(Landroid/content/Context;Ljava/lang/String;I)Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;

    move-result-object v7

    .line 101
    .local v7, "configData":Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;
    if-nez v7, :cond_4

    .line 102
    iget v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    const-string v5, "load: configData is not found"

    invoke-static {v3, v0, v5}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 103
    return-void

    .line 106
    :cond_4
    iget v8, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    invoke-static {v8}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v8

    .line 107
    .local v8, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v9, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    const-string v10, "disableInitialAddressBookScan"

    if-eq v8, v9, :cond_6

    sget-object v9, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-ne v8, v9, :cond_5

    goto :goto_1

    .line 111
    :cond_5
    nop

    .line 112
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    .line 111
    invoke-virtual {v7, v10, v9}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readBool(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    iput-boolean v9, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mDisableInitialScan:Z

    goto :goto_2

    .line 108
    :cond_6
    :goto_1
    nop

    .line 109
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    .line 108
    invoke-virtual {v7, v10, v9}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readBool(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    iput-boolean v9, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mDisableInitialScan:Z

    .line 114
    :goto_2
    iget v9, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "load: mDisableInitialScan: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v11, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mDisableInitialScan:Z

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v3, v9, v10}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 116
    sget-object v9, Lcom/sec/internal/ims/util/Mno;->TELSTRA:Lcom/sec/internal/ims/util/Mno;

    const/16 v10, 0xa

    if-ne v8, v9, :cond_7

    .line 117
    const/4 v9, 0x5

    iput v9, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingRate:I

    goto :goto_3

    .line 119
    :cond_7
    nop

    .line 120
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 119
    const-string/jumbo v11, "pollingrate"

    invoke-virtual {v7, v11, v9}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    iput v9, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingRate:I

    .line 122
    :goto_3
    nop

    .line 123
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 122
    const-string/jumbo v11, "pollingrateperiod"

    invoke-virtual {v7, v11, v9}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    int-to-long v11, v9

    iput-wide v11, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingRatePeriod:J

    .line 124
    iget v9, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "load: mPollingRate: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v12, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingRate:I

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, " mPollingRatePeriod: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v12, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingRatePeriod:J

    invoke-virtual {v11, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v3, v9, v11}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 130
    iget v9, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingRate:I

    if-nez v9, :cond_8

    iget-wide v11, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingRatePeriod:J

    const-wide/16 v13, 0x0

    cmp-long v9, v11, v13

    if-nez v9, :cond_8

    .line 131
    iput v10, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingRate:I

    .line 132
    const-wide/16 v9, 0x3

    iput-wide v9, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingRatePeriod:J

    .line 133
    iget v9, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "load: change mPollingRate to "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v11, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingRate:I

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, " and change mPollingRatePeriod to "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v11, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingRatePeriod:J

    invoke-virtual {v10, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v3, v9, v10}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 137
    :cond_8
    iget-object v9, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mContext:Landroid/content/Context;

    iget v10, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    .line 138
    const-string/jumbo v11, "rcs_application_server"

    const-string v12, ""

    invoke-static {v9, v10, v11, v12}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 139
    .local v9, "rcsAs":Ljava/lang/String;
    sget-object v10, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v8, v10, :cond_9

    const-string v10, "jibe"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_9

    move v10, v6

    goto :goto_4

    :cond_9
    move v10, v0

    .line 141
    .local v10, "isVzwCapabilitypolicy":Z
    :goto_4
    if-nez v10, :cond_a

    move v12, v0

    goto :goto_5

    :cond_a
    const/16 v12, 0x1e

    .line 142
    .local v12, "defaultPollListSubExpiry":I
    :goto_5
    iget-object v13, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mContext:Landroid/content/Context;

    .line 144
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    iget v15, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    .line 142
    const-string v6, "omadm/./3GPP_IMS/POLL_LIST_SUB_EXP"

    invoke-static {v13, v6, v14, v15}, Lcom/sec/internal/ims/config/DmConfigHelper;->readInt(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    iput v6, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollListSubExpiry:I

    .line 145
    iget v6, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "load: mPollListSubExpiry: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v14, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollListSubExpiry:I

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v3, v6, v13}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 147
    iget-object v6, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mContext:Landroid/content/Context;

    iget v13, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    invoke-static {v6, v13, v4}, Lcom/sec/internal/ims/config/ImsUtil;->getRcsProfileWithFeature(Landroid/content/Context;ILcom/sec/ims/settings/ImsProfile;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mRcsProfile:Ljava/lang/String;

    .line 148
    iget-object v6, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mRcsProfile:Ljava/lang/String;

    invoke-static {v6}, Lcom/sec/ims/settings/ImsProfile;->isRcsUpProfile(Ljava/lang/String;)Z

    move-result v6

    .line 149
    .local v6, "isRcsUpProfile":Z
    iget v13, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "load: mRcsProfile: "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v15, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mRcsProfile:Ljava/lang/String;

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, " isRcsUpProfile: "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v3, v13, v14}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 151
    iget v13, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    invoke-static {v13}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v13

    .line 152
    .local v13, "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    nop

    .line 153
    if-eqz v13, :cond_b

    invoke-interface {v13}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->isLocalConfigUsed()Z

    move-result v14

    if-eqz v14, :cond_b

    const/4 v14, 0x1

    goto :goto_6

    :cond_b
    move v14, v0

    :goto_6
    iput-boolean v14, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mIsLocalConfigUsed:Z

    .line 154
    iget v14, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "load: mIsLocalConfigUsed: "

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v11, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mIsLocalConfigUsed:Z

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v3, v14, v11}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 156
    if-nez v10, :cond_c

    const/16 v11, 0x78

    goto :goto_7

    :cond_c
    const v11, 0x98968

    .line 157
    .local v11, "defaultCapPollInterval":I
    :goto_7
    iget-boolean v14, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mIsLocalConfigUsed:Z

    if-eqz v14, :cond_10

    .line 158
    iget-object v14, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mContext:Landroid/content/Context;

    .line 160
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    iget v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    .line 158
    const-string v5, "omadm/./3GPP_IMS/CAP_POLL_INTERVAL"

    invoke-static {v14, v5, v15, v0}, Lcom/sec/internal/ims/config/DmConfigHelper;->readInt(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 161
    .local v0, "capPollIntervalFromDM":I
    iget v5, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "load: capPollIntervalFromDM: "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v3, v5, v14}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 162
    if-lez v0, :cond_e

    .line 163
    iget v5, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingPeriod:I

    if-eq v5, v0, :cond_d

    const/4 v5, 0x1

    goto :goto_8

    :cond_d
    const/4 v5, 0x0

    :goto_8
    iput-boolean v5, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mIsPollingPeriodUpdated:Z

    .line 164
    iput v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingPeriod:I

    goto :goto_a

    .line 166
    :cond_e
    iget v5, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingPeriod:I

    if-eq v5, v11, :cond_f

    const/4 v5, 0x1

    goto :goto_9

    :cond_f
    const/4 v5, 0x0

    :goto_9
    iput-boolean v5, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mIsPollingPeriodUpdated:Z

    .line 167
    iput v11, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingPeriod:I

    .line 169
    .end local v0    # "capPollIntervalFromDM":I
    :goto_a
    goto/16 :goto_e

    :cond_10
    iget v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mServiceType:I

    const/4 v5, 0x2

    if-ne v0, v5, :cond_12

    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->getCapPollInterval()I

    move-result v0

    if-lez v0, :cond_12

    if-nez v10, :cond_12

    .line 171
    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->getCapPollInterval()I

    move-result v0

    .line 172
    .local v0, "capPollIntervalFromProfile":I
    iget v5, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "load: capPollIntervalFromProfile: "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v3, v5, v14}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 174
    iget v5, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingPeriod:I

    if-eq v5, v0, :cond_11

    const/4 v5, 0x1

    goto :goto_b

    :cond_11
    const/4 v5, 0x0

    :goto_b
    iput-boolean v5, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mIsPollingPeriodUpdated:Z

    .line 175
    iput v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingPeriod:I

    .line 176
    .end local v0    # "capPollIntervalFromProfile":I
    goto :goto_e

    .line 177
    :cond_12
    nop

    .line 179
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 177
    const-string/jumbo v5, "pollingperiod"

    invoke-virtual {v7, v5, v0}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 180
    .local v0, "capPollIntervalFromConfigDB":I
    iget v5, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "load: capPollIntervalFromConfigDB: "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v3, v5, v14}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 182
    if-ltz v0, :cond_14

    .line 183
    iget v5, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingPeriod:I

    if-eq v5, v0, :cond_13

    const/4 v5, 0x1

    goto :goto_c

    :cond_13
    const/4 v5, 0x0

    :goto_c
    iput-boolean v5, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mIsPollingPeriodUpdated:Z

    .line 184
    iput v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingPeriod:I

    goto :goto_e

    .line 186
    :cond_14
    iget v5, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingPeriod:I

    if-eq v5, v11, :cond_15

    const/4 v5, 0x1

    goto :goto_d

    :cond_15
    const/4 v5, 0x0

    :goto_d
    iput-boolean v5, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mIsPollingPeriodUpdated:Z

    .line 187
    iput v11, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingPeriod:I

    .line 190
    .end local v0    # "capPollIntervalFromConfigDB":I
    :goto_e
    iget v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "load: mPollingPeriod: "

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v14, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingPeriod:I

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, " mIsPollingPeriodUpdated: "

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v14, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mIsPollingPeriodUpdated:Z

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v0, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 193
    iget-boolean v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mIsLocalConfigUsed:Z

    const/16 v5, 0x3c

    if-eqz v0, :cond_17

    .line 194
    iget-object v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mContext:Landroid/content/Context;

    .line 195
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    iget v15, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    .line 194
    const-string v5, "omadm/./3GPP_IMS/AVAIL_CACHE_EXP"

    invoke-static {v0, v5, v14, v15}, Lcom/sec/internal/ims/config/DmConfigHelper;->readInt(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 196
    .local v0, "availCacheExpFromDM":I
    iget v5, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "load: availCacheExpFromDM: "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v3, v5, v14}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 197
    if-lez v0, :cond_16

    .line 198
    iput v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mCapInfoExpiry:I

    goto :goto_f

    .line 200
    :cond_16
    const/16 v5, 0x3c

    iput v5, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mCapInfoExpiry:I

    .line 202
    .end local v0    # "availCacheExpFromDM":I
    :goto_f
    move-object/from16 v17, v2

    move-object/from16 v18, v4

    move-object/from16 v19, v8

    move-object/from16 v20, v9

    move/from16 v21, v11

    goto/16 :goto_13

    :cond_17
    iget v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mServiceType:I

    const/4 v5, 0x2

    if-ne v0, v5, :cond_18

    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->getAvailCacheExpiry()I

    move-result v0

    if-lez v0, :cond_18

    if-nez v10, :cond_18

    .line 204
    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->getAvailCacheExpiry()I

    move-result v0

    iput v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mCapInfoExpiry:I

    move-object/from16 v17, v2

    move-object/from16 v18, v4

    move-object/from16 v19, v8

    move-object/from16 v20, v9

    move/from16 v21, v11

    goto/16 :goto_13

    .line 205
    :cond_18
    const-string v0, " for eur"

    const-string v5, "load: change capInfoExpiryFromConfigDB to "

    const-string v14, "load: use capInfoExpiryFromConfigDB"

    const-string v15, "load: capInfoExpiryFromConfigDB: "

    move-object/from16 v17, v2

    .end local v2    # "rm":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    .local v17, "rm":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    const-string v2, "capinfoexpiry"

    if-eqz v10, :cond_1d

    move-object/from16 v18, v4

    .end local v4    # "profile":Lcom/sec/ims/settings/ImsProfile;
    .local v18, "profile":Lcom/sec/ims/settings/ImsProfile;
    iget-boolean v4, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mIsLocalConfigUsed:Z

    if-nez v4, :cond_1c

    .line 206
    const v4, 0x93a80

    .line 207
    .local v4, "defaultCapInfoExpiryForVZW":I
    move-object/from16 v19, v8

    .end local v8    # "mno":Lcom/sec/internal/ims/util/Mno;
    .local v19, "mno":Lcom/sec/internal/ims/util/Mno;
    iget v8, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    move-object/from16 v20, v9

    .end local v9    # "rcsAs":Ljava/lang/String;
    .local v20, "rcsAs":Ljava/lang/String;
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v21, v11

    .end local v11    # "defaultCapPollInterval":I
    .local v21, "defaultCapPollInterval":I
    const-string v11, "load: defaultCapInfoExpiryForVZW: "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v3, v8, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 209
    nop

    .line 211
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 209
    invoke-virtual {v7, v2, v8}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 212
    .local v2, "capInfoExpiryFromConfigDB":I
    iget v8, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v3, v8, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 215
    if-lez v2, :cond_19

    .line 216
    iget v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    invoke-static {v3, v0, v14}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 217
    iput v2, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mCapInfoExpiry:I

    goto :goto_10

    .line 218
    :cond_19
    if-nez v2, :cond_1a

    iget v8, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    invoke-static {v8}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsEur(I)Z

    move-result v8

    if-eqz v8, :cond_1a

    .line 221
    const/16 v2, 0x3c

    .line 222
    iget v8, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v8, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 224
    iput v2, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mCapInfoExpiry:I

    goto :goto_10

    .line 225
    :cond_1a
    if-nez v2, :cond_1b

    if-eqz v6, :cond_1b

    if-nez v10, :cond_1b

    .line 227
    iput v2, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mCapInfoExpiry:I

    goto :goto_10

    .line 229
    :cond_1b
    iget v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    const-string v5, "load: use defaultCapInfoExpiryForVZW"

    invoke-static {v3, v0, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 230
    iput v4, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mCapInfoExpiry:I

    .line 232
    .end local v2    # "capInfoExpiryFromConfigDB":I
    .end local v4    # "defaultCapInfoExpiryForVZW":I
    :goto_10
    goto/16 :goto_13

    .line 205
    .end local v19    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v20    # "rcsAs":Ljava/lang/String;
    .end local v21    # "defaultCapPollInterval":I
    .restart local v8    # "mno":Lcom/sec/internal/ims/util/Mno;
    .restart local v9    # "rcsAs":Ljava/lang/String;
    .restart local v11    # "defaultCapPollInterval":I
    :cond_1c
    move-object/from16 v19, v8

    move-object/from16 v20, v9

    move/from16 v21, v11

    .end local v8    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v9    # "rcsAs":Ljava/lang/String;
    .end local v11    # "defaultCapPollInterval":I
    .restart local v19    # "mno":Lcom/sec/internal/ims/util/Mno;
    .restart local v20    # "rcsAs":Ljava/lang/String;
    .restart local v21    # "defaultCapPollInterval":I
    goto :goto_11

    .end local v18    # "profile":Lcom/sec/ims/settings/ImsProfile;
    .end local v19    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v20    # "rcsAs":Ljava/lang/String;
    .end local v21    # "defaultCapPollInterval":I
    .local v4, "profile":Lcom/sec/ims/settings/ImsProfile;
    .restart local v8    # "mno":Lcom/sec/internal/ims/util/Mno;
    .restart local v9    # "rcsAs":Ljava/lang/String;
    .restart local v11    # "defaultCapPollInterval":I
    :cond_1d
    move-object/from16 v18, v4

    move-object/from16 v19, v8

    move-object/from16 v20, v9

    move/from16 v21, v11

    .line 233
    .end local v4    # "profile":Lcom/sec/ims/settings/ImsProfile;
    .end local v8    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v9    # "rcsAs":Ljava/lang/String;
    .end local v11    # "defaultCapPollInterval":I
    .restart local v18    # "profile":Lcom/sec/ims/settings/ImsProfile;
    .restart local v19    # "mno":Lcom/sec/internal/ims/util/Mno;
    .restart local v20    # "rcsAs":Ljava/lang/String;
    .restart local v21    # "defaultCapPollInterval":I
    :goto_11
    if-nez v6, :cond_1e

    const/16 v4, 0x3c

    goto :goto_12

    :cond_1e
    const v4, 0x278d00

    .line 234
    .local v4, "defaultCapInfoExpiry":I
    :goto_12
    iget v8, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "load: defaultCapInfoExpiry: "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v3, v8, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 236
    nop

    .line 238
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 236
    invoke-virtual {v7, v2, v8}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 239
    .restart local v2    # "capInfoExpiryFromConfigDB":I
    iget v8, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v3, v8, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 242
    if-lez v2, :cond_1f

    .line 243
    iget v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    invoke-static {v3, v0, v14}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 244
    iput v2, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mCapInfoExpiry:I

    goto :goto_13

    .line 245
    :cond_1f
    if-nez v2, :cond_20

    iget v8, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    invoke-static {v8}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsEur(I)Z

    move-result v8

    if-eqz v8, :cond_20

    .line 248
    move v2, v4

    .line 249
    iget v8, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v8, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 251
    iput v2, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mCapInfoExpiry:I

    goto :goto_13

    .line 252
    :cond_20
    if-nez v2, :cond_21

    if-eqz v6, :cond_21

    if-nez v10, :cond_21

    .line 254
    iput v2, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mCapInfoExpiry:I

    goto :goto_13

    .line 256
    :cond_21
    iget v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    const-string v5, "load: use defaultCapInfoExpiry"

    invoke-static {v3, v0, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 257
    iput v4, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mCapInfoExpiry:I

    .line 260
    .end local v2    # "capInfoExpiryFromConfigDB":I
    .end local v4    # "defaultCapInfoExpiry":I
    :goto_13
    iget v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "load: mCapInfoExpiry: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mCapInfoExpiry:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 262
    iget v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mCapInfoExpiry:I

    .line 264
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 262
    const-string v2, "nonRCScapInfoExpiry"

    invoke-virtual {v7, v2, v0}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mNonRCScapInfoExpiry:I

    .line 265
    iget v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "load: mNonRCScapInfoExpiry: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mNonRCScapInfoExpiry:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 267
    if-eqz v13, :cond_24

    .line 268
    if-nez v10, :cond_22

    iget v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mCapInfoExpiry:I

    goto :goto_14

    :cond_22
    const v0, 0x76a700

    :goto_14
    iput v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mCapCacheExpiry:I

    .line 269
    const-string/jumbo v0, "use_capcache_expiry"

    invoke-interface {v13, v0}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v0

    const-string v2, "omadm/./3GPP_IMS/CAP_CACHE_EXP"

    if-eqz v0, :cond_23

    .line 270
    iget v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mCapCacheExpiry:I

    iget-object v4, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mContext:Landroid/content/Context;

    .line 271
    const/4 v5, 0x0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget v9, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    invoke-static {v4, v2, v8, v9}, Lcom/sec/internal/ims/config/DmConfigHelper;->readInt(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    add-int/2addr v0, v2

    iput v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mCapCacheExpiry:I

    goto :goto_15

    .line 273
    :cond_23
    const/4 v5, 0x0

    iget-object v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mContext:Landroid/content/Context;

    .line 274
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v5, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    invoke-static {v0, v2, v4, v5}, Lcom/sec/internal/ims/config/DmConfigHelper;->readInt(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mCapCacheExpiry:I

    .line 276
    :goto_15
    invoke-interface {v13}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->updateCapDiscoveryOption()V

    .line 278
    :cond_24
    iget v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "load: mCapCacheExpiry: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mCapCacheExpiry:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 280
    const-string v0, "msgcapvalidity"

    if-eqz v6, :cond_26

    if-eqz v10, :cond_25

    iget-boolean v2, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mIsLocalConfigUsed:Z

    if-eqz v2, :cond_25

    goto :goto_16

    .line 285
    :cond_25
    nop

    .line 287
    const/16 v2, 0x3c

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 285
    const-string/jumbo v4, "serviceAvailabilityInfoExpiry"

    invoke-virtual {v7, v4, v2}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iput v2, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mServiceAvailabilityInfoExpiry:I

    .line 288
    iget v2, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mServiceAvailabilityInfoExpiry:I

    .line 290
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 288
    invoke-virtual {v7, v0, v2}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mMsgcapvalidity:I

    goto :goto_17

    .line 281
    :cond_26
    :goto_16
    const/16 v2, 0x3c

    iput v2, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mServiceAvailabilityInfoExpiry:I

    .line 282
    nop

    .line 283
    const/16 v2, 0x1e

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 282
    invoke-virtual {v7, v0, v2}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mMsgcapvalidity:I

    .line 292
    :goto_17
    iget v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "load: mServiceAvailabilityInfoExpiry: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mServiceAvailabilityInfoExpiry:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 294
    iget v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "load: mMsgcapvalidity: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mMsgcapvalidity:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 296
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string/jumbo v0, "version"

    invoke-virtual {v7, v0, v2}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 297
    .local v2, "version":I
    iget v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "load: rcsVersion: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v0, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 299
    nop

    .line 300
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 299
    const-string v0, "defaultdisc"

    invoke-virtual {v7, v0, v4}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mDefaultDisc:I

    .line 301
    iget v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "load: mDefaultDisc: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mDefaultDisc:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v0, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 302
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/options/CapabilityConfig;->notifyDefaultDiscChange()V

    .line 304
    if-lez v2, :cond_28

    iget v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mDefaultDisc:I

    const/4 v4, 0x2

    if-ne v0, v4, :cond_27

    if-eqz v6, :cond_28

    .line 305
    :cond_27
    const/4 v4, 0x1

    iput-boolean v4, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mIsAvailable:Z

    goto :goto_18

    .line 307
    :cond_28
    const/4 v0, 0x0

    iput-boolean v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mIsAvailable:Z

    .line 309
    :goto_18
    iget v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "load: mIsAvailable: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v5, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mIsAvailable:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v0, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 311
    nop

    .line 312
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    .line 311
    const-string v0, "capDiscCommonStack"

    invoke-virtual {v7, v0, v4}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readBool(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mCapDiscCommonStack:Z

    .line 313
    iget v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "load: mCapDiscCommonStack: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v5, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mCapDiscCommonStack:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v0, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 315
    nop

    .line 316
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    .line 315
    const-string v0, "lastseenactive"

    invoke-virtual {v7, v0, v4}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readBool(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mLastSeenActive:Z

    .line 317
    iget v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "load: mLastSeenActive: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v5, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mLastSeenActive:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v0, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 319
    iget-object v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mContext:Landroid/content/Context;

    iget v4, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    const-string/jumbo v5, "rcs_support_exponential_capinfoexpiry"

    const/4 v8, 0x0

    invoke-static {v0, v4, v5, v8}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mIsSupportExpCapInfoExpiry:Z

    .line 321
    iget v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "load: mIsSupportExpCapInfoExpiry: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v5, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mIsSupportExpCapInfoExpiry:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v0, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 323
    const-string v0, "capdiscoveryallowedprefixes"

    invoke-virtual {v7, v0}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readListString(Ljava/lang/String;)Ljava/util/List;

    move-result-object v4

    .line 326
    .local v4, "allowedPrefixes":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_19
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2b

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Ljava/lang/String;

    .line 327
    .local v8, "prefix":Ljava/lang/String;
    const/4 v9, 0x0

    .line 328
    .local v9, "prefixRegex":Ljava/util/regex/Pattern;
    iget v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "load: prefix: "

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v3, v0, v11}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 329
    const-string v0, "!"

    invoke-virtual {v8, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_29

    .line 331
    const/4 v11, 0x1

    :try_start_0
    invoke-virtual {v8, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0
    :try_end_0
    .catch Ljava/util/regex/PatternSyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v9, v0

    .line 335
    const/4 v15, 0x1

    goto :goto_1a

    .line 332
    :catch_0
    move-exception v0

    .line 333
    .local v0, "e":Ljava/util/regex/PatternSyntaxException;
    iget v11, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "load: patternSyntaxException on prefix: "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 334
    move-object/from16 v16, v0

    const/4 v15, 0x1

    .end local v0    # "e":Ljava/util/regex/PatternSyntaxException;
    .local v16, "e":Ljava/util/regex/PatternSyntaxException;
    invoke-virtual {v8, v15}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 333
    invoke-static {v3, v11, v0}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 335
    .end local v16    # "e":Ljava/util/regex/PatternSyntaxException;
    goto :goto_1a

    .line 337
    :cond_29
    const/4 v15, 0x1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "^("

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "\\+"

    const-string v14, "\\\\+"

    invoke-virtual {v8, v11, v14}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, ")"

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 338
    invoke-static {v8}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v9

    .line 340
    :goto_1a
    if-eqz v9, :cond_2a

    .line 341
    iget-object v0, v1, Lcom/sec/internal/ims/options/CapabilityConfig;->mAllowedPrefixes:Ljava/util/Set;

    invoke-interface {v0, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 343
    .end local v8    # "prefix":Ljava/lang/String;
    .end local v9    # "prefixRegex":Ljava/util/regex/Pattern;
    :cond_2a
    goto/16 :goto_19

    .line 344
    :cond_2b
    return-void
.end method

.method public resetPollingPeriodUpdated()V
    .locals 1

    .line 387
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mIsPollingPeriodUpdated:Z

    .line 388
    return-void
.end method

.method public setLastSeenActive(Z)V
    .locals 0
    .param p1, "lastSeenActive"    # Z

    .line 395
    iput-boolean p1, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mLastSeenActive:Z

    .line 396
    return-void
.end method

.method public setUsePresence(Z)V
    .locals 0
    .param p1, "usePresence"    # Z

    .line 403
    iput p1, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mDefaultDisc:I

    .line 404
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 541
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 542
    .local v0, "builder2":Ljava/lang/StringBuilder;
    const-string v1, "CapabilityConfig [mContext="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 543
    const-string v1, ", mPhoneId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 544
    const-string v1, ", mCapInfoExpiry="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mCapInfoExpiry:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 545
    const-string v1, ", mNonRCScapInfoExpiry="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mNonRCScapInfoExpiry:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 546
    const-string v1, ", mPollingPeriod="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingPeriod:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 547
    const-string v1, ", mCapCacheExpiry="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mCapCacheExpiry:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 548
    const-string v1, ", mPollingRate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 549
    const-string v1, ", mPollListSubExpiry="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollListSubExpiry:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 550
    const-string v1, ", mPollingRatePeriod="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mPollingRatePeriod:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 551
    const-string v1, ", mServiceAvailabilityInfoExpiry="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mServiceAvailabilityInfoExpiry:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 552
    const-string v1, ", mDefaultDisc="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mDefaultDisc:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 553
    const-string v1, ", mIsLocalConfigUsed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mIsLocalConfigUsed:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 554
    const-string v1, ", mIsPollingPeriodUpdated="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mIsPollingPeriodUpdated:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 555
    const-string v1, ", mDisableInitialScan="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mDisableInitialScan:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 556
    const-string v1, ", mAllowedPrefixes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mAllowedPrefixes:Ljava/util/Set;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 557
    const-string v1, ", mIsSupportExpCapInfoExpiry="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mIsSupportExpCapInfoExpiry:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 558
    const-string v1, ", mCapDiscCommonStack="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mCapDiscCommonStack:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 559
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public usePresence()Z
    .locals 2

    .line 399
    iget v0, p0, Lcom/sec/internal/ims/options/CapabilityConfig;->mDefaultDisc:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method
