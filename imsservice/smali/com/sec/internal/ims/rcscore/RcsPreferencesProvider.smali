.class public Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;
.super Landroid/content/ContentProvider;
.source "RcsPreferencesProvider.java"


# static fields
.field private static final AUTHORITY:Ljava/lang/String; = "com.sec.ims.android.rcs"

.field private static final KEY_ENRICHED_CALLING:Ljava/lang/String; = "rcs_enriched_calling"

.field private static final KEY_MASTER_SWICH_VISIBILITY:Ljava/lang/String; = "master_switch"

.field private static final KEY_PERMANENT_DISABLE:Ljava/lang/String; = "permanent_disable_state"

.field private static final KEY_PERMANENT_DISABLE_AVAILABILITY:Ljava/lang/String; = "permanent_disable_availibility"

.field private static final KEY_RCSPROFILE:Ljava/lang/String; = "rcsprofile"

.field private static final KEY_RCS_ENABLED:Ljava/lang/String; = "rcs_enabled"

.field private static final KEY_RCS_NOTIFICATION_SETTING:Ljava/lang/String; = "rcs_connection_preference"

.field private static final KEY_REGISTRATION_STATUS:Ljava/lang/String; = "registration_status"

.field private static final KEY_STATIC_ENABLE_RCS:Ljava/lang/String; = "EnableRCS"

.field private static final KEY_STATIC_ENABLE_RCSCHAT:Ljava/lang/String; = "EnableRCSchat"

.field private static final KEY_SUPPORT_DUAL_RCS:Ljava/lang/String; = "support_dual_rcs"

.field private static final KEY_SUPPORT_DUAL_RCS_SIM1:Ljava/lang/String; = "support_dual_rcs_sim1"

.field private static final KEY_SUPPORT_DUAL_RCS_SIM2:Ljava/lang/String; = "support_dual_rcs_sim2"

.field private static final KEY_USER_ALIAS:Ljava/lang/String; = "user_alias"

.field private static final KEY_VANILLA_APPLIED:Ljava/lang/String; = "vanilla_applied"

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final MATCH_ENRICHED_CALLING:I = 0xb

.field private static final MATCH_HOME_NETWORK:I = 0x2

.field private static final MATCH_PERMANENT_DISABLE:I = 0x4

.field private static final MATCH_PERMANENT_DISABLE_AVAILABILITY:I = 0x6

.field private static final MATCH_RCSPROFILE:I = 0x8

.field private static final MATCH_RCS_ENABLED_STATIC:I = 0xa

.field private static final MATCH_REGISTRATION:I = 0x7

.field private static final MATCH_ROAMING:I = 0x3

.field private static final MATCH_SETTINGS:I = 0x1

.field private static final MATCH_SUPPORT_DUAL_RCS:I = 0x9

.field private static final MATCH_USER_ALIAS:I = 0x5

.field private static final TABLE_ENRICHED_CALLING:Ljava/lang/String; = "rcs_enriched_calling"

.field private static final TABLE_HOME_NETWORK:Ljava/lang/String; = "home_network"

.field private static final TABLE_PERMANENT_DISALBE:Ljava/lang/String; = "permanent_disable_state"

.field private static final TABLE_PERMANENT_DISALBE_AVAILABILITY:Ljava/lang/String; = "permanent_disable_availibility"

.field private static final TABLE_PREFERENCES:Ljava/lang/String; = "preferences"

.field private static final TABLE_RCSPROFILE:Ljava/lang/String; = "rcsprofile"

.field private static final TABLE_RCS_ENABLED_STATIC:Ljava/lang/String; = "rcs_enabled_static"

.field private static final TABLE_REGISTRATION:Ljava/lang/String; = "registration"

.field private static final TABLE_ROAMING:Ljava/lang/String; = "roaming"

.field private static final TABLE_SUPPORT_DUAL_RCS:Ljava/lang/String; = "support_dual_rcs"

.field private static final sUriMatcher:Landroid/content/UriMatcher;


# instance fields
.field private mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 39
    const-class v0, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->LOG_TAG:Ljava/lang/String;

    .line 83
    new-instance v0, Landroid/content/UriMatcher;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Landroid/content/UriMatcher;-><init>(I)V

    sput-object v0, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->sUriMatcher:Landroid/content/UriMatcher;

    .line 90
    sget-object v0, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->sUriMatcher:Landroid/content/UriMatcher;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 93
    const-string/jumbo v2, "preferences"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    const/16 v3, 0x2f

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 95
    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 90
    const-string v5, "com.sec.ims.android.rcs"

    invoke-virtual {v0, v5, v1, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 98
    sget-object v0, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->sUriMatcher:Landroid/content/UriMatcher;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 101
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 103
    const/4 v2, 0x5

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 98
    invoke-virtual {v0, v5, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 106
    sget-object v0, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v1, "home_network"

    const/4 v2, 0x2

    invoke-virtual {v0, v5, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 107
    sget-object v0, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v1, "roaming"

    const/4 v2, 0x3

    invoke-virtual {v0, v5, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 108
    sget-object v0, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v1, "permanent_disable_state"

    const/4 v2, 0x4

    invoke-virtual {v0, v5, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 109
    sget-object v0, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v1, "permanent_disable_availibility"

    const/4 v2, 0x6

    invoke-virtual {v0, v5, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 111
    sget-object v0, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v1, "registration"

    const/4 v2, 0x7

    invoke-virtual {v0, v5, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 112
    sget-object v0, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v1, "rcsprofile"

    const/16 v2, 0x8

    invoke-virtual {v0, v5, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 113
    sget-object v0, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v1, "support_dual_rcs"

    const/16 v2, 0x9

    invoke-virtual {v0, v5, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 114
    sget-object v0, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v1, "rcs_enabled_static"

    const/16 v2, 0xa

    invoke-virtual {v0, v5, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 115
    sget-object v0, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v1, "rcs_enriched_calling"

    const/16 v2, 0xb

    invoke-virtual {v0, v5, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 116
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 38
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    .line 85
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->mContext:Landroid/content/Context;

    return-void
.end method

.method private createMultiValueCursor([Ljava/lang/String;[Ljava/lang/Integer;)Landroid/database/Cursor;
    .locals 2
    .param p1, "keys"    # [Ljava/lang/String;
    .param p2, "values"    # [Ljava/lang/Integer;

    .line 313
    new-instance v0, Landroid/database/MatrixCursor;

    array-length v1, p1

    invoke-direct {v0, p1, v1}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;I)V

    .line 314
    .local v0, "c":Landroid/database/MatrixCursor;
    invoke-virtual {v0, p2}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 315
    return-object v0
.end method

.method private createMultiValueCursor([Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
    .locals 2
    .param p1, "keys"    # [Ljava/lang/String;
    .param p2, "values"    # [Ljava/lang/String;

    .line 319
    new-instance v0, Landroid/database/MatrixCursor;

    array-length v1, p1

    invoke-direct {v0, p1, v1}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;I)V

    .line 320
    .local v0, "c":Landroid/database/MatrixCursor;
    invoke-virtual {v0, p2}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 321
    return-object v0
.end method

.method private createSingleValueCursor(Ljava/lang/String;Ljava/lang/Integer;)Landroid/database/Cursor;
    .locals 4
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/Integer;

    .line 293
    new-instance v0, Landroid/database/MatrixCursor;

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-direct {v0, v2, v1}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;I)V

    .line 296
    .local v0, "c":Landroid/database/MatrixCursor;
    new-array v1, v1, [Ljava/lang/Integer;

    aput-object p2, v1, v3

    invoke-virtual {v0, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 299
    return-object v0
.end method

.method private createSingleValueCursor(Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 4
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .line 303
    new-instance v0, Landroid/database/MatrixCursor;

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-direct {v0, v2, v1}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;I)V

    .line 306
    .local v0, "c":Landroid/database/MatrixCursor;
    new-array v1, v1, [Ljava/lang/String;

    aput-object p2, v1, v3

    invoke-virtual {v0, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 309
    return-object v0
.end method

.method private getRcsEnabledStatic(I)[Ljava/lang/String;
    .locals 16
    .param p1, "phoneId"    # I

    .line 374
    move-object/from16 v0, p0

    move/from16 v1, p1

    const/4 v2, 0x0

    .line 375
    .local v2, "isEnableRcs":Z
    const/4 v3, 0x0

    .line 378
    .local v3, "isEnableRcsChat":Z
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->isSimMobilityFeatureEnabled()Z

    move-result v4

    const/4 v5, 0x1

    const/4 v6, 0x2

    const-string v7, ", rcschat = "

    const-string/jumbo v8, "true"

    const/4 v9, 0x0

    const-string v10, "false"

    if-eqz v4, :cond_4

    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/config/ImsUtil;->isSimMobilityActivated(I)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 379
    iget-object v4, v0, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->mContext:Landroid/content/Context;

    invoke-static {v4, v1}, Lcom/sec/internal/ims/settings/ImsProfileLoaderInternal;->getProfileList(Landroid/content/Context;I)Ljava/util/List;

    move-result-object v4

    .line 380
    .local v4, "profileList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/settings/ImsProfile;>;"
    if-eqz v4, :cond_1

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v11

    if-lez v11, :cond_1

    .line 381
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_0
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_1

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/sec/ims/settings/ImsProfile;

    .line 382
    .local v12, "profile":Lcom/sec/ims/settings/ImsProfile;
    if-eqz v12, :cond_0

    invoke-virtual {v12}, Lcom/sec/ims/settings/ImsProfile;->getEnableRcs()Z

    move-result v13

    if-eqz v13, :cond_0

    .line 383
    invoke-virtual {v12}, Lcom/sec/ims/settings/ImsProfile;->getEnableRcs()Z

    move-result v2

    .line 384
    invoke-virtual {v12}, Lcom/sec/ims/settings/ImsProfile;->getEnableRcsChat()Z

    move-result v3

    .line 385
    goto :goto_1

    .line 387
    .end local v12    # "profile":Lcom/sec/ims/settings/ImsProfile;
    :cond_0
    goto :goto_0

    .line 390
    :cond_1
    :goto_1
    sget-object v11, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "getRcsEnabledStatic: SimMobility, rcs = "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v11, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 392
    new-array v6, v6, [Ljava/lang/String;

    .line 393
    if-eqz v2, :cond_2

    move-object v7, v8

    goto :goto_2

    :cond_2
    move-object v7, v10

    :goto_2
    aput-object v7, v6, v9

    .line 394
    if-eqz v3, :cond_3

    goto :goto_3

    :cond_3
    move-object v8, v10

    :goto_3
    aput-object v8, v6, v5

    .line 392
    return-object v6

    .line 399
    .end local v4    # "profileList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/settings/ImsProfile;>;"
    :cond_4
    sget-object v4, Lcom/sec/internal/ims/util/Mno;->MOCK_MNO_PROPERTY:Ljava/lang/String;

    const-string v11, ""

    invoke-static {v4, v11}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 400
    .local v4, "operator":Ljava/lang/String;
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_5

    .line 401
    iget-object v11, v0, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->mContext:Landroid/content/Context;

    .line 402
    const-string/jumbo v12, "phone"

    invoke-virtual {v11, v12}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/telephony/TelephonyManager;

    .line 403
    .local v11, "tm":Landroid/telephony/TelephonyManager;
    invoke-virtual {v11}, Landroid/telephony/TelephonyManager;->getSimOperator()Ljava/lang/String;

    move-result-object v4

    .line 405
    .end local v11    # "tm":Landroid/telephony/TelephonyManager;
    :cond_5
    sget-object v11, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "getRcsEnabledStatic: operator = "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 407
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_6

    .line 408
    sget-object v5, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->LOG_TAG:Ljava/lang/String;

    const-string v6, "getRcsEnabledStatic: operator is empty, rcs = false, rcschat = false"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 409
    filled-new-array {v10, v10}, [Ljava/lang/String;

    move-result-object v5

    return-object v5

    .line 414
    :cond_6
    iget-object v11, v0, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->mContext:Landroid/content/Context;

    invoke-static {v11}, Lcom/sec/internal/ims/util/Mno;->fromSim(Landroid/content/Context;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v11

    .line 415
    .local v11, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-static {v11}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsEur(Lcom/sec/internal/ims/util/Mno;)Z

    move-result v12

    if-eqz v12, :cond_7

    .line 416
    iget-object v7, v0, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->mContext:Landroid/content/Context;

    invoke-static {v7, v1}, Lcom/sec/internal/ims/rcs/util/RcsUtils$UiUtils;->isRcsEnabledinSettings(Landroid/content/Context;I)Z

    move-result v2

    .line 417
    move v3, v2

    goto :goto_4

    .line 419
    :cond_7
    invoke-static {v4, v1}, Lcom/sec/internal/ims/util/CscParser;->getCscImsSetting(Ljava/lang/String;I)Landroid/content/ContentValues;

    move-result-object v12

    .line 420
    .local v12, "cscSettings":Landroid/content/ContentValues;
    if-eqz v12, :cond_8

    invoke-virtual {v12}, Landroid/content/ContentValues;->size()I

    move-result v13

    if-lez v13, :cond_8

    .line 421
    const-string v13, "EnableRCS"

    .line 422
    .local v13, "enableRcs":Ljava/lang/String;
    const-string v14, "EnableRCSchat"

    .line 424
    .local v14, "enableRcsChat":Ljava/lang/String;
    invoke-static {v12, v13, v9}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v2

    .line 425
    invoke-static {v12, v14, v9}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v3

    .line 426
    sget-object v15, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "getRcsEnabledStatic: Customer, rcs = "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v15, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 427
    .end local v13    # "enableRcs":Ljava/lang/String;
    .end local v14    # "enableRcsChat":Ljava/lang/String;
    goto :goto_4

    .line 428
    :cond_8
    sget-object v5, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->LOG_TAG:Ljava/lang/String;

    const-string v7, "getRcsEnabledStatic: cscSettings is null, rcs = false, rcschat = false"

    invoke-static {v5, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 431
    .end local v12    # "cscSettings":Landroid/content/ContentValues;
    :goto_4
    new-array v5, v6, [Ljava/lang/String;

    .line 432
    if-eqz v2, :cond_9

    move-object v6, v8

    goto :goto_5

    :cond_9
    move-object v6, v10

    :goto_5
    const/4 v7, 0x0

    aput-object v6, v5, v7

    .line 433
    if-eqz v3, :cond_a

    goto :goto_6

    :cond_a
    move-object v8, v10

    :goto_6
    const/4 v6, 0x1

    aput-object v8, v5, v6

    .line 431
    return-object v5
.end method

.method private getSupportDualRcs()[Ljava/lang/Integer;
    .locals 7

    .line 362
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils$DualRcs;->isDualRcsReg()Z

    move-result v0

    .line 363
    .local v0, "supportDualRcs":Z
    iget-object v1, p0, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/sec/internal/ims/rcs/util/RcsUtils$DualRcs;->isRegAllowed(Landroid/content/Context;I)Z

    move-result v1

    .line 364
    .local v1, "supportDualRcsSim1":Z
    iget-object v3, p0, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->mContext:Landroid/content/Context;

    const/4 v4, 0x1

    invoke-static {v3, v4}, Lcom/sec/internal/ims/rcs/util/RcsUtils$DualRcs;->isRegAllowed(Landroid/content/Context;I)Z

    move-result v3

    .line 366
    .local v3, "supportDualRcsSim2":Z
    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Integer;

    .line 367
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v2

    .line 368
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v5, v4

    const/4 v2, 0x2

    .line 369
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v5, v2

    .line 366
    return-object v5
.end method

.method private isRcsRegistered(I)Z
    .locals 1
    .param p1, "phoneId"    # I

    .line 350
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->isRcsRegistered(I)Z

    move-result v0

    return v0
.end method

.method private queryEnrichedCalling(I)Ljava/lang/Integer;
    .locals 3
    .param p1, "phoneId"    # I

    .line 438
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 439
    .local v0, "isEnrichedCalling":Ljava/lang/Boolean;
    iget-object v1, p0, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->mContext:Landroid/content/Context;

    invoke-static {v1, p1}, Lcom/sec/internal/ims/rcs/util/RcsUtils$UiUtils;->isRcsEnabledEnrichedCalling(Landroid/content/Context;I)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 440
    new-instance v1, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    return-object v1
.end method

.method private queryUserAlias(I)Ljava/lang/String;
    .locals 2
    .param p1, "phoneId"    # I

    .line 333
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    const-class v1, Lcom/sec/internal/ims/im/ImModule;

    .line 334
    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    .line 333
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImModule;

    .line 335
    .local v0, "imModule":Lcom/sec/internal/ims/im/ImModule;
    if-eqz v0, :cond_0

    .line 336
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ImModule;->getUserAliasFromPreference(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 338
    :cond_0
    const-string v1, ""

    return-object v1
.end method

.method private readCurrentSettingsValues(I)[Ljava/lang/Integer;
    .locals 7
    .param p1, "phoneId"    # I

    .line 268
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 270
    .local v1, "isEnabledByUser":Ljava/lang/Boolean;
    :try_start_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v2

    const-string/jumbo v3, "rcs_user_setting"

    invoke-virtual {v2, v3, p1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->isServiceEnabledByPhoneId(Ljava/lang/String;I)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    move-object v1, v2

    .line 271
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->isRcsEnabledByPhoneId(I)Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 274
    goto :goto_0

    .line 272
    :catch_0
    move-exception v2

    .line 273
    .local v2, "e":Landroid/os/RemoteException;
    invoke-virtual {v2}, Landroid/os/RemoteException;->printStackTrace()V

    .line 276
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->isRcsEnabledByPhoneId(I)Z

    move-result v2

    const/4 v3, 0x1

    xor-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 277
    .local v2, "isVanillaApplied":Ljava/lang/Boolean;
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    .line 280
    .local v4, "isMasterSwitchVisible":Ljava/lang/Boolean;
    :try_start_1
    iget-object v5, p0, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->mContext:Landroid/content/Context;

    invoke-static {v5, p1}, Lcom/sec/internal/ims/rcs/util/RcsUtils$UiUtils;->isMasterSwitchVisible(Landroid/content/Context;I)Z

    move-result v5

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1

    move-object v4, v5

    .line 283
    goto :goto_1

    .line 281
    :catch_1
    move-exception v5

    .line 282
    .local v5, "e":Landroid/os/RemoteException;
    invoke-virtual {v5}, Landroid/os/RemoteException;->printStackTrace()V

    .line 285
    .end local v5    # "e":Landroid/os/RemoteException;
    :goto_1
    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Integer;

    .line 286
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v0

    .line 287
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v5, v3

    const/4 v0, 0x2

    .line 288
    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v5, v0

    .line 285
    return-object v5
.end method

.method private updateRCSSetting(ZI)V
    .locals 1
    .param p1, "enabled"    # Z
    .param p2, "phoneId"    # I

    .line 355
    :try_start_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->enableRcsByPhoneId(ZI)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 358
    goto :goto_0

    .line 356
    :catch_0
    move-exception v0

    .line 357
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 359
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method

.method private updateUserAlias(ILjava/lang/String;)V
    .locals 2
    .param p1, "phoneId"    # I
    .param p2, "alias"    # Ljava/lang/String;

    .line 325
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    const-class v1, Lcom/sec/internal/ims/im/ImModule;

    .line 326
    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    .line 325
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImModule;

    .line 327
    .local v0, "imModule":Lcom/sec/internal/ims/im/ImModule;
    if-eqz v0, :cond_0

    .line 328
    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/im/ImModule;->setUserAlias(ILjava/lang/String;)V

    .line 330
    :cond_0
    return-void
.end method


# virtual methods
.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 1
    .param p1, "arg0"    # Landroid/net/Uri;
    .param p2, "arg1"    # Ljava/lang/String;
    .param p3, "arg2"    # [Ljava/lang/String;

    .line 121
    const/4 v0, 0x0

    return v0
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 1
    .param p1, "arg0"    # Landroid/net/Uri;

    .line 127
    const/4 v0, 0x0

    return-object v0
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 1
    .param p1, "arg0"    # Landroid/net/Uri;
    .param p2, "arg1"    # Landroid/content/ContentValues;

    .line 133
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()Z
    .locals 1

    .line 140
    invoke-virtual {p0}, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->mContext:Landroid/content/Context;

    .line 142
    const/4 v0, 0x0

    return v0
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 6
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "projection"    # [Ljava/lang/String;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;
    .param p5, "sortOrder"    # Ljava/lang/String;

    .line 148
    sget-object v0, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->sUriMatcher:Landroid/content/UriMatcher;

    invoke-virtual {v0, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v0

    .line 149
    .local v0, "code":I
    sget-object v1, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "query ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, "] match ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    const/4 v1, 0x0

    .line 152
    .local v1, "phoneId":I
    const-string/jumbo v2, "persist.radio.multisim.config"

    invoke-static {v2}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "dsds"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 153
    iget-object v2, p0, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->mContext:Landroid/content/Context;

    invoke-static {v2}, Landroid/telephony/SubscriptionManager;->from(Landroid/content/Context;)Landroid/telephony/SubscriptionManager;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/ims/extensions/Extensions$SubscriptionManager;->getDefaultDataPhoneId(Landroid/telephony/SubscriptionManager;)I

    move-result v1

    .line 156
    :cond_0
    invoke-virtual {p1}, Landroid/net/Uri;->getFragment()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {p1}, Landroid/net/Uri;->getFragment()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "simslot"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 157
    invoke-virtual {p1}, Landroid/net/Uri;->getFragment()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x7

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->getNumericValue(C)I

    move-result v1

    .line 160
    :cond_1
    const/4 v2, 0x0

    .line 161
    .local v2, "cursor":Landroid/database/Cursor;
    const/4 v3, 0x0

    const/4 v4, 0x1

    const-string/jumbo v5, "rcs_connection_preference"

    packed-switch v0, :pswitch_data_0

    .line 221
    sget-object v3, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "query: uri not implemented: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1

    .line 217
    :pswitch_0
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->queryEnrichedCalling(I)Ljava/lang/Integer;

    move-result-object v3

    const-string/jumbo v4, "rcs_enriched_calling"

    invoke-direct {p0, v4, v3}, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->createSingleValueCursor(Ljava/lang/String;Ljava/lang/Integer;)Landroid/database/Cursor;

    move-result-object v2

    .line 218
    goto/16 :goto_1

    .line 210
    :pswitch_1
    const-string v3, "EnableRCS"

    const-string v4, "EnableRCSchat"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    .line 213
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->getRcsEnabledStatic(I)[Ljava/lang/String;

    move-result-object v4

    .line 210
    invoke-direct {p0, v3, v4}, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->createMultiValueCursor([Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 214
    goto/16 :goto_1

    .line 202
    :pswitch_2
    const-string/jumbo v3, "support_dual_rcs"

    const-string/jumbo v4, "support_dual_rcs_sim1"

    const-string/jumbo v5, "support_dual_rcs_sim2"

    filled-new-array {v3, v4, v5}, [Ljava/lang/String;

    move-result-object v3

    .line 206
    invoke-direct {p0}, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->getSupportDualRcs()[Ljava/lang/Integer;

    move-result-object v4

    .line 202
    invoke-direct {p0, v3, v4}, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->createMultiValueCursor([Ljava/lang/String;[Ljava/lang/Integer;)Landroid/database/Cursor;

    move-result-object v2

    .line 207
    goto/16 :goto_1

    .line 190
    :pswitch_3
    const-string v3, ""

    .line 193
    .local v3, "rcsprofile":Ljava/lang/String;
    :try_start_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v4

    invoke-virtual {v4, v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRcsProfileType(I)Ljava/lang/String;

    move-result-object v4
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v3, v4

    .line 196
    goto :goto_0

    .line 194
    :catch_0
    move-exception v4

    .line 195
    .local v4, "e":Landroid/os/RemoteException;
    invoke-virtual {v4}, Landroid/os/RemoteException;->printStackTrace()V

    .line 198
    .end local v4    # "e":Landroid/os/RemoteException;
    :goto_0
    const-string/jumbo v4, "rcsprofile"

    invoke-direct {p0, v4, v3}, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->createSingleValueCursor(Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 199
    goto :goto_1

    .line 186
    .end local v3    # "rcsprofile":Ljava/lang/String;
    :pswitch_4
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->isRcsRegistered(I)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string/jumbo v4, "registration_status"

    invoke-direct {p0, v4, v3}, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->createSingleValueCursor(Ljava/lang/String;Ljava/lang/Integer;)Landroid/database/Cursor;

    move-result-object v2

    .line 187
    goto :goto_1

    .line 180
    :pswitch_5
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string/jumbo v4, "permanent_disable_availibility"

    invoke-direct {p0, v4, v3}, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->createSingleValueCursor(Ljava/lang/String;Ljava/lang/Integer;)Landroid/database/Cursor;

    move-result-object v2

    .line 181
    goto :goto_1

    .line 183
    :pswitch_6
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->queryUserAlias(I)Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "user_alias"

    invoke-direct {p0, v4, v3}, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->createSingleValueCursor(Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 184
    goto :goto_1

    .line 177
    :pswitch_7
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string/jumbo v4, "permanent_disable_state"

    invoke-direct {p0, v4, v3}, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->createSingleValueCursor(Ljava/lang/String;Ljava/lang/Integer;)Landroid/database/Cursor;

    move-result-object v2

    .line 178
    goto :goto_1

    .line 174
    :pswitch_8
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {p0, v5, v3}, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->createSingleValueCursor(Ljava/lang/String;Ljava/lang/Integer;)Landroid/database/Cursor;

    move-result-object v2

    .line 175
    goto :goto_1

    .line 170
    :pswitch_9
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {p0, v5, v3}, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->createSingleValueCursor(Ljava/lang/String;Ljava/lang/Integer;)Landroid/database/Cursor;

    move-result-object v2

    .line 172
    goto :goto_1

    .line 163
    :pswitch_a
    const-string/jumbo v3, "rcs_enabled"

    const-string/jumbo v4, "vanilla_applied"

    const-string v5, "master_switch"

    filled-new-array {v3, v4, v5}, [Ljava/lang/String;

    move-result-object v3

    .line 167
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->readCurrentSettingsValues(I)[Ljava/lang/Integer;

    move-result-object v4

    .line 163
    invoke-direct {p0, v3, v4}, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->createMultiValueCursor([Ljava/lang/String;[Ljava/lang/Integer;)Landroid/database/Cursor;

    move-result-object v2

    .line 168
    nop

    .line 223
    :goto_1
    return-object v2

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 6
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;
    .param p3, "arg2"    # Ljava/lang/String;
    .param p4, "arg3"    # [Ljava/lang/String;

    .line 228
    sget-object v0, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "update: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 229
    const/4 v0, 0x0

    .line 231
    .local v0, "result":I
    const/4 v1, 0x0

    .line 233
    .local v1, "phoneId":I
    const-string/jumbo v2, "persist.radio.multisim.config"

    invoke-static {v2}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "dsds"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 234
    iget-object v2, p0, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->mContext:Landroid/content/Context;

    invoke-static {v2}, Landroid/telephony/SubscriptionManager;->from(Landroid/content/Context;)Landroid/telephony/SubscriptionManager;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/ims/extensions/Extensions$SubscriptionManager;->getDefaultDataPhoneId(Landroid/telephony/SubscriptionManager;)I

    move-result v1

    .line 237
    :cond_0
    invoke-virtual {p1}, Landroid/net/Uri;->getFragment()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {p1}, Landroid/net/Uri;->getFragment()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "simslot"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 238
    invoke-virtual {p1}, Landroid/net/Uri;->getFragment()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x7

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->getNumericValue(C)I

    move-result v1

    .line 241
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->sUriMatcher:Landroid/content/UriMatcher;

    invoke-virtual {v2, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_3

    const/4 v3, 0x5

    if-eq v2, v3, :cond_2

    .line 259
    sget-object v2, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "update: uri not implemented: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 251
    :cond_2
    const-string/jumbo v2, "user_alias"

    invoke-virtual {p2, v2}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 252
    invoke-virtual {p2, v2}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 253
    .local v2, "alias":Ljava/lang/String;
    sget-object v3, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "User alias: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v1, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 254
    invoke-direct {p0, v1, v2}, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->updateUserAlias(ILjava/lang/String;)V

    .line 255
    const/4 v0, 0x1

    .line 256
    .end local v2    # "alias":Ljava/lang/String;
    goto :goto_1

    .line 243
    :cond_3
    const-string/jumbo v2, "rcs_enabled"

    invoke-virtual {p2, v2}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 244
    const/4 v3, 0x0

    .line 245
    .local v3, "enabled":Z
    invoke-virtual {p2, v2}, Landroid/content/ContentValues;->getAsBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v4

    if-eqz v4, :cond_4

    invoke-virtual {p2, v2}, Landroid/content/ContentValues;->getAsBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    goto :goto_0

    :cond_4
    const/4 v2, 0x0

    .line 246
    .end local v3    # "enabled":Z
    .local v2, "enabled":Z
    :goto_0
    invoke-direct {p0, v2, v1}, Lcom/sec/internal/ims/rcscore/RcsPreferencesProvider;->updateRCSSetting(ZI)V

    .line 247
    const/4 v0, 0x1

    .line 261
    .end local v2    # "enabled":Z
    :cond_5
    :goto_1
    return v0
.end method
