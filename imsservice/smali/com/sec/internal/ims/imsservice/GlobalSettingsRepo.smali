.class public Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;
.super Ljava/util/Observable;
.source "GlobalSettingsRepo.java"


# static fields
.field protected static final SP_KEY_BUILDINFO:Ljava/lang/String; = "buildinfo"

.field protected static final SP_KEY_CSC_IMSSETTING_TYPE:Ljava/lang/String; = "cscimssettingtype"

.field protected static final SP_KEY_GCFMODE:Ljava/lang/String; = "gcfmode"

.field protected static final SP_KEY_GLOBAL_GC_ENABLED:Ljava/lang/String; = "globalgcenabled"

.field protected static final SP_KEY_HAS_SIM:Ljava/lang/String; = "hassim"

.field protected static final SP_KEY_IMSI:Ljava/lang/String; = "imsi"

.field protected static final SP_KEY_LOADED:Ljava/lang/String; = "loaded"

.field protected static final SP_KEY_MNONAME:Ljava/lang/String; = "mnoname"

.field protected static final SP_KEY_MVNONAME:Ljava/lang/String; = "mvnoname"

.field protected static final SP_KEY_NWCODE:Ljava/lang/String; = "nwcode"

.field protected static final SP_KEY_NWNAME:Ljava/lang/String; = "NetworkName"

.field protected static final SP_KEY_PILOT:Ljava/lang/String; = "pilot"

.field protected static final SP_KEY_VERSION:Ljava/lang/String; = "version"


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field protected mAutoUpdate:Lcom/sec/internal/ims/settings/ImsAutoUpdate;

.field protected mContext:Landroid/content/Context;

.field protected mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

.field protected final mLock:Ljava/lang/Object;

.field protected mMnoinfo:Landroid/content/ContentValues;

.field protected mMobilityUpdate:Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;

.field protected mPhoneId:I

.field public sInstance:Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 69
    invoke-direct {p0}, Ljava/util/Observable;-><init>()V

    .line 40
    const-string v0, "GlobalSettingsRepo"

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->LOG_TAG:Ljava/lang/String;

    .line 59
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->mPhoneId:I

    .line 63
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->mLock:Ljava/lang/Object;

    .line 65
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->mMnoinfo:Landroid/content/ContentValues;

    .line 67
    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->sInstance:Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    .line 71
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneId"    # I

    .line 73
    invoke-direct {p0}, Ljava/util/Observable;-><init>()V

    .line 40
    const-string v0, "GlobalSettingsRepo"

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->LOG_TAG:Ljava/lang/String;

    .line 59
    const/4 v1, 0x0

    iput v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->mPhoneId:I

    .line 63
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->mLock:Ljava/lang/Object;

    .line 65
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->mMnoinfo:Landroid/content/ContentValues;

    .line 67
    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->sInstance:Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    .line 74
    const-string v1, "Make GlobalSettingsRepo"

    invoke-static {v0, p2, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 75
    invoke-static {p2}, Lcom/sec/internal/ims/util/Mno;->fromSimSlot(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 76
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    if-nez v0, :cond_0

    .line 77
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->get()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/util/Mno;->fromSalesCode(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 79
    :cond_0
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->mContext:Landroid/content/Context;

    .line 80
    invoke-direct {p0, v0, p2}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->makeInstance(Lcom/sec/internal/ims/util/Mno;I)V

    .line 82
    iput p2, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->mPhoneId:I

    .line 83
    return-void
.end method

.method private makeInstance(Lcom/sec/internal/ims/util/Mno;I)V
    .locals 2
    .param p1, "mno"    # Lcom/sec/internal/ims/util/Mno;
    .param p2, "phoneId"    # I

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "make new GlobalSettingsRepo: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GlobalSettingsRepo"

    invoke-static {v1, p2, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 87
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->unregisterIntentReceiver()V

    .line 88
    if-nez p1, :cond_0

    .line 89
    new-instance v0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1, p2}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->sInstance:Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    goto :goto_2

    .line 90
    :cond_0
    invoke-static {p1}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsEur(Lcom/sec/internal/ims/util/Mno;)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p1}, Lcom/sec/internal/ims/util/Mno;->isOce()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 92
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p1}, Lcom/sec/internal/ims/util/Mno;->isChn()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p1}, Lcom/sec/internal/ims/util/Mno;->isHkMo()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p1}, Lcom/sec/internal/ims/util/Mno;->isTw()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 95
    :cond_2
    new-instance v0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1, p2}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->sInstance:Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    goto :goto_2

    .line 93
    :cond_3
    :goto_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1, p2}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoKorChnx;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->sInstance:Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    goto :goto_2

    .line 91
    :cond_4
    :goto_1
    new-instance v0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1, p2}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->sInstance:Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    .line 97
    :goto_2
    return-void
.end method


# virtual methods
.method public dump(Lcom/sec/internal/ims/util/IndentingPrintWriter;)V
    .locals 1
    .param p1, "pw"    # Lcom/sec/internal/ims/util/IndentingPrintWriter;

    .line 205
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->sInstance:Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->dump(Lcom/sec/internal/ims/util/IndentingPrintWriter;)V

    .line 206
    return-void
.end method

.method public getGlobalGcEnabled()Z
    .locals 1

    .line 179
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->sInstance:Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->getGlobalGcEnabled()Z

    move-result v0

    return v0
.end method

.method public getPreviousMno()Ljava/lang/String;
    .locals 1

    .line 175
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->sInstance:Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->getPreviousMno()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public load()V
    .locals 1

    .line 191
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->sInstance:Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->load()V

    .line 192
    return-void
.end method

.method public loadBySmk()V
    .locals 1

    .line 195
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->sInstance:Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->loadBySmk()V

    .line 196
    return-void
.end method

.method protected loadGlobalGcSettings(Z)V
    .locals 0
    .param p1, "isGlobalGcEnabled"    # Z

    .line 147
    return-void
.end method

.method protected needResetCallSettingBySim(I)Z
    .locals 6
    .param p1, "phoneId"    # I

    .line 150
    invoke-static {}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->getInstance()Lcom/sec/internal/ims/util/os/ImsCscFeature;

    move-result-object v0

    const-string v1, "CscFeature_Common_AutoConfigurationType"

    invoke-virtual {v0, p1, v1}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->getString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 152
    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 153
    .local v0, "autoconfigType":Ljava/lang/String;
    const-string v1, "SIMBASED_OMC"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x1

    const-string v3, "GlobalSettingsRepo"

    if-nez v1, :cond_3

    const-string v1, "SIMBASED_SSKU"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 159
    :cond_0
    const-string/jumbo v1, "ro.simbased.changetype"

    const-string v4, ""

    invoke-static {v1, v4}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 160
    .local v1, "omcProperty":Ljava/lang/String;
    const-string v4, "OMC"

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2

    const-string v4, "SED"

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0

    .line 166
    :cond_1
    iget v2, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->mPhoneId:I

    const-string v4, "needResetCallSettingBySim false"

    invoke-static {v3, v2, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 167
    const/4 v2, 0x0

    return v2

    .line 161
    :cond_2
    :goto_0
    iget v4, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->mPhoneId:I

    const-string/jumbo v5, "reset voice and vt call settings db by simcard change - OMCv5 prop"

    invoke-static {v3, v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 163
    return v2

    .line 154
    .end local v1    # "omcProperty":Ljava/lang/String;
    :cond_3
    :goto_1
    iget v1, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->mPhoneId:I

    const-string/jumbo v4, "reset voice and vt call settings db by simcard change - CSC Feature"

    invoke-static {v3, v1, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 156
    return v2
.end method

.method public query([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
    .locals 1
    .param p1, "projection"    # [Ljava/lang/String;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "args"    # [Ljava/lang/String;

    .line 171
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->sInstance:Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->query([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public reset()V
    .locals 1

    .line 187
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->sInstance:Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->reset()V

    .line 188
    return-void
.end method

.method public unregisterIntentReceiver()V
    .locals 1

    .line 199
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->sInstance:Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    if-eqz v0, :cond_0

    .line 200
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->unregisterIntentReceiver()V

    .line 202
    :cond_0
    return-void
.end method

.method public update(Landroid/content/ContentValues;)V
    .locals 1
    .param p1, "values"    # Landroid/content/ContentValues;

    .line 183
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->sInstance:Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->update(Landroid/content/ContentValues;)V

    .line 184
    return-void
.end method

.method public updateMno(Landroid/content/ContentValues;)Z
    .locals 9
    .param p1, "mnoinfo"    # Landroid/content/ContentValues;

    .line 100
    const-string v0, "mnoname"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    .line 101
    .local v1, "mno":Lcom/sec/internal/ims/util/Mno;
    const-string v2, "CscImsSettings"

    invoke-virtual {p1, v2}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_2

    .line 102
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->isChn()Z

    move-result v2

    if-nez v2, :cond_2

    .line 106
    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 107
    .local v2, "model":Ljava/lang/String;
    const-string v3, "GlobalSettingsRepo"

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    const-string v5, "m20"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    const-string v5, "a75"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 108
    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    const-string v5, "a60"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    const-string v5, "a92"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 109
    :cond_0
    iget v4, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->mPhoneId:I

    const-string/jumbo v5, "updateMno: no cscImsSetting. Don\'t Use Mno.DEFAULT!!"

    invoke-static {v3, v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_0

    .line 111
    :cond_1
    iget v4, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->mPhoneId:I

    const-string/jumbo v5, "updateMno: no cscImsSetting. Use Mno.DEFAULT!!"

    invoke-static {v3, v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 112
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    .line 118
    .end local v2    # "model":Ljava/lang/String;
    :cond_2
    :goto_0
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v0, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 120
    iget v2, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->mPhoneId:I

    invoke-direct {p0, v1, v2}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->makeInstance(Lcom/sec/internal/ims/util/Mno;I)V

    .line 121
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->sInstance:Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->updateMno(Landroid/content/ContentValues;)Z

    move-result v2

    .line 123
    .local v2, "updated":Z
    const-string v3, "globalgcenabled"

    invoke-virtual {p1, v3}, Landroid/content/ContentValues;->getAsBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v4

    invoke-static {v4}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v4

    const/4 v5, 0x0

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    .line 124
    .local v4, "isGlobalGcEnabled":Z
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->getGlobalGcEnabled()Z

    move-result v6

    if-eq v6, v4, :cond_3

    .line 125
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->sInstance:Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    invoke-virtual {v6, v4}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->loadGlobalGcSettings(Z)V

    .line 126
    const/4 v2, 0x1

    .line 130
    :cond_3
    iget v6, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->mPhoneId:I

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->mContext:Landroid/content/Context;

    const-string v8, "globalsettings"

    invoke-static {v6, v7, v8, v5, v5}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v5

    .line 132
    .local v5, "sp":Landroid/content/SharedPreferences;
    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    .line 133
    .local v6, "editor":Landroid/content/SharedPreferences$Editor;
    nop

    .line 134
    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v7

    const-string v8, ""

    invoke-virtual {v7, v8}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 133
    invoke-interface {v6, v0, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 135
    nop

    .line 136
    const-string v0, "mvnoname"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 135
    invoke-interface {v6, v0, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 137
    nop

    .line 138
    const-string v0, "NetworkName"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 137
    invoke-interface {v6, v0, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 139
    invoke-interface {v6, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 140
    invoke-interface {v6}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 142
    return v2
.end method
