.class public Lcom/sec/internal/ims/rcs/util/RcsUtils$UiUtils;
.super Ljava/lang/Object;
.source "RcsUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/rcs/util/RcsUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "UiUtils"
.end annotation


# static fields
.field public static final RCS_PREF_ALWAYS_ASK:I = 0x2

.field public static final RCS_PREF_ALWAYS_CONNECT:I = 0x1

.field public static final RCS_PREF_NEVER:I

.field private static mGlobalSettingRepo:Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

.field private static mHasRcsUserConsent:Z

.field private static mRcsPdnDialog:Landroid/app/AlertDialog;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 118
    const/4 v0, 0x0

    sput-boolean v0, Lcom/sec/internal/ims/rcs/util/RcsUtils$UiUtils;->mHasRcsUserConsent:Z

    .line 119
    const/4 v0, 0x0

    sput-object v0, Lcom/sec/internal/ims/rcs/util/RcsUtils$UiUtils;->mRcsPdnDialog:Landroid/app/AlertDialog;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 117
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100(Landroid/content/Context;IZI)V
    .locals 0
    .param p0, "x0"    # Landroid/content/Context;
    .param p1, "x1"    # I
    .param p2, "x2"    # Z
    .param p3, "x3"    # I

    .line 117
    invoke-static {p0, p1, p2, p3}, Lcom/sec/internal/ims/rcs/util/RcsUtils$UiUtils;->setRcsPrefValue(Landroid/content/Context;IZI)V

    return-void
.end method

.method static synthetic access$202(Z)Z
    .locals 0
    .param p0, "x0"    # Z

    .line 117
    sput-boolean p0, Lcom/sec/internal/ims/rcs/util/RcsUtils$UiUtils;->mHasRcsUserConsent:Z

    return p0
.end method

.method private static createRcsPdnPrefClickListener(Landroid/content/Context;ZI)Landroid/content/DialogInterface$OnClickListener;
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "isRoaming"    # Z
    .param p2, "pref"    # I

    .line 287
    new-instance v0, Lcom/sec/internal/ims/rcs/util/RcsUtils$UiUtils$1;

    invoke-direct {v0, p2, p1, p0}, Lcom/sec/internal/ims/rcs/util/RcsUtils$UiUtils$1;-><init>(IZLandroid/content/Context;)V

    return-object v0
.end method

.method public static getRcsUserConsent(Landroid/content/Context;Lcom/sec/internal/ims/util/os/ITelephonyManager;I)Z
    .locals 8
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "tm"    # Lcom/sec/internal/ims/util/os/ITelephonyManager;
    .param p2, "phoneId"    # I

    .line 248
    const/4 v0, 0x1

    .line 249
    .local v0, "roamPref":I
    const/4 v1, 0x1

    .line 250
    .local v1, "homePref":I
    const/4 v2, 0x1

    const-string/jumbo v3, "rcs_roaming_pref"

    invoke-static {p0, p2, v3, v2}, Lcom/sec/ims/settings/UserConfiguration;->getUserConfig(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v0

    .line 252
    const-string/jumbo v3, "rcs_home_pref"

    invoke-static {p0, p2, v3, v2}, Lcom/sec/ims/settings/UserConfiguration;->getUserConfig(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v1

    .line 254
    invoke-interface {p1}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isNetworkRoaming()Z

    move-result v3

    .line 255
    .local v3, "isRoaming":Z
    if-eqz v3, :cond_0

    move v4, v0

    goto :goto_0

    :cond_0
    move v4, v1

    .line 257
    .local v4, "rcsConnectPref":I
    :goto_0
    sget-boolean v5, Lcom/sec/internal/ims/rcs/util/RcsUtils$UiUtils;->mHasRcsUserConsent:Z

    const/4 v6, 0x0

    if-eqz v5, :cond_1

    .line 259
    sput-boolean v6, Lcom/sec/internal/ims/rcs/util/RcsUtils$UiUtils;->mHasRcsUserConsent:Z

    .line 260
    return v2

    .line 263
    :cond_1
    if-nez v4, :cond_3

    .line 264
    invoke-static {p2}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v5

    .line 265
    .local v5, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-virtual {v5}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v7

    if-eqz v7, :cond_2

    .line 266
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils;->access$000()Ljava/lang/String;

    move-result-object v6

    const-string v7, "getRcsUserConsent: set RCS preference to ALWAYS_CONNECT for KOR"

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 267
    invoke-static {p0, p2, v3, v2}, Lcom/sec/internal/ims/rcs/util/RcsUtils$UiUtils;->setRcsPrefValue(Landroid/content/Context;IZI)V

    .line 268
    return v2

    .line 270
    :cond_2
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils;->access$000()Ljava/lang/String;

    move-result-object v2

    const-string v7, "getRcsUserConsent: not allowed as per RCS preference"

    invoke-static {v2, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 271
    return v6

    .line 272
    .end local v5    # "mno":Lcom/sec/internal/ims/util/Mno;
    :cond_3
    const/4 v5, 0x2

    if-ne v4, v5, :cond_5

    .line 273
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils;->access$000()Ljava/lang/String;

    move-result-object v2

    const-string v5, "getRcsUserConsent: asking for RCS user\'s consent before connecting PDN."

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 275
    invoke-static {p0}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isMobileDataOn(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-static {p0, v6}, Lcom/sec/internal/ims/config/ImsUtil;->getAirplaneModeStatus(Landroid/content/Context;Z)Z

    move-result v2

    if-nez v2, :cond_4

    .line 276
    invoke-static {p0, v3}, Lcom/sec/internal/ims/rcs/util/RcsUtils$UiUtils;->showPdnConfirmation(Landroid/content/Context;Z)V

    .line 278
    :cond_4
    return v6

    .line 282
    :cond_5
    return v2
.end method

.method public static isMasterSwitchVisible(Landroid/content/Context;I)Z
    .locals 7
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "phoneId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 128
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 129
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->isSimAvailable()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 134
    :cond_0
    nop

    .line 135
    const-string/jumbo v2, "rcs_show_master_switch"

    invoke-static {p0, p1, v2, v1}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v2

    .line 136
    .local v2, "mIsVisible":Z
    invoke-static {p0, p1}, Lcom/sec/internal/ims/rcs/util/RcsUtils$UiUtils;->isRcsEnabledinSettings(Landroid/content/Context;I)Z

    move-result v3

    .line 138
    .local v3, "rcsEnabled":Z
    new-instance v4, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    invoke-direct {v4, p0, p1}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;-><init>(Landroid/content/Context;I)V

    sput-object v4, Lcom/sec/internal/ims/rcs/util/RcsUtils$UiUtils;->mGlobalSettingRepo:Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    .line 139
    sget-object v4, Lcom/sec/internal/ims/rcs/util/RcsUtils$UiUtils;->mGlobalSettingRepo:Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    if-eqz v4, :cond_1

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->getGlobalGcEnabled()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 140
    const/4 v3, 0x1

    .line 142
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils;->access$000()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "isMasterSwitchVisible: mIsVisible= "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, ", rcsEnabled= "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, p1, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 144
    if-eqz v2, :cond_2

    if-eqz v3, :cond_2

    const/4 v1, 0x1

    :cond_2
    return v1

    .line 130
    .end local v2    # "mIsVisible":Z
    .end local v3    # "rcsEnabled":Z
    :cond_3
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils;->access$000()Ljava/lang/String;

    move-result-object v2

    const-string v3, "isRcsEnabledInCustomer: Sim is not available"

    invoke-static {v2, p1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 131
    return v1
.end method

.method public static isPctMode()Z
    .locals 2

    .line 189
    const-string/jumbo v0, "persist.ims.pctmode"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 190
    const/4 v0, 0x1

    return v0

    .line 192
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static isRcsEnabledEnrichedCalling(Landroid/content/Context;I)Z
    .locals 4
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "phoneId"    # I

    .line 233
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 234
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->isSimAvailable()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 239
    :cond_0
    const-string/jumbo v2, "rcs_enriched_calling"

    invoke-static {p0, p1, v2, v1}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v1

    .line 241
    .local v1, "isEnrichedCalling":Z
    return v1

    .line 235
    .end local v1    # "isEnrichedCalling":Z
    :cond_1
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils;->access$000()Ljava/lang/String;

    move-result-object v2

    const-string v3, "isRcsEnabledInCustomer: Sim is not available"

    invoke-static {v2, p1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 236
    return v1
.end method

.method private static isRcsEnabledInCustomer(Landroid/content/Context;I)Z
    .locals 6
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "phoneId"    # I

    .line 169
    const/4 v0, 0x0

    .line 170
    .local v0, "isEnableRcs":Z
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    .line 172
    .local v1, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    invoke-static {p0, v1}, Lcom/sec/internal/ims/util/CscParser;->getCscImsSetting(Landroid/content/Context;Lcom/sec/internal/ims/imsservice/ISimManager;)Landroid/content/ContentValues;

    move-result-object v2

    .line 175
    .local v2, "cscImsSetting":Landroid/content/ContentValues;
    if-nez v2, :cond_0

    .line 176
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils;->access$000()Ljava/lang/String;

    move-result-object v3

    const-string v4, "isRcsEnabledInCustomer: no MPS setting"

    invoke-static {v3, p1, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 177
    return v0

    .line 180
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils;->access$000()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isRcsEnabledInCustomer: cscSettings : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/content/ContentValues;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, p1, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 182
    const/4 v3, 0x0

    const-string v4, "EnableRCS"

    invoke-static {v2, v4, v3}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v0

    .line 185
    return v0
.end method

.method public static isRcsEnabledinSettings(Landroid/content/Context;I)Z
    .locals 7
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "phoneId"    # I

    .line 148
    invoke-static {p0, p1}, Lcom/sec/internal/ims/rcs/util/RcsUtils$UiUtils;->isRcsEnabledInCustomer(Landroid/content/Context;I)Z

    move-result v0

    .line 149
    .local v0, "rcsEnabled":Z
    if-nez v0, :cond_0

    .line 150
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils;->access$000()Ljava/lang/String;

    move-result-object v1

    const-string v2, "isRcsEnabledinSettings: RCS/RCSChat are false."

    invoke-static {v1, p1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 151
    const/4 v1, 0x0

    return v1

    .line 154
    :cond_0
    invoke-static {}, Lcom/samsung/android/feature/SemCscFeature;->getInstance()Lcom/samsung/android/feature/SemCscFeature;

    move-result-object v1

    .line 155
    const-string v2, "CscFeature_GMS_SetClientIDBaseMs"

    invoke-virtual {v1, p1, v2}, Lcom/samsung/android/feature/SemCscFeature;->getString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "samsung"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    .line 156
    .local v1, "SupportCarrierVersion":Z
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils;->access$000()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SupportCarrierVersion : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, p1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 157
    if-nez v1, :cond_1

    .line 158
    invoke-static {p1}, Lcom/sec/internal/ims/util/OmcCode;->getNWCode(I)Ljava/lang/String;

    move-result-object v2

    .line 159
    .local v2, "nwCode":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->get()Ljava/lang/String;

    move-result-object v3

    .line 160
    .local v3, "salesCode":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils;->access$000()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "isMasterSwitchVisible: nwCode = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " , salesCode = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, p1, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 161
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 164
    .end local v2    # "nwCode":Ljava/lang/String;
    .end local v3    # "salesCode":Ljava/lang/String;
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils;->access$000()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isRcsEnabledinSettings: rcsEnabled is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, p1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 165
    return v0
.end method

.method public static isSameRcsOperator(Lcom/sec/ims/settings/ImsProfile;Lcom/sec/ims/settings/ImsProfile;)Z
    .locals 8
    .param p0, "profile"    # Lcom/sec/ims/settings/ImsProfile;
    .param p1, "otherSlotProfile"    # Lcom/sec/ims/settings/ImsProfile;

    .line 197
    invoke-virtual {p0}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v0

    .line 198
    .local v0, "mnoName":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/sec/ims/settings/ImsProfile;->getRcsConfigMark()Ljava/lang/String;

    move-result-object v1

    .line 199
    .local v1, "rcsConfigMark":Ljava/lang/String;
    const-string v2, ""

    .line 200
    .local v2, "otherSlotMnoName":Ljava/lang/String;
    const-string v3, ""

    .line 202
    .local v3, "otherSlotRcsConfigMark":Ljava/lang/String;
    const/4 v4, 0x0

    const/4 v5, 0x3

    if-eqz p1, :cond_0

    .line 203
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getRcsConfigMark()Ljava/lang/String;

    move-result-object v3

    .line 204
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v2

    .line 205
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    if-le v6, v5, :cond_0

    .line 206
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v6, v5

    invoke-virtual {v2, v4, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 210
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    if-le v6, v5, :cond_1

    .line 211
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v6, v5

    invoke-virtual {v0, v4, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 214
    :cond_1
    const-string v5, ""

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 215
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    .line 216
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils;->access$000()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "isSameOperatorByProfile: rcsConfigMark = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ", otherSlotRcsConfigMark = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    return v4

    .line 221
    :cond_2
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    .line 222
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils;->access$000()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "isSameOperatorByProfile: mnoName = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ", otherSlotMnoName = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 224
    return v4

    .line 228
    :cond_3
    const/4 v4, 0x1

    return v4
.end method

.method private static setRcsPrefValue(Landroid/content/Context;IZI)V
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "phoneId"    # I
    .param p2, "isRoaming"    # Z
    .param p3, "pref"    # I

    .line 307
    if-eqz p2, :cond_0

    .line 308
    const-string/jumbo v0, "rcs_roaming_pref"

    invoke-static {p0, p1, v0, p3}, Lcom/sec/ims/settings/UserConfiguration;->setUserConfig(Landroid/content/Context;ILjava/lang/String;I)V

    goto :goto_0

    .line 311
    :cond_0
    const-string/jumbo v0, "rcs_home_pref"

    invoke-static {p0, p1, v0, p3}, Lcom/sec/ims/settings/UserConfiguration;->setUserConfig(Landroid/content/Context;ILjava/lang/String;I)V

    .line 314
    :goto_0
    return-void
.end method

.method private static showPdnConfirmation(Landroid/content/Context;Z)V
    .locals 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "isRoaming"    # Z

    .line 317
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "showPdnConfirmation("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 318
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isKOROmcCode()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isChinaOmcCode()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isJPNOmcCode()Z

    move-result v0

    if-nez v0, :cond_3

    .line 319
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->get()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TMO"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->get()Ljava/lang/String;

    move-result-object v0

    const-string v1, "VZW"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->get()Ljava/lang/String;

    move-result-object v0

    const-string v1, "VPP"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 320
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->get()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ATT"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->get()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BMC"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 325
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/rcs/util/RcsUtils$UiUtils;->mRcsPdnDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 326
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "showPdnConfirmation(): AlertDialog already there, skipping..."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 327
    return-void

    .line 330
    :cond_1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    const v1, 0x10302d2

    invoke-direct {v0, p0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 333
    .local v0, "builder":Landroid/app/AlertDialog$Builder;
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f06001b

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 334
    if-eqz p1, :cond_2

    .line 335
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f060017

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 336
    :cond_2
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f060016

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 334
    :goto_0
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 338
    nop

    .line 339
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f060013

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    .line 340
    invoke-static {p0, p1, v2}, Lcom/sec/internal/ims/rcs/util/RcsUtils$UiUtils;->createRcsPdnPrefClickListener(Landroid/content/Context;ZI)Landroid/content/DialogInterface$OnClickListener;

    move-result-object v2

    .line 338
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 343
    nop

    .line 344
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f060014

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    .line 345
    invoke-static {p0, p1, v2}, Lcom/sec/internal/ims/rcs/util/RcsUtils$UiUtils;->createRcsPdnPrefClickListener(Landroid/content/Context;ZI)Landroid/content/DialogInterface$OnClickListener;

    move-result-object v2

    .line 343
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 348
    nop

    .line 349
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f060015

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 350
    const/4 v2, 0x0

    invoke-static {p0, p1, v2}, Lcom/sec/internal/ims/rcs/util/RcsUtils$UiUtils;->createRcsPdnPrefClickListener(Landroid/content/Context;ZI)Landroid/content/DialogInterface$OnClickListener;

    move-result-object v3

    .line 348
    invoke-virtual {v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 353
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    sput-object v1, Lcom/sec/internal/ims/rcs/util/RcsUtils$UiUtils;->mRcsPdnDialog:Landroid/app/AlertDialog;

    .line 354
    sget-object v1, Lcom/sec/internal/ims/rcs/util/RcsUtils$UiUtils;->mRcsPdnDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/16 v3, 0x7f6

    invoke-virtual {v1, v3}, Landroid/view/Window;->setType(I)V

    .line 355
    sget-object v1, Lcom/sec/internal/ims/rcs/util/RcsUtils$UiUtils;->mRcsPdnDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    const v3, 0x10100

    invoke-virtual {v1, v3}, Landroid/view/Window;->addFlags(I)V

    .line 357
    sget-object v1, Lcom/sec/internal/ims/rcs/util/RcsUtils$UiUtils;->mRcsPdnDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 358
    sget-object v1, Lcom/sec/internal/ims/rcs/util/RcsUtils$UiUtils;->mRcsPdnDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog;->setCancelable(Z)V

    .line 359
    sget-object v1, Lcom/sec/internal/ims/rcs/util/RcsUtils$UiUtils;->mRcsPdnDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    .line 360
    return-void

    .line 321
    .end local v0    # "builder":Landroid/app/AlertDialog$Builder;
    :cond_3
    :goto_1
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "showPdnConfirmation(): AlertDialog not allowed, skipping..."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 322
    return-void
.end method
