.class public Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;
.super Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;
.source "ImsServiceSwitchEur.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/settings/ImsServiceSwitchEur$EmergencyEventBroadcastReceiver;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field private static mGlobalSettingRepo:Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;


# instance fields
.field private mDefaultSmsPackageChangeReceiver:Landroid/content/BroadcastReceiver;

.field private mEmEventReceiver:Lcom/sec/internal/ims/settings/ImsServiceSwitchEur$EmergencyEventBroadcastReceiver;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 52
    const-class v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneId"    # I

    .line 57
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;-><init>(Landroid/content/Context;I)V

    .line 53
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mEmEventReceiver:Lcom/sec/internal/ims/settings/ImsServiceSwitchEur$EmergencyEventBroadcastReceiver;

    .line 410
    new-instance v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur$1;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur$1;-><init>(Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;)V

    iput-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mDefaultSmsPackageChangeReceiver:Landroid/content/BroadcastReceiver;

    .line 59
    invoke-virtual {p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->registerDefaultSmsPackageChangeReceiver()V

    .line 60
    iget v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    const-string v3, "imsswitch"

    invoke-static {v0, v1, v3, v2, v2}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 62
    .local v0, "sp":Landroid/content/SharedPreferences;
    const-string v1, "defaultsms"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    .line 68
    :cond_0
    iput-boolean v2, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mDefaultSms:Z

    goto :goto_1

    .line 63
    :cond_1
    :goto_0
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mDefaultSms:Z

    .line 64
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 65
    .local v2, "editor":Landroid/content/SharedPreferences$Editor;
    iget-boolean v3, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mDefaultSms:Z

    invoke-interface {v2, v1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 66
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 67
    .end local v2    # "editor":Landroid/content/SharedPreferences$Editor;
    nop

    .line 70
    :goto_1
    invoke-direct {p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->setEmEventReceiver()V

    .line 71
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 51
    sget-object v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;

    .line 51
    invoke-direct {p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->onEmergencyModeChanged()V

    return-void
.end method

.method private forceNotifyToApp(I)V
    .locals 1
    .param p1, "mPhoneId"    # I

    .line 521
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    .line 522
    .local v0, "rm":Lcom/sec/internal/ims/imsservice/IRegistrationManager;
    if-eqz v0, :cond_0

    .line 523
    invoke-interface {v0, p1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->forceNotifyToApp(I)V

    .line 525
    :cond_0
    return-void
.end method

.method private onEmergencyModeChanged()V
    .locals 6

    .line 471
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "onEmergencyModeChanged."

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 473
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/samsung/android/emergencymode/SemEmergencyManager;->getInstance(Landroid/content/Context;)Lcom/samsung/android/emergencymode/SemEmergencyManager;

    move-result-object v0

    .line 474
    .local v0, "emergencyManager":Lcom/samsung/android/emergencymode/SemEmergencyManager;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Emergency is "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mContext:Landroid/content/Context;

    invoke-static {v5}, Lcom/samsung/android/emergencymode/SemEmergencyManager;->isEmergencyMode(Landroid/content/Context;)Z

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 475
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "UPSM is "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->checkUltraPowerSavingMode(Lcom/samsung/android/emergencymode/SemEmergencyManager;)Z

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 477
    iget-object v3, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mContext:Landroid/content/Context;

    invoke-static {v3}, Lcom/samsung/android/emergencymode/SemEmergencyManager;->isEmergencyMode(Landroid/content/Context;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_2

    const/16 v3, 0x10

    .line 478
    invoke-virtual {v0, v3}, Lcom/samsung/android/emergencymode/SemEmergencyManager;->checkModeType(I)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 479
    iget-boolean v3, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mEmergencyEnabled:Z

    if-ne v3, v4, :cond_0

    .line 480
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Emergency mode is already enabled, so skip."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 482
    :cond_0
    iput-boolean v4, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mEmergencyEnabled:Z

    .line 483
    iget-boolean v3, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mRcsEnabled:Z

    if-ne v3, v4, :cond_1

    .line 484
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Emergency mode is enabled."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 485
    invoke-virtual {p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->persist()V

    goto/16 :goto_0

    .line 487
    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Emergency mode is enabled: rcs off, so no change."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 490
    :cond_2
    iget-object v3, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mContext:Landroid/content/Context;

    invoke-static {v3}, Lcom/samsung/android/emergencymode/SemEmergencyManager;->isEmergencyMode(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 491
    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->checkUltraPowerSavingMode(Lcom/samsung/android/emergencymode/SemEmergencyManager;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 492
    iget-boolean v3, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mUpsmEnabled:Z

    if-ne v3, v4, :cond_3

    .line 493
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UPSM is already enabled, so skip."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 495
    :cond_3
    iput-boolean v4, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mUpsmEnabled:Z

    .line 496
    iget-boolean v3, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mRcsEnabled:Z

    if-ne v3, v4, :cond_4

    .line 497
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UPSM is enabled."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 498
    invoke-virtual {p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->persist()V

    goto/16 :goto_0

    .line 500
    :cond_4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UPSM is enabled: rcs off, so no change."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 503
    :cond_5
    iget-boolean v3, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mEmergencyEnabled:Z

    const/4 v5, 0x0

    if-ne v3, v4, :cond_6

    .line 504
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Emergency mode is disabled."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 505
    iput-boolean v5, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mEmergencyEnabled:Z

    .line 506
    invoke-virtual {p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->persist()V

    .line 507
    iget-boolean v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mRcsEnabled:Z

    if-eqz v1, :cond_7

    .line 508
    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->forceNotifyToApp(I)V

    goto :goto_0

    .line 510
    :cond_6
    iget-boolean v3, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mUpsmEnabled:Z

    if-ne v3, v4, :cond_7

    .line 511
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UPSM is disabled."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 512
    iput-boolean v5, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mUpsmEnabled:Z

    .line 513
    invoke-virtual {p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->persist()V

    .line 514
    iget-boolean v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mRcsEnabled:Z

    if-eqz v1, :cond_7

    .line 515
    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->forceNotifyToApp(I)V

    .line 518
    :cond_7
    :goto_0
    return-void
.end method

.method private registerEmEventReceiver()V
    .locals 4

    .line 553
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v3, "registerEmEventReceiver. "

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 554
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mEmEventReceiver:Lcom/sec/internal/ims/settings/ImsServiceSwitchEur$EmergencyEventBroadcastReceiver;

    if-eqz v0, :cond_0

    .line 555
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "mEmEventReceiver is not null. "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 556
    return-void

    .line 558
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur$EmergencyEventBroadcastReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur$EmergencyEventBroadcastReceiver;-><init>(Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;Lcom/sec/internal/ims/settings/ImsServiceSwitchEur$1;)V

    iput-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mEmEventReceiver:Lcom/sec/internal/ims/settings/ImsServiceSwitchEur$EmergencyEventBroadcastReceiver;

    .line 559
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 560
    .local v0, "emIntentFilter":Landroid/content/IntentFilter;
    const-string v1, "com.samsung.intent.action.EMERGENCY_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 561
    sget-object v1, Lcom/sec/ims/extensions/SemEmergencyConstantsExt;->EMERGENCY_CHECK_ABNORMAL_STATE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 562
    const-string v1, "com.samsung.intent.action.EMERGENCY_START_SERVICE_BY_ORDER"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 564
    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mEmEventReceiver:Lcom/sec/internal/ims/settings/ImsServiceSwitchEur$EmergencyEventBroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 565
    return-void
.end method

.method private setEmEventReceiver()V
    .locals 5

    .line 454
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v3, "setEmEventReceiver. "

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 455
    iget-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mIsSetEmEventReceiver:Z

    if-nez v0, :cond_1

    .line 456
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mIsSetEmEventReceiver:Z

    .line 457
    invoke-direct {p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->registerEmEventReceiver()V

    .line 459
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/samsung/android/emergencymode/SemEmergencyManager;->getInstance(Landroid/content/Context;)Lcom/samsung/android/emergencymode/SemEmergencyManager;

    move-result-object v0

    .line 460
    .local v0, "emergencyManager":Lcom/samsung/android/emergencymode/SemEmergencyManager;
    if-eqz v0, :cond_1

    iget-object v3, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mContext:Landroid/content/Context;

    invoke-static {v3}, Lcom/samsung/android/emergencymode/SemEmergencyManager;->isEmergencyMode(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 461
    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->checkUltraPowerSavingMode(Lcom/samsung/android/emergencymode/SemEmergencyManager;)Z

    move-result v3

    if-nez v3, :cond_0

    const/16 v3, 0x10

    .line 462
    invoke-virtual {v0, v3}, Lcom/samsung/android/emergencymode/SemEmergencyManager;->checkModeType(I)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 463
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "emergency mode is already set, so send upsm event."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 464
    invoke-direct {p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->onEmergencyModeChanged()V

    .line 468
    .end local v0    # "emergencyManager":Lcom/samsung/android/emergencymode/SemEmergencyManager;
    :cond_1
    return-void
.end method

.method private unregisterEmEventReceiver()V
    .locals 2

    .line 579
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mEmEventReceiver:Lcom/sec/internal/ims/settings/ImsServiceSwitchEur$EmergencyEventBroadcastReceiver;

    if-nez v0, :cond_0

    .line 580
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "mEmEventReceiver is null. "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 581
    return-void

    .line 583
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mEmEventReceiver:Lcom/sec/internal/ims/settings/ImsServiceSwitchEur$EmergencyEventBroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 584
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mEmEventReceiver:Lcom/sec/internal/ims/settings/ImsServiceSwitchEur$EmergencyEventBroadcastReceiver;

    .line 585
    return-void
.end method

.method private unregisterEventListener()V
    .locals 2

    .line 574
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "unregisterEventListener. "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 575
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mDefaultSmsPackageChangeReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 576
    return-void
.end method


# virtual methods
.method public init()V
    .locals 18

    .line 130
    move-object/from16 v0, p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v4, "init:"

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    const/4 v1, 0x0

    .line 133
    .local v1, "isLabSimCard":Z
    const/4 v4, 0x0

    .line 135
    .local v4, "isSimLoaded":Z
    sget-object v5, Lcom/sec/internal/ims/util/Mno;->MOCK_MNO_PROPERTY:Ljava/lang/String;

    const-string v6, ""

    invoke-static {v5, v6}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 136
    .local v5, "operator":Ljava/lang/String;
    iget v6, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v6

    .line 137
    .local v6, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    iget-object v7, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mContext:Landroid/content/Context;

    invoke-static {v7}, Lcom/sec/internal/ims/util/os/TelephonyManagerWrapper;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/os/ITelephonyManager;

    move-result-object v7

    .line 138
    .local v7, "tm":Lcom/sec/internal/ims/util/os/ITelephonyManager;
    iget v8, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-interface {v7, v8}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getSimState(I)I

    move-result v8

    .line 140
    .local v8, "simState":I
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    const/4 v10, 0x1

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    if-eqz v9, :cond_1

    if-eqz v8, :cond_1

    if-eq v8, v10, :cond_1

    .line 143
    if-nez v6, :cond_0

    .line 146
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v12, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v12, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v12, "init: Not SIM ready yet."

    invoke-static {v9, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 147
    invoke-interface {v7}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getSimOperator()Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    .line 149
    :cond_0
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimOperator()Ljava/lang/String;

    move-result-object v5

    .line 150
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/SimManager;->isLabSimCard()Z

    move-result v1

    .line 151
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/SimManager;->isSimLoaded()Z

    move-result v4

    .line 156
    :cond_1
    :goto_0
    const/4 v9, 0x1

    .line 157
    .local v9, "cscVolteEnabled":Z
    const/4 v12, 0x1

    .line 160
    .local v12, "cscLteVideoCallEnabled":Z
    const/4 v13, 0x1

    .line 162
    .local v13, "cscRcsEnabled":Z
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v14

    if-nez v14, :cond_5

    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->get()Ljava/lang/String;

    move-result-object v14

    const-string v10, "GCF"

    invoke-virtual {v10, v14}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_5

    .line 163
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_4

    if-nez v1, :cond_4

    if-eqz v4, :cond_4

    .line 165
    const-string v10, "45001"

    invoke-virtual {v10, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_3

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManager;->getVSimOperator()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_3

    .line 168
    iget-object v10, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mContext:Landroid/content/Context;

    invoke-static {v10, v6}, Lcom/sec/internal/ims/util/CscParser;->getCscImsSetting(Landroid/content/Context;Lcom/sec/internal/ims/imsservice/ISimManager;)Landroid/content/ContentValues;

    move-result-object v10

    .line 169
    .local v10, "cscImsSetting":Landroid/content/ContentValues;
    if-nez v10, :cond_2

    .line 170
    iget-object v14, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v16, v1

    .end local v1    # "isLabSimCard":Z
    .local v16, "isLabSimCard":Z
    const-string v1, "init: No ImsSettings in CSC for ["

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v17, v4

    .end local v4    # "isSimLoaded":Z
    .local v17, "isSimLoaded":Z
    const-string v4, "]. VoLTE and Video related switches are turned off."

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v14, v4}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 172
    const/4 v12, 0x0

    .line 173
    const/4 v9, 0x0

    .line 174
    const v4, 0x10030001

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    iget v15, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v15, ",OFF ALL VLT SW"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v4, v14}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 176
    invoke-static {}, Lcom/samsung/android/feature/SemCscFeature;->getInstance()Lcom/samsung/android/feature/SemCscFeature;

    move-result-object v4

    iget v14, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    .line 177
    const-string v15, "CscFeature_GMS_SetClientIDBaseMs"

    invoke-virtual {v4, v14, v15}, Lcom/samsung/android/feature/SemCscFeature;->getString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v14, "samsung"

    invoke-virtual {v4, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 178
    iget-object v4, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]. RCS switch off."

    invoke-virtual {v14, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 180
    const/4 v13, 0x0

    .line 181
    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mRcsEnabled:Z

    .line 183
    const v1, 0x10030002

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget v14, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, ",OFF ALL RCS SW"

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    goto :goto_1

    .line 169
    .end local v16    # "isLabSimCard":Z
    .end local v17    # "isSimLoaded":Z
    .restart local v1    # "isLabSimCard":Z
    .restart local v4    # "isSimLoaded":Z
    :cond_2
    move/from16 v16, v1

    move/from16 v17, v4

    .end local v1    # "isLabSimCard":Z
    .end local v4    # "isSimLoaded":Z
    .restart local v16    # "isLabSimCard":Z
    .restart local v17    # "isSimLoaded":Z
    goto :goto_1

    .line 165
    .end local v10    # "cscImsSetting":Landroid/content/ContentValues;
    .end local v16    # "isLabSimCard":Z
    .end local v17    # "isSimLoaded":Z
    .restart local v1    # "isLabSimCard":Z
    .restart local v4    # "isSimLoaded":Z
    :cond_3
    move/from16 v16, v1

    move/from16 v17, v4

    .end local v1    # "isLabSimCard":Z
    .end local v4    # "isSimLoaded":Z
    .restart local v16    # "isLabSimCard":Z
    .restart local v17    # "isSimLoaded":Z
    goto :goto_1

    .line 163
    .end local v16    # "isLabSimCard":Z
    .end local v17    # "isSimLoaded":Z
    .restart local v1    # "isLabSimCard":Z
    .restart local v4    # "isSimLoaded":Z
    :cond_4
    move/from16 v16, v1

    move/from16 v17, v4

    .end local v1    # "isLabSimCard":Z
    .end local v4    # "isSimLoaded":Z
    .restart local v16    # "isLabSimCard":Z
    .restart local v17    # "isSimLoaded":Z
    goto :goto_1

    .line 162
    .end local v16    # "isLabSimCard":Z
    .end local v17    # "isSimLoaded":Z
    .restart local v1    # "isLabSimCard":Z
    .restart local v4    # "isSimLoaded":Z
    :cond_5
    move/from16 v16, v1

    move/from16 v17, v4

    .line 188
    .end local v1    # "isLabSimCard":Z
    .end local v4    # "isSimLoaded":Z
    .restart local v16    # "isLabSimCard":Z
    .restart local v17    # "isSimLoaded":Z
    :cond_6
    :goto_1
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mVolteServiceSwitch:Ljava/util/Map;

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    const-string v10, "mmtel"

    invoke-interface {v1, v10, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 189
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mVolteServiceSwitch:Ljava/util/Map;

    invoke-static {v12}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    const-string v10, "mmtel-video"

    invoke-interface {v1, v10, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 190
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mVolteServiceSwitch:Ljava/util/Map;

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    const-string/jumbo v10, "smsip"

    invoke-interface {v1, v10, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 191
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mVolteServiceSwitch:Ljava/util/Map;

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    const-string/jumbo v10, "ss"

    invoke-interface {v1, v10, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 192
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mVolteServiceSwitch:Ljava/util/Map;

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    const-string v10, "cdpn"

    invoke-interface {v1, v10, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 194
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mVolteServiceSwitch:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1, v11}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 195
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mVoLteEnabled:Z

    .line 196
    iput-boolean v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mSsEnabled:Z

    goto :goto_2

    .line 198
    :cond_7
    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mVoLteEnabled:Z

    .line 199
    iput-boolean v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mSsEnabled:Z

    .line 202
    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "init: rcse="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 204
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string/jumbo v3, "options"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 205
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string/jumbo v3, "presence"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 206
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "im"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 207
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "ft"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 208
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "ft_http"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 209
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string/jumbo v3, "slm"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 210
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "lastseen"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 211
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "is"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 212
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string/jumbo v3, "vs"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 213
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "euc"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 215
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "chatbot-communication"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 216
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "gls"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 217
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string/jumbo v3, "profile"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 218
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "ec"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 219
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1, v11}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 220
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mRcsEnabled:Z

    .line 223
    :cond_8
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->persist()V

    .line 225
    const v1, 0x1003000f

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v3, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ",INIT SW:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 226
    const-string v3, "1_"

    const-string v4, "0_"

    if-eqz v9, :cond_9

    move-object v10, v3

    goto :goto_3

    :cond_9
    move-object v10, v4

    :goto_3
    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v12, :cond_a

    move-object v10, v3

    goto :goto_4

    :cond_a
    move-object v10, v4

    :goto_4
    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 227
    if-eqz v13, :cond_b

    goto :goto_5

    :cond_b
    move-object v3, v4

    :goto_5
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 225
    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 228
    return-void
.end method

.method public isCscFeatureChanged(Landroid/content/Context;)Z
    .locals 16
    .param p1, "ctx"    # Landroid/content/Context;

    .line 75
    move-object/from16 v0, p0

    iget v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    iget-object v2, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mContext:Landroid/content/Context;

    const/4 v3, 0x0

    const-string v4, "imsfeature"

    invoke-static {v1, v2, v4, v3, v3}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 77
    .local v1, "spFeature":Landroid/content/SharedPreferences;
    const/4 v2, 0x1

    .line 78
    .local v2, "volte":I
    const/4 v4, 0x1

    .line 79
    .local v4, "rcs":I
    const/4 v5, 0x1

    .line 81
    .local v5, "video":I
    const-string/jumbo v6, "volte"

    invoke-interface {v1, v6}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v7

    const/4 v8, 0x1

    if-nez v7, :cond_0

    .line 82
    iget-object v3, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string v6, "isCscFeatureChanged: Making new shared preference."

    invoke-virtual {v3, v6}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 83
    invoke-virtual {v0, v1, v2, v4, v5}, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->updateCscFeature(Landroid/content/SharedPreferences;III)V

    .line 84
    return v8

    .line 87
    :cond_0
    const/4 v7, -0x1

    invoke-interface {v1, v6, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    .line 88
    .local v6, "spVolte":I
    const-string/jumbo v9, "rcs"

    invoke-interface {v1, v9, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v9

    .line 89
    .local v9, "spRcs":I
    const-string/jumbo v10, "videocall"

    invoke-interface {v1, v10, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    .line 91
    .local v7, "spVideo":I
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v11, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "["

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v12, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, "]"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "VoLTE: SP["

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, "ON"

    const-string v15, "OFF"

    if-ne v6, v8, :cond_1

    move-object v3, v14

    goto :goto_0

    :cond_1
    move-object v3, v15

    :goto_0
    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "] CSC["

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    if-ne v2, v8, :cond_2

    move-object v8, v14

    goto :goto_1

    :cond_2
    move-object v8, v15

    :goto_1
    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "], Video: SP["

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 93
    const/4 v8, 0x1

    if-ne v7, v8, :cond_3

    move-object v8, v14

    goto :goto_2

    :cond_3
    move-object v8, v15

    :goto_2
    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    const/4 v8, 0x1

    if-ne v5, v8, :cond_4

    move-object v8, v14

    goto :goto_3

    :cond_4
    move-object v8, v15

    :goto_3
    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "], RCS: SP["

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    const/4 v8, 0x1

    if-ne v9, v8, :cond_5

    move-object v8, v14

    goto :goto_4

    :cond_5
    move-object v8, v15

    :goto_4
    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 96
    const/4 v3, 0x1

    if-ne v4, v3, :cond_6

    goto :goto_5

    :cond_6
    move-object v14, v15

    :goto_5
    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 91
    invoke-static {v10, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    if-ne v6, v2, :cond_8

    if-ne v9, v4, :cond_8

    if-eq v5, v7, :cond_7

    goto :goto_6

    .line 102
    :cond_7
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v8, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v8, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v8, "isCscFeatureChanged : false"

    invoke-static {v3, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    const/4 v3, 0x0

    return v3

    .line 99
    :cond_8
    :goto_6
    invoke-virtual {v0, v1, v2, v4, v5}, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->updateCscFeature(Landroid/content/SharedPreferences;III)V

    .line 100
    const/4 v3, 0x1

    return v3
.end method

.method public isEnabled(Ljava/lang/String;)Z
    .locals 3
    .param p1, "service"    # Ljava/lang/String;

    .line 538
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mVolteServiceSwitch:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_4

    .line 540
    const-string/jumbo v0, "ss"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 541
    iget-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mSsEnabled:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mVoLteEnabled:Z

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mVolteServiceSwitch:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    move v1, v2

    :goto_0
    return v1

    .line 543
    :cond_2
    iget-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mVoLteEnabled:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mVolteServiceSwitch:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_1

    :cond_3
    move v1, v2

    :goto_1
    return v1

    .line 546
    :cond_4
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 547
    invoke-virtual {p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->isRcsEnabled()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_2

    :cond_5
    move v1, v2

    :goto_2
    return v1

    .line 549
    :cond_6
    return v2
.end method

.method public isRcsEnabled()Z
    .locals 6

    .line 438
    iget-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->isLoded:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->getDefaultMessageApp()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 439
    invoke-virtual {p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->isDefaultMessageAppInUse()Z

    move-result v0

    .line 440
    .local v0, "isSmsDefault":Z
    iget v2, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    iget-object v3, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mContext:Landroid/content/Context;

    const-string v4, "imsswitch"

    invoke-static {v2, v3, v4, v1, v1}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 442
    .local v2, "sp":Landroid/content/SharedPreferences;
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    .line 443
    .local v3, "editor":Landroid/content/SharedPreferences$Editor;
    iput-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mDefaultSms:Z

    .line 444
    iget-boolean v4, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mDefaultSms:Z

    const-string v5, "defaultsms"

    invoke-interface {v3, v5, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 445
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 446
    iput-boolean v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->isLoded:Z

    .line 449
    .end local v0    # "isSmsDefault":Z
    .end local v2    # "sp":Landroid/content/SharedPreferences;
    .end local v3    # "editor":Landroid/content/SharedPreferences$Editor;
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "["

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " isRcsEnabled: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mRcsEnabled:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " mDefaultSms "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mDefaultSms:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " mUpsmEnabled "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mUpsmEnabled:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " mEmergencyEnabled "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mEmergencyEnabled:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 450
    iget-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mRcsEnabled:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mUpsmEnabled:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mDefaultSms:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mEmergencyEnabled:Z

    if-nez v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public migrationSharedPreferences(Landroid/content/SharedPreferences;)V
    .locals 9
    .param p1, "newSp"    # Landroid/content/SharedPreferences;

    .line 108
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 109
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    const/4 v3, -0x1

    const-string v4, "imsswitch"

    invoke-static {v3, v1, v4, v2, v2}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 112
    .local v1, "oldSp":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v2

    .line 113
    .local v2, "old":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;*>;"
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 114
    .local v4, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;*>;"
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    .line 115
    .local v5, "obj":Ljava/lang/Object;
    instance-of v6, v5, Ljava/lang/Integer;

    if-eqz v6, :cond_0

    .line 116
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    move-object v7, v5

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-interface {v0, v6, v7}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_1

    .line 117
    :cond_0
    instance-of v6, v5, Ljava/lang/Boolean;

    if-eqz v6, :cond_1

    .line 118
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    move-object v7, v5

    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    invoke-interface {v0, v6, v7}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto :goto_1

    .line 120
    :cond_1
    iget-object v6, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Wrong type: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 122
    .end local v4    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;*>;"
    .end local v5    # "obj":Ljava/lang/Object;
    :goto_1
    goto :goto_0

    .line 123
    :cond_2
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 125
    return-void
.end method

.method public registerDefaultSmsPackageChangeReceiver()V
    .locals 3

    .line 405
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 406
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "android.provider.action.DEFAULT_SMS_PACKAGE_CHANGED_INTERNAL"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 407
    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mDefaultSmsPackageChangeReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 408
    return-void
.end method

.method public registerEventListener()V
    .locals 2

    .line 401
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "registerEventListener. "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 402
    return-void
.end method

.method public unregisterObserver()V
    .locals 0

    .line 569
    invoke-direct {p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->unregisterEventListener()V

    .line 570
    invoke-direct {p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->unregisterEmEventReceiver()V

    .line 571
    return-void
.end method

.method public updateServiceSwitch(Landroid/content/ContentValues;)V
    .locals 30
    .param p1, "mnoinfo"    # Landroid/content/ContentValues;

    .line 232
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    sget-object v2, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->LOG_TAG:Ljava/lang/String;

    iget v3, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    const-string/jumbo v4, "updateServiceSwitch"

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 234
    const-string v2, "hassim"

    invoke-virtual {v1, v2}, Landroid/content/ContentValues;->getAsBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    .line 235
    .local v2, "hasSIM":Z
    iget v3, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v3

    .line 236
    .local v3, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    const-string v4, "]"

    const-string v5, "["

    if-nez v3, :cond_0

    .line 237
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "no SimManager"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 238
    return-void

    .line 241
    :cond_0
    const-string v6, "CscImsSettings"

    invoke-virtual {v1, v6}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 242
    .local v6, "cscImsSettings":I
    const/4 v7, 0x0

    if-eqz v2, :cond_14

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/SimManager;->isLabSimCard()Z

    move-result v8

    const/4 v9, 0x3

    const/4 v10, 0x1

    if-eqz v8, :cond_1

    if-eq v6, v10, :cond_1

    if-eq v6, v9, :cond_1

    move/from16 v16, v2

    move-object/from16 v22, v3

    move/from16 v23, v6

    goto/16 :goto_a

    .line 259
    :cond_1
    sget-object v8, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->LOG_TAG:Ljava/lang/String;

    iget v11, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v13, "updateMno: hasSIM:"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v13, ", cscImsSettings:"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v13, ", mnoinfo:"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v8, v11, v12}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 262
    if-eq v6, v10, :cond_2

    if-eq v6, v9, :cond_2

    .line 264
    sget-object v4, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->LOG_TAG:Ljava/lang/String;

    iget v5, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    const-string v7, "can not find a matched csc settings"

    invoke-static {v4, v5, v7}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 267
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->init()V

    .line 268
    return-void

    .line 272
    :cond_2
    const-string v8, "EnableIMS"

    .line 273
    .local v8, "enableIms":Ljava/lang/String;
    const-string v9, "EnableVoLTE"

    .line 274
    .local v9, "enableVolte":Ljava/lang/String;
    const-string v11, "EnableVoiceoverWIFI"

    .line 275
    .local v11, "enableVowifi":Ljava/lang/String;
    const-string v12, "EnableSMSoverIP"

    .line 276
    .local v12, "enableSmsip":Ljava/lang/String;
    const-string v13, "EnableRCS"

    .line 277
    .local v13, "enableRcs":Ljava/lang/String;
    const-string v14, "EnableRCSchat"

    .line 278
    .local v14, "enableRcsChat":Ljava/lang/String;
    const-string v15, "EnableRCSchatbot"

    .line 280
    .local v15, "enableRcsChatbot":Ljava/lang/String;
    invoke-static {v1, v8, v7}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v10

    .line 281
    .local v10, "isEnableIms":Z
    move/from16 v16, v2

    .end local v2    # "hasSIM":Z
    .local v16, "hasSIM":Z
    invoke-static {v1, v13, v7}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v2

    .line 282
    .local v2, "isEnableRcs":Z
    if-eqz v10, :cond_3

    if-eqz v2, :cond_3

    .line 283
    invoke-static {v1, v14, v7}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v17

    if-eqz v17, :cond_3

    const/16 v17, 0x1

    goto :goto_0

    :cond_3
    move/from16 v17, v7

    .line 284
    .local v17, "isEnableRcsChat":Z
    :goto_0
    if-eqz v10, :cond_5

    invoke-static {v1, v9, v7}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v18

    if-nez v18, :cond_4

    .line 285
    invoke-static {v1, v11, v7}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v18

    if-nez v18, :cond_4

    .line 286
    invoke-static {v1, v12, v7}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v18

    if-eqz v18, :cond_5

    :cond_4
    const/16 v18, 0x1

    goto :goto_1

    :cond_5
    move/from16 v18, v7

    :goto_1
    move/from16 v19, v18

    .line 287
    .local v19, "isEnableVolte":Z
    if-eqz v10, :cond_6

    if-eqz v2, :cond_6

    .line 288
    invoke-static {v1, v15, v7}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v18

    if-eqz v18, :cond_6

    const/16 v18, 0x1

    goto :goto_2

    :cond_6
    move/from16 v18, v7

    .line 291
    .local v18, "isEnableRcsChatbot":Z
    :goto_2
    new-instance v20, Ljava/util/HashMap;

    invoke-direct/range {v20 .. v20}, Ljava/util/HashMap;-><init>()V

    move-object/from16 v21, v20

    .line 292
    .local v21, "serviceMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Boolean;>;"
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getVoLteServiceList()[Ljava/lang/String;

    move-result-object v7

    move-object/from16 v22, v3

    .end local v3    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .local v22, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    array-length v3, v7

    move/from16 v23, v6

    const/4 v6, 0x0

    .end local v6    # "cscImsSettings":I
    .local v23, "cscImsSettings":I
    :goto_3
    if-ge v6, v3, :cond_7

    move/from16 v24, v3

    aget-object v3, v7, v6

    .line 293
    .local v3, "serviceSwitch":Ljava/lang/String;
    move-object/from16 v25, v7

    const/16 v20, 0x0

    invoke-static/range {v20 .. v20}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    move-object/from16 v26, v8

    move-object/from16 v8, v21

    .end local v21    # "serviceMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Boolean;>;"
    .local v8, "serviceMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Boolean;>;"
    .local v26, "enableIms":Ljava/lang/String;
    invoke-interface {v8, v3, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 292
    .end local v3    # "serviceSwitch":Ljava/lang/String;
    add-int/lit8 v6, v6, 0x1

    move/from16 v3, v24

    move-object/from16 v7, v25

    move-object/from16 v8, v26

    goto :goto_3

    .line 295
    .end local v26    # "enableIms":Ljava/lang/String;
    .local v8, "enableIms":Ljava/lang/String;
    .restart local v21    # "serviceMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Boolean;>;"
    :cond_7
    move-object/from16 v26, v8

    move-object/from16 v8, v21

    .end local v21    # "serviceMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Boolean;>;"
    .local v8, "serviceMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Boolean;>;"
    .restart local v26    # "enableIms":Ljava/lang/String;
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v3

    array-length v6, v3

    const/4 v7, 0x0

    :goto_4
    if-ge v7, v6, :cond_8

    move/from16 v21, v6

    aget-object v6, v3, v7

    .line 296
    .local v6, "serviceSwitch":Ljava/lang/String;
    move-object/from16 v24, v3

    const/16 v20, 0x0

    invoke-static/range {v20 .. v20}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-interface {v8, v6, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 295
    .end local v6    # "serviceSwitch":Ljava/lang/String;
    add-int/lit8 v7, v7, 0x1

    move/from16 v6, v21

    move-object/from16 v3, v24

    goto :goto_4

    .line 298
    :cond_8
    iget-object v3, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    iget v6, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    const-string/jumbo v7, "updateServiceSwitch: Turning all the switches off."

    invoke-virtual {v3, v6, v7}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 304
    if-eqz v10, :cond_10

    .line 307
    invoke-static {}, Lcom/sec/internal/ims/util/CscParser$CustomerSettingTable;->getCscImsSettingServiceSwitchTable()Ljava/util/HashMap;

    move-result-object v3

    .line 308
    .local v3, "switchMappingTable":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-virtual {v3}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v6

    .line 310
    .local v6, "mappingTableKey":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_5
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v21

    if-eqz v21, :cond_a

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v21

    move-object/from16 v24, v6

    .end local v6    # "mappingTableKey":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v24, "mappingTableKey":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    move-object/from16 v6, v21

    check-cast v6, Ljava/lang/String;

    .line 312
    .local v6, "cscField":Ljava/lang/String;
    invoke-virtual {v3, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v21

    move-object/from16 v25, v3

    .end local v3    # "switchMappingTable":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    .local v25, "switchMappingTable":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    move-object/from16 v3, v21

    check-cast v3, Ljava/lang/String;

    .line 313
    .local v3, "serviceSwitch":Ljava/lang/String;
    move-object/from16 v21, v7

    invoke-virtual {v1, v6}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 314
    .local v7, "switchValue":Ljava/lang/String;
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    move-object/from16 v27, v9

    .end local v9    # "enableVolte":Ljava/lang/String;
    .local v27, "enableVolte":Ljava/lang/String;
    iget v9, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    move-object/from16 v28, v11

    .end local v11    # "enableVowifi":Ljava/lang/String;
    .local v28, "enableVowifi":Ljava/lang/String;
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v29, v12

    .end local v12    # "enableSmsip":Ljava/lang/String;
    .local v29, "enableSmsip":Ljava/lang/String;
    const-string v12, "CSC field: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "] -> Switching "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1, v9, v11}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 316
    const-string v1, "TRUE"

    invoke-virtual {v1, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 317
    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    invoke-interface {v8, v3, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 318
    const v1, 0x10030020

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget v11, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, ",ON:"

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v1, v9}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 320
    .end local v3    # "serviceSwitch":Ljava/lang/String;
    .end local v6    # "cscField":Ljava/lang/String;
    .end local v7    # "switchValue":Ljava/lang/String;
    :cond_9
    move-object/from16 v1, p1

    move-object/from16 v7, v21

    move-object/from16 v6, v24

    move-object/from16 v3, v25

    move-object/from16 v9, v27

    move-object/from16 v11, v28

    move-object/from16 v12, v29

    goto/16 :goto_5

    .line 323
    .end local v24    # "mappingTableKey":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v25    # "switchMappingTable":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v27    # "enableVolte":Ljava/lang/String;
    .end local v28    # "enableVowifi":Ljava/lang/String;
    .end local v29    # "enableSmsip":Ljava/lang/String;
    .local v3, "switchMappingTable":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    .local v6, "mappingTableKey":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v9    # "enableVolte":Ljava/lang/String;
    .restart local v11    # "enableVowifi":Ljava/lang/String;
    .restart local v12    # "enableSmsip":Ljava/lang/String;
    :cond_a
    move-object/from16 v25, v3

    move-object/from16 v24, v6

    move-object/from16 v27, v9

    move-object/from16 v28, v11

    move-object/from16 v29, v12

    .end local v3    # "switchMappingTable":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v6    # "mappingTableKey":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v9    # "enableVolte":Ljava/lang/String;
    .end local v11    # "enableVowifi":Ljava/lang/String;
    .end local v12    # "enableSmsip":Ljava/lang/String;
    .restart local v24    # "mappingTableKey":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v25    # "switchMappingTable":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v27    # "enableVolte":Ljava/lang/String;
    .restart local v28    # "enableVowifi":Ljava/lang/String;
    .restart local v29    # "enableSmsip":Ljava/lang/String;
    move/from16 v1, v19

    .end local v19    # "isEnableVolte":Z
    .local v1, "isEnableVolte":Z
    if-eqz v1, :cond_b

    .line 324
    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    const-string v7, "mmtel"

    invoke-interface {v8, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 326
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    const-string/jumbo v3, "ss"

    invoke-interface {v8, v3, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 327
    sget-object v3, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->LOG_TAG:Ljava/lang/String;

    iget v6, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "double check for vowifi serviceSwitch : "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v3, v6, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 332
    :cond_b
    invoke-static {}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->getInstance()Lcom/sec/internal/ims/util/os/ImsCscFeature;

    move-result-object v3

    iget v6, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    const-string v7, "CscFeature_IMS_ConfigMdmnType"

    invoke-virtual {v3, v6, v7}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->getString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 333
    invoke-virtual {v3}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v3

    .line 334
    const-string v6, "Jansky"

    invoke-virtual {v6}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v6

    .line 333
    invoke-virtual {v3, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_c

    .line 335
    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    const-string v3, "cdpn"

    invoke-interface {v8, v3, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 338
    :cond_c
    invoke-static {}, Lcom/samsung/android/feature/SemCscFeature;->getInstance()Lcom/samsung/android/feature/SemCscFeature;

    move-result-object v3

    iget v6, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    .line 339
    const-string v7, "CscFeature_GMS_SetClientIDBaseMs"

    invoke-virtual {v3, v6, v7}, Lcom/samsung/android/feature/SemCscFeature;->getString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v6, "samsung"

    invoke-virtual {v3, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v6, 0x1

    xor-int/2addr v3, v6

    .line 340
    .local v3, "SupportCarrierVersion":Z
    sget-object v6, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->LOG_TAG:Ljava/lang/String;

    iget v7, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "SupportCarrierVersion : "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v11, ", isEnableRcs : "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v6, v7, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 342
    if-nez v3, :cond_e

    .line 343
    iget v6, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-static {v6}, Lcom/sec/internal/ims/util/OmcCode;->getNWCode(I)Ljava/lang/String;

    move-result-object v6

    .line 344
    .local v6, "nwCode":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->get()Ljava/lang/String;

    move-result-object v7

    .line 345
    .local v7, "salesCode":Ljava/lang/String;
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_d

    .line 346
    const/4 v2, 0x0

    .line 347
    sget-object v9, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->LOG_TAG:Ljava/lang/String;

    iget v12, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    move/from16 v19, v3

    .end local v3    # "SupportCarrierVersion":Z
    .local v19, "SupportCarrierVersion":Z
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v21, v13

    .end local v13    # "enableRcs":Ljava/lang/String;
    .local v21, "enableRcs":Ljava/lang/String;
    const-string v13, "nwCode : "

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, ", salesCode : "

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v9, v12, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_6

    .line 345
    .end local v19    # "SupportCarrierVersion":Z
    .end local v21    # "enableRcs":Ljava/lang/String;
    .restart local v3    # "SupportCarrierVersion":Z
    .restart local v13    # "enableRcs":Ljava/lang/String;
    :cond_d
    move/from16 v19, v3

    move-object/from16 v21, v13

    .end local v3    # "SupportCarrierVersion":Z
    .end local v13    # "enableRcs":Ljava/lang/String;
    .restart local v19    # "SupportCarrierVersion":Z
    .restart local v21    # "enableRcs":Ljava/lang/String;
    goto :goto_6

    .line 342
    .end local v6    # "nwCode":Ljava/lang/String;
    .end local v7    # "salesCode":Ljava/lang/String;
    .end local v19    # "SupportCarrierVersion":Z
    .end local v21    # "enableRcs":Ljava/lang/String;
    .restart local v3    # "SupportCarrierVersion":Z
    .restart local v13    # "enableRcs":Ljava/lang/String;
    :cond_e
    move/from16 v19, v3

    move-object/from16 v21, v13

    .line 353
    .end local v3    # "SupportCarrierVersion":Z
    .end local v13    # "enableRcs":Ljava/lang/String;
    .restart local v19    # "SupportCarrierVersion":Z
    .restart local v21    # "enableRcs":Ljava/lang/String;
    :goto_6
    if-eqz v2, :cond_11

    .line 355
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v3

    array-length v6, v3

    const/4 v7, 0x0

    :goto_7
    if-ge v7, v6, :cond_f

    aget-object v9, v3, v7

    .line 356
    .local v9, "serviceSwitch":Ljava/lang/String;
    const/4 v11, 0x1

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v12

    invoke-interface {v8, v9, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 355
    .end local v9    # "serviceSwitch":Ljava/lang/String;
    add-int/lit8 v7, v7, 0x1

    goto :goto_7

    .line 358
    :cond_f
    iget-object v3, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string/jumbo v6, "updateServiceSwitch: Turning on all the RCS services."

    invoke-virtual {v3, v6}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 361
    if-nez v17, :cond_11

    .line 362
    iget-object v3, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string/jumbo v6, "updateServiceSwitch: Turning off IM, FT and SLM."

    invoke-virtual {v3, v6}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 363
    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    const-string v7, "im"

    invoke-interface {v8, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 364
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    const-string v7, "ft"

    invoke-interface {v8, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 365
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    const-string/jumbo v3, "slm"

    invoke-interface {v8, v3, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 366
    const v3, 0x10030021

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget v7, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ",OFF CHAT SW"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    goto :goto_8

    .line 304
    .end local v1    # "isEnableVolte":Z
    .end local v21    # "enableRcs":Ljava/lang/String;
    .end local v24    # "mappingTableKey":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v25    # "switchMappingTable":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v27    # "enableVolte":Ljava/lang/String;
    .end local v28    # "enableVowifi":Ljava/lang/String;
    .end local v29    # "enableSmsip":Ljava/lang/String;
    .local v9, "enableVolte":Ljava/lang/String;
    .restart local v11    # "enableVowifi":Ljava/lang/String;
    .restart local v12    # "enableSmsip":Ljava/lang/String;
    .restart local v13    # "enableRcs":Ljava/lang/String;
    .local v19, "isEnableVolte":Z
    :cond_10
    move-object/from16 v27, v9

    move-object/from16 v28, v11

    move-object/from16 v29, v12

    move-object/from16 v21, v13

    move/from16 v1, v19

    .line 381
    .end local v9    # "enableVolte":Ljava/lang/String;
    .end local v11    # "enableVowifi":Ljava/lang/String;
    .end local v12    # "enableSmsip":Ljava/lang/String;
    .end local v13    # "enableRcs":Ljava/lang/String;
    .end local v19    # "isEnableVolte":Z
    .restart local v1    # "isEnableVolte":Z
    .restart local v21    # "enableRcs":Ljava/lang/String;
    .restart local v27    # "enableVolte":Ljava/lang/String;
    .restart local v28    # "enableVowifi":Ljava/lang/String;
    .restart local v29    # "enableSmsip":Ljava/lang/String;
    :cond_11
    :goto_8
    new-instance v3, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    iget-object v6, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mContext:Landroid/content/Context;

    iget v7, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-direct {v3, v6, v7}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;-><init>(Landroid/content/Context;I)V

    sput-object v3, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mGlobalSettingRepo:Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    .line 382
    sget-object v3, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mGlobalSettingRepo:Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    if-eqz v3, :cond_13

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->getGlobalGcEnabled()Z

    move-result v3

    if-eqz v3, :cond_13

    .line 383
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v3

    array-length v6, v3

    const/4 v7, 0x0

    :goto_9
    if-ge v7, v6, :cond_12

    aget-object v9, v3, v7

    .line 384
    .local v9, "serviceSwitch":Ljava/lang/String;
    const/4 v11, 0x1

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v12

    invoke-interface {v8, v9, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 383
    .end local v9    # "serviceSwitch":Ljava/lang/String;
    add-int/lit8 v7, v7, 0x1

    goto :goto_9

    .line 386
    :cond_12
    const/4 v2, 0x1

    .line 389
    :cond_13
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Feature value : ims : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, ", volte : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, ", rcs : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 393
    iput-boolean v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mVoLteEnabled:Z

    .line 394
    iput-boolean v2, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mRcsEnabled:Z

    .line 396
    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->enable(Ljava/util/Map;)V

    .line 397
    return-void

    .line 242
    .end local v1    # "isEnableVolte":Z
    .end local v8    # "serviceMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Boolean;>;"
    .end local v10    # "isEnableIms":Z
    .end local v14    # "enableRcsChat":Ljava/lang/String;
    .end local v15    # "enableRcsChatbot":Ljava/lang/String;
    .end local v16    # "hasSIM":Z
    .end local v17    # "isEnableRcsChat":Z
    .end local v18    # "isEnableRcsChatbot":Z
    .end local v21    # "enableRcs":Ljava/lang/String;
    .end local v22    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .end local v23    # "cscImsSettings":I
    .end local v26    # "enableIms":Ljava/lang/String;
    .end local v27    # "enableVolte":Ljava/lang/String;
    .end local v28    # "enableVowifi":Ljava/lang/String;
    .end local v29    # "enableSmsip":Ljava/lang/String;
    .local v2, "hasSIM":Z
    .local v3, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .local v6, "cscImsSettings":I
    :cond_14
    move/from16 v16, v2

    move-object/from16 v22, v3

    move/from16 v23, v6

    .line 246
    .end local v2    # "hasSIM":Z
    .end local v3    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .end local v6    # "cscImsSettings":I
    .restart local v16    # "hasSIM":Z
    .restart local v22    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .restart local v23    # "cscImsSettings":I
    :goto_a
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.IMS_SETTINGS_UPDATED"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 247
    .local v1, "intent":Landroid/content/Intent;
    iget-object v2, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 248
    sget-object v2, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->LOG_TAG:Ljava/lang/String;

    iget v3, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mPhoneId:I

    const-string v4, "no operator code for settings,update UI and RCS disable"

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 250
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_b
    if-ge v4, v3, :cond_16

    aget-object v5, v2, v4

    .line 251
    .local v5, "service":Ljava/lang/String;
    iget-object v6, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-interface {v6, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_15

    .line 252
    iget-object v6, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mRcsServiceSwitch:Ljava/util/Map;

    const/4 v7, 0x0

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-interface {v6, v5, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_c

    .line 251
    :cond_15
    const/4 v7, 0x0

    .line 250
    .end local v5    # "service":Ljava/lang/String;
    :goto_c
    add-int/lit8 v4, v4, 0x1

    goto :goto_b

    .line 255
    :cond_16
    const/4 v7, 0x0

    iput-boolean v7, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchEur;->mRcsEnabled:Z

    .line 256
    return-void
.end method
