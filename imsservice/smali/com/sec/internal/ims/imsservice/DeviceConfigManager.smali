.class public Lcom/sec/internal/ims/imsservice/DeviceConfigManager;
.super Ljava/lang/Object;
.source "DeviceConfigManager.java"


# static fields
.field private static final CONFIG_URI:Ljava/lang/String; = "content://com.samsung.rcs.dmconfigurationprovider/"

.field private static final DATABASE_NAME_PREFIX:Ljava/lang/String; = "OMADM_"

.field public static final DEFAULTMSGAPPINUSE:Ljava/lang/String; = "defaultmsgappinuse"

.field private static final DEFAULT_DATABASE_NAME:Ljava/lang/String; = "DEFAULT"

.field public static final IMS:Ljava/lang/String; = "ims"

.field private static final IMS_TEST_MODE:Ljava/lang/String; = "IMS_TEST_MODE"

.field private static final LOCK:Ljava/lang/Object;

.field public static final LOG_TAG:Ljava/lang/String; = "DeviceConfigManager"

.field public static final NV_INIT_DONE:Ljava/lang/String; = "nv_init_done"

.field public static final NV_VERSION_DEFAULT:Ljava/lang/String; = "1"

.field public static final NV_VERSION_USC_NR_OOB:Ljava/lang/String; = "2"

.field public static final OMADM_PREFIX:Ljava/lang/String; = "omadm/./3GPP_IMS/"

.field private static final OMCNW_CODE_PROPERTY:Ljava/lang/String; = "ro.csc.omcnw_code"

.field private static final OMC_CODE_PROPERTY:Ljava/lang/String; = "ro.csc.sales_code"

.field public static final RCS:Ljava/lang/String; = "rcs"

.field public static final VOLTE:Ljava/lang/String; = "volte"

.field private static mAlarmIntent:Landroid/app/PendingIntent;

.field private static mAlarmManager:Landroid/app/AlarmManager;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mDebugConfigStorage:Lcom/sec/internal/ims/imsservice/DebugConfigStorage;

.field private mDmStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

.field private mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

.field private mImsServiceSwitch:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

.field private mLastSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

.field private mMno:Lcom/sec/internal/ims/util/Mno;

.field private mMvnoName:Ljava/lang/String;

.field private mNvList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mNvStorage:Lcom/sec/internal/ims/imsservice/NvStorage;

.field private mPhoneId:I

.field private mProfileCache:Lcom/sec/internal/ims/settings/ImsProfileCache;

.field private mUserConfigStorage:Lcom/sec/internal/ims/imsservice/UserConfigStorage;


# direct methods
.method private static synthetic $closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    .locals 1
    .param p0, "x0"    # Ljava/lang/Throwable;
    .param p1, "x1"    # Ljava/lang/AutoCloseable;

    .line 206
    if-eqz p0, :cond_0

    :try_start_0
    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V

    :goto_0
    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 101
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->LOCK:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneId"    # I

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    .line 63
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mNvStorage:Lcom/sec/internal/ims/imsservice/NvStorage;

    .line 66
    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mDmStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    .line 67
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mNvList:Ljava/util/ArrayList;

    .line 97
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 98
    const-string v0, ""

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMvnoName:Ljava/lang/String;

    .line 99
    sget-object v1, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->UNKNOWN:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mLastSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    .line 104
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

    .line 105
    iput p2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    .line 106
    new-instance v1, Lcom/sec/internal/ims/util/SimpleEventLog;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

    const-string v3, "DeviceConfigManager"

    const/16 v4, 0x1f4

    invoke-direct {v1, v2, v3, v4}, Lcom/sec/internal/ims/util/SimpleEventLog;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    .line 108
    invoke-static {p2}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getInstance(I)Lcom/sec/internal/ims/imsservice/SlotBasedConfig;

    move-result-object v1

    new-instance v2, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

    invoke-direct {v2, v3, p2}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;-><init>(Landroid/content/Context;I)V

    .line 109
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->setGlobalSettings(Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;)V

    .line 110
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 112
    invoke-static {p2}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getInstance(I)Lcom/sec/internal/ims/imsservice/SlotBasedConfig;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getGlobalSettings(Landroid/content/Context;I)Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->getPreviousMno()Ljava/lang/String;

    move-result-object v1

    .line 113
    .local v1, "prevMnoname":Ljava/lang/String;
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 114
    const-string/jumbo v2, "ro.csc.sales_code"

    invoke-static {v2, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 115
    .local v0, "omc_code":Ljava/lang/String;
    const-string/jumbo v2, "ro.csc.omcnw_code"

    invoke-static {v2, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 116
    .local v2, "omcnw_code":Ljava/lang/String;
    invoke-static {v2}, Lcom/sec/internal/ims/util/Mno;->fromSalesCode(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v3

    iput-object v3, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 117
    .end local v0    # "omc_code":Ljava/lang/String;
    .end local v2    # "omcnw_code":Ljava/lang/String;
    goto :goto_0

    .line 118
    :cond_0
    invoke-static {v1}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 121
    :goto_0
    new-instance v0, Lcom/sec/internal/ims/settings/ImsProfileCache;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3, p2}, Lcom/sec/internal/ims/settings/ImsProfileCache;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mProfileCache:Lcom/sec/internal/ims/settings/ImsProfileCache;

    .line 122
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mProfileCache:Lcom/sec/internal/ims/settings/ImsProfileCache;

    invoke-static {v0}, Lcom/google/ims/SecCompatImsService;->preloadProfileCacheAsync(Ljava/lang/Object;)V

    .line 125
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->updateNvList()V

    .line 126
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mNvList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 127
    new-instance v0, Lcom/sec/internal/ims/imsservice/NvStorage;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    iget v4, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/util/Mno;->getNWCode(I)Ljava/lang/String;

    move-result-object v3

    iget v4, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-direct {v0, v2, v3, v4}, Lcom/sec/internal/ims/imsservice/NvStorage;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mNvStorage:Lcom/sec/internal/ims/imsservice/NvStorage;

    .line 131
    :cond_1
    new-instance v0, Lcom/sec/internal/ims/config/adapters/StorageAdapter;

    invoke-direct {v0}, Lcom/sec/internal/ims/config/adapters/StorageAdapter;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mDmStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    .line 132
    new-instance v0, Lcom/sec/internal/ims/imsservice/UserConfigStorage;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

    invoke-direct {v0, v2, v1, p2}, Lcom/sec/internal/ims/imsservice/UserConfigStorage;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mUserConfigStorage:Lcom/sec/internal/ims/imsservice/UserConfigStorage;

    .line 133
    new-instance v0, Lcom/sec/internal/ims/imsservice/DebugConfigStorage;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

    invoke-direct {v0, v2}, Lcom/sec/internal/ims/imsservice/DebugConfigStorage;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mDebugConfigStorage:Lcom/sec/internal/ims/imsservice/DebugConfigStorage;

    .line 135
    new-instance v0, Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-direct {v0, v2, v3}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mImsServiceSwitch:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    .line 137
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SettingsProviderUtility;->getDbCreatState(Landroid/content/Context;)Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;->DB_CREATING_FAIL:Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;

    if-ne v0, v2, :cond_2

    .line 139
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->restoreDefaultImsProfile()Z

    move-result v0

    .line 140
    .local v0, "profileCreated":Z
    if-eqz v0, :cond_2

    .line 141
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

    const/4 v3, 0x1

    invoke-static {v2, v3}, Lcom/sec/internal/ims/imsservice/SettingsProviderUtility;->setDbCreated(Landroid/content/Context;Z)V

    .line 144
    .end local v0    # "profileCreated":Z
    :cond_2
    return-void
.end method

.method public static cancelSmkAlarmTimer(Landroid/content/Context;)V
    .locals 2
    .param p0, "context"    # Landroid/content/Context;

    .line 1028
    sget-object v0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mAlarmManager:Landroid/app/AlarmManager;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mAlarmIntent:Landroid/app/PendingIntent;

    if-eqz v0, :cond_0

    .line 1029
    const-string v0, "DeviceConfigManager"

    const-string v1, "cancelSmkAlarmTimer"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1030
    sget-object v0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mAlarmManager:Landroid/app/AlarmManager;

    sget-object v1, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mAlarmIntent:Landroid/app/PendingIntent;

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    .line 1031
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->saveSmkTimerStatus(Landroid/content/Context;Z)V

    .line 1033
    :cond_0
    return-void
.end method

.method private getDababaseName(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "salesCode"    # Ljava/lang/String;

    .line 659
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 660
    const-string v0, "OMADM_DEFAULT"

    return-object v0

    .line 663
    :cond_0
    move-object v0, p1

    .line 671
    .local v0, "dbName":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_1

    .line 672
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->getAllSalesCodes()[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v0, v1, v2

    .line 675
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "OMADM_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static getSmkTimerStatus(Landroid/content/Context;)Z
    .locals 3
    .param p0, "context"    # Landroid/content/Context;

    .line 1044
    const/4 v0, 0x0

    const-string/jumbo v1, "smk_timer_exist"

    invoke-static {v0, p0, v1, v0, v0}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 1046
    .local v1, "sp":Landroid/content/SharedPreferences;
    const-string v2, "exist"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method private initStorage()Z
    .locals 15

    .line 181
    sget-object v0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 182
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mDmStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    invoke-interface {v1}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->getState()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_13

    .line 183
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "DeviceConfigManager["

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v3, "storage is not opened. try to open."

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->getSalesCode()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getDababaseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 186
    .local v1, "name":Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "simSlot["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "] DM CONFIG DB : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", Mno : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 187
    invoke-virtual {v5}, Lcom/sec/internal/ims/util/Mno;->getSalesCode()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 186
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 188
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mDmStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

    iget v5, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-interface {v3, v4, v1, v5}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->open(Landroid/content/Context;Ljava/lang/String;I)V

    .line 190
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->updateNvList()V

    .line 191
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 194
    .local v3, "writtenNv":Landroid/content/ContentValues;
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mNvList:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    if-nez v4, :cond_3

    .line 195
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mNvStorage:Lcom/sec/internal/ims/imsservice/NvStorage;

    if-nez v4, :cond_0

    .line 196
    new-instance v4, Lcom/sec/internal/ims/imsservice/NvStorage;

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    iget v9, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/util/Mno;->getNWCode(I)Ljava/lang/String;

    move-result-object v8

    iget v9, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-direct {v4, v7, v8, v9}, Lcom/sec/internal/ims/imsservice/NvStorage;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    iput-object v4, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mNvStorage:Lcom/sec/internal/ims/imsservice/NvStorage;

    .line 198
    :cond_0
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mNvStorage:Lcom/sec/internal/ims/imsservice/NvStorage;

    const-string v7, "omadm"

    invoke-virtual {v4, v7, v6, v6, v6}, Lcom/sec/internal/ims/imsservice/NvStorage;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 199
    .local v4, "nvItems":Landroid/database/Cursor;
    if-eqz v4, :cond_2

    .line 200
    :try_start_1
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v7

    if-eqz v7, :cond_2

    .line 202
    :cond_1
    invoke-interface {v4, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v4, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 203
    invoke-interface {v4}, Landroid/database/Cursor;->moveToNext()Z

    move-result v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v7, :cond_1

    goto :goto_0

    .line 198
    :catchall_0
    move-exception v2

    .end local v1    # "name":Ljava/lang/String;
    .end local v3    # "writtenNv":Landroid/content/ContentValues;
    .end local v4    # "nvItems":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/DeviceConfigManager;
    :try_start_2
    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 206
    .restart local v1    # "name":Ljava/lang/String;
    .restart local v3    # "writtenNv":Landroid/content/ContentValues;
    .restart local v4    # "nvItems":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/imsservice/DeviceConfigManager;
    :catchall_1
    move-exception v5

    :try_start_3
    invoke-static {v2, v4}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/DeviceConfigManager;
    throw v5

    .restart local p0    # "this":Lcom/sec/internal/ims/imsservice/DeviceConfigManager;
    :cond_2
    :goto_0
    if-eqz v4, :cond_3

    invoke-static {v6, v4}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 211
    .end local v4    # "nvItems":Landroid/database/Cursor;
    :cond_3
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v7}, Lcom/sec/internal/ims/util/Mno;->getSalesCode()Ljava/lang/String;

    move-result-object v7

    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mNvList:Ljava/util/ArrayList;

    invoke-static {v4, v7, v3, v8}, Lcom/sec/internal/ims/config/ImsUtil;->getDefaultDmConfig(Landroid/content/Context;Ljava/lang/String;Landroid/content/ContentValues;Ljava/util/ArrayList;)Landroid/util/SparseArray;

    move-result-object v4

    .line 214
    .local v4, "values":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    if-eqz v4, :cond_4

    invoke-virtual {v4}, Landroid/util/SparseArray;->size()I

    move-result v7

    if-lez v7, :cond_4

    .line 215
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mNvList:Ljava/util/ArrayList;

    invoke-virtual {p0, v4, v7}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->initDmConfig(Landroid/util/SparseArray;Ljava/util/ArrayList;)V

    .line 216
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mNvList:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_4

    const-string v7, "omadm/./3GPP_IMS/nv_init_done"

    invoke-virtual {v3, v7}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_4

    .line 217
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

    const-string v8, "nv_init_done"

    const-string v9, "1"

    invoke-static {v7, v8, v9}, Lcom/sec/ims/settings/NvConfiguration;->set(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 220
    :cond_4
    const-string v7, "omadm/./3GPP_IMS/VOLTE_ENABLED"

    const-string v8, "omadm/./3GPP_IMS/EAB_SETTING"

    const-string v9, "omadm/./3GPP_IMS/POLL_LIST_SUB_EXP"

    filled-new-array {v7, v8, v9}, [Ljava/lang/String;

    move-result-object v7

    .line 221
    .local v7, "fields":[Ljava/lang/String;
    const/4 v8, -0x1

    .line 222
    .local v8, "volteEnableVal":I
    const/4 v9, -0x1

    .line 223
    .local v9, "eabEnableVal":I
    const/4 v10, -0x1

    .line 225
    .local v10, "pollist":I
    invoke-direct {p0, v7, v6, v6}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->readMultipleDm([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v11
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 226
    .local v11, "cursor":Landroid/database/Cursor;
    if-eqz v11, :cond_9

    :try_start_4
    invoke-interface {v11}, Landroid/database/Cursor;->getCount()I

    move-result v12

    if-lez v12, :cond_9

    invoke-interface {v11}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v12

    if-eqz v12, :cond_9

    .line 227
    const/4 v12, 0x0

    .line 228
    .local v12, "key":Ljava/lang/String;
    move-object v13, v6

    .line 230
    .local v13, "value":Ljava/lang/String;
    :cond_5
    invoke-interface {v11, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    move-object v12, v14

    .line 231
    invoke-interface {v11, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    move-object v13, v14

    .line 232
    const-string v14, "omadm/./3GPP_IMS/VOLTE_ENABLED"

    invoke-virtual {v14, v12}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_6

    .line 233
    const-string v14, "1"

    invoke-virtual {v13, v14}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v14

    move v8, v14

    goto :goto_1

    .line 234
    :cond_6
    const-string v14, "omadm/./3GPP_IMS/EAB_SETTING"

    invoke-virtual {v14, v12}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_7

    .line 235
    const-string v14, "1"

    invoke-virtual {v13, v14}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v14

    move v9, v14

    goto :goto_1

    .line 236
    :cond_7
    const-string v14, "omadm/./3GPP_IMS/POLL_LIST_SUB_EXP"

    invoke-virtual {v14, v12}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_8

    .line 237
    invoke-static {v13}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v14

    move v10, v14

    .line 239
    :cond_8
    :goto_1
    invoke-interface {v11}, Landroid/database/Cursor;->moveToNext()Z

    move-result v14
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-nez v14, :cond_5

    goto :goto_2

    .line 225
    .end local v12    # "key":Ljava/lang/String;
    .end local v13    # "value":Ljava/lang/String;
    :catchall_2
    move-exception v2

    .end local v1    # "name":Ljava/lang/String;
    .end local v3    # "writtenNv":Landroid/content/ContentValues;
    .end local v4    # "values":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .end local v7    # "fields":[Ljava/lang/String;
    .end local v8    # "volteEnableVal":I
    .end local v9    # "eabEnableVal":I
    .end local v10    # "pollist":I
    .end local v11    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/DeviceConfigManager;
    :try_start_5
    throw v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 241
    .restart local v1    # "name":Ljava/lang/String;
    .restart local v3    # "writtenNv":Landroid/content/ContentValues;
    .restart local v4    # "values":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .restart local v7    # "fields":[Ljava/lang/String;
    .restart local v8    # "volteEnableVal":I
    .restart local v9    # "eabEnableVal":I
    .restart local v10    # "pollist":I
    .restart local v11    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/imsservice/DeviceConfigManager;
    :catchall_3
    move-exception v5

    :try_start_6
    invoke-static {v2, v11}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/DeviceConfigManager;
    throw v5

    .restart local p0    # "this":Lcom/sec/internal/ims/imsservice/DeviceConfigManager;
    :cond_9
    :goto_2
    if-eqz v11, :cond_a

    invoke-static {v6, v11}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 244
    .end local v11    # "cursor":Landroid/database/Cursor;
    :cond_a
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-static {v5}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsEur(Lcom/sec/internal/ims/util/Mno;)Z

    move-result v5

    if-nez v5, :cond_11

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v5}, Lcom/sec/internal/ims/util/Mno;->isOce()Z

    move-result v5

    if-nez v5, :cond_11

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->ROGERS:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v6, :cond_11

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 245
    invoke-virtual {v5}, Lcom/sec/internal/ims/util/Mno;->isLatin()Z

    move-result v5

    if-eqz v5, :cond_b

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->TCE:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v6, :cond_b

    goto :goto_4

    .line 252
    :cond_b
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v5}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v5

    if-nez v5, :cond_f

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->BELL:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v6, :cond_c

    goto :goto_3

    .line 261
    :cond_c
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v6, :cond_d

    .line 262
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->migrateVceConfig()V

    goto :goto_5

    .line 263
    :cond_d
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->GENERIC_IR92:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v6, :cond_e

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->GCI:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v6, :cond_e

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->ALTICE:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v6, :cond_13

    .line 266
    :cond_e
    if-eq v8, v2, :cond_13

    .line 267
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->initVoLTEFeature()V

    goto :goto_5

    .line 253
    :cond_f
    :goto_3
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v5}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v5

    if-eqz v5, :cond_10

    .line 254
    const/16 v5, 0x1e

    if-eq v10, v5, :cond_10

    .line 255
    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->changePollListSubExp(I)V

    .line 258
    :cond_10
    if-eq v9, v2, :cond_13

    .line 259
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->initEabFeature()V

    goto :goto_5

    .line 246
    :cond_11
    :goto_4
    if-eq v8, v2, :cond_12

    .line 247
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->initVoLTEFeature()V

    .line 249
    :cond_12
    if-eqz v9, :cond_13

    .line 250
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->disableEabFeature()V

    .line 271
    .end local v1    # "name":Ljava/lang/String;
    .end local v3    # "writtenNv":Landroid/content/ContentValues;
    .end local v4    # "values":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .end local v7    # "fields":[Ljava/lang/String;
    .end local v8    # "volteEnableVal":I
    .end local v9    # "eabEnableVal":I
    .end local v10    # "pollist":I
    :cond_13
    :goto_5
    monitor-exit v0

    return v2

    .line 272
    :catchall_4
    move-exception v1

    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    throw v1
.end method

.method private migrateVceConfig()V
    .locals 5

    .line 646
    const-string v0, "omadm/./3GPP_IMS/VCE_CONFIG"

    .line 647
    .local v0, "legacyKey":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mDmStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    invoke-interface {v1}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->getMigrationSet()Landroid/content/ContentValues;

    move-result-object v1

    .line 648
    .local v1, "migrationSet":Landroid/content/ContentValues;
    if-eqz v1, :cond_0

    invoke-virtual {v1, v0}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 649
    invoke-virtual {v1, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 650
    .local v2, "storedVceValue":Ljava/lang/String;
    const-string v3, "1"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 651
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 652
    .local v3, "cv":Landroid/content/ContentValues;
    const-string v4, "VCE_CONFIG"

    invoke-virtual {v3, v4, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 653
    const-string v4, "content://com.samsung.rcs.dmconfigurationprovider/omadm/./3GPP_IMS/VCE_CONFIG"

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {p0, v4, v3}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->insertDm(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    .line 656
    .end local v2    # "storedVceValue":Ljava/lang/String;
    .end local v3    # "cv":Landroid/content/ContentValues;
    :cond_0
    return-void
.end method

.method private readAllOfDm(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
    .locals 12
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;

    .line 276
    const-string v0, "PATH"

    const-string v1, "VALUE"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 279
    .local v0, "columnNames":[Ljava/lang/String;
    array-length v1, v0

    new-array v1, v1, [Ljava/lang/String;

    .line 282
    .local v1, "columnValues":[Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mDmStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    .line 283
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, ""

    const-string v5, "content://com.samsung.rcs.dmconfigurationprovider/"

    invoke-virtual {v3, v5, v4}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 282
    invoke-interface {v2, v3}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->readAll(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    .line 286
    .local v2, "readData":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v3, Landroid/database/MatrixCursor;

    invoke-direct {v3, v0}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 288
    .local v3, "cursor":Landroid/database/MatrixCursor;
    const-string v5, "omadm/./3GPP_IMS/"

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v2, :cond_2

    .line 290
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    .line 291
    .local v9, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v10, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mNvList:Ljava/util/ArrayList;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-virtual {v11, v5, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_0

    .line 292
    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    aput-object v10, v1, v7

    .line 293
    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    aput-object v10, v1, v6

    .line 294
    invoke-virtual {v3, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 296
    .end local v9    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    :cond_0
    goto :goto_0

    :cond_1
    goto :goto_1

    .line 298
    :cond_2
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "DeviceConfigManager["

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, "]"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string/jumbo v9, "readData is null"

    invoke-static {v8, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 302
    :goto_1
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mNvList:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_6

    .line 303
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mNvStorage:Lcom/sec/internal/ims/imsservice/NvStorage;

    const/4 v9, 0x0

    const-string v10, "omadm"

    invoke-virtual {v8, v10, v9, p2, p3}, Lcom/sec/internal/ims/imsservice/NvStorage;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8

    .line 306
    .local v8, "nvItems":Landroid/database/Cursor;
    if-eqz v8, :cond_5

    .line 307
    :try_start_0
    invoke-interface {v8}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v10

    if-eqz v10, :cond_5

    .line 309
    :cond_3
    iget-object v10, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mNvList:Ljava/util/ArrayList;

    invoke-interface {v8, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11, v5, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_4

    .line 310
    invoke-interface {v8, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v1, v7

    .line 311
    invoke-interface {v8, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v1, v6

    .line 312
    invoke-virtual {v3, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 314
    :cond_4
    invoke-interface {v8}, Landroid/database/Cursor;->moveToNext()Z

    move-result v10
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v10, :cond_3

    goto :goto_2

    .line 303
    :catchall_0
    move-exception v4

    .end local v0    # "columnNames":[Ljava/lang/String;
    .end local v1    # "columnValues":[Ljava/lang/String;
    .end local v2    # "readData":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v3    # "cursor":Landroid/database/MatrixCursor;
    .end local v8    # "nvItems":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/DeviceConfigManager;
    .end local p1    # "uri":Landroid/net/Uri;
    .end local p2    # "selection":Ljava/lang/String;
    .end local p3    # "selectionArgs":[Ljava/lang/String;
    :try_start_1
    throw v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 317
    .restart local v0    # "columnNames":[Ljava/lang/String;
    .restart local v1    # "columnValues":[Ljava/lang/String;
    .restart local v2    # "readData":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v3    # "cursor":Landroid/database/MatrixCursor;
    .restart local v8    # "nvItems":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/imsservice/DeviceConfigManager;
    .restart local p1    # "uri":Landroid/net/Uri;
    .restart local p2    # "selection":Ljava/lang/String;
    .restart local p3    # "selectionArgs":[Ljava/lang/String;
    :catchall_1
    move-exception v5

    invoke-static {v4, v8}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v5

    :cond_5
    :goto_2
    if-eqz v8, :cond_6

    invoke-static {v9, v8}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 319
    .end local v8    # "nvItems":Landroid/database/Cursor;
    :cond_6
    return-object v3
.end method

.method private readMultipleDm([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
    .locals 8
    .param p1, "projection"    # [Ljava/lang/String;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;

    .line 324
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 325
    .local v0, "dm":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 327
    .local v1, "nv":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    array-length v2, p1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_2

    aget-object v5, p1, v4

    .line 328
    .local v5, "path":Ljava/lang/String;
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mNvList:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 329
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 331
    :cond_0
    const-string v6, "omadm/./3GPP_IMS/"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_1

    .line 332
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 334
    :cond_1
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 327
    .end local v5    # "path":Ljava/lang/String;
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 338
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const-string v4, "omadm"

    if-lez v2, :cond_3

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_3

    .line 339
    new-instance v2, Landroid/database/MergeCursor;

    const/4 v5, 0x2

    new-array v5, v5, [Landroid/database/Cursor;

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mDmStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    new-array v7, v3, [Ljava/lang/String;

    .line 340
    invoke-interface {v0, v7}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [Ljava/lang/String;

    invoke-interface {v6, v7}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->query([Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    aput-object v6, v5, v3

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mNvStorage:Lcom/sec/internal/ims/imsservice/NvStorage;

    .line 341
    invoke-virtual {v3, v4, p1, p2, p3}, Lcom/sec/internal/ims/imsservice/NvStorage;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v5, v4

    invoke-direct {v2, v5}, Landroid/database/MergeCursor;-><init>([Landroid/database/Cursor;)V

    .line 339
    return-object v2

    .line 343
    :cond_3
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_4

    .line 344
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mDmStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    new-array v3, v3, [Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->query([Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    return-object v2

    .line 345
    :cond_4
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_5

    .line 346
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mNvStorage:Lcom/sec/internal/ims/imsservice/NvStorage;

    invoke-virtual {v2, v4, p1, p2, p3}, Lcom/sec/internal/ims/imsservice/NvStorage;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    return-object v2

    .line 350
    :cond_5
    const/4 v2, 0x0

    return-object v2
.end method

.method private readSingleDm(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
    .locals 10
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;

    .line 355
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    .line 356
    .local v0, "key":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mNvList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const-string v4, "]"

    const-string v5, "DeviceConfigManager["

    if-eqz v1, :cond_0

    .line 359
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v4, "read from NV"

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 360
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mNvStorage:Lcom/sec/internal/ims/imsservice/NvStorage;

    new-array v2, v2, [Ljava/lang/String;

    aput-object v0, v2, v3

    const-string v3, "omadm"

    invoke-virtual {v1, v3, v2, p2, p3}, Lcom/sec/internal/ims/imsservice/NvStorage;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    return-object v1

    .line 365
    :cond_0
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    .line 366
    .local v1, "path":Ljava/lang/String;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "read from DB : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 367
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mDmStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    const-string v5, ""

    const-string v6, "content://com.samsung.rcs.dmconfigurationprovider/"

    invoke-virtual {v1, v6, v5}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v4, v7}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 369
    .local v4, "value":Ljava/lang/String;
    new-instance v7, Landroid/database/MatrixCursor;

    const-string v8, "PATH"

    const-string v9, "VALUE"

    filled-new-array {v8, v9}, [Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 374
    .local v7, "cursor":Landroid/database/MatrixCursor;
    const/4 v8, 0x2

    new-array v8, v8, [Ljava/lang/String;

    .line 375
    invoke-virtual {v1, v6, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v8, v3

    aput-object v4, v8, v2

    .line 374
    invoke-virtual {v7, v8}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 378
    return-object v7
.end method

.method private static saveSmkTimerStatus(Landroid/content/Context;Z)V
    .locals 3
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "enabled"    # Z

    .line 1036
    const/4 v0, 0x0

    const-string/jumbo v1, "smk_timer_exist"

    invoke-static {v0, p0, v1, v0, v0}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 1038
    .local v0, "sp":Landroid/content/SharedPreferences;
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 1039
    .local v1, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v2, "exist"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 1040
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1041
    return-void
.end method

.method private sendRawRequest(I)V
    .locals 6
    .param p1, "testMode"    # I

    .line 510
    nop

    .line 511
    const-string/jumbo v0, "phone"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/ITelephony$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/internal/telephony/ITelephony;

    move-result-object v0

    .line 512
    .local v0, "telephony":Lcom/android/internal/telephony/ITelephony;
    if-nez v0, :cond_0

    .line 513
    return-void

    .line 516
    :cond_0
    const/4 v1, 0x5

    new-array v2, v1, [B

    .line 517
    .local v2, "cmd":[B
    const/16 v3, 0x9

    const/4 v4, 0x0

    aput-byte v3, v2, v4

    .line 518
    const/16 v3, 0xf

    const/4 v5, 0x1

    aput-byte v3, v2, v5

    .line 519
    const/4 v3, 0x2

    aput-byte v4, v2, v3

    .line 520
    const/4 v3, 0x3

    aput-byte v1, v2, v3

    .line 521
    const/4 v1, 0x4

    if-ne p1, v5, :cond_1

    move v4, v5

    :cond_1
    int-to-byte v3, v4

    aput-byte v3, v2, v1

    .line 524
    const/4 v1, 0x0

    :try_start_0
    invoke-interface {v0, v2, v1}, Lcom/android/internal/telephony/ITelephony;->sendRequestRawToRIL([BLandroid/os/Message;)I

    .line 525
    const-string v1, "DeviceConfigManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "set testmode as "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 528
    goto :goto_0

    .line 526
    :catch_0
    move-exception v1

    .line 527
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->printStackTrace()V

    .line 529
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method

.method public static startSmkAlramTimer(Landroid/content/Context;J)V
    .locals 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "timer"    # J

    .line 1018
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "startSmkAlramTimer : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/32 v1, 0xea60

    div-long v1, p1, v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " min"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DeviceConfigManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1019
    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    sput-object v0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mAlarmManager:Landroid/app/AlarmManager;

    .line 1020
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.ims.smk.retry_interval"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1021
    .local v0, "intent":Landroid/content/Intent;
    const/4 v1, 0x0

    invoke-static {p0, v1, v0, v1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    sput-object v1, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mAlarmIntent:Landroid/app/PendingIntent;

    .line 1022
    sget-object v1, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mAlarmManager:Landroid/app/AlarmManager;

    .line 1023
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    add-long/2addr v2, p1

    sget-object v4, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mAlarmIntent:Landroid/app/PendingIntent;

    .line 1022
    const/4 v5, 0x2

    invoke-virtual {v1, v5, v2, v3, v4}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V

    .line 1024
    const/4 v1, 0x1

    invoke-static {p0, v1}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->saveSmkTimerStatus(Landroid/content/Context;Z)V

    .line 1025
    return-void
.end method

.method private updateNvList()V
    .locals 4

    .line 171
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mNvList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 172
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/Mno;->getNWCode(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/config/ImsUtil;->getNvList(Landroid/content/Context;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mNvList:Ljava/util/ArrayList;

    .line 173
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mNvList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 174
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mNvList:Ljava/util/ArrayList;

    const-string v1, "nv_init_done"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 176
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DeviceConfigManager["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateNvList("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/util/Mno;->getNWCode(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ") : nv list : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mNvList:Ljava/util/ArrayList;

    .line 177
    invoke-virtual {v2}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 176
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 178
    return-void
.end method


# virtual methods
.method protected changePollListSubExp(I)V
    .locals 9
    .param p1, "expire"    # I

    .line 622
    iget v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 623
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/CscParser;->getCscImsSetting(Landroid/content/Context;Lcom/sec/internal/ims/imsservice/ISimManager;)Landroid/content/ContentValues;

    move-result-object v1

    .line 624
    .local v1, "cscImsSettings":Landroid/content/ContentValues;
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/content/ContentValues;->size()I

    move-result v2

    if-lez v2, :cond_1

    .line 625
    const-string v2, "EnableRCS"

    .line 626
    .local v2, "enableRcs":Ljava/lang/String;
    const-string v3, "EnableRCSchat"

    .line 628
    .local v3, "enableRcsChat":Ljava/lang/String;
    const/4 v4, 0x0

    invoke-static {v1, v2, v4}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v5

    .line 629
    .local v5, "isEnableRcs":Z
    invoke-static {v1, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v4

    .line 631
    .local v4, "isEnableRcsChat":Z
    if-nez v5, :cond_0

    if-eqz v4, :cond_1

    .line 632
    :cond_0
    new-instance v6, Landroid/content/ContentValues;

    invoke-direct {v6}, Landroid/content/ContentValues;-><init>()V

    .line 633
    .local v6, "cv":Landroid/content/ContentValues;
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    const-string v8, "POLL_LIST_SUB_EXP"

    invoke-virtual {v6, v8, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 634
    const-string v7, "content://com.samsung.rcs.dmconfigurationprovider/omadm/./3GPP_IMS/POLL_LIST_SUB_EXP"

    invoke-static {v7}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v7

    invoke-virtual {p0, v7, v6}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->insertDm(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    .line 637
    .end local v2    # "enableRcs":Ljava/lang/String;
    .end local v3    # "enableRcsChat":Ljava/lang/String;
    .end local v4    # "isEnableRcsChat":Z
    .end local v5    # "isEnableRcs":Z
    .end local v6    # "cv":Landroid/content/ContentValues;
    :cond_1
    return-void
.end method

.method public deleteDm(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 6
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;

    .line 383
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->initStorage()Z

    move-result v0

    if-nez v0, :cond_0

    .line 384
    const/4 v0, 0x0

    return v0

    .line 387
    :cond_0
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    .line 388
    .local v0, "path":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DeviceConfigManager["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "delete uri:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 390
    const-string v1, ""

    const-string v2, "content://com.samsung.rcs.dmconfigurationprovider/"

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "omadm"

    invoke-virtual {v3, v4, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    .line 391
    .local v3, "key":Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mNvList:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 392
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mNvStorage:Lcom/sec/internal/ims/imsservice/NvStorage;

    invoke-virtual {v4, v3}, Lcom/sec/internal/ims/imsservice/NvStorage;->delete(Ljava/lang/String;)I

    .line 395
    :cond_1
    const-string v4, "^content://com.samsung.rcs.dmconfigurationprovider/[\\.\\w-_/]*"

    invoke-virtual {v0, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 400
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mDmStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v1}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->delete(Ljava/lang/String;)I

    move-result v1

    .line 401
    .local v1, "count":I
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    iget v5, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-static {v2, v5}, Lcom/sec/internal/ims/config/ImsUtil;->buildUri(Ljava/lang/String;I)Landroid/net/Uri;

    move-result-object v2

    const/4 v5, 0x0

    invoke-virtual {v4, v2, v5}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 402
    return v1

    .line 396
    .end local v1    # "count":I
    :cond_2
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " is not a correct DmConfigurationProvider Uri"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method protected disableEabFeature()V
    .locals 3

    .line 615
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DeviceConfigManager["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "disableEabFeature"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 616
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 617
    .local v0, "cv":Landroid/content/ContentValues;
    const-string v1, "EAB_SETTING"

    const-string v2, "0"

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 618
    const-string v1, "content://com.samsung.rcs.dmconfigurationprovider/omadm/./3GPP_IMS/EAB_SETTING"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->insertDm(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    .line 619
    return-void
.end method

.method public dumpGlobalSettingsRepo(Lcom/sec/internal/ims/util/IndentingPrintWriter;)V
    .locals 3
    .param p1, "pw"    # Lcom/sec/internal/ims/util/IndentingPrintWriter;

    .line 915
    iget v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getInstance(I)Lcom/sec/internal/ims/imsservice/SlotBasedConfig;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getGlobalSettings(Landroid/content/Context;I)Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->dump(Lcom/sec/internal/ims/util/IndentingPrintWriter;)V

    .line 916
    return-void
.end method

.method public dumpImsSwitch(Lcom/sec/internal/ims/util/IndentingPrintWriter;)V
    .locals 1
    .param p1, "pw"    # Lcom/sec/internal/ims/util/IndentingPrintWriter;

    .line 911
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mImsServiceSwitch:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->dump(Lcom/sec/internal/ims/util/IndentingPrintWriter;)V

    .line 912
    return-void
.end method

.method public enableImsSwitch(Ljava/lang/String;Z)V
    .locals 1
    .param p1, "service"    # Ljava/lang/String;
    .param p2, "enable"    # Z

    .line 893
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 894
    return-void

    .line 897
    :cond_0
    const-string/jumbo v0, "volte"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 898
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mImsServiceSwitch:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->enableVoLte(Z)V

    goto :goto_0

    .line 899
    :cond_1
    const-string/jumbo v0, "rcs"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 900
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mImsServiceSwitch:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->enableRcs(Z)V

    goto :goto_0

    .line 902
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mImsServiceSwitch:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->enable(Ljava/lang/String;Z)V

    .line 904
    :goto_0
    return-void
.end method

.method getDebugConfigStorage()Lcom/sec/internal/ims/imsservice/DebugConfigStorage;
    .locals 1

    .line 159
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mDebugConfigStorage:Lcom/sec/internal/ims/imsservice/DebugConfigStorage;

    return-object v0
.end method

.method public getGcfInitRat()Ljava/lang/String;
    .locals 8

    .line 1067
    const-string v0, ""

    .line 1068
    .local v0, "gcfRat":Ljava/lang/String;
    const-string v1, "content://com.sec.ims.settings/gcfinitrat"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 1069
    .local v1, "uri":Landroid/net/Uri;
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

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

    .local v2, "cr":Landroid/database/Cursor;
    const/4 v3, 0x0

    .line 1071
    if-eqz v2, :cond_0

    .line 1072
    :try_start_1
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1073
    const-string/jumbo v4, "rat"

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v0, v4

    goto :goto_0

    .line 1069
    :catchall_0
    move-exception v3

    .end local v0    # "gcfRat":Ljava/lang/String;
    .end local v1    # "uri":Landroid/net/Uri;
    .end local v2    # "cr":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/DeviceConfigManager;
    :try_start_2
    throw v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1076
    .restart local v0    # "gcfRat":Ljava/lang/String;
    .restart local v1    # "uri":Landroid/net/Uri;
    .restart local v2    # "cr":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/imsservice/DeviceConfigManager;
    :catchall_1
    move-exception v4

    :try_start_3
    invoke-static {v3, v2}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v0    # "gcfRat":Ljava/lang/String;
    .end local v1    # "uri":Landroid/net/Uri;
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/DeviceConfigManager;
    throw v4

    .restart local v0    # "gcfRat":Ljava/lang/String;
    .restart local v1    # "uri":Landroid/net/Uri;
    .restart local p0    # "this":Lcom/sec/internal/ims/imsservice/DeviceConfigManager;
    :cond_0
    :goto_0
    if-eqz v2, :cond_1

    invoke-static {v3, v2}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 1078
    .end local v2    # "cr":Landroid/database/Cursor;
    :cond_1
    goto :goto_1

    .line 1076
    :catch_0
    move-exception v2

    .line 1077
    .local v2, "e":Ljava/lang/Exception;
    const-string v3, "DeviceConfigManager"

    const-string v4, "failed to get getGcfInitialRegistrationRat"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1079
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_1
    return-object v0
.end method

.method getGlobalSettingsRepo()Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;
    .locals 3

    .line 147
    iget v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getInstance(I)Lcom/sec/internal/ims/imsservice/SlotBasedConfig;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getGlobalSettings(Landroid/content/Context;I)Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    move-result-object v0

    return-object v0
.end method

.method public declared-synchronized getHasSim()Z
    .locals 3

    monitor-enter p0

    .line 827
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 828
    :try_start_1
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mLastSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    sget-object v2, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->LOADED:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    if-ne v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return v1

    .line 830
    :catchall_0
    move-exception v1

    :goto_1
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/DeviceConfigManager;
    :catchall_1
    move-exception v1

    goto :goto_1

    .line 826
    :catchall_2
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getMnoName()Ljava/lang/String;
    .locals 4

    monitor-enter p0

    .line 805
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 806
    :try_start_1
    const-string v1, ""

    .line 807
    .local v1, "mnoName":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mLastSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    sget-object v3, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->UNKNOWN:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    if-eq v2, v3, :cond_0

    .line 808
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v2

    move-object v1, v2

    .line 811
    :cond_0
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v1

    .line 812
    .end local v1    # "mnoName":Ljava/lang/String;
    :catchall_0
    move-exception v1

    :goto_0
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/DeviceConfigManager;
    :catchall_1
    move-exception v1

    goto :goto_0

    .line 804
    :catchall_2
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getMvnoName()Ljava/lang/String;
    .locals 4

    monitor-enter p0

    .line 816
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 817
    :try_start_1
    const-string v1, ""

    .line 818
    .local v1, "mvnoName":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mLastSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    sget-object v3, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->UNKNOWN:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    if-eq v2, v3, :cond_0

    .line 819
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMvnoName:Ljava/lang/String;

    move-object v1, v2

    .line 822
    :cond_0
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v1

    .line 823
    .end local v1    # "mvnoName":Ljava/lang/String;
    :catchall_0
    move-exception v1

    :goto_0
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/DeviceConfigManager;
    :catchall_1
    move-exception v1

    goto :goto_0

    .line 815
    :catchall_2
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method getNvList()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 163
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mNvList:Ljava/util/ArrayList;

    return-object v0
.end method

.method getNvStorage()Lcom/sec/internal/ims/imsservice/NvStorage;
    .locals 1

    .line 167
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mNvStorage:Lcom/sec/internal/ims/imsservice/NvStorage;

    return-object v0
.end method

.method getProfileCache()Lcom/sec/internal/ims/settings/ImsProfileCache;
    .locals 1

    .line 151
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mProfileCache:Lcom/sec/internal/ims/settings/ImsProfileCache;

    return-object v0
.end method

.method public getRcsPolicySettings()Lcom/sec/internal/ims/settings/RcsPolicySettings;
    .locals 3

    .line 839
    iget v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getInstance(I)Lcom/sec/internal/ims/imsservice/SlotBasedConfig;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getRcsPolicySettings(Landroid/content/Context;I)Lcom/sec/internal/ims/settings/RcsPolicySettings;

    move-result-object v0

    return-object v0
.end method

.method getUserConfigStorage()Lcom/sec/internal/ims/imsservice/UserConfigStorage;
    .locals 1

    .line 155
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mUserConfigStorage:Lcom/sec/internal/ims/imsservice/UserConfigStorage;

    return-object v0
.end method

.method protected initDmConfig(Landroid/util/SparseArray;Ljava/util/ArrayList;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 680
    .local p1, "initValues":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .local p2, "nvList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 681
    .local v0, "writtenDb":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mDmStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    const-string v2, "omadm/*"

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->readAll(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 683
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 684
    .local v1, "dbType":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 686
    .local v2, "nvType":Landroid/content/ContentValues;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v4

    if-ge v3, v4, :cond_3

    .line 688
    sget-object v4, Lcom/sec/ims/configuration/DATA;->DM_FIELD_LIST:Ljava/util/List;

    invoke-virtual {p1, v3}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v5

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;

    invoke-virtual {v4}, Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;->getName()Ljava/lang/String;

    move-result-object v4

    .line 689
    .local v4, "item":Ljava/lang/String;
    const-string v5, "./3GPP_IMS/"

    const-string v6, ""

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    .line 690
    invoke-virtual {p1, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 691
    .local v5, "value":Ljava/lang/String;
    invoke-virtual {p2, v4}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v6

    const-string v7, ", "

    const-string v8, "]"

    const-string v9, "DeviceConfigManager["

    if-eqz v6, :cond_0

    .line 692
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "initDmConfig : put into NV : "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 693
    invoke-virtual {v2, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 696
    :cond_0
    const-string v6, "omadm/./3GPP_IMS/"

    invoke-virtual {v4, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_1

    .line 697
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 700
    :cond_1
    invoke-interface {v0, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    .line 701
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "initDmConfig : put into DB : "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 702
    invoke-interface {v1, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 686
    .end local v4    # "item":Ljava/lang/String;
    .end local v5    # "value":Ljava/lang/String;
    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 707
    .end local v3    # "i":I
    :cond_3
    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v3

    if-lez v3, :cond_4

    .line 708
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mDmStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    invoke-interface {v3, v1}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->writeAll(Ljava/util/Map;)Z

    .line 711
    :cond_4
    invoke-virtual {v2}, Landroid/content/ContentValues;->size()I

    move-result v3

    if-lez v3, :cond_5

    .line 712
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mNvStorage:Lcom/sec/internal/ims/imsservice/NvStorage;

    const-string v4, "omadm"

    invoke-virtual {v3, v4, v2}, Lcom/sec/internal/ims/imsservice/NvStorage;->insert(Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 714
    :cond_5
    return-void
.end method

.method protected initEabFeature()V
    .locals 9

    .line 597
    iget v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 598
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/CscParser;->getCscImsSetting(Landroid/content/Context;Lcom/sec/internal/ims/imsservice/ISimManager;)Landroid/content/ContentValues;

    move-result-object v1

    .line 599
    .local v1, "cscImsSettings":Landroid/content/ContentValues;
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/content/ContentValues;->size()I

    move-result v2

    if-lez v2, :cond_1

    .line 600
    const-string v2, "EnableRCS"

    .line 601
    .local v2, "enableRcs":Ljava/lang/String;
    const-string v3, "EnableRCSchat"

    .line 603
    .local v3, "enableRcsChat":Ljava/lang/String;
    const/4 v4, 0x0

    invoke-static {v1, v2, v4}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v5

    .line 604
    .local v5, "isEnableRcs":Z
    invoke-static {v1, v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v4

    .line 606
    .local v4, "isEnableRcsChat":Z
    if-nez v5, :cond_0

    if-eqz v4, :cond_1

    .line 607
    :cond_0
    new-instance v6, Landroid/content/ContentValues;

    invoke-direct {v6}, Landroid/content/ContentValues;-><init>()V

    .line 608
    .local v6, "cv":Landroid/content/ContentValues;
    const-string v7, "EAB_SETTING"

    const-string v8, "1"

    invoke-virtual {v6, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 609
    const-string v7, "content://com.samsung.rcs.dmconfigurationprovider/omadm/./3GPP_IMS/EAB_SETTING"

    invoke-static {v7}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v7

    invoke-virtual {p0, v7, v6}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->insertDm(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    .line 612
    .end local v2    # "enableRcs":Ljava/lang/String;
    .end local v3    # "enableRcsChat":Ljava/lang/String;
    .end local v4    # "isEnableRcsChat":Z
    .end local v5    # "isEnableRcs":Z
    .end local v6    # "cv":Landroid/content/ContentValues;
    :cond_1
    return-void
.end method

.method protected initIPsecFeature()V
    .locals 7

    .line 573
    const/4 v0, 0x0

    .line 574
    .local v0, "isIPsecEnabled":Z
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-static {v1, v2}, Lcom/sec/internal/ims/settings/ImsProfileLoaderInternal;->getProfileList(Landroid/content/Context;I)Ljava/util/List;

    move-result-object v1

    .line 575
    .local v1, "profileList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/settings/ImsProfile;>;"
    const-string v2, "]"

    const-string v3, "DeviceConfigManager["

    if-eqz v1, :cond_5

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-nez v4, :cond_0

    goto/16 :goto_3

    .line 579
    :cond_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-lez v4, :cond_3

    .line 580
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/ims/settings/ImsProfile;

    .line 581
    .local v5, "profile":Lcom/sec/ims/settings/ImsProfile;
    if-eqz v5, :cond_2

    const-string v6, "mmtel"

    invoke-virtual {v5, v6}, Lcom/sec/ims/settings/ImsProfile;->hasService(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1

    .line 582
    const-string v6, "mmtel-video"

    invoke-virtual {v5, v6}, Lcom/sec/ims/settings/ImsProfile;->hasService(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 583
    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "initIPsecFeature: isIPsecEnabled in: profile.getName() = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 584
    invoke-virtual {v5}, Lcom/sec/ims/settings/ImsProfile;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 583
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 585
    invoke-virtual {v5}, Lcom/sec/ims/settings/ImsProfile;->isIpSecEnabled()Z

    move-result v0

    .line 586
    goto :goto_1

    .line 588
    .end local v5    # "profile":Lcom/sec/ims/settings/ImsProfile;
    :cond_2
    goto :goto_0

    .line 590
    :cond_3
    :goto_1
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "] initIPsecFeature: isIPsecEnabled: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 591
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 592
    .local v2, "cv":Landroid/content/ContentValues;
    if-eqz v0, :cond_4

    const-string v3, "1"

    goto :goto_2

    :cond_4
    const-string v3, "0"

    :goto_2
    const-string v4, "IPSEC_ENABLED"

    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 593
    const-string v3, "content://com.samsung.rcs.dmconfigurationprovider/omadm/./3GPP_IMS/IPSEC_ENABLED"

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {p0, v3, v2}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->insertDm(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    .line 594
    return-void

    .line 576
    .end local v2    # "cv":Landroid/content/ContentValues;
    :cond_5
    :goto_3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "initIPsecFeature: profileList null "

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 577
    return-void
.end method

.method protected initSmsOverImsFeature()V
    .locals 5

    .line 563
    const/4 v0, 0x0

    .line 564
    .local v0, "isSmsOverIpNetworkIndication":Z
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    .line 565
    const-string/jumbo v3, "sms_over_ip_indication"

    const/4 v4, 0x0

    invoke-static {v1, v2, v3, v4}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v0

    .line 566
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "] initSmsOverImsFeature: isSmsOverIpNetworkIndication: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 568
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-static {v1, v0, v2}, Lcom/sec/ims/settings/NvConfiguration;->setSmsIpNetworkIndi(Landroid/content/Context;ZI)V

    .line 569
    return-void
.end method

.method protected initVoLTEFeature()V
    .locals 9

    .line 532
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->MOCK_MNO_PROPERTY:Ljava/lang/String;

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 533
    .local v0, "operator":Ljava/lang/String;
    const/4 v1, 0x0

    .line 534
    .local v1, "isEnableVoLTE":Z
    const/4 v2, 0x0

    .line 536
    .local v2, "isEnableVoWIFI":Z
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 537
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

    .line 538
    const-string/jumbo v4, "phone"

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/telephony/TelephonyManager;

    .line 539
    .local v3, "tm":Landroid/telephony/TelephonyManager;
    invoke-virtual {v3}, Landroid/telephony/TelephonyManager;->getSimOperator()Ljava/lang/String;

    move-result-object v0

    .line 543
    .end local v3    # "tm":Landroid/telephony/TelephonyManager;
    :cond_0
    iget v3, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-static {v0, v3}, Lcom/sec/internal/ims/util/CscParser;->getCscImsSetting(Ljava/lang/String;I)Landroid/content/ContentValues;

    move-result-object v3

    .line 544
    .local v3, "cscImsSettings":Landroid/content/ContentValues;
    if-eqz v3, :cond_2

    invoke-virtual {v3}, Landroid/content/ContentValues;->size()I

    move-result v4

    if-lez v4, :cond_2

    .line 545
    const-string v4, "EnableVoLTE"

    .line 547
    .local v4, "enableVolte":Ljava/lang/String;
    const-string v5, "EnableVoiceoverWIFI"

    .line 550
    .local v5, "enableVowifi":Ljava/lang/String;
    const/4 v6, 0x0

    invoke-static {v3, v4, v6}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v1

    .line 551
    invoke-static {v3, v5, v6}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v2

    .line 553
    if-nez v1, :cond_1

    if-eqz v2, :cond_2

    .line 554
    :cond_1
    new-instance v6, Landroid/content/ContentValues;

    invoke-direct {v6}, Landroid/content/ContentValues;-><init>()V

    .line 555
    .local v6, "cv":Landroid/content/ContentValues;
    const-string v7, "VOLTE_ENABLED"

    const-string v8, "1"

    invoke-virtual {v6, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 556
    const-string v7, "content://com.samsung.rcs.dmconfigurationprovider/omadm/./3GPP_IMS/VOLTE_ENABLED"

    invoke-static {v7}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v7

    invoke-virtual {p0, v7, v6}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->insertDm(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    .line 559
    .end local v4    # "enableVolte":Ljava/lang/String;
    .end local v5    # "enableVowifi":Ljava/lang/String;
    .end local v6    # "cv":Landroid/content/ContentValues;
    :cond_2
    return-void
.end method

.method public insertDm(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 9
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;

    .line 406
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->initStorage()Z

    move-result v0

    if-nez v0, :cond_0

    .line 407
    const/4 v0, 0x0

    return-object v0

    .line 410
    :cond_0
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 411
    .local v0, "nv":Landroid/content/ContentValues;
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 413
    .local v1, "data":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-virtual {p2}, Landroid/content/ContentValues;->valueSet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 414
    .local v3, "value":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    instance-of v4, v4, Ljava/lang/String;

    if-eqz v4, :cond_7

    .line 418
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 421
    .local v4, "key":Ljava/lang/String;
    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    if-ne v6, v7, :cond_1

    .line 422
    const/4 v6, 0x0

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    invoke-virtual {v4, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 425
    :cond_1
    move-object v6, v4

    .line 426
    .local v6, "dmItem":Ljava/lang/String;
    invoke-virtual {v4, v5}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v7

    if-ltz v7, :cond_2

    .line 427
    invoke-virtual {v4, v5}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v5

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    .line 431
    :cond_2
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "DeviceConfigManager["

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "]"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "dmItem : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 433
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mNvList:Ljava/util/ArrayList;

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 434
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v0, v6, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 437
    :cond_3
    const-string v5, "omadm/./3GPP_IMS/"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_5

    .line 438
    const-string v7, "./3GPP_IMS/"

    invoke-virtual {v4, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 440
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "omadm/"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    .line 443
    :cond_4
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 446
    :cond_5
    :goto_1
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v1, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 448
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    const-string v7, "IMS_TEST_MODE"

    invoke-virtual {v5, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 449
    nop

    .line 450
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 449
    const-string/jumbo v7, "persist.sys.ims_test_mode"

    invoke-static {v7, v5}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 451
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v7, :cond_6

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->GCF:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v7, :cond_7

    .line 452
    :cond_6
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-direct {p0, v5}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->sendRawRequest(I)V

    .line 457
    .end local v3    # "value":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v4    # "key":Ljava/lang/String;
    .end local v6    # "dmItem":Ljava/lang/String;
    :cond_7
    :goto_2
    goto/16 :goto_0

    .line 459
    :cond_8
    invoke-virtual {v0}, Landroid/content/ContentValues;->size()I

    move-result v2

    if-lez v2, :cond_9

    .line 460
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mNvStorage:Lcom/sec/internal/ims/imsservice/NvStorage;

    const-string v3, "omadm"

    invoke-virtual {v2, v3, v0}, Lcom/sec/internal/ims/imsservice/NvStorage;->insert(Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 463
    :cond_9
    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v2

    if-lez v2, :cond_a

    .line 464
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mDmStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    invoke-interface {v2, v1}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->writeAll(Ljava/util/Map;)Z

    .line 466
    :cond_a
    return-object p1
.end method

.method public queryDm(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Z)Landroid/database/Cursor;
    .locals 3
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "projection"    # [Ljava/lang/String;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;
    .param p5, "sortOrder"    # Ljava/lang/String;
    .param p6, "isReadAllOmadm"    # Z

    .line 482
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->initStorage()Z

    move-result v0

    if-nez v0, :cond_0

    .line 483
    new-instance v0, Landroid/database/MatrixCursor;

    const-string v1, "NODATA"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 487
    .local v0, "cursor":Landroid/database/MatrixCursor;
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 490
    return-object v0

    .line 494
    .end local v0    # "cursor":Landroid/database/MatrixCursor;
    :cond_0
    if-eqz p6, :cond_1

    .line 496
    invoke-direct {p0, p1, p3, p4}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->readAllOfDm(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .local v0, "cursor":Landroid/database/Cursor;
    goto :goto_0

    .line 497
    .end local v0    # "cursor":Landroid/database/Cursor;
    :cond_1
    if-eqz p2, :cond_2

    .line 499
    invoke-direct {p0, p2, p3, p4}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->readMultipleDm([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .restart local v0    # "cursor":Landroid/database/Cursor;
    goto :goto_0

    .line 502
    .end local v0    # "cursor":Landroid/database/Cursor;
    :cond_2
    invoke-direct {p0, p1, p3, p4}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->readSingleDm(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 506
    .restart local v0    # "cursor":Landroid/database/Cursor;
    :goto_0
    return-object v0
.end method

.method public queryGcfConfig()Landroid/database/Cursor;
    .locals 5

    .line 869
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v0

    .line 870
    .local v0, "isGcfEnabled":Ljava/lang/Boolean;
    new-instance v1, Landroid/database/MatrixCursor;

    sget-object v2, Lcom/sec/ims/settings/ImsSettings$ImsServiceSwitchTable;->PROJECTION:[Ljava/lang/String;

    invoke-direct {v1, v2}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 871
    .local v1, "c":Landroid/database/MatrixCursor;
    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    const-string v4, "GCF_CONFIG_ENABLE"

    aput-object v4, v2, v3

    .line 872
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v2, v4

    .line 871
    invoke-virtual {v1, v2}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 873
    return-object v1
.end method

.method public queryImsSwitch([Ljava/lang/String;)Landroid/database/Cursor;
    .locals 8
    .param p1, "names"    # [Ljava/lang/String;

    .line 945
    new-instance v0, Landroid/database/MatrixCursor;

    sget-object v1, Lcom/sec/ims/settings/ImsSettings$ImsServiceSwitchTable;->PROJECTION:[Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 947
    .local v0, "c":Landroid/database/MatrixCursor;
    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_4

    aget-object v4, p1, v3

    .line 948
    .local v4, "name":Ljava/lang/String;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "DeviceConfigManager["

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "]"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "queryImsSwitch: name "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 950
    const-string/jumbo v5, "volte"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eqz v5, :cond_0

    .line 951
    new-array v5, v6, [Ljava/lang/Object;

    aput-object v4, v5, v2

    .line 952
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mImsServiceSwitch:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    invoke-virtual {v6}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->isVoLteEnabled()Z

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v7

    .line 951
    invoke-virtual {v0, v5}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    goto :goto_1

    .line 954
    :cond_0
    const-string/jumbo v5, "rcs"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 955
    new-array v5, v6, [Ljava/lang/Object;

    aput-object v4, v5, v2

    .line 956
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mImsServiceSwitch:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    invoke-virtual {v6}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->isRcsEnabled()Z

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v7

    .line 955
    invoke-virtual {v0, v5}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    goto :goto_1

    .line 958
    :cond_1
    const-string v5, "ims"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 959
    new-array v5, v6, [Ljava/lang/Object;

    aput-object v4, v5, v2

    .line 960
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mImsServiceSwitch:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    invoke-virtual {v6}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->isImsEnabled()Z

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v7

    .line 959
    invoke-virtual {v0, v5}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    goto :goto_1

    .line 962
    :cond_2
    const-string v5, "defaultmsgappinuse"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 963
    new-array v5, v6, [Ljava/lang/Object;

    aput-object v4, v5, v2

    .line 964
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mImsServiceSwitch:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    invoke-virtual {v6}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->isDefaultMessageAppInUse()Z

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v7

    .line 963
    invoke-virtual {v0, v5}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    goto :goto_1

    .line 967
    :cond_3
    new-array v5, v6, [Ljava/lang/Object;

    aput-object v4, v5, v2

    .line 968
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mImsServiceSwitch:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    invoke-virtual {v6, v4}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->isEnabled(Ljava/lang/String;)Z

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v7

    .line 967
    invoke-virtual {v0, v5}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 947
    .end local v4    # "name":Ljava/lang/String;
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 972
    :cond_4
    return-object v0
.end method

.method public queryImsUserSetting([Ljava/lang/String;)Landroid/database/Cursor;
    .locals 9
    .param p1, "names"    # [Ljava/lang/String;

    .line 920
    new-instance v0, Landroid/database/MatrixCursor;

    sget-object v1, Lcom/sec/ims/settings/ImsSettings$ImsUserSettingTable;->PROJECTION:[Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 921
    .local v0, "c":Landroid/database/MatrixCursor;
    iget v1, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v1

    .line 923
    .local v1, "simMno":Ljava/lang/String;
    array-length v2, p1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_3

    aget-object v5, p1, v4

    .line 924
    .local v5, "name":Ljava/lang/String;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "DeviceConfigManager["

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "]"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "queryImsUserSetting: name "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 926
    sget-object v6, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    const/4 v7, 0x2

    const/4 v8, 0x1

    if-eqz v6, :cond_0

    .line 927
    new-array v6, v7, [Ljava/lang/Object;

    aput-object v5, v6, v3

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mImsServiceSwitch:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    .line 928
    invoke-virtual {v7, v1}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->getVoiceCallType(Ljava/lang/String;)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v8

    .line 927
    invoke-virtual {v0, v6}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    goto :goto_1

    .line 930
    :cond_0
    sget-object v6, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VILTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 931
    new-array v6, v7, [Ljava/lang/Object;

    aput-object v5, v6, v3

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mImsServiceSwitch:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    .line 932
    invoke-virtual {v7, v1}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->getVideoCallType(Ljava/lang/String;)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v8

    .line 931
    invoke-virtual {v0, v6}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    goto :goto_1

    .line 934
    :cond_1
    sget-object v6, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->RCS_USER_SETTING1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    iget v6, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    .line 935
    invoke-static {v6}, Lcom/sec/internal/ims/util/Mno;->fromSimSlot(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v6

    if-eqz v6, :cond_2

    .line 936
    new-array v6, v7, [Ljava/lang/Object;

    aput-object v5, v6, v3

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mImsServiceSwitch:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    .line 937
    invoke-virtual {v7}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->getRcsUserSetting()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v8

    .line 936
    invoke-virtual {v0, v6}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 923
    .end local v5    # "name":Ljava/lang/String;
    :cond_2
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 941
    :cond_3
    return-object v0
.end method

.method public resetImsSwitch()V
    .locals 1

    .line 907
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mImsServiceSwitch:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    invoke-virtual {v0}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->doInit()V

    .line 908
    return-void
.end method

.method public restoreDefaultImsProfile()Z
    .locals 1

    .line 834
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mProfileCache:Lcom/sec/internal/ims/settings/ImsProfileCache;

    invoke-virtual {v0}, Lcom/sec/internal/ims/settings/ImsProfileCache;->resetToDefault()V

    .line 835
    const/4 v0, 0x1

    return v0
.end method

.method public setImsUserSetting(Ljava/lang/String;I)V
    .locals 3
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # I

    .line 877
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 878
    return-void

    .line 881
    :cond_0
    iget v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 883
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 884
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mImsServiceSwitch:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, p2}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->setVoiceCallType(Ljava/lang/String;I)V

    goto :goto_0

    .line 885
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VILTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 886
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mImsServiceSwitch:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, p2}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->setVideoCallType(Ljava/lang/String;I)V

    goto :goto_0

    .line 887
    :cond_2
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->RCS_USER_SETTING1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 888
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mImsServiceSwitch:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    invoke-virtual {v1, p2}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->setRcsUserSetting(I)V

    .line 890
    :cond_3
    :goto_0
    return-void
.end method

.method public updateDm(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;

    .line 470
    invoke-virtual {p0, p1, p2}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->insertDm(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    .line 471
    invoke-virtual {p2}, Landroid/content/ContentValues;->size()I

    move-result v0

    return v0
.end method

.method public updateDnsBlock(Landroid/content/ContentValues;)V
    .locals 3
    .param p1, "values"    # Landroid/content/ContentValues;

    .line 857
    if-eqz p1, :cond_2

    .line 858
    const-string v0, "DNS_BLOCK_ENABLE"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->getAsBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    .line 860
    .local v0, "isDnsBlockEnabled":Ljava/lang/Boolean;
    if-eqz v0, :cond_1

    .line 861
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "1"

    goto :goto_0

    :cond_0
    const-string v1, ""

    :goto_0
    const-string v2, "net.tether.always"

    invoke-static {v2, v1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 863
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DeviceConfigManager["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DNS_BLOCK_ENABLE is null"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 866
    .end local v0    # "isDnsBlockEnabled":Ljava/lang/Boolean;
    :cond_2
    :goto_1
    return-void
.end method

.method public updateGcfConfig(Landroid/content/ContentValues;)V
    .locals 3
    .param p1, "values"    # Landroid/content/ContentValues;

    .line 843
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/content/ContentValues;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 847
    :cond_0
    const-string v0, "GCF_CONFIG_ENABLE"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->getAsBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    .line 848
    .local v0, "isGcfEnabled":Ljava/lang/Boolean;
    if-nez v0, :cond_1

    .line 849
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DeviceConfigManager["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "GCF_CONFIG_ENABLE is null"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 850
    return-void

    .line 853
    :cond_1
    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->setGcfPref(Ljava/lang/Boolean;)V

    .line 854
    return-void

    .line 844
    .end local v0    # "isGcfEnabled":Ljava/lang/Boolean;
    :cond_2
    :goto_0
    return-void
.end method

.method public updateGcfInitRat(Landroid/content/ContentValues;)V
    .locals 6
    .param p1, "values"    # Landroid/content/ContentValues;

    .line 1050
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/content/ContentValues;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1054
    :cond_0
    const-string/jumbo v0, "rat"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1055
    .local v1, "gcfInitRat":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1056
    const-string v2, "DeviceConfigManager"

    const-string/jumbo v3, "updateGcfInitRat is empty"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1057
    const-string v1, ""

    .line 1059
    :cond_1
    const/4 v2, -0x1

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

    const/4 v4, 0x0

    const-string v5, "gcf_init_rat"

    invoke-static {v2, v3, v5, v4, v4}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 1061
    .local v2, "sp":Landroid/content/SharedPreferences;
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    .line 1062
    .local v3, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-interface {v3, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1063
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1064
    return-void

    .line 1051
    .end local v1    # "gcfInitRat":Ljava/lang/String;
    .end local v2    # "sp":Landroid/content/SharedPreferences;
    .end local v3    # "editor":Landroid/content/SharedPreferences$Editor;
    :cond_2
    :goto_0
    return-void
.end method

.method public declared-synchronized updateMno(Landroid/content/ContentValues;)V
    .locals 10
    .param p1, "mnoinfo"    # Landroid/content/ContentValues;

    monitor-enter p0

    .line 717
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "simSlot["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "] updateMno"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 718
    sget-object v0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 719
    :try_start_1
    const-string v1, "mnoname"

    invoke-virtual {p1, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 720
    .local v1, "newMnoname":Ljava/lang/String;
    const-string v2, "hassim"

    invoke-virtual {p1, v2}, Landroid/content/ContentValues;->getAsBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v2

    .line 721
    .local v2, "hasSim":Ljava/lang/Boolean;
    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 722
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    move-object v2, v4

    .line 725
    :cond_0
    invoke-static {v1}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v4

    iput-object v4, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 726
    const-string v4, "mvnoname"

    invoke-virtual {p1, v4}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMvnoName:Ljava/lang/String;

    .line 733
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mLastSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    sget-object v5, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->UNKNOWN:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    if-eq v4, v5, :cond_1

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-nez v4, :cond_1

    .line 734
    sget-object v3, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->ABSENT:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    iput-object v3, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mLastSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    .line 735
    const-string v3, "DeviceConfigManager"

    iget v4, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    const-string v5, "Skip updating config modules when SIM ejected"

    invoke-static {v3, v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 736
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    .line 739
    :cond_1
    :try_start_2
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_2

    sget-object v4, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->LOADED:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    goto :goto_0

    :cond_2
    sget-object v4, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->ABSENT:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    :goto_0
    iput-object v4, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mLastSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    .line 742
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mProfileCache:Lcom/sec/internal/ims/settings/ImsProfileCache;

    invoke-virtual {v4, p1}, Lcom/sec/internal/ims/settings/ImsProfileCache;->updateMno(Landroid/content/ContentValues;)Z

    .line 745
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mUserConfigStorage:Lcom/sec/internal/ims/imsservice/UserConfigStorage;

    invoke-virtual {v4, v1}, Lcom/sec/internal/ims/imsservice/UserConfigStorage;->reset(Ljava/lang/String;)V

    .line 748
    iget v4, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getInstance(I)Lcom/sec/internal/ims/imsservice/SlotBasedConfig;

    move-result-object v4

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

    iget v6, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v4, v5, v6}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getGlobalSettings(Landroid/content/Context;I)Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    move-result-object v4

    invoke-virtual {v4, p1}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->updateMno(Landroid/content/ContentValues;)Z

    move-result v4

    .line 749
    .local v4, "gsUpdated":Z
    const/high16 v5, 0x10010000

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget v7, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ",UPD MNO:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 750
    const/4 v5, 0x0

    if-eqz v4, :cond_5

    .line 752
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mDmStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    if-eqz v6, :cond_3

    .line 753
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mDmStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    invoke-interface {v6}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->close()V

    goto :goto_1

    .line 756
    :cond_3
    new-instance v6, Lcom/sec/internal/ims/config/adapters/StorageAdapter;

    invoke-direct {v6}, Lcom/sec/internal/ims/config/adapters/StorageAdapter;-><init>()V

    iput-object v6, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mDmStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    .line 759
    :goto_1
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mNvStorage:Lcom/sec/internal/ims/imsservice/NvStorage;

    if-eqz v6, :cond_4

    .line 760
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mNvStorage:Lcom/sec/internal/ims/imsservice/NvStorage;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/NvStorage;->close()V

    .line 761
    iput-object v5, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mNvStorage:Lcom/sec/internal/ims/imsservice/NvStorage;

    .line 765
    :cond_4
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->initStorage()Z

    .line 768
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mImsServiceSwitch:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    invoke-virtual {v6}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->unregisterObserver()V

    .line 769
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mImsServiceSwitch:Lcom/sec/internal/ims/settings/ImsServiceSwitch;

    invoke-virtual {v6, p1}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;->updateServiceSwitch(Landroid/content/ContentValues;)V

    .line 771
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v6}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v6

    if-eqz v6, :cond_5

    .line 772
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->initSmsOverImsFeature()V

    .line 773
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->initIPsecFeature()V

    .line 777
    :cond_5
    iget v6, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getInstance(I)Lcom/sec/internal/ims/imsservice/SlotBasedConfig;

    move-result-object v6

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

    iget v8, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v6, v7, v8}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getRcsPolicySettings(Landroid/content/Context;I)Lcom/sec/internal/ims/settings/RcsPolicySettings;

    move-result-object v6

    invoke-virtual {v6, v3}, Lcom/sec/internal/ims/settings/RcsPolicySettings;->load(Z)Z

    move-result v6

    .line 778
    .local v6, "rpUpdated":Z
    if-nez v4, :cond_6

    if-eqz v6, :cond_7

    .line 779
    :cond_6
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "simSlot["

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, "] updateMno: notifyUpdated: GlobalSettings("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v9, ") ,RcsPolicy("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v9, ")"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 781
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    sget-object v8, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->CONTENT_URI:Landroid/net/Uri;

    .line 782
    invoke-virtual {v8}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v8

    iget v9, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-static {v8, v9}, Lcom/sec/internal/ims/config/ImsUtil;->buildUri(Ljava/lang/String;I)Landroid/net/Uri;

    move-result-object v8

    .line 781
    invoke-virtual {v7, v8, v5}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 785
    :cond_7
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->GCF:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v7, :cond_8

    .line 786
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getGcfInitRat()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 788
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "DeviceConfigManager["

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "]"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v7, "init rat : lte,wifi"

    invoke-static {v5, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 789
    new-instance v5, Landroid/content/ContentValues;

    invoke-direct {v5}, Landroid/content/ContentValues;-><init>()V

    .line 790
    .local v5, "initRat":Landroid/content/ContentValues;
    const-string/jumbo v7, "rat"

    const-string v8, "lte,wifi"

    invoke-virtual {v5, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 791
    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->updateGcfInitRat(Landroid/content/ContentValues;)V

    .line 795
    .end local v5    # "initRat":Landroid/content/ContentValues;
    :cond_8
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v7, :cond_9

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->GCF:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v7, :cond_a

    .line 796
    :cond_9
    const-string/jumbo v5, "persist.sys.ims_test_mode"

    invoke-static {v5, v3}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 797
    .local v3, "imsTestMode":I
    invoke-direct {p0, v3}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->sendRawRequest(I)V

    .line 798
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "simSlot["

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v8, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "] updateMno: send IMS_TESTMODE("

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ")"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 801
    .end local v1    # "newMnoname":Ljava/lang/String;
    .end local v2    # "hasSim":Ljava/lang/Boolean;
    .end local v3    # "imsTestMode":I
    .end local v4    # "gsUpdated":Z
    .end local v6    # "rpUpdated":Z
    :cond_a
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 802
    monitor-exit p0

    return-void

    .line 801
    :catchall_0
    move-exception v1

    :goto_2
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/DeviceConfigManager;
    :catchall_1
    move-exception v1

    goto :goto_2

    .line 716
    .end local p1    # "mnoinfo":Landroid/content/ContentValues;
    :catchall_2
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public updateProvisioningProperty(Landroid/content/ContentValues;)V
    .locals 6
    .param p1, "values"    # Landroid/content/ContentValues;

    .line 979
    const-string/jumbo v0, "status"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->getAsBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    .line 980
    .local v0, "status":Ljava/lang/Boolean;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DeviceConfigManager["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "updateProvisioningProperty : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 981
    if-nez v0, :cond_0

    .line 982
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "status is null."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 983
    return-void

    .line 985
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 986
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_PROVISIONING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->set(Landroid/content/Context;I)V

    goto :goto_0

    .line 990
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_PROVISIONING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->set(Landroid/content/Context;I)V

    .line 992
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-static {v1, v3, v2}, Lcom/sec/internal/ims/config/VowifiConfig;->setEnabled(Landroid/content/Context;II)V

    .line 994
    :goto_0
    return-void
.end method

.method public updateWificallingProperty(Landroid/content/ContentValues;)V
    .locals 6
    .param p1, "values"    # Landroid/content/ContentValues;

    .line 1001
    const-string/jumbo v0, "status"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->getAsBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    .line 1002
    .local v0, "status":Ljava/lang/Boolean;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DeviceConfigManager["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "updateWificallingProperty : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1003
    if-nez v0, :cond_0

    .line 1004
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "status is null."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1005
    return-void

    .line 1007
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1008
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_PROVISIONING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->set(Landroid/content/Context;I)V

    .line 1010
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-static {v1, v3, v2}, Lcom/sec/internal/ims/config/VowifiConfig;->setEnabled(Landroid/content/Context;II)V

    goto :goto_0

    .line 1012
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    iget v3, p0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->mPhoneId:I

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/config/VowifiConfig;->setEnabled(Landroid/content/Context;II)V

    .line 1014
    :goto_0
    return-void
.end method
