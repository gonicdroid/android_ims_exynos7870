.class public Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;
.super Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;
.source "GlobalSettingsRepoKorChnx.java"


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private mIsCTCImsMpsEnabled:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneId"    # I

    .line 40
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;-><init>(Landroid/content/Context;I)V

    .line 36
    const-class v0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->LOG_TAG:Ljava/lang/String;

    .line 37
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mIsCTCImsMpsEnabled:Z

    .line 41
    return-void
.end method

.method private static isSupport5GConcept()Z
    .locals 5

    .line 226
    const/4 v0, 0x0

    .line 227
    .local v0, "ret":Z
    const/16 v1, 0x17

    .line 229
    .local v1, "NETWORK_MODE_NR_ONLY":I
    :try_start_0
    const-string/jumbo v2, "ro.telephony.default_network"

    const-string v3, "0,0"

    invoke-static {v2, v3}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 230
    .local v2, "defaultNetworkModes":[Ljava/lang/String;
    const/4 v3, 0x0

    aget-object v3, v2, v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 231
    .local v3, "networkMode":I
    const/16 v4, 0x17

    if-lt v3, v4, :cond_0

    .line 232
    const/4 v0, 0x1

    .line 235
    .end local v2    # "defaultNetworkModes":[Ljava/lang/String;
    .end local v3    # "networkMode":I
    :cond_0
    goto :goto_0

    .line 234
    :catch_0
    move-exception v2

    .line 236
    :goto_0
    return v0
.end method


# virtual methods
.method protected overwriteCscImsSettings(Lcom/sec/internal/ims/util/Mno;Landroid/content/ContentValues;Lcom/google/gson/JsonObject;)V
    .locals 7
    .param p1, "mno"    # Lcom/sec/internal/ims/util/Mno;
    .param p2, "mnoinfo"    # Landroid/content/ContentValues;
    .param p3, "target"    # Lcom/google/gson/JsonObject;

    .line 241
    invoke-super {p0, p1, p2, p3}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;->overwriteCscImsSettings(Lcom/sec/internal/ims/util/Mno;Landroid/content/ContentValues;Lcom/google/gson/JsonObject;)V

    .line 243
    const-string v0, "mvnoname"

    invoke-virtual {p2, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 244
    .local v0, "newMvnoname":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "overwriteCscImsSettings newMvnoname: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 246
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/Mno;->isChn()Z

    move-result v1

    const-string/jumbo v2, "voice_domain_pref_eutran"

    const v3, 0x10020002

    if-nez v1, :cond_0

    invoke-virtual {p1}, Lcom/sec/internal/ims/util/Mno;->isHkMo()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p1}, Lcom/sec/internal/ims/util/Mno;->isTw()Z

    move-result v1

    if-nez v1, :cond_0

    .line 247
    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string/jumbo v5, "ss_domain_setting"

    invoke-virtual {p3, v5, v4}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/Number;)V

    .line 248
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    iget v5, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mPhoneId:I

    const-string v6, "Set ss_domain_setting to [-1] forcibly"

    invoke-virtual {v4, v5, v6}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 249
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget v5, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mPhoneId:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ",CSC:-1:ss_domain_setting"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 251
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->isSimMobilityFeatureEnabled()Z

    move-result v4

    if-nez v4, :cond_0

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mContext:Landroid/content/Context;

    iget v5, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mPhoneId:I

    invoke-static {v4, v5}, Lcom/sec/internal/ims/config/ImsUtil;->isOutboundSim(Landroid/content/Context;I)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 252
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p3, v2, v1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/Number;)V

    .line 253
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    iget v4, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mPhoneId:I

    const-string v5, "Set voice_domain_pref_eutran to [-1] forcibly"

    invoke-virtual {v1, v4, v5}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 254
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mPhoneId:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ",CSC:-1:voice_domain_pref_eutran"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 259
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->get()Ljava/lang/String;

    move-result-object v1

    const-string v4, "K0"

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 260
    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    const-string v4, "PSLTE"

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    const-string v4, "LTER"

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 261
    :cond_1
    const/4 v1, 0x4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p3, v2, v1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/Number;)V

    .line 262
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mPhoneId:I

    const-string v4, "Set voice_domain_pref_eutran to [4] forcibly"

    invoke-virtual {v1, v2, v4}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 263
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ",CSC:4:voice_domain_pref_eutran"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 266
    :cond_2
    return-void
.end method

.method public updateMno(Landroid/content/ContentValues;)Z
    .locals 32
    .param p1, "mnoinfo"    # Landroid/content/ContentValues;

    .line 50
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    iget-object v1, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 52
    :try_start_0
    const-string v0, "hassim"

    invoke-virtual {v9, v0}, Landroid/content/ContentValues;->getAsBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    .line 53
    .local v0, "hasSIM":Ljava/lang/Boolean;
    const/4 v10, 0x0

    if-nez v0, :cond_0

    .line 54
    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    move-object v0, v2

    move-object v11, v0

    goto :goto_0

    .line 53
    :cond_0
    move-object v11, v0

    .line 56
    .end local v0    # "hasSIM":Ljava/lang/Boolean;
    .local v11, "hasSIM":Ljava/lang/Boolean;
    :goto_0
    const-string v0, "mnoname"

    invoke-virtual {v9, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v12, v0

    .line 57
    .local v12, "newMnoname":Ljava/lang/String;
    const-string v0, "CscImsSettings"

    invoke-virtual {v9, v0}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    .line 58
    .local v0, "cscImsSettings":Ljava/lang/Integer;
    if-nez v0, :cond_1

    .line 59
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object v0, v2

    move-object v13, v0

    goto :goto_1

    .line 58
    :cond_1
    move-object v13, v0

    .line 61
    .end local v0    # "cscImsSettings":Ljava/lang/Integer;
    .local v13, "cscImsSettings":Ljava/lang/Integer;
    :goto_1
    const-string v0, "imsi"

    invoke-virtual {v9, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v14, v0

    .line 62
    .local v14, "curImsi":Ljava/lang/String;
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 64
    iget-object v0, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "simSlot["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "] updateMno: hasSIM:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", cscImsSettings:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 65
    invoke-virtual/range {p0 .. p1}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->logMnoInfo(Landroid/content/ContentValues;)V

    .line 67
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->getPrevGcEnabled()Z

    move-result v15

    .line 68
    .local v15, "prevGcEnabled":Z
    const-string v0, "globalgcenabled"

    invoke-static {v9, v0, v10}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v7

    .line 69
    .local v7, "newGcEnabled":Z
    const/4 v0, 0x1

    if-eq v15, v7, :cond_2

    move v1, v0

    goto :goto_2

    :cond_2
    move v1, v10

    :goto_2
    move v6, v1

    .line 70
    .local v6, "isGcEnabledChange":Z
    invoke-virtual {v8, v6}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->setIsGcEnabledChange(Z)V

    .line 72
    iget-object v1, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->LOG_TAG:Ljava/lang/String;

    iget v2, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mPhoneId:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "updateMno: prevGcEnabled: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", newGcEnabled: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 73
    if-eqz v6, :cond_3

    .line 74
    const/4 v2, 0x0

    const/4 v3, -0x1

    const/4 v4, 0x0

    const/4 v5, -0x1

    const/16 v16, 0x1

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->readRcsDefaultEnabled()I

    move-result v17

    move-object/from16 v1, p0

    move/from16 v18, v6

    .end local v6    # "isGcEnabledChange":Z
    .local v18, "isGcEnabledChange":Z
    move/from16 v6, v16

    move v10, v7

    .end local v7    # "newGcEnabled":Z
    .local v10, "newGcEnabled":Z
    move/from16 v7, v17

    invoke-virtual/range {v1 .. v7}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->setSettingsFromSp(ZIZIZI)V

    goto :goto_3

    .line 73
    .end local v10    # "newGcEnabled":Z
    .end local v18    # "isGcEnabledChange":Z
    .restart local v6    # "isGcEnabledChange":Z
    .restart local v7    # "newGcEnabled":Z
    :cond_3
    move/from16 v18, v6

    move v10, v7

    .line 76
    .end local v6    # "isGcEnabledChange":Z
    .end local v7    # "newGcEnabled":Z
    .restart local v10    # "newGcEnabled":Z
    .restart local v18    # "isGcEnabledChange":Z
    :goto_3
    invoke-virtual {v8, v10}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->setPrevGcEnabled(Z)V

    .line 78
    invoke-static {v12}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v7

    .line 80
    .local v7, "mno":Lcom/sec/internal/ims/util/Mno;
    iget v1, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mPhoneId:I

    iget-object v2, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mContext:Landroid/content/Context;

    const-string v3, "globalsettings"

    const/4 v4, 0x0

    invoke-static {v1, v2, v3, v4, v4}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v6

    .line 82
    .local v6, "sp":Landroid/content/SharedPreferences;
    iget-object v1, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mContext:Landroid/content/Context;

    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->RCS_USER_SETTING1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getName()Ljava/lang/String;

    move-result-object v2

    iget v3, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mPhoneId:I

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsUserSetting(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v5

    .line 84
    .local v5, "spValueRcs":I
    invoke-virtual {v8, v6}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->getPreviousImsi(Landroid/content/SharedPreferences;)Ljava/lang/String;

    move-result-object v4

    .line 85
    .local v4, "prevImsi":Ljava/lang/String;
    invoke-static {v14}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v3, -0x1

    if-nez v1, :cond_4

    invoke-static {v14, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    if-eq v5, v3, :cond_4

    .line 86
    iget-object v1, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "simSlot["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mPhoneId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "] rcs_user_switch_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 87
    const/4 v2, 0x0

    const/4 v3, -0x1

    const/16 v19, 0x0

    const/16 v20, -0x1

    const/16 v21, 0x1

    move-object/from16 v1, p0

    move-object/from16 v17, v4

    .end local v4    # "prevImsi":Ljava/lang/String;
    .local v17, "prevImsi":Ljava/lang/String;
    move/from16 v4, v19

    move/from16 v19, v5

    .end local v5    # "spValueRcs":I
    .local v19, "spValueRcs":I
    move/from16 v5, v20

    move-object/from16 v23, v6

    .end local v6    # "sp":Landroid/content/SharedPreferences;
    .local v23, "sp":Landroid/content/SharedPreferences;
    move/from16 v6, v21

    move/from16 v20, v10

    move-object v10, v7

    .end local v7    # "mno":Lcom/sec/internal/ims/util/Mno;
    .local v10, "mno":Lcom/sec/internal/ims/util/Mno;
    .local v20, "newGcEnabled":Z
    move/from16 v7, v19

    invoke-virtual/range {v1 .. v7}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->setSettingsFromSp(ZIZIZI)V

    goto :goto_4

    .line 85
    .end local v17    # "prevImsi":Ljava/lang/String;
    .end local v19    # "spValueRcs":I
    .end local v20    # "newGcEnabled":Z
    .end local v23    # "sp":Landroid/content/SharedPreferences;
    .restart local v4    # "prevImsi":Ljava/lang/String;
    .restart local v5    # "spValueRcs":I
    .restart local v6    # "sp":Landroid/content/SharedPreferences;
    .restart local v7    # "mno":Lcom/sec/internal/ims/util/Mno;
    .local v10, "newGcEnabled":Z
    :cond_4
    move-object/from16 v17, v4

    move/from16 v19, v5

    move-object/from16 v23, v6

    move/from16 v20, v10

    move-object v10, v7

    .line 90
    .end local v4    # "prevImsi":Ljava/lang/String;
    .end local v5    # "spValueRcs":I
    .end local v6    # "sp":Landroid/content/SharedPreferences;
    .end local v7    # "mno":Lcom/sec/internal/ims/util/Mno;
    .local v10, "mno":Lcom/sec/internal/ims/util/Mno;
    .restart local v17    # "prevImsi":Ljava/lang/String;
    .restart local v19    # "spValueRcs":I
    .restart local v20    # "newGcEnabled":Z
    .restart local v23    # "sp":Landroid/content/SharedPreferences;
    :goto_4
    iput-object v9, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mMnoinfo:Landroid/content/ContentValues;

    .line 92
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_ROAMING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    iget-object v2, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mContext:Landroid/content/Context;

    sget v3, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_ROAMING_UNKNOWN:I

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->get(Landroid/content/Context;I)I

    move-result v1

    .line 95
    .local v1, "roamingHDVoiceOn":I
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->SKT:Lcom/sec/internal/ims/util/Mno;

    if-eq v10, v2, :cond_5

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->KT:Lcom/sec/internal/ims/util/Mno;

    if-ne v10, v2, :cond_6

    :cond_5
    sget v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_ROAMING_UNKNOWN:I

    if-ne v1, v2, :cond_6

    .line 96
    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_ROAMING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    iget-object v3, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mContext:Landroid/content/Context;

    sget v4, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_ROAMING_ENABLED:I

    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->set(Landroid/content/Context;I)V

    .line 98
    iget-object v2, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "simSlot["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mPhoneId:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " updateMno: roamingHDVoiceOn has no value. set default value as 1 in the first place"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 99
    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_ROAMING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    iget-object v3, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mContext:Landroid/content/Context;

    sget v4, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_ROAMING_UNKNOWN:I

    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->get(Landroid/content/Context;I)I

    move-result v1

    move v7, v1

    goto :goto_5

    .line 102
    :cond_6
    move v7, v1

    .end local v1    # "roamingHDVoiceOn":I
    .local v7, "roamingHDVoiceOn":I
    :goto_5
    iget-object v1, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "simSlot["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mPhoneId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " updateMno: roamingHDVoiceOn ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 116
    iget-object v1, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mContext:Landroid/content/Context;

    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 117
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getName()Ljava/lang/String;

    move-result-object v2

    iget v3, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mPhoneId:I

    .line 116
    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsUserSetting(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    .line 119
    .local v1, "spValueVolte":I
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->CTC:Lcom/sec/internal/ims/util/Mno;

    if-eq v10, v2, :cond_8

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->CTCMO:Lcom/sec/internal/ims/util/Mno;

    if-ne v10, v2, :cond_7

    goto :goto_6

    .line 131
    :cond_7
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->CU:Lcom/sec/internal/ims/util/Mno;

    if-ne v10, v2, :cond_c

    .line 133
    invoke-static {}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->isSupport5GConcept()Z

    move-result v2

    if-eqz v2, :cond_c

    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isMainlandChinaOmcCode()Z

    move-result v2

    if-eqz v2, :cond_c

    if-eqz v1, :cond_c

    .line 134
    iget-object v2, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mContext:Landroid/content/Context;

    iget v3, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mPhoneId:I

    const/4 v4, 0x0

    invoke-static {v2, v4, v3}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setVoiceCallType(Landroid/content/Context;II)V

    .line 135
    const/4 v1, 0x0

    goto :goto_8

    .line 120
    :cond_8
    :goto_6
    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-eqz v2, :cond_9

    const-string v2, "EnableIMS"

    invoke-virtual {v9, v2}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "TRUE"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_9

    move v2, v0

    goto :goto_7

    :cond_9
    const/4 v2, 0x0

    :goto_7
    iput-boolean v2, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mIsCTCImsMpsEnabled:Z

    .line 121
    iget-boolean v2, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mIsCTCImsMpsEnabled:Z

    if-nez v2, :cond_a

    if-eq v1, v0, :cond_a

    .line 122
    iget-object v2, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mContext:Landroid/content/Context;

    iget v3, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mPhoneId:I

    invoke-static {v2, v0, v3}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setVoiceCallType(Landroid/content/Context;II)V

    .line 123
    const/4 v1, 0x1

    goto :goto_8

    .line 124
    :cond_a
    invoke-static {}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->isSupport5GConcept()Z

    move-result v2

    if-nez v2, :cond_b

    const-string/jumbo v2, "ro.product.first_api_level"

    const/4 v3, 0x0

    invoke-static {v2, v3}, Landroid/os/SemSystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v2

    const/16 v3, 0x1d

    if-lt v2, v3, :cond_c

    .line 125
    :cond_b
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isChinaOmcCode()Z

    move-result v2

    if-eqz v2, :cond_c

    iget-boolean v2, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mIsCTCImsMpsEnabled:Z

    if-eqz v2, :cond_c

    if-eqz v1, :cond_c

    .line 128
    iget-object v2, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mContext:Landroid/content/Context;

    iget v3, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mPhoneId:I

    const/4 v4, 0x0

    invoke-static {v2, v4, v3}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setVoiceCallType(Landroid/content/Context;II)V

    .line 129
    const/4 v1, 0x0

    .line 139
    :cond_c
    :goto_8
    invoke-virtual/range {p0 .. p1}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->updateRequires(Landroid/content/ContentValues;)Z

    move-result v2

    if-nez v2, :cond_e

    .line 140
    iget-object v0, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "simSlot["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mPhoneId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "] updateMno: update not requires"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 141
    move/from16 v6, v19

    const/4 v2, -0x1

    .end local v19    # "spValueRcs":I
    .local v6, "spValueRcs":I
    if-ne v6, v2, :cond_d

    .line 142
    iget-object v0, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mContext:Landroid/content/Context;

    iget v3, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mPhoneId:I

    const-string/jumbo v4, "rcs_default_enabled"

    invoke-static {v0, v3, v4, v2}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getInt(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v0

    .line 144
    .local v0, "rcsDefaultEnabled":I
    iget-object v2, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "simSlot["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mPhoneId:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "] updateMno: Set rcs_user_switch from globalsettings:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 145
    const v2, 0x10020006

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mPhoneId:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "GLB:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 146
    iget-object v2, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mContext:Landroid/content/Context;

    iget v3, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mPhoneId:I

    invoke-static {v2, v0, v3}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setRcsUserSetting(Landroid/content/Context;II)V

    .line 148
    .end local v0    # "rcsDefaultEnabled":I
    :cond_d
    const/4 v0, 0x0

    return v0

    .line 151
    .end local v6    # "spValueRcs":I
    .restart local v19    # "spValueRcs":I
    :cond_e
    move/from16 v6, v19

    const/4 v2, -0x1

    .end local v19    # "spValueRcs":I
    .restart local v6    # "spValueRcs":I
    iget-object v3, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "simSlot["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mPhoneId:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "] updateMno: update requires"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 153
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->isRcsUserSettingSpChanged()I

    move-result v5

    .line 154
    .local v5, "rcsUserSettingChanged":I
    if-lez v5, :cond_f

    .line 155
    invoke-virtual {v8, v5}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->migrationRcsUserSetting(I)V

    .line 158
    :cond_f
    move-object/from16 v4, v23

    .end local v23    # "sp":Landroid/content/SharedPreferences;
    .local v4, "sp":Landroid/content/SharedPreferences;
    invoke-virtual {v8, v4}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->getPreviousMno(Landroid/content/SharedPreferences;)Ljava/lang/String;

    move-result-object v3

    .line 159
    .local v3, "prevMnoname":Ljava/lang/String;
    const-string v0, "globalgcenabled"

    const/4 v2, 0x0

    invoke-interface {v4, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    .line 161
    .local v2, "prevGlobalGcEnabled":Z
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->reset()V

    .line 162
    move/from16 v16, v7

    .end local v7    # "roamingHDVoiceOn":I
    .local v16, "roamingHDVoiceOn":I
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    .line 163
    .local v7, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v0, "globalgcenabled"

    invoke-interface {v7, v0, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 164
    invoke-interface {v7}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 166
    iget-object v0, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->LOG_TAG:Ljava/lang/String;

    move/from16 v21, v1

    .end local v1    # "spValueVolte":I
    .local v21, "spValueVolte":I
    iget v1, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mPhoneId:I

    move/from16 v23, v2

    .end local v2    # "prevGlobalGcEnabled":Z
    .local v23, "prevGlobalGcEnabled":Z
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v24, v5

    .end local v5    # "rcsUserSettingChanged":I
    .local v24, "rcsUserSettingChanged":I
    const-string/jumbo v5, "updateMno: ["

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "] => ["

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "]"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 168
    invoke-virtual {v10}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 172
    invoke-static {v12, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_10

    .line 173
    const/4 v0, -0x1

    move v5, v0

    .end local v21    # "spValueVolte":I
    .local v0, "spValueVolte":I
    goto :goto_9

    .line 177
    .end local v0    # "spValueVolte":I
    .restart local v21    # "spValueVolte":I
    :cond_10
    move/from16 v5, v21

    .end local v21    # "spValueVolte":I
    .local v5, "spValueVolte":I
    :goto_9
    iget-object v0, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "simSlot["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "] voicecall_type_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 180
    const/4 v0, 0x0

    .line 181
    .local v0, "isNeedToSetVoLTE":Z
    const/4 v1, 0x0

    .line 183
    .local v1, "isNeedToSetViLTE":Z
    const/4 v2, -0x1

    if-eq v5, v2, :cond_11

    .line 184
    const/4 v0, 0x1

    move v2, v0

    goto/16 :goto_b

    .line 185
    :cond_11
    iget v2, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mPhoneId:I

    invoke-virtual {v8, v2}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->needResetCallSettingBySim(I)Z

    move-result v2

    if-eqz v2, :cond_12

    .line 187
    iget-object v2, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    move/from16 v21, v0

    .end local v0    # "isNeedToSetVoLTE":Z
    .local v21, "isNeedToSetVoLTE":Z
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v25, v1

    .end local v1    # "isNeedToSetViLTE":Z
    .local v25, "isNeedToSetViLTE":Z
    const-string/jumbo v1, "simSlot["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "] reset voice and vt call settings db by simcard change"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 188
    const/4 v0, 0x1

    .line 189
    .end local v21    # "isNeedToSetVoLTE":Z
    .restart local v0    # "isNeedToSetVoLTE":Z
    const/4 v1, 0x1

    move v2, v0

    .end local v25    # "isNeedToSetViLTE":Z
    .restart local v1    # "isNeedToSetViLTE":Z
    goto :goto_b

    .line 190
    :cond_12
    move/from16 v21, v0

    move/from16 v25, v1

    .end local v0    # "isNeedToSetVoLTE":Z
    .end local v1    # "isNeedToSetViLTE":Z
    .restart local v21    # "isNeedToSetVoLTE":Z
    .restart local v25    # "isNeedToSetViLTE":Z
    invoke-static {v12, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_14

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_14

    .line 191
    iget-object v0, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "simSlot["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "] reset voice and video call settings db by simcard change"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 192
    const/4 v0, 0x1

    .line 193
    .end local v21    # "isNeedToSetVoLTE":Z
    .restart local v0    # "isNeedToSetVoLTE":Z
    const/4 v1, 0x1

    .line 194
    .end local v25    # "isNeedToSetViLTE":Z
    .restart local v1    # "isNeedToSetViLTE":Z
    invoke-virtual {v8, v4}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->getPreviousGcfMode(Landroid/content/SharedPreferences;)Z

    move-result v2

    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v21

    move/from16 v26, v0

    .end local v0    # "isNeedToSetVoLTE":Z
    .local v26, "isNeedToSetVoLTE":Z
    invoke-virtual/range {v21 .. v21}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eq v2, v0, :cond_13

    .line 199
    iget-object v0, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v21, v1

    .end local v1    # "isNeedToSetViLTE":Z
    .local v21, "isNeedToSetViLTE":Z
    const-string/jumbo v1, "simSlot["

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mPhoneId:I

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "] reset voice and video call settings db by GCF ON"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    goto :goto_a

    .line 194
    .end local v21    # "isNeedToSetViLTE":Z
    .restart local v1    # "isNeedToSetViLTE":Z
    :cond_13
    move/from16 v21, v1

    .line 203
    .end local v1    # "isNeedToSetViLTE":Z
    .restart local v21    # "isNeedToSetViLTE":Z
    :goto_a
    move/from16 v1, v21

    move/from16 v2, v26

    goto :goto_b

    .end local v26    # "isNeedToSetVoLTE":Z
    .local v21, "isNeedToSetVoLTE":Z
    .restart local v25    # "isNeedToSetViLTE":Z
    :cond_14
    move/from16 v2, v21

    move/from16 v1, v25

    .end local v21    # "isNeedToSetVoLTE":Z
    .end local v25    # "isNeedToSetViLTE":Z
    .restart local v1    # "isNeedToSetViLTE":Z
    .local v2, "isNeedToSetVoLTE":Z
    :goto_b
    iget-object v0, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mContext:Landroid/content/Context;

    sget-object v21, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VILTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 204
    move/from16 v25, v1

    .end local v1    # "isNeedToSetViLTE":Z
    .restart local v25    # "isNeedToSetViLTE":Z
    invoke-virtual/range {v21 .. v21}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getName()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v21, v3

    .end local v3    # "prevMnoname":Ljava/lang/String;
    .local v21, "prevMnoname":Ljava/lang/String;
    iget v3, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mPhoneId:I

    .line 203
    invoke-static {v0, v1, v3}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsUserSetting(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    .line 205
    .local v3, "spValueVideo":I
    iget-object v0, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v26, v4

    .end local v4    # "sp":Landroid/content/SharedPreferences;
    .local v26, "sp":Landroid/content/SharedPreferences;
    const-string/jumbo v4, "simSlot["

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mPhoneId:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "] videocall_type_"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ": ["

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "]"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 207
    iget v0, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/util/OmcCode;->isOutsideOmcCode(I)Z

    move-result v0

    if-nez v0, :cond_15

    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_15

    .line 208
    iget-object v0, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "simSlot["

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mPhoneId:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "] NOT Temporal SIM swapped: Set Video DB - "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 210
    const/4 v0, -0x1

    if-eq v3, v0, :cond_15

    .line 211
    const/4 v0, 0x1

    move v4, v0

    .end local v25    # "isNeedToSetViLTE":Z
    .local v0, "isNeedToSetViLTE":Z
    goto :goto_c

    .line 214
    .end local v0    # "isNeedToSetViLTE":Z
    .restart local v25    # "isNeedToSetViLTE":Z
    :cond_15
    move/from16 v4, v25

    .end local v25    # "isNeedToSetViLTE":Z
    .local v4, "isNeedToSetViLTE":Z
    :goto_c
    iget-object v0, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v22, v3

    .end local v3    # "spValueVideo":I
    .local v22, "spValueVideo":I
    const-string v3, "isNeedToSetVoLTE : "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, "isNeedToSetViLTE : "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 216
    const/4 v0, 0x0

    const/16 v25, -0x1

    move-object/from16 v1, p0

    move/from16 v27, v2

    .end local v2    # "isNeedToSetVoLTE":Z
    .local v27, "isNeedToSetVoLTE":Z
    move v3, v5

    move/from16 v28, v4

    .end local v4    # "isNeedToSetViLTE":Z
    .local v28, "isNeedToSetViLTE":Z
    move/from16 v29, v5

    .end local v5    # "spValueVolte":I
    .local v29, "spValueVolte":I
    move/from16 v5, v22

    move/from16 v30, v6

    .end local v6    # "spValueRcs":I
    .local v30, "spValueRcs":I
    move v6, v0

    move-object/from16 v31, v7

    .end local v7    # "editor":Landroid/content/SharedPreferences$Editor;
    .local v31, "editor":Landroid/content/SharedPreferences$Editor;
    move/from16 v7, v25

    invoke-virtual/range {v1 .. v7}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->setSettingsFromSp(ZIZIZI)V

    .line 218
    iget-object v2, v8, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 220
    :try_start_1
    invoke-virtual {v11}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v8, v0, v12, v1, v9}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;->loadGlobalSettingsFromJson(ZLjava/lang/String;ILandroid/content/ContentValues;)V

    .line 221
    monitor-exit v2

    .line 222
    const/4 v0, 0x1

    return v0

    .line 221
    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    .line 62
    .end local v10    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v11    # "hasSIM":Ljava/lang/Boolean;
    .end local v12    # "newMnoname":Ljava/lang/String;
    .end local v13    # "cscImsSettings":Ljava/lang/Integer;
    .end local v14    # "curImsi":Ljava/lang/String;
    .end local v15    # "prevGcEnabled":Z
    .end local v16    # "roamingHDVoiceOn":I
    .end local v17    # "prevImsi":Ljava/lang/String;
    .end local v18    # "isGcEnabledChange":Z
    .end local v20    # "newGcEnabled":Z
    .end local v21    # "prevMnoname":Ljava/lang/String;
    .end local v22    # "spValueVideo":I
    .end local v23    # "prevGlobalGcEnabled":Z
    .end local v24    # "rcsUserSettingChanged":I
    .end local v26    # "sp":Landroid/content/SharedPreferences;
    .end local v27    # "isNeedToSetVoLTE":Z
    .end local v28    # "isNeedToSetViLTE":Z
    .end local v29    # "spValueVolte":I
    .end local v30    # "spValueRcs":I
    .end local v31    # "editor":Landroid/content/SharedPreferences$Editor;
    :catchall_1
    move-exception v0

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0
.end method
