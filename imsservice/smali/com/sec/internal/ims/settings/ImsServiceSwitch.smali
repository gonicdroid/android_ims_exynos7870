.class public Lcom/sec/internal/ims/settings/ImsServiceSwitch;
.super Ljava/lang/Object;
.source "ImsServiceSwitch.java"


# static fields
.field protected static final IMS_FEATURE:Ljava/lang/String; = "imsfeature"

.field protected static final IMS_FEATURE_RCS:Ljava/lang/String; = "rcs"

.field protected static final IMS_FEATURE_VOLTE:Ljava/lang/String; = "volte"

.field protected static final IMS_FEATURE_VT:Ljava/lang/String; = "videocall"

.field protected static final IMS_SETTINGS_UPDATED:Ljava/lang/String; = "android.intent.action.IMS_SETTINGS_UPDATED"

.field protected static final IMS_SWITCH:Ljava/lang/String; = "imsswitch"

.field private static final LOG_TAG:Ljava/lang/String; = "ImsServiceSwitch"


# instance fields
.field protected isLoded:Z

.field protected mContext:Landroid/content/Context;

.field protected mDefaultSms:Z

.field protected mEmergencyEnabled:Z

.field protected mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

.field protected mIsSetEmEventReceiver:Z

.field protected mPhoneId:I

.field protected mRcsEnabled:Z

.field protected mRcsServiceSwitch:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field protected mSsEnabled:Z

.field protected mUpsmEnabled:Z

.field protected mVoLteEnabled:Z

.field protected mVolteServiceSwitch:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field protected sInstance:Lcom/sec/internal/ims/settings/ImsServiceSwitch;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mVolteServiceSwitch:Ljava/util/Map;

    .line 36
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mRcsServiceSwitch:Ljava/util/Map;

    .line 38
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mRcsEnabled:Z

    .line 39
    iput-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mVoLteEnabled:Z

    .line 40
    iput-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mSsEnabled:Z

    .line 42
    iput-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mUpsmEnabled:Z

    .line 43
    iput-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mEmergencyEnabled:Z

    .line 44
    iput-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mIsSetEmEventReceiver:Z

    .line 45
    iput v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mPhoneId:I

    .line 46
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->sInstance:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    .line 48
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mDefaultSms:Z

    .line 50
    iput-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->isLoded:Z

    .line 55
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneId"    # I

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mVolteServiceSwitch:Ljava/util/Map;

    .line 36
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mRcsServiceSwitch:Ljava/util/Map;

    .line 38
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mRcsEnabled:Z

    .line 39
    iput-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mVoLteEnabled:Z

    .line 40
    iput-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mSsEnabled:Z

    .line 42
    iput-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mUpsmEnabled:Z

    .line 43
    iput-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mEmergencyEnabled:Z

    .line 44
    iput-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mIsSetEmEventReceiver:Z

    .line 45
    iput v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mPhoneId:I

    .line 46
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->sInstance:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    .line 48
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mDefaultSms:Z

    .line 50
    iput-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->isLoded:Z

    .line 58
    iput-object p1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mContext:Landroid/content/Context;

    .line 59
    iput p2, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mPhoneId:I

    .line 61
    invoke-static {p2}, Lcom/sec/internal/ims/util/Mno;->fromSimSlot(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 62
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    if-nez v0, :cond_0

    .line 63
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->get()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/util/Mno;->fromSalesCode(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 66
    :cond_0
    invoke-direct {p0, v0, p2}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->makeInstance(Lcom/sec/internal/ims/util/Mno;I)V

    .line 67
    return-void
.end method

.method static synthetic lambda$dumpServiceSwitch$0(Ljava/util/Map$Entry;)Ljava/lang/String;
    .locals 2
    .param p0, "e"    # Ljava/util/Map$Entry;

    .line 162
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private makeInstance(Lcom/sec/internal/ims/util/Mno;I)V
    .locals 2
    .param p1, "mno"    # Lcom/sec/internal/ims/util/Mno;
    .param p2, "phoneId"    # I

    .line 70
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "makeInstance: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsServiceSwitch"

    invoke-static {v1, p2, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 71
    if-nez p1, :cond_0

    .line 72
    new-instance v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;

    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1, p2}, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->sInstance:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    goto :goto_1

    .line 73
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/Mno;->isUSA()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 74
    new-instance v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchUsa;

    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1, p2}, Lcom/sec/internal/ims/settings/ImsServiceSwitchUsa;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->sInstance:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    goto :goto_1

    .line 75
    :cond_1
    invoke-static {p1}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsEur(Lcom/sec/internal/ims/util/Mno;)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p1}, Lcom/sec/internal/ims/util/Mno;->isOce()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 77
    :cond_2
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 78
    new-instance v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchKor;

    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1, p2}, Lcom/sec/internal/ims/settings/ImsServiceSwitchKor;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->sInstance:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    goto :goto_1

    .line 80
    :cond_3
    new-instance v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;

    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1, p2}, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->sInstance:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    goto :goto_1

    .line 76
    :cond_4
    :goto_0
    new-instance v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;

    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1, p2}, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->sInstance:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    .line 82
    :goto_1
    return-void
.end method


# virtual methods
.method public doInit()V
    .locals 1

    .line 154
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->sInstance:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    invoke-virtual {v0}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->doInit()V

    .line 155
    return-void
.end method

.method public dump(Lcom/sec/internal/ims/util/IndentingPrintWriter;)V
    .locals 1
    .param p1, "pw"    # Lcom/sec/internal/ims/util/IndentingPrintWriter;

    .line 138
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->sInstance:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->dump(Lcom/sec/internal/ims/util/IndentingPrintWriter;)V

    .line 139
    return-void
.end method

.method protected dumpServiceSwitch()V
    .locals 5

    .line 158
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "dumpServiceSwitch: volte ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mVoLteEnabled:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, "] rcs ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mRcsEnabled:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 160
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "dumpServiceSwitch: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mVolteServiceSwitch:Ljava/util/Map;

    .line 161
    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v4

    .line 160
    invoke-static {v3, v4}, Ljava/util/stream/Stream;->concat(Ljava/util/stream/Stream;Ljava/util/stream/Stream;)Ljava/util/stream/Stream;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/settings/-$$Lambda$ImsServiceSwitch$IBXxg7mTeSy6TId_FqbCiR5LOgU;->INSTANCE:Lcom/sec/internal/ims/settings/-$$Lambda$ImsServiceSwitch$IBXxg7mTeSy6TId_FqbCiR5LOgU;

    .line 162
    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v3

    .line 163
    const-string v4, ", "

    invoke-static {v4}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 160
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 164
    return-void
.end method

.method public enable(Ljava/lang/String;Z)V
    .locals 1
    .param p1, "service"    # Ljava/lang/String;
    .param p2, "enable"    # Z

    .line 125
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->sInstance:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->enable(Ljava/lang/String;Z)V

    .line 126
    return-void
.end method

.method public enableRcs(Z)V
    .locals 2
    .param p1, "enable"    # Z

    .line 133
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->sInstance:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->enableRcs(Z)V

    .line 134
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",RCS SW:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, 0x10030030

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 135
    return-void
.end method

.method public enableVoLte(Z)V
    .locals 1
    .param p1, "enable"    # Z

    .line 129
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->sInstance:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->enableVoLte(Z)V

    .line 130
    return-void
.end method

.method public getRcsUserSetting()I
    .locals 1

    .line 117
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->sInstance:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    invoke-virtual {v0}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->getRcsUserSetting()I

    move-result v0

    return v0
.end method

.method protected getSwitchDump()Ljava/lang/String;
    .locals 7

    .line 167
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 169
    .local v0, "dump":Ljava/lang/StringBuilder;
    iget-boolean v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mVoLteEnabled:Z

    const-string v2, "1"

    const-string v3, "0"

    if-eqz v1, :cond_0

    move-object v1, v2

    goto :goto_0

    :cond_0
    move-object v1, v3

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 171
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getVoLteServiceList()[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v4, Lcom/sec/internal/ims/settings/-$$Lambda$ImsServiceSwitch$CFx-8xLawCfWNaW04YvfxwqFA0Q;

    invoke-direct {v4, p0}, Lcom/sec/internal/ims/settings/-$$Lambda$ImsServiceSwitch$CFx-8xLawCfWNaW04YvfxwqFA0Q;-><init>(Lcom/sec/internal/ims/settings/ImsServiceSwitch;)V

    .line 172
    invoke-interface {v1, v4}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 174
    const-string v4, "_"

    const-string v5, ""

    const-string v6, ","

    invoke-static {v5, v4, v6}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 171
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 176
    iget-boolean v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mRcsEnabled:Z

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    move-object v2, v3

    :goto_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 177
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lcom/sec/internal/ims/settings/-$$Lambda$ImsServiceSwitch$SKqEEzAJZDUb1uhhtwWmcZLZsdI;

    invoke-direct {v2, p0}, Lcom/sec/internal/ims/settings/-$$Lambda$ImsServiceSwitch$SKqEEzAJZDUb1uhhtwWmcZLZsdI;-><init>(Lcom/sec/internal/ims/settings/ImsServiceSwitch;)V

    .line 178
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 180
    invoke-static {v5, v4, v5}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 177
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 181
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public getVideoCallType(Ljava/lang/String;)I
    .locals 1
    .param p1, "simMno"    # Ljava/lang/String;

    .line 113
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->sInstance:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->getVideoCallType(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public getVoiceCallType(Ljava/lang/String;)I
    .locals 1
    .param p1, "simMno"    # Ljava/lang/String;

    .line 109
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->sInstance:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->getVoiceCallType(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public isDefaultMessageAppInUse()Z
    .locals 1

    .line 121
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->sInstance:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    invoke-virtual {v0}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->isDefaultMessageAppInUse()Z

    move-result v0

    return v0
.end method

.method public isEnabled(Ljava/lang/String;)Z
    .locals 1
    .param p1, "service"    # Ljava/lang/String;

    .line 97
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->sInstance:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->isEnabled(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public isImsEnabled()Z
    .locals 1

    .line 101
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->sInstance:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    invoke-virtual {v0}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->isImsEnabled()Z

    move-result v0

    return v0
.end method

.method public isRcsEnabled()Z
    .locals 1

    .line 93
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->sInstance:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    invoke-virtual {v0}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->isRcsEnabled()Z

    move-result v0

    return v0
.end method

.method public isVoLteEnabled()Z
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->sInstance:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    invoke-virtual {v0}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->isVoLteEnabled()Z

    move-result v0

    return v0
.end method

.method public synthetic lambda$getSwitchDump$1$ImsServiceSwitch(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "svc"    # Ljava/lang/String;

    .line 173
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mVolteServiceSwitch:Ljava/util/Map;

    .line 172
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    .line 173
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "1"

    goto :goto_0

    :cond_0
    const-string v0, "0"

    :goto_0
    return-object v0
.end method

.method public synthetic lambda$getSwitchDump$2$ImsServiceSwitch(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "svc"    # Ljava/lang/String;

    .line 179
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mRcsServiceSwitch:Ljava/util/Map;

    .line 178
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    .line 179
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "1"

    goto :goto_0

    :cond_0
    const-string v0, "0"

    :goto_0
    return-object v0
.end method

.method public setRcsUserSetting(I)V
    .locals 1
    .param p1, "rcsUserSetting"    # I

    .line 150
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->sInstance:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->setRcsUserSetting(I)V

    .line 151
    return-void
.end method

.method public setVideoCallType(Ljava/lang/String;I)V
    .locals 1
    .param p1, "simMno"    # Ljava/lang/String;
    .param p2, "videoCallType"    # I

    .line 146
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->sInstance:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->setVideoCallType(Ljava/lang/String;I)V

    .line 147
    return-void
.end method

.method public setVoiceCallType(Ljava/lang/String;I)V
    .locals 1
    .param p1, "simMno"    # Ljava/lang/String;
    .param p2, "voiceCallType"    # I

    .line 142
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->sInstance:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->setVoiceCallType(Ljava/lang/String;I)V

    .line 143
    return-void
.end method

.method public unregisterObserver()V
    .locals 1

    .line 185
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->sInstance:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    invoke-virtual {v0}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->unregisterObserver()V

    .line 186
    return-void
.end method

.method public updateServiceSwitch(Landroid/content/ContentValues;)V
    .locals 2
    .param p1, "mnoinfo"    # Landroid/content/ContentValues;

    .line 85
    const-string v0, "mnoname"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mPhoneId:I

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->makeInstance(Lcom/sec/internal/ims/util/Mno;I)V

    .line 86
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->sInstance:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->updateServiceSwitch(Landroid/content/ContentValues;)V

    .line 88
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->sInstance:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    invoke-virtual {v0}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->dumpServiceSwitch()V

    .line 89
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",UPDATE:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->sInstance:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    invoke-virtual {v1}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->getSwitchDump()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, 0x1003002f

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 90
    return-void
.end method
