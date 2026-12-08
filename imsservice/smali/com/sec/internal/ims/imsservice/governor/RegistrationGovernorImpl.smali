.class public Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;
.super Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
.source "RegistrationGovernorImpl.java"


# static fields
.field protected static final DEFAULT_RETRY_AFTER:I = 0x1

.field protected static final DELAY_RESTORE_SETTING_TIMER:I = 0x3e8

.field private static final LOG_TAG:Ljava/lang/String; = "RegiGvnImpl"

.field protected static final delayedStopPdn:I = 0x85

.field protected static final networkModeChangeTimeout:I = 0x31

.field protected static final retryEvent:I = 0x2


# instance fields
.field protected mContext:Landroid/content/Context;

.field protected mCurImpu:I

.field protected mCurPcscfIpIdx:I

.field protected mDiscardCurrentNetwork:Z

.field protected mFailureCounter:I

.field protected mHasPdnFailure:Z

.field protected mHasVoLteCall:Z

.field protected mIPsecAllow:Z

.field protected mIsPermanentPdnFailed:Z

.field protected mIsPermanentStopped:Z

.field protected mIsValid:Z

.field protected mIstempIpmeOff:Z

.field protected final mMno:Lcom/sec/internal/ims/util/Mno;

.field protected mMoveToNextPcscfAfterTimerB:Z

.field protected mNumOfPcscfIp:I

.field private mPackageDataClearedIntentReceiver:Landroid/content/BroadcastReceiver;

.field protected mPcscfIpList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

.field protected mPdnFailRetryTime:J

.field protected mPreAlarmMgr:Lcom/sec/internal/ims/util/PreciseAlarmManager;

.field protected mPse911Prohibited:Z

.field protected mRcsRegistration:Lcom/sec/internal/ims/imsservice/RcsRegistration;

.field protected mRegBaseTime:I

.field protected mRegMaxTime:I

.field protected mRegiAt:J

.field protected mRetryAfter:I

.field protected mRetryTimeout:Landroid/os/Message;

.field protected mSamsungMsgPackage:Ljava/lang/String;

.field protected mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

.field protected mTimEshtablishTimeout:Landroid/os/Message;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V
    .locals 4
    .param p1, "regMan"    # Lcom/sec/internal/ims/imsservice/IRegistrationManager;
    .param p2, "telephonyManager"    # Lcom/sec/internal/ims/util/os/ITelephonyManager;
    .param p3, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p4, "pdnController"    # Lcom/sec/internal/ims/imsservice/PdnController;
    .param p5, "context"    # Landroid/content/Context;

    .line 147
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;-><init>()V

    .line 95
    const/16 v0, 0x1e

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegBaseTime:I

    .line 96
    const/16 v0, 0x708

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegMaxTime:I

    .line 100
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mFailureCounter:I

    .line 110
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mIsPermanentStopped:Z

    .line 117
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mDiscardCurrentNetwork:Z

    .line 118
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mIsPermanentPdnFailed:Z

    .line 119
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mCurPcscfIpIdx:I

    .line 120
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mNumOfPcscfIp:I

    .line 121
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mCurImpu:I

    .line 122
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mPcscfIpList:Ljava/util/List;

    .line 123
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mIsValid:Z

    .line 124
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mIPsecAllow:Z

    .line 125
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mMoveToNextPcscfAfterTimerB:Z

    .line 126
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegiAt:J

    .line 128
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRetryAfter:I

    .line 129
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mHasVoLteCall:Z

    .line 130
    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mPreAlarmMgr:Lcom/sec/internal/ims/util/PreciseAlarmManager;

    .line 131
    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRetryTimeout:Landroid/os/Message;

    .line 132
    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTimEshtablishTimeout:Landroid/os/Message;

    .line 134
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mIstempIpmeOff:Z

    .line 135
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mPse911Prohibited:Z

    .line 136
    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mPdnFailRetryTime:J

    .line 137
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mHasPdnFailure:Z

    .line 139
    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    .line 142
    const-string v0, ""

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mSamsungMsgPackage:Ljava/lang/String;

    .line 148
    iput-object p5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mContext:Landroid/content/Context;

    .line 149
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    .line 150
    iput-object p4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    .line 151
    iput-object p3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 152
    invoke-virtual {p3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 153
    invoke-virtual {p3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getRegRetryBaseTime()I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegBaseTime:I

    .line 154
    invoke-virtual {p3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getRegRetryMaxTime()I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegMaxTime:I

    .line 155
    iput-object p2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    .line 156
    invoke-static {p5}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/PreciseAlarmManager;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mPreAlarmMgr:Lcom/sec/internal/ims/util/PreciseAlarmManager;

    .line 157
    invoke-direct {p0, p5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->getMsgAppPkgName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mSamsungMsgPackage:Ljava/lang/String;

    .line 159
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 160
    .local v0, "packageDataClearedIntentfilter":Landroid/content/IntentFilter;
    const-string v1, "android.intent.action.PACKAGE_DATA_CLEARED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 161
    const-string/jumbo v1, "package"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 162
    new-instance v1, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl$1;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl$1;-><init>(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;)V

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mPackageDataClearedIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 175
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mPackageDataClearedIntentReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 177
    return-void
.end method

.method private getGcfInitialRegistrationRat()Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1327
    const-string v0, ""

    .line 1328
    .local v0, "gcfRat":Ljava/lang/String;
    const-string v1, "content://com.sec.ims.settings/gcfinitrat"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 1329
    .local v1, "uri":Landroid/net/Uri;
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v3, v1

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1331
    .local v2, "cr":Landroid/database/Cursor;
    if-eqz v2, :cond_0

    .line 1332
    :try_start_1
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1333
    const-string/jumbo v3, "rat"

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v0, v3

    goto :goto_1

    .line 1329
    :catchall_0
    move-exception v3

    .end local v0    # "gcfRat":Ljava/lang/String;
    .end local v1    # "uri":Landroid/net/Uri;
    .end local v2    # "cr":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;
    :try_start_2
    throw v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1336
    .restart local v0    # "gcfRat":Ljava/lang/String;
    .restart local v1    # "uri":Landroid/net/Uri;
    .restart local v2    # "cr":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;
    :catchall_1
    move-exception v4

    :try_start_3
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v5

    :try_start_4
    invoke-virtual {v3, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "gcfRat":Ljava/lang/String;
    .end local v1    # "uri":Landroid/net/Uri;
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;
    :goto_0
    throw v4

    .restart local v0    # "gcfRat":Ljava/lang/String;
    .restart local v1    # "uri":Landroid/net/Uri;
    .restart local p0    # "this":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;
    :cond_0
    :goto_1
    if-eqz v2, :cond_1

    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 1338
    .end local v2    # "cr":Landroid/database/Cursor;
    :cond_1
    goto :goto_2

    .line 1336
    :catch_0
    move-exception v2

    .line 1337
    .local v2, "e":Ljava/lang/Exception;
    const-string v3, "RegiGvnImpl"

    const-string v4, "failed to get getGcfInitialRegistrationRat"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1339
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_2
    const-string v2, ","

    invoke-static {v0, v2}, Landroid/text/TextUtils;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    return-object v2
.end method

.method private getMsgAppPkgName(Landroid/content/Context;)Ljava/lang/String;
    .locals 4
    .param p1, "context"    # Landroid/content/Context;

    .line 184
    const-string v0, "RegiGvnImpl"

    const-string v1, "getMsgAppPkgName"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    const-string v0, "com.android.mms"

    .line 187
    .local v0, "originalPackageName":Ljava/lang/String;
    invoke-static {}, Lcom/samsung/android/feature/SemFloatingFeature;->getInstance()Lcom/samsung/android/feature/SemFloatingFeature;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SecFloatingFeatures;->CONFIG_PACKAGE_NAME:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Lcom/samsung/android/feature/SemFloatingFeature;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 189
    .local v1, "packageName":Ljava/lang/String;
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 190
    return-object v0

    .line 197
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 198
    .local v2, "packageManager":Landroid/content/pm/PackageManager;
    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 201
    nop

    .end local v2    # "packageManager":Landroid/content/pm/PackageManager;
    goto :goto_0

    .line 199
    :catch_0
    move-exception v2

    .line 200
    .local v2, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    move-object v1, v0

    .line 202
    .end local v2    # "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    :goto_0
    return-object v1
.end method


# virtual methods
.method public addDelay(I)V
    .locals 4
    .param p1, "delay"    # I

    .line 1149
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    int-to-long v2, p1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegiAt:J

    .line 1150
    return-void
.end method

.method public allowRoaming()Z
    .locals 2

    .line 980
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 981
    const-string v0, "RegiGvnImpl"

    const-string v1, "allowRoaming: Emergency profile. Return true."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 982
    const/4 v0, 0x1

    return v0

    .line 984
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->isAllowedOnRoaming()Z

    move-result v0

    return v0
.end method

.method protected applyMpsSettings(Ljava/util/Set;I)Ljava/util/Set;
    .locals 22
    .param p2, "network"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;I)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1220
    .local p1, "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    if-nez v1, :cond_0

    .line 1221
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    return-object v3

    .line 1224
    :cond_0
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    .line 1225
    .local v3, "phoneId":I
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v4, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getSimManager(I)Lcom/sec/internal/ims/imsservice/ISimManager;

    move-result-object v4

    .line 1226
    .local v4, "sm":Lcom/sec/internal/ims/imsservice/ISimManager;
    const-string v5, "RegiGvnImpl"

    if-nez v4, :cond_1

    .line 1227
    const-string v6, "applyMpsSettings: sm is null!! retrun empty set"

    invoke-static {v5, v3, v6}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 1228
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    return-object v5

    .line 1231
    :cond_1
    invoke-interface {v4}, Lcom/sec/internal/ims/imsservice/ISimManager;->isLabSimCard()Z

    move-result v6

    .line 1232
    .local v6, "isLabSimCard":Z
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/ims/settings/ImsProfile;->getSimMobility()Z

    move-result v7

    .line 1234
    .local v7, "isSimMoblity":Z
    const/4 v8, 0x0

    .line 1235
    .local v8, "isEnableVoLTE":Z
    const/4 v9, 0x0

    .line 1236
    .local v9, "isEnableVoWIFI":Z
    const/4 v10, 0x0

    .line 1237
    .local v10, "isEnableSMSIp":Z
    const/4 v11, 0x0

    .line 1239
    .local v11, "isEnableViLTE":Z
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->get()Ljava/lang/String;

    move-result-object v12

    const-string v13, "GCF"

    invoke-virtual {v13, v12}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_8

    if-nez v6, :cond_8

    if-nez v7, :cond_8

    iget-object v12, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1242
    invoke-virtual {v12}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v12

    invoke-virtual {v12}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v12

    const/16 v13, 0xb

    if-ne v12, v13, :cond_7

    .line 1244
    invoke-static {v3}, Lcom/sec/internal/ims/util/CscParser;->hasImsSetting(I)Z

    move-result v12

    const-string v13, "mmtel"

    const-string/jumbo v14, "smsip"

    const-string v15, "mmtel-video"

    if-nez v12, :cond_2

    .line 1246
    const-string v5, "No ImsSettings."

    invoke-virtual {v0, v1, v13, v5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    .line 1247
    .end local p1    # "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v1, "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-virtual {v0, v1, v15, v5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    .line 1248
    invoke-virtual {v0, v1, v14, v5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    .line 1250
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v12, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_MPS_DISABLED:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v12}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v12

    invoke-virtual {v5, v12}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 1251
    return-object v1

    .line 1254
    .end local v1    # "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local p1    # "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_2
    invoke-interface {v4}, Lcom/sec/internal/ims/imsservice/ISimManager;->getMnoInfo()Landroid/content/ContentValues;

    move-result-object v12

    .line 1255
    .local v12, "cscImsSettings":Landroid/content/ContentValues;
    move-object/from16 v16, v4

    .end local v4    # "sm":Lcom/sec/internal/ims/imsservice/ISimManager;
    .local v16, "sm":Lcom/sec/internal/ims/imsservice/ISimManager;
    const-string v4, "CscImsSettings"

    invoke-virtual {v12, v4}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    .line 1257
    .local v4, "cscImsSettingType":Ljava/lang/Integer;
    move/from16 v17, v6

    .end local v6    # "isLabSimCard":Z
    .local v17, "isLabSimCard":Z
    const/4 v6, 0x0

    if-nez v4, :cond_3

    .line 1258
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 1261
    :cond_3
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v18, v7

    .end local v7    # "isSimMoblity":Z
    .local v18, "isSimMoblity":Z
    const-string v7, "cscImsSettingType : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v3, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1263
    const-string v5, "EnableVoLTE"

    .line 1264
    .local v5, "enableVolte":Ljava/lang/String;
    const-string v6, "EnableVoiceoverWIFI"

    .line 1265
    .local v6, "enableVowifi":Ljava/lang/String;
    const-string v7, "EnableSMSoverIP"

    .line 1266
    .local v7, "enableSmsip":Ljava/lang/String;
    move/from16 v19, v3

    .end local v3    # "phoneId":I
    .local v19, "phoneId":I
    const-string v3, "EnableVideocall"

    .line 1268
    .local v3, "enableVilte":Ljava/lang/String;
    move-object/from16 v20, v4

    const/4 v4, 0x0

    .end local v4    # "cscImsSettingType":Ljava/lang/Integer;
    .local v20, "cscImsSettingType":Ljava/lang/Integer;
    invoke-static {v12, v5, v4}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v8

    .line 1269
    invoke-static {v12, v6, v4}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v9

    .line 1270
    invoke-static {v12, v7, v4}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v10

    .line 1271
    invoke-static {v12, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v11

    .line 1273
    const/16 v4, 0x12

    if-nez v8, :cond_4

    if-eq v2, v4, :cond_4

    .line 1275
    const-string v4, "VoLTE MPS false"

    invoke-virtual {v0, v1, v13, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    .line 1277
    .end local p1    # "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v1    # "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-virtual {v0, v1, v15, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    .line 1279
    invoke-virtual {v0, v1, v14, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    .line 1281
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v21, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_MPS_DISABLED:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    move-object/from16 p1, v1

    .end local v1    # "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local p1    # "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-virtual/range {v21 .. v21}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v1

    invoke-virtual {v4, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    move-object/from16 v1, p1

    .line 1283
    .end local p1    # "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v1    # "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_4
    if-nez v9, :cond_5

    const/16 v4, 0x12

    if-ne v2, v4, :cond_5

    .line 1285
    const-string v4, "Vowifi MPS false"

    invoke-virtual {v0, v1, v13, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    .line 1287
    invoke-virtual {v0, v1, v15, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    .line 1289
    invoke-virtual {v0, v1, v14, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    .line 1291
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v13, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_MPS_DISABLED:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v13}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v13

    invoke-virtual {v4, v13}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 1293
    :cond_5
    if-nez v10, :cond_6

    .line 1294
    const-string v4, "SMSIP MPS false"

    invoke-virtual {v0, v1, v14, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    .line 1297
    :cond_6
    if-nez v11, :cond_9

    .line 1298
    const-string v4, "Enable ViLTE MPS false"

    invoke-virtual {v0, v1, v15, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    goto :goto_0

    .line 1242
    .end local v1    # "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v5    # "enableVolte":Ljava/lang/String;
    .end local v12    # "cscImsSettings":Landroid/content/ContentValues;
    .end local v16    # "sm":Lcom/sec/internal/ims/imsservice/ISimManager;
    .end local v17    # "isLabSimCard":Z
    .end local v18    # "isSimMoblity":Z
    .end local v19    # "phoneId":I
    .end local v20    # "cscImsSettingType":Ljava/lang/Integer;
    .local v3, "phoneId":I
    .local v4, "sm":Lcom/sec/internal/ims/imsservice/ISimManager;
    .local v6, "isLabSimCard":Z
    .local v7, "isSimMoblity":Z
    .restart local p1    # "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_7
    move/from16 v19, v3

    move-object/from16 v16, v4

    move/from16 v17, v6

    move/from16 v18, v7

    .end local v3    # "phoneId":I
    .end local v4    # "sm":Lcom/sec/internal/ims/imsservice/ISimManager;
    .end local v6    # "isLabSimCard":Z
    .end local v7    # "isSimMoblity":Z
    .restart local v16    # "sm":Lcom/sec/internal/ims/imsservice/ISimManager;
    .restart local v17    # "isLabSimCard":Z
    .restart local v18    # "isSimMoblity":Z
    .restart local v19    # "phoneId":I
    goto :goto_0

    .line 1239
    .end local v16    # "sm":Lcom/sec/internal/ims/imsservice/ISimManager;
    .end local v17    # "isLabSimCard":Z
    .end local v18    # "isSimMoblity":Z
    .end local v19    # "phoneId":I
    .restart local v3    # "phoneId":I
    .restart local v4    # "sm":Lcom/sec/internal/ims/imsservice/ISimManager;
    .restart local v6    # "isLabSimCard":Z
    .restart local v7    # "isSimMoblity":Z
    :cond_8
    move/from16 v19, v3

    move-object/from16 v16, v4

    move/from16 v17, v6

    move/from16 v18, v7

    .line 1303
    .end local v3    # "phoneId":I
    .end local v4    # "sm":Lcom/sec/internal/ims/imsservice/ISimManager;
    .end local v6    # "isLabSimCard":Z
    .end local v7    # "isSimMoblity":Z
    .end local p1    # "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v1    # "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v16    # "sm":Lcom/sec/internal/ims/imsservice/ISimManager;
    .restart local v17    # "isLabSimCard":Z
    .restart local v18    # "isSimMoblity":Z
    .restart local v19    # "phoneId":I
    :cond_9
    :goto_0
    return-object v1
.end method

.method protected applyVoPsPolicy(Ljava/util/Set;)Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 539
    .local p1, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    if-nez p1, :cond_0

    .line 540
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    return-object v0

    .line 543
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v0

    iget-object v0, v0, Lcom/sec/internal/ims/net/NetworkEvent;->voiceOverPs:Lcom/sec/internal/ims/util/VoPsIndication;

    sget-object v1, Lcom/sec/internal/ims/util/VoPsIndication;->NOT_SUPPORTED:Lcom/sec/internal/ims/util/VoPsIndication;

    if-ne v0, v1, :cond_1

    .line 544
    const-string v0, "RegiGvnImpl"

    const-string v1, "by VoPS policy: remove all service"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 545
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    return-object v0

    .line 548
    :cond_1
    return-object p1
.end method

.method public checkAcsPcscfListChange()V
    .locals 0

    .line 1211
    return-void
.end method

.method public checkProfileUpdateFromDM(Z)V
    .locals 0
    .param p1, "force"    # Z

    .line 387
    return-void
.end method

.method public checkValidPcscfIp(Lcom/sec/internal/ims/imsservice/RegisterTask;Ljava/util/List;)Ljava/util/List;
    .locals 6
    .param p1, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/imsservice/RegisterTask;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 559
    .local p2, "pcscfs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 560
    .local v0, "validPcscfIp":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getLinkProperties(Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    move-result-object v1

    .line 562
    .local v1, "lp":Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;
    if-eqz p2, :cond_6

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6

    if-nez v1, :cond_0

    goto :goto_2

    .line 566
    :cond_0
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->hasGlobalIPv6Address()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->hasIPv6DefaultRoute()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 568
    :cond_1
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 569
    .local v3, "pcscf":Ljava/lang/String;
    invoke-static {v3}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv6Address(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 570
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 572
    .end local v3    # "pcscf":Ljava/lang/String;
    :cond_2
    goto :goto_0

    .line 575
    :cond_3
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const-string v3, "RegiGvnImpl"

    if-eqz v2, :cond_5

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->hasIPv4Address()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 576
    const-string v2, "ipv4"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 578
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 579
    .local v4, "pcscf":Ljava/lang/String;
    invoke-static {v4}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv4Address(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 580
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 582
    .end local v4    # "pcscf":Ljava/lang/String;
    :cond_4
    goto :goto_1

    .line 584
    :cond_5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ValidPcscfIp: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 585
    return-object v0

    .line 563
    :cond_6
    :goto_2
    return-object v0
.end method

.method public filterService(Ljava/util/Set;I)Ljava/util/Set;
    .locals 16
    .param p2, "network"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;I)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 443
    .local p1, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    move-object/from16 v0, p0

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 444
    .local v1, "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v2, Ljava/util/HashSet;

    move-object/from16 v3, p1

    invoke-direct {v2, v3}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 445
    .local v2, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    .line 446
    .local v4, "phoneId":I
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mContext:Landroid/content/Context;

    const-string v6, "ims"

    invoke-static {v5, v6, v4}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-ne v5, v7, :cond_0

    move v5, v7

    goto :goto_0

    :cond_0
    move v5, v6

    .line 448
    .local v5, "isImsEnabled":Z
    :goto_0
    iget-object v8, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mContext:Landroid/content/Context;

    const-string/jumbo v9, "volte"

    invoke-static {v8, v9, v4}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v8

    if-ne v8, v7, :cond_1

    move v8, v7

    goto :goto_1

    :cond_1
    move v8, v6

    .line 451
    .local v8, "isVoLteEnabled":Z
    :goto_1
    iget-object v9, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mContext:Landroid/content/Context;

    const-string v10, "defaultmsgappinuse"

    invoke-static {v9, v10, v4}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v9

    if-ne v9, v7, :cond_2

    move v9, v7

    goto :goto_2

    :cond_2
    move v9, v6

    .line 454
    .local v9, "isDefaultMsgAppInUsed":Z
    :goto_2
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v10

    const-string v11, "RegiGvnImpl"

    if-eqz v10, :cond_3

    iget-object v10, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v12, Lcom/sec/internal/ims/util/Mno;->GCF:Lcom/sec/internal/ims/util/Mno;

    if-ne v10, v12, :cond_3

    .line 455
    const-string/jumbo v10, "persist.sys.ims_test_mode"

    invoke-static {v10, v6}, Landroid/os/SemSystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v10

    if-ne v10, v7, :cond_3

    .line 456
    const-string v6, "by GCF(VZW) IMS_TEST_MODE_PROP - remove all service"

    invoke-static {v11, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 457
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    return-object v6

    .line 461
    :cond_3
    if-nez v5, :cond_4

    .line 462
    const-string v6, "filterEnabledCoreService: IMS is disabled."

    invoke-static {v11, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 463
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v7, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->MASTER_SWITCHES_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v7

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 464
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    return-object v6

    .line 467
    :cond_4
    const-string v10, "DM disabled : "

    if-eqz v8, :cond_8

    .line 468
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getVoLteServiceList()[Ljava/lang/String;

    move-result-object v12

    array-length v13, v12

    move v14, v6

    :goto_3
    if-ge v14, v13, :cond_8

    aget-object v15, v12, v14

    .line 469
    .local v15, "service":Ljava/lang/String;
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mContext:Landroid/content/Context;

    invoke-static {v6, v15, v4}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v6

    const-string v3, "mmtel"

    if-ne v6, v7, :cond_6

    .line 470
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mContext:Landroid/content/Context;

    invoke-static {v6, v15, v7, v4}, Lcom/sec/internal/ims/config/DmConfigHelper;->readSwitch(Landroid/content/Context;Ljava/lang/String;ZI)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 471
    invoke-interface {v1, v15}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 473
    :cond_5
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v11, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 475
    invoke-virtual {v15, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 476
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v6, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_DM_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v6

    invoke-virtual {v3, v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    goto :goto_4

    .line 480
    :cond_6
    invoke-virtual {v15, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 481
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v6, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_IMS_SWITCH_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v6

    invoke-virtual {v3, v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 468
    .end local v15    # "service":Ljava/lang/String;
    :cond_7
    :goto_4
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v3, p1

    const/4 v6, 0x0

    goto :goto_3

    .line 487
    :cond_8
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getConfigModule()Lcom/sec/internal/ims/config/ConfigModule;

    move-result-object v3

    .line 488
    .local v3, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/config/ConfigModule;->isValidAcsVersion(I)Z

    move-result v6

    if-eqz v6, :cond_b

    .line 489
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v6

    array-length v12, v6

    const/4 v13, 0x0

    :goto_5
    if-ge v13, v12, :cond_b

    aget-object v14, v6, v13

    .line 490
    .local v14, "service":Ljava/lang/String;
    iget-object v15, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mContext:Landroid/content/Context;

    invoke-static {v15, v14, v4}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v15

    if-ne v15, v7, :cond_a

    .line 491
    iget-object v15, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mContext:Landroid/content/Context;

    invoke-static {v15, v14, v7, v4}, Lcom/sec/internal/ims/config/DmConfigHelper;->readSwitch(Landroid/content/Context;Ljava/lang/String;ZI)Z

    move-result v15

    if-eqz v15, :cond_9

    .line 492
    invoke-interface {v1, v14}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 494
    :cond_9
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-static {v11, v15}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 489
    .end local v14    # "service":Ljava/lang/String;
    :cond_a
    :goto_6
    add-int/lit8 v13, v13, 0x1

    goto :goto_5

    .line 500
    :cond_b
    const/16 v6, 0xd

    move/from16 v7, p2

    if-ne v7, v6, :cond_c

    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 501
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v6

    const/16 v10, 0xb

    if-ne v6, v10, :cond_c

    .line 502
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->applyVoPsPolicy(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    .line 503
    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_c

    .line 504
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v10, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->VOPS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v10

    invoke-virtual {v6, v10}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 505
    return-object v1

    .line 509
    :cond_c
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->isVideoCallEnabled()Z

    move-result v6

    const-string v10, "mmtel-video"

    if-nez v6, :cond_d

    .line 510
    const-string v6, "Videocall disabled."

    invoke-virtual {v0, v2, v10, v6}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    .line 514
    :cond_d
    invoke-static {v4}, Lcom/sec/internal/ims/util/OmcCode;->isOutsideOmcCode(I)Z

    move-result v6

    if-eqz v6, :cond_e

    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    if-nez v6, :cond_e

    .line 515
    const-string v6, "Temp SIM swapped."

    invoke-virtual {v0, v2, v10, v6}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    .line 519
    :cond_e
    if-nez v9, :cond_10

    .line 520
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v6

    const-string v10, "DefaultAppInUse is false"

    if-eqz v6, :cond_f

    .line 521
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v6

    array-length v11, v6

    move-object v12, v2

    const/4 v2, 0x0

    .end local v2    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v12, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :goto_7
    if-ge v2, v11, :cond_11

    aget-object v13, v6, v2

    .line 522
    .local v13, "service":Ljava/lang/String;
    invoke-virtual {v0, v12, v13, v10}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v12

    .line 521
    .end local v13    # "service":Ljava/lang/String;
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 525
    .end local v12    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v2    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_f
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getChatServiceList()[Ljava/lang/String;

    move-result-object v6

    array-length v11, v6

    move-object v12, v2

    const/4 v2, 0x0

    .end local v2    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v12    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :goto_8
    if-ge v2, v11, :cond_11

    aget-object v13, v6, v2

    .line 526
    .restart local v13    # "service":Ljava/lang/String;
    invoke-virtual {v0, v12, v13, v10}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v12

    .line 525
    .end local v13    # "service":Ljava/lang/String;
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 519
    .end local v12    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v2    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_10
    move-object v12, v2

    .line 531
    .end local v2    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v12    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_11
    invoke-interface {v12}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_12

    .line 532
    invoke-interface {v12, v1}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 535
    :cond_12
    return-object v12
.end method

.method public finishOmadmProvisioningUpdate()V
    .locals 0

    .line 941
    return-void
.end method

.method public getCurrentPcscfIp()Ljava/lang/String;
    .locals 4

    .line 652
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mPcscfIpList:Ljava/util/List;

    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->isNullOrEmpty(Ljava/util/Collection;)Z

    move-result v0

    const-string v1, "RegiGvnImpl"

    if-eqz v0, :cond_0

    .line 653
    const-string v0, "getNextPcscf: empty P-CSCF list."

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 654
    const-string v0, ""

    return-object v0

    .line 657
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mPcscfIpList:Ljava/util/List;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mCurPcscfIpIdx:I

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    rem-int/2addr v2, v3

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 658
    .local v0, "curPcscf":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getCurrentPcscfIp: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 659
    return-object v0
.end method

.method public getFailureCount()I
    .locals 1

    .line 718
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mFailureCounter:I

    return v0
.end method

.method public getFailureType()I
    .locals 2

    .line 414
    const/16 v0, 0x10

    .line 415
    .local v0, "ret":I
    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mDiscardCurrentNetwork:Z

    if-eqz v1, :cond_0

    .line 416
    const/16 v0, 0x20

    goto :goto_0

    .line 417
    :cond_0
    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mIsPermanentStopped:Z

    if-eqz v1, :cond_1

    .line 418
    const/16 v0, 0x21

    .line 420
    :cond_1
    :goto_0
    return v0
.end method

.method public getMatchedPdnFailReason([Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p1, "pdnFailReasonList"    # [Ljava/lang/String;
    .param p2, "failReasonByNetwork"    # Ljava/lang/String;

    .line 1389
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getMatchedPdnFailReason :"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1390
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    const-string v2, ""

    if-ge v1, v0, :cond_2

    aget-object v3, p1, v1

    .line 1391
    .local v3, "failReason":Ljava/lang/String;
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 1392
    const-string v4, "\""

    invoke-virtual {v3, v4, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    .line 1394
    :cond_0
    invoke-virtual {v3, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1395
    return-object v3

    .line 1390
    .end local v3    # "failReason":Ljava/lang/String;
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1399
    :cond_2
    return-object v2
.end method

.method public getNextImpuType()I
    .locals 1

    .line 713
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mCurImpu:I

    return v0
.end method

.method public getNextRetryMillis()J
    .locals 4

    .line 703
    iget-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegiAt:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 705
    .local v0, "millis":J
    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mIsPermanentStopped:Z

    if-nez v2, :cond_1

    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mIsPermanentPdnFailed:Z

    if-eqz v2, :cond_0

    goto :goto_0

    .line 708
    :cond_0
    return-wide v0

    .line 706
    :cond_1
    :goto_0
    const-wide/16 v2, -0x1

    return-wide v2
.end method

.method public getPcoType()Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;
    .locals 1

    .line 1114
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mPcoType:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    return-object v0
.end method

.method public getPcscfOrdinal()I
    .locals 1

    .line 1154
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mCurPcscfIpIdx:I

    return v0
.end method

.method public getPdnFailureReasons()[Ljava/lang/String;
    .locals 4

    .line 1365
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1366
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/String;

    const-string/jumbo v3, "pdn_fail_reason_list"

    invoke-static {v0, v1, v3, v2}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getStringArray(Landroid/content/Context;ILjava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1368
    .local v0, "reasons":[Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getPdnFailureReasons : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "RegiGvnImpl"

    invoke-static {v2, v1}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1369
    return-object v0
.end method

.method public getRegisterTask()Lcom/sec/internal/ims/imsservice/RegisterTask;
    .locals 1

    .line 1159
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    return-object v0
.end method

.method public getRetryAter()I
    .locals 1

    .line 1037
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRetryAfter:I

    return v0
.end method

.method public getRetryTimeOnPdnFail()J
    .locals 2

    .line 1196
    iget-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mPdnFailRetryTime:J

    return-wide v0
.end method

.method public getSubscribeForbiddenCounter()I
    .locals 1

    .line 1139
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mSubscribeForbiddenCounter:I

    return v0
.end method

.method public getThrottleState()Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;
    .locals 5

    .line 401
    sget-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;->IDLE:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;

    .line 402
    .local v0, "state":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;
    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mIsPermanentStopped:Z

    if-eqz v1, :cond_0

    .line 403
    sget-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;->PERMANENTLY_STOPPED:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;

    goto :goto_0

    .line 404
    :cond_0
    iget-wide v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegiAt:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    cmp-long v1, v1, v3

    if-lez v1, :cond_1

    .line 405
    sget-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;->TEMPORARY_THROTTLED:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;

    .line 408
    :cond_1
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getThrottleState: ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "RegiGvnImpl"

    invoke-static {v2, v1}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 409
    return-object v0
.end method

.method protected getVoiceTechType()I
    .locals 3

    .line 949
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 950
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    .line 949
    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getVoiceCallType(Landroid/content/Context;II)I

    move-result v0

    .line 951
    .local v0, "voiceType":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getVoiceTechType: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 952
    if-nez v0, :cond_0

    const-string v2, "VOLTE"

    goto :goto_0

    :cond_0
    const-string v2, "CS"

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 951
    const-string v2, "RegiGvnImpl"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 953
    return v0
.end method

.method protected getVoiceTechType(I)I
    .locals 3
    .param p1, "phoneId"    # I

    .line 957
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mContext:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-static {v0, v1, p1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getVoiceCallType(Landroid/content/Context;II)I

    move-result v0

    .line 959
    .local v0, "voiceType":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getVoiceTechType: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 960
    if-nez v0, :cond_0

    const-string v2, "VOLTE"

    goto :goto_0

    :cond_0
    const-string v2, "CS"

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 959
    const-string v2, "RegiGvnImpl"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 961
    return v0
.end method

.method public getWFCSubscribeForbiddenCounter()I
    .locals 1

    .line 1144
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mWFCSubscribeForbiddenCounter:I

    return v0
.end method

.method protected getWaitTime()I
    .locals 5

    .line 693
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegBaseTime:I

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mFailureCounter:I

    add-int/lit8 v1, v1, -0x1

    int-to-double v1, v1

    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    double-to-int v1, v1

    mul-int/2addr v0, v1

    .line 695
    .local v0, "waitTime":I
    if-gez v0, :cond_0

    .line 696
    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegMaxTime:I

    return v1

    .line 698
    :cond_0
    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegMaxTime:I

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v1

    return v1
.end method

.method public hasPdnFailure()Z
    .locals 1

    .line 1410
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mHasPdnFailure:Z

    return v0
.end method

.method public hasValidPcscfIpList()Z
    .locals 1

    .line 664
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mIsValid:Z

    return v0
.end method

.method public increasePcscfIdx()V
    .locals 3

    .line 1315
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mNumOfPcscfIp:I

    if-lez v0, :cond_0

    .line 1316
    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mCurPcscfIpIdx:I

    add-int/lit8 v1, v1, 0x1

    rem-int/2addr v1, v0

    iput v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mCurPcscfIpIdx:I

    .line 1319
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "increasePcscfIdx: now ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mCurPcscfIpIdx:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "RegiGvnImpl"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 1320
    return-void
.end method

.method public isAcsParamChanged(I)Z
    .locals 9
    .param p1, "phoneId"    # I

    .line 1344
    const-string v0, "UserPwd"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 1348
    .local v0, "stringParams":[Ljava/lang/String;
    const/4 v1, 0x0

    .line 1349
    .local v1, "isChanged":Z
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v0, v3

    .line 1350
    .local v4, "param":Ljava/lang/String;
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRcsRegistration:Lcom/sec/internal/ims/imsservice/RcsRegistration;

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/imsservice/RcsRegistration;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1351
    .local v5, "paramFromRcsRegi":Ljava/lang/String;
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mContext:Landroid/content/Context;

    invoke-static {v4, p1}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v7

    const-string v8, ""

    invoke-static {v6, v7, v8}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readStringParam(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1353
    .local v6, "paramFromAcsDB":Ljava/lang/String;
    invoke-static {v5, v6}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_0

    .line 1354
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "needDeRegiByAcsParamChanged: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1355
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "] -> ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1354
    const-string v3, "RegiGvnImpl"

    invoke-static {v3, p1, v2}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 1356
    const/4 v1, 0x1

    .line 1357
    goto :goto_1

    .line 1349
    .end local v4    # "param":Ljava/lang/String;
    .end local v5    # "paramFromRcsRegi":Ljava/lang/String;
    .end local v6    # "paramFromAcsDB":Ljava/lang/String;
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1360
    :cond_1
    :goto_1
    return v1
.end method

.method public isDelayedDeregisterTimerRunning()Z
    .locals 1

    .line 1046
    const/4 v0, 0x0

    return v0
.end method

.method public isDeregisterOnLocationUpdate()Z
    .locals 1

    .line 326
    const/4 v0, 0x0

    return v0
.end method

.method public isEcEnabled(I)Z
    .locals 2
    .param p1, "phoneId"    # I

    .line 1200
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "postCallAuth"

    invoke-static {v1, p1}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readBoolParam(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mContext:Landroid/content/Context;

    .line 1201
    const-string/jumbo v1, "sharedSketchAuth"

    invoke-static {v1, p1}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readBoolParam(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mContext:Landroid/content/Context;

    .line 1202
    const-string/jumbo v1, "sharedMapAuth"

    invoke-static {v1, p1}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readBoolParam(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 1200
    :goto_1
    return v0
.end method

.method public isExistRetryTimer()Z
    .locals 1

    .line 811
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRetryTimeout:Landroid/os/Message;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isIPSecAllow()Z
    .locals 1

    .line 723
    const/4 v0, 0x1

    return v0
.end method

.method public isLocationInfoLoaded(I)Z
    .locals 4
    .param p1, "rat"    # I

    .line 996
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    const/4 v2, 0x1

    if-eq v0, v1, :cond_4

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_4

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 997
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getSupportedGeolocationPhase()I

    move-result v0

    if-eqz v0, :cond_4

    const/16 v0, 0x12

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 1003
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getGeolocationController()Lcom/sec/internal/ims/imsservice/GeolocationController;

    move-result-object v0

    .line 1004
    .local v0, "geolocationCon":Lcom/sec/internal/ims/imsservice/GeolocationController;
    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 1006
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/GeolocationController;->isLocationServiceEnabled()Z

    move-result v3

    if-nez v3, :cond_1

    .line 1007
    const-string v2, "RegiGvnImpl"

    const-string v3, "locationService is disabled"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1008
    return v1

    .line 1011
    :cond_1
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/imsservice/GeolocationController;->isCountryCodeLoaded(I)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1012
    return v2

    .line 1014
    :cond_2
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->startGeolocationUpdate(IZ)Z

    .line 1018
    :cond_3
    return v1

    .line 999
    .end local v0    # "geolocationCon":Lcom/sec/internal/ims/imsservice/GeolocationController;
    :cond_4
    :goto_0
    return v2
.end method

.method public isMatchedPdnFailReason([Ljava/lang/String;Ljava/lang/String;)Z
    .locals 6
    .param p1, "pdnFailureReasons"    # [Ljava/lang/String;
    .param p2, "failReasonByNetwork"    # Ljava/lang/String;

    .line 1374
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_2

    aget-object v3, p1, v2

    .line 1375
    .local v3, "failReason":Ljava/lang/String;
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 1376
    const-string v4, "\""

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    .line 1378
    :cond_0
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1379
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "match with "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1380
    const/4 v0, 0x1

    return v0

    .line 1374
    .end local v3    # "failReason":Ljava/lang/String;
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1384
    :cond_2
    return v1
.end method

.method public isNeedDelayedDeregister()Z
    .locals 1

    .line 1182
    const/4 v0, 0x0

    return v0
.end method

.method public isNoNextPcscf()Z
    .locals 4

    .line 1308
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mCurPcscfIpIdx:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iget v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mNumOfPcscfIp:I

    if-lt v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    move v0, v1

    .line 1309
    .local v0, "ret":Z
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isNoNextPcscf = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "RegiGvnImpl"

    invoke-static {v3, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 1310
    return v0
.end method

.method public isOmadmConfigAvailable()Z
    .locals 1

    .line 1023
    const/4 v0, 0x1

    return v0
.end method

.method public isPse911Prohibited()Z
    .locals 1

    .line 914
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mPse911Prohibited:Z

    return v0
.end method

.method public isReadyToRegister(I)Z
    .locals 8
    .param p1, "rat"    # I

    .line 816
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 817
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v0, v2, :cond_0

    .line 818
    return v1

    .line 821
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    const/4 v3, 0x0

    const-string v4, "RegiGvnImpl"

    if-ne v0, v2, :cond_1

    .line 822
    const-string v0, "isReadyToRegister: Task State is REGISTERING"

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 823
    return v3

    .line 824
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-boolean v0, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mIsUpdateRegistering:Z

    if-eqz v0, :cond_2

    .line 825
    const-string v0, "isReadyToRegister: Task State is UpdateRegistering"

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 826
    return v3

    .line 829
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getPdn()Ljava/lang/String;

    move-result-object v0

    const-string v2, "ims"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 830
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    invoke-interface {v0, v5}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getTelephonyCallStatus(I)I

    move-result v0

    if-eqz v0, :cond_3

    .line 831
    const-string v0, "isReadyToRegister: call state is not idle"

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 832
    return v3

    .line 835
    :cond_3
    const/16 v0, 0x12

    if-eq p1, v0, :cond_4

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 836
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v6

    invoke-static {v6}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v6

    invoke-interface {v5, v6}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isNetworkRoaming(I)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 837
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->allowRoaming()Z

    move-result v5

    if-nez v5, :cond_4

    .line 838
    const-string v0, "isReadyToRegister: roaming is not allowed."

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 839
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->ROAMING_NOT_SUPPORTED:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 840
    return v3

    .line 844
    :cond_4
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/ims/settings/ImsProfile;->isSamsungMdmnEnabled()Z

    move-result v5

    if-eqz v5, :cond_5

    return v1

    .line 846
    :cond_5
    if-eq p1, v0, :cond_6

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 847
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->getVoiceTechType(I)I

    move-result v0

    if-eqz v0, :cond_6

    .line 848
    const-string v0, "isReadyToRegister: volte disabled"

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 849
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->USER_SETTINGS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 850
    return v3

    .line 853
    :cond_6
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    const/16 v5, 0x31

    invoke-interface {v0, v5}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 854
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getPdn()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 855
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v5, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v0, v5, :cond_7

    .line 856
    const-string v0, "isReadyToRegister: networkModeChangeTimer Running."

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 857
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->ONGOING_NW_MODE_CHANGE:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 858
    return v3

    .line 861
    :cond_7
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    const/16 v5, 0x85

    invoke-interface {v0, v5}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 862
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getPdn()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 863
    const-string/jumbo v0, "stopPdn would be called soon. Skip IMS registration"

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 864
    return v3

    .line 867
    :cond_8
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 868
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v0

    const/16 v2, 0xb

    if-ne v0, v2, :cond_c

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 869
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v0, v2, :cond_c

    .line 870
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->getGcfInitialRegistrationRat()Ljava/util/List;

    move-result-object v0

    .line 871
    .local v0, "gcfIntialRegistrationRat":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "gcfIntialRegistrationRat = "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 873
    const/4 v2, 0x0

    .line 875
    .local v2, "mathRat":Z
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 876
    .local v6, "initialRat":Ljava/lang/String;
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    invoke-static {v6}, Lcom/sec/ims/settings/ImsProfile;->getNetworkType(Ljava/lang/String;)I

    move-result v7

    if-ne v7, p1, :cond_9

    .line 877
    const/4 v2, 0x1

    .line 878
    goto :goto_1

    .line 880
    .end local v6    # "initialRat":Ljava/lang/String;
    :cond_9
    goto :goto_0

    .line 882
    :cond_a
    :goto_1
    if-eqz v2, :cond_b

    .line 883
    const-string v3, "GCF, Initial Rat condition is matched"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 885
    :cond_b
    const-string v1, "GCF, Initial Rat condition is not matched"

    invoke-static {v4, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 886
    return v3

    .line 889
    .end local v0    # "gcfIntialRegistrationRat":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v2    # "mathRat":Z
    :cond_c
    :goto_2
    return v1
.end method

.method public isSrvccCase()Z
    .locals 1

    .line 1176
    const/4 v0, 0x0

    return v0
.end method

.method public isThrottled()Z
    .locals 2

    .line 396
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->getThrottleState()Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;->IDLE:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected isVideoCallEnabled()Z
    .locals 3

    .line 965
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 966
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    .line 965
    const/4 v2, -0x1

    invoke-static {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getVideoCallType(Landroid/content/Context;II)I

    move-result v0

    .line 967
    .local v0, "videoCallType":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isVideoCallEnabled: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 968
    if-nez v0, :cond_0

    const-string v2, "Enable"

    goto :goto_0

    :cond_0
    const-string v2, "Disable"

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 967
    const-string v2, "RegiGvnImpl"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 969
    if-nez v0, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    return v1
.end method

.method public isWiFiSettingOn()Z
    .locals 4

    .line 1163
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    .line 1164
    .local v0, "wifiManager":Landroid/net/wifi/WifiManager;
    const/4 v1, 0x0

    .line 1165
    .local v1, "isWifiOn":Z
    if-eqz v0, :cond_0

    .line 1166
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v1

    .line 1167
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "WifiManager.isWifiEnabled() : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "RegiGvnImpl"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1170
    :cond_0
    return v1
.end method

.method public makeThrottle()V
    .locals 1

    .line 391
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mIsPermanentStopped:Z

    .line 392
    return-void
.end method

.method public notifyLocationTimeout()V
    .locals 0

    .line 318
    return-void
.end method

.method public notifyReattachToRil()V
    .locals 0

    .line 1067
    return-void
.end method

.method public notifyVoLteOnOffToRil(Z)V
    .locals 0
    .param p1, "enabled"    # Z

    .line 1063
    return-void
.end method

.method public onCallStatus(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;Lcom/sec/ims/util/SipError;I)V
    .locals 4
    .param p1, "event"    # Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;
    .param p2, "error"    # Lcom/sec/ims/util/SipError;
    .param p3, "callType"    # I

    .line 359
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCallStatus: event="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " error="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 361
    sget-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;->EVENT_CALL_ESTABLISHED:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    const/4 v1, 0x1

    if-ne p1, v0, :cond_0

    .line 362
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mHasVoLteCall:Z

    goto :goto_0

    .line 363
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;->EVENT_CALL_LAST_CALL_END:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    if-ne p1, v0, :cond_1

    .line 364
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mHasVoLteCall:Z

    goto :goto_0

    .line 365
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;->EVENT_CALL_ALT_SERVICE_INITIAL_REGI:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    if-ne p1, v0, :cond_2

    .line 366
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v2, 0x7

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 367
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const-string v3, "call state changed"

    invoke-interface {v0, v2, v1, v1, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    .line 369
    :cond_2
    :goto_0
    return-void
.end method

.method public onConfigUpdated()V
    .locals 0

    .line 919
    return-void
.end method

.method public onContactActivated()V
    .locals 0

    .line 1207
    return-void
.end method

.method public onDelayedDeregister()V
    .locals 0

    .line 1042
    return-void
.end method

.method public onDeregistrationDone(Z)V
    .locals 0
    .param p1, "requested"    # Z

    .line 296
    return-void
.end method

.method public onLocationCacheExpiry()V
    .locals 0

    .line 331
    return-void
.end method

.method public onLteDataNetworkModeSettingChanged(Z)V
    .locals 0
    .param p1, "enabled"    # Z

    .line 1087
    return-void
.end method

.method public onPackageDataCleared(Landroid/net/Uri;)V
    .locals 0
    .param p1, "data"    # Landroid/net/Uri;

    .line 181
    return-void
.end method

.method public onPdnRequestFailed(Ljava/lang/String;)V
    .locals 3
    .param p1, "reason"    # Ljava/lang/String;

    .line 1056
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onPdnRequestFailed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "RegiGvnImpl"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1057
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mHasPdnFailure:Z

    .line 1058
    return-void
.end method

.method public onPublishError(Lcom/sec/ims/util/SipError;)V
    .locals 2
    .param p1, "error"    # Lcom/sec/ims/util/SipError;

    .line 306
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onPublishError: state "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " error "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 307
    return-void
.end method

.method public onRegEventContactUriNotification(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)V"
        }
    .end annotation

    .line 1324
    .local p1, "uris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    return-void
.end method

.method public onRegistrationDone()V
    .locals 4

    .line 283
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onRegistrationDone: state "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 284
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mFailureCounter:I

    .line 285
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegiAt:J

    .line 286
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->stopRetryTimer()V

    .line 287
    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mIstempIpmeOff:Z

    if-eqz v2, :cond_0

    .line 288
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mIstempIpmeOff:Z

    .line 289
    const-string v0, "onRegistrationDone: reset IPME after forbidden"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 291
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRcsRegistrationBuilder()Lcom/sec/internal/ims/imsservice/RcsRegistration$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RcsRegistration$Builder;->build()Lcom/sec/internal/ims/imsservice/RcsRegistration;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRcsRegistration:Lcom/sec/internal/ims/imsservice/RcsRegistration;

    .line 292
    return-void
.end method

.method public onRegistrationError(Lcom/sec/ims/util/SipError;IZ)V
    .locals 7
    .param p1, "error"    # Lcom/sec/ims/util/SipError;
    .param p2, "retryAfter"    # I
    .param p3, "unsolicit"    # Z

    .line 208
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onRegistrationError: state "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " error "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " retryAfter "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mCurPcscfIpIdx "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mCurPcscfIpIdx:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mNumOfPcscfIp "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mNumOfPcscfIp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mFailureCounter "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mFailureCounter:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mIsPermanentStopped "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mIsPermanentStopped:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getEventLog()Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onRegistrationError : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", fail count : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mFailureCounter:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 215
    if-gez p2, :cond_0

    .line 216
    const/4 p2, 0x0

    .line 219
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->OK:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    const-wide/16 v3, 0x3e8

    if-nez v0, :cond_9

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->NOTIFY_TERMINATED_DEACTIVATED:Lcom/sec/ims/util/SipError;

    .line 220
    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->NOTIFY_TERMINATED_REJECTED:Lcom/sec/ims/util/SipError;

    .line 221
    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_1

    .line 233
    :cond_1
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mFailureCounter:I

    const/4 v5, 0x1

    add-int/2addr v0, v5

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mFailureCounter:I

    .line 234
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mCurPcscfIpIdx:I

    add-int/2addr v0, v5

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mCurPcscfIpIdx:I

    .line 236
    invoke-static {p1}, Lcom/sec/internal/ims/util/SipErrorBase;->isImsForbiddenError(Lcom/sec/ims/util/SipError;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 238
    const-string v0, "onRegistrationError: Permanently prohibited."

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 239
    iput-boolean v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mIsPermanentStopped:Z

    .line 240
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v1, :cond_2

    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_2

    .line 241
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopPdnConnectivity(ILcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 242
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->resetPcscfList()V

    .line 244
    :cond_2
    return-void

    .line 245
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->SIP_TIMEOUT:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 246
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mCurPcscfIpIdx:I

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mNumOfPcscfIp:I

    if-ne v0, v1, :cond_6

    .line 247
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v1, :cond_6

    .line 248
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v1

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1, v5}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopPdnConnectivity(ILcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 249
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->resetPcscfList()V

    goto :goto_0

    .line 252
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->EMPTY_PCSCF:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 253
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iput-boolean v2, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepPdn:Z

    .line 255
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->getWaitTime()I

    move-result p2

    .line 256
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    int-to-long v5, p2

    mul-long/2addr v5, v3

    add-long/2addr v0, v5

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegiAt:J

    .line 257
    int-to-long v0, p2

    mul-long/2addr v0, v3

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->startRetryTimer(J)V

    .line 258
    iput p2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRetryAfter:I

    .line 259
    return-void

    .line 260
    :cond_5
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->STACK_CRASHED:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 261
    const-string v0, "onRegistrationError: stack crashed."

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 262
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iput-boolean v5, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepPdn:Z

    .line 263
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 264
    return-void

    .line 267
    :cond_6
    :goto_0
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mCurPcscfIpIdx:I

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mNumOfPcscfIp:I

    if-lt v0, v1, :cond_7

    .line 268
    iput v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mCurPcscfIpIdx:I

    .line 271
    :cond_7
    if-nez p2, :cond_8

    .line 272
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->getWaitTime()I

    move-result p2

    .line 275
    :cond_8
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    int-to-long v5, p2

    mul-long/2addr v5, v3

    add-long/2addr v0, v5

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegiAt:J

    .line 276
    int-to-long v0, p2

    mul-long/2addr v0, v3

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->startRetryTimer(J)V

    .line 277
    iput p2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRetryAfter:I

    goto :goto_3

    .line 222
    :cond_9
    :goto_1
    iput v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mFailureCounter:I

    .line 223
    iput v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mCurPcscfIpIdx:I

    .line 224
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->NOTIFY_TERMINATED_REJECTED:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 225
    const/16 p2, 0x80

    goto :goto_2

    .line 227
    :cond_a
    const/4 p2, 0x1

    .line 229
    :goto_2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    int-to-long v5, p2

    mul-long/2addr v5, v3

    add-long/2addr v0, v5

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegiAt:J

    .line 230
    int-to-long v0, p2

    mul-long/2addr v0, v3

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->startRetryTimer(J)V

    .line 231
    iput p2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRetryAfter:I

    .line 279
    :goto_3
    return-void
.end method

.method public onRoamingDataChanged(Z)V
    .locals 0
    .param p1, "enabled"    # Z

    .line 1091
    return-void
.end method

.method public onRoamingLteChanged(Z)V
    .locals 0
    .param p1, "enabled"    # Z

    .line 1095
    return-void
.end method

.method public onServiceStateDataChanged(ZZ)V
    .locals 0
    .param p1, "isPsOnly"    # Z
    .param p2, "isRoaming"    # Z

    .line 335
    return-void
.end method

.method public onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;
    .locals 2
    .param p1, "service"    # Ljava/lang/String;
    .param p2, "error"    # Lcom/sec/ims/util/SipError;

    .line 373
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "onSipError: service="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " error="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 375
    const-string v0, "mmtel"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 376
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->SIP_INVITE_TIMEOUT:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->SIP_TIMEOUT:Lcom/sec/ims/util/SipError;

    .line 377
    invoke-virtual {v0, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 378
    :cond_0
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->removeCurrentPcscfAndInitialRegister(Z)V

    .line 382
    :cond_1
    return-object p2
.end method

.method public onSubscribeError(ILcom/sec/ims/util/SipError;)V
    .locals 2
    .param p1, "event"    # I
    .param p2, "error"    # Lcom/sec/ims/util/SipError;

    .line 300
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "onSubscribeError: state "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " error "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", event "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 302
    return-void
.end method

.method public onTelephonyCallStatusChanged(I)V
    .locals 4
    .param p1, "callState"    # I

    .line 927
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v1, 0x2

    new-array v1, v1, [Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    const/4 v3, 0x1

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isOneOf([Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)Z

    move-result v0

    .line 929
    .local v0, "isProperState":Z
    if-nez v0, :cond_0

    .line 930
    const-string v1, "RegiGvnImpl"

    const-string/jumbo v2, "onTelephonyCallStatusChanged : not registered/registering"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 931
    return-void

    .line 933
    :cond_0
    return-void
.end method

.method public onTimsTimerExpired()V
    .locals 3

    .line 311
    const-string v0, "TimsExpired"

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->stopTimsEstablishTimer(Ljava/lang/String;)V

    .line 312
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setNotAvailableReason(I)V

    .line 313
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->notifyImsNotAvailable(Lcom/sec/internal/ims/imsservice/RegisterTask;Z)V

    .line 314
    return-void
.end method

.method public onUpdatedPcoInfo(Ljava/lang/String;I)V
    .locals 0
    .param p1, "pdn"    # Ljava/lang/String;
    .param p2, "pco"    # I

    .line 1071
    return-void
.end method

.method public onVolteRoamingSettingChanged(Z)V
    .locals 0
    .param p1, "enabled"    # Z

    .line 1083
    return-void
.end method

.method public onVolteSettingChanged()V
    .locals 0

    .line 1110
    return-void
.end method

.method public onWfcProfileChanged([B)V
    .locals 0
    .param p1, "data"    # [B

    .line 1075
    return-void
.end method

.method public releaseThrottle(I)V
    .locals 2
    .param p1, "releaseCase"    # I

    .line 895
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eq p1, v1, :cond_1

    const/4 v1, 0x7

    if-ne p1, v1, :cond_0

    goto :goto_0

    .line 898
    :cond_0
    const/4 v1, 0x4

    if-ne p1, v1, :cond_2

    .line 899
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mIsPermanentStopped:Z

    .line 900
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mCurImpu:I

    goto :goto_1

    .line 897
    :cond_1
    :goto_0
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mIsPermanentStopped:Z

    .line 903
    :cond_2
    :goto_1
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mIsPermanentStopped:Z

    if-nez v0, :cond_3

    .line 904
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "releaseThrottle: case by "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 906
    :cond_3
    return-void
.end method

.method protected removeCurrentPcscfAndInitialRegister(Z)V
    .locals 4
    .param p1, "forceInitialRegi"    # Z

    .line 344
    const-string v0, "RegiGvnImpl"

    const-string/jumbo v1, "removeCurrentPcscfAndInitialRegister()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 346
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->getCurrentPcscfIp()Ljava/lang/String;

    move-result-object v1

    .line 347
    .local v1, "curPcscfIp":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mPcscfIpList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 348
    iget v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mNumOfPcscfIp:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mNumOfPcscfIp:I

    .line 350
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mPcscfIpList:Ljava/util/List;

    invoke-virtual {p0, v2, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->updatePcscfIpList(Ljava/util/List;Z)V

    .line 352
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "removeCurrentPcscfAndInitialRegister(): curPcscfIp "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " mNumOfPcscfIp "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mNumOfPcscfIp:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " mCurPcscfIpIndex "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mCurPcscfIpIdx:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " mPcscfIpList "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mPcscfIpList:Ljava/util/List;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 355
    return-void
.end method

.method removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;
    .locals 4
    .param p2, "rmSvc"    # Ljava/lang/String;
    .param p3, "reason"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 424
    .local p1, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 425
    .local v0, "removedService":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-interface {v0, p2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 426
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "remove service: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "RegiGvnImpl"

    invoke-static {v3, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 428
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1, p2, p3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->addFilteredReason(Ljava/lang/String;Ljava/lang/String;)V

    .line 430
    :cond_0
    return-object v0
.end method

.method public requestLocation(I)V
    .locals 0
    .param p1, "phoneId"    # I

    .line 322
    return-void
.end method

.method public resetAllPcscfChecked()V
    .locals 0

    .line 1052
    return-void
.end method

.method public resetAllRetryFlow()V
    .locals 0

    .line 1079
    return-void
.end method

.method public resetIPSecAllow()V
    .locals 0

    .line 729
    return-void
.end method

.method public resetPcoType()V
    .locals 1

    .line 1124
    sget-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;->PCO_POSTPAY:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mPcoType:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    .line 1125
    return-void
.end method

.method public resetPcscfList()V
    .locals 1

    .line 669
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mIsValid:Z

    .line 670
    return-void
.end method

.method public resetPcscfPreference()V
    .locals 0

    .line 734
    return-void
.end method

.method public resetPdnFailureInfo()V
    .locals 1

    .line 1404
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mPdnRejectCounter:I

    .line 1405
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mHasPdnFailure:Z

    .line 1406
    return-void
.end method

.method public resetPermanentFailure()V
    .locals 1

    .line 435
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mDiscardCurrentNetwork:Z

    .line 436
    return-void
.end method

.method public resetRetry()V
    .locals 2

    .line 674
    const-string v0, "RegiGvnImpl"

    const-string/jumbo v1, "resetRetry()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 676
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mFailureCounter:I

    .line 677
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mCurPcscfIpIdx:I

    .line 678
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mCurImpu:I

    .line 679
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegiAt:J

    .line 680
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->resetIPSecAllow()V

    .line 681
    return-void
.end method

.method public retryDNSQuery()V
    .locals 0

    .line 1029
    return-void
.end method

.method public setNeedDelayedDeregister(Z)V
    .locals 0
    .param p1, "val"    # Z

    .line 1187
    return-void
.end method

.method public setPcoType(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;)V
    .locals 0
    .param p1, "type"    # Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    .line 1119
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mPcoType:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$PcoType;

    .line 1120
    return-void
.end method

.method public setPse911Prohibited(Z)V
    .locals 0
    .param p1, "prohibited"    # Z

    .line 909
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mPse911Prohibited:Z

    .line 910
    return-void
.end method

.method public setRetryTimeOnPdnFail(J)V
    .locals 0
    .param p1, "retryTime"    # J

    .line 1191
    iput-wide p1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mPdnFailRetryTime:J

    .line 1192
    return-void
.end method

.method public startOmadmProvisioningUpdate()V
    .locals 0

    .line 937
    return-void
.end method

.method protected startRetryTimer(J)V
    .locals 3
    .param p1, "millis"    # J

    .line 782
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mPreAlarmMgr:Lcom/sec/internal/ims/util/PreciseAlarmManager;

    const-string v1, "RegiGvnImpl"

    if-nez v0, :cond_0

    .line 783
    const-string v0, "mPreAlarmMgr is null"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 784
    return-void

    .line 787
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->stopRetryTimer()V

    .line 788
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "startRetryTimer: millis "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 790
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    const/4 v1, 0x2

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRetryTimeout:Landroid/os/Message;

    .line 791
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mPreAlarmMgr:Lcom/sec/internal/ims/util/PreciseAlarmManager;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRetryTimeout:Landroid/os/Message;

    invoke-virtual {v0, v1, v2, p1, p2}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->sendMessageDelayed(Ljava/lang/String;Landroid/os/Message;J)V

    .line 792
    return-void
.end method

.method protected startTimsEstablishTimer(Lcom/sec/internal/ims/imsservice/RegisterTask;JLjava/lang/String;)V
    .locals 3
    .param p1, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p2, "millis"    # J
    .param p4, "reason"    # Ljava/lang/String;

    .line 745
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mPreAlarmMgr:Lcom/sec/internal/ims/util/PreciseAlarmManager;

    const-string v1, "RegiGvnImpl"

    if-nez v0, :cond_0

    .line 746
    const-string v0, "mPreAlarmMgr is null"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 747
    return-void

    .line 750
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 751
    const-string v0, "Emergecy Task doens\'t required Tims timer."

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 752
    return-void

    .line 755
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTimEshtablishTimeout:Landroid/os/Message;

    if-eqz v0, :cond_2

    .line 756
    const-string v0, "Tims is running. don\'t need to start new timer."

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 757
    return-void

    .line 759
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "start Tims timer; millis = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", reason = ["

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 761
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    const/16 v1, 0x84

    invoke-interface {v0, v1, p1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTimEshtablishTimeout:Landroid/os/Message;

    .line 763
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mPreAlarmMgr:Lcom/sec/internal/ims/util/PreciseAlarmManager;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTimEshtablishTimeout:Landroid/os/Message;

    invoke-virtual {v0, v1, v2, p2, p3}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->sendMessageDelayed(Ljava/lang/String;Landroid/os/Message;J)V

    .line 765
    return-void
.end method

.method public startTimsTimer(Ljava/lang/String;)V
    .locals 0
    .param p1, "reason"    # Ljava/lang/String;

    .line 738
    return-void
.end method

.method protected stopRetryTimer()V
    .locals 3

    .line 795
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mPreAlarmMgr:Lcom/sec/internal/ims/util/PreciseAlarmManager;

    const-string v1, "RegiGvnImpl"

    if-nez v0, :cond_0

    .line 796
    const-string v0, "mPreAlarmMgr is null"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 797
    return-void

    .line 800
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRetryTimeout:Landroid/os/Message;

    if-nez v0, :cond_1

    .line 801
    return-void

    .line 803
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "stopRetryTimer; what = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRetryTimeout:Landroid/os/Message;

    iget v2, v2, Landroid/os/Message;->what:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 805
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mPreAlarmMgr:Lcom/sec/internal/ims/util/PreciseAlarmManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRetryTimeout:Landroid/os/Message;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->removeMessage(Landroid/os/Message;)V

    .line 806
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRetryTimeout:Landroid/os/Message;

    .line 807
    return-void
.end method

.method protected stopTimsEstablishTimer(Ljava/lang/String;)V
    .locals 3
    .param p1, "reason"    # Ljava/lang/String;

    .line 768
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mPreAlarmMgr:Lcom/sec/internal/ims/util/PreciseAlarmManager;

    const-string v1, "RegiGvnImpl"

    if-nez v0, :cond_0

    .line 769
    const-string v0, "mPreAlarmMgr is null"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 770
    return-void

    .line 773
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTimEshtablishTimeout:Landroid/os/Message;

    if-eqz v0, :cond_1

    .line 774
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "stop Tims timer by "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 776
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mPreAlarmMgr:Lcom/sec/internal/ims/util/PreciseAlarmManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTimEshtablishTimeout:Landroid/os/Message;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->removeMessage(Landroid/os/Message;)V

    .line 777
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTimEshtablishTimeout:Landroid/os/Message;

    .line 779
    :cond_1
    return-void
.end method

.method public stopTimsTimer(Ljava/lang/String;)V
    .locals 0
    .param p1, "reason"    # Ljava/lang/String;

    .line 742
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 1099
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RegiGvnImpl [mMno="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mFailureCounter="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mFailureCounter:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mIsPermanentStopped="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mIsPermanentStopped:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mCurPcscfIpIdx="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mCurPcscfIpIdx:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mNumOfPcscfIp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mNumOfPcscfIp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mCurImpu="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mCurImpu:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mPcscfIpList="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mPcscfIpList:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mIsValid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mIsValid:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mIPsecAllow="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mIPsecAllow:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mMoveToNextPcscfAfterTimerB="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mMoveToNextPcscfAfterTimerB:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mRegiAt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegiAt:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mHasVoLteCall="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mHasVoLteCall:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ",  mRegBaseTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegBaseTime:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mRegMaxTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegMaxTime:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public unRegisterIntentReceiver()V
    .locals 3

    .line 1129
    const-string v0, "RegiGvnImpl"

    const-string v1, "Un-register Intent receiver(s)"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1131
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mPackageDataClearedIntentReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1134
    goto :goto_0

    .line 1132
    :catch_0
    move-exception v1

    .line 1133
    .local v1, "e":Ljava/lang/IllegalArgumentException;
    const-string/jumbo v2, "unRegisterIntentReceiver: Receiver not registered!"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1135
    .end local v1    # "e":Ljava/lang/IllegalArgumentException;
    :goto_0
    return-void
.end method

.method public updatePcscfIpList(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 590
    .local p1, "pcscfIpList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->updatePcscfIpList(Ljava/util/List;Z)V

    .line 591
    return-void
.end method

.method public updatePcscfIpList(Ljava/util/List;Z)V
    .locals 9
    .param p2, "forceInitialRegi"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    .line 594
    .local p1, "pcscfIpList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v0, "RegiGvnImpl"

    if-nez p1, :cond_0

    .line 595
    const-string/jumbo v1, "updatePcscfIpList: null P-CSCF list!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 596
    return-void

    .line 599
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->getCurrentPcscfIp()Ljava/lang/String;

    move-result-object v1

    .line 601
    .local v1, "curPcscfIp":Ljava/lang/String;
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    iput v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mNumOfPcscfIp:I

    .line 602
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mPcscfIpList:Ljava/util/List;

    .line 603
    iget v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mNumOfPcscfIp:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-lez v2, :cond_1

    move v2, v3

    goto :goto_0

    :cond_1
    move v2, v4

    :goto_0
    iput-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mIsValid:Z

    .line 605
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mPcscfIpList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    .line 608
    .local v2, "curPcscfIndex":I
    const-string/jumbo v5, "pcscf updated"

    const/16 v6, 0x8

    if-ltz v2, :cond_7

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 609
    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v7

    sget-object v8, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v7, v8, :cond_2

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 610
    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v7

    sget-object v8, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v7, v8, :cond_7

    .line 611
    :cond_2
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "updatePcscfIpList: keeping "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " as current"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 612
    iput v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mCurPcscfIpIdx:I

    .line 613
    if-eqz p2, :cond_6

    .line 614
    const-string/jumbo v7, "updatePcscfIpList: forceInitialRegi"

    invoke-static {v0, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 615
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v7}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v7

    if-eqz v7, :cond_4

    .line 616
    iget-boolean v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mMoveToNextPcscfAfterTimerB:Z

    if-eqz v7, :cond_3

    .line 617
    const-string v7, "do not reset mCurPcscfIp"

    invoke-static {v0, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 618
    iput v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mFailureCounter:I

    .line 619
    iput v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mCurImpu:I

    .line 620
    const-wide/16 v7, 0x0

    iput-wide v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegiAt:J

    goto :goto_1

    .line 622
    :cond_3
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->resetRetry()V

    .line 624
    :goto_1
    iput-boolean v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mMoveToNextPcscfAfterTimerB:Z

    .line 627
    :cond_4
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v4, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v0, v4, :cond_5

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 628
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v4, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v4, :cond_9

    .line 629
    :cond_5
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 630
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-boolean v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mIsValid:Z

    invoke-interface {v0, v4, v3, v6, v5}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    goto :goto_2

    .line 634
    :cond_6
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v3, :cond_9

    .line 635
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendReRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    goto :goto_2

    .line 639
    :cond_7
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "updatePcscfIpList: whole new set of PCSCFs ("

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, ")"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 640
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->resetRetry()V

    .line 642
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v4, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v0, v4, :cond_8

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 643
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v4, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v4, :cond_9

    .line 644
    :cond_8
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 645
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-boolean v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->mIsValid:Z

    invoke-interface {v0, v4, v3, v6, v5}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    .line 648
    :cond_9
    :goto_2
    return-void
.end method
