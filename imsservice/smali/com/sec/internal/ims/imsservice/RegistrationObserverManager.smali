.class public Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;
.super Ljava/lang/Object;
.source "RegistrationObserverManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$CompleteSetupWizardObserver;,
        Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$ChatbotAgreementObserver;,
        Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$RegContentObserver;,
        Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$ImsServiceSwitchObserver;
    }
.end annotation


# static fields
.field private static final EVENT_AIRPLANE_MODE:I = 0x3

.field private static final EVENT_DATA_ROAMING:I = 0x2

.field private static final EVENT_DOWNLOAD_CONFIG:I = 0x15

.field private static final EVENT_IMS_DM_CONFIG:I = 0x9

.field private static final EVENT_IMS_GLOBAL_SETTING:I = 0x6

.field private static final EVENT_IMS_PROFILE_SETTING:I = 0x7

.field private static final EVENT_LOCATION_MODE:I = 0xe

.field private static final EVENT_LTE_DATA_NETWORK_MODE:I = 0xc

.field private static final EVENT_LTE_ROAMING:I = 0xf

.field private static final EVENT_MOBILE_DATA:I = 0x4

.field private static final EVENT_RCS_USER_SETTING_SLOT1:I = 0x1e

.field private static final EVENT_RCS_USER_SETTING_SLOT2:I = 0x1f

.field private static final EVENT_RESET_DOWNLOAD_CONFIG:I = 0x16

.field private static final EVENT_SIM_MOBILITY:I = 0x17

.field private static final EVENT_SMK_MNOMAP_UPDATED:I = 0x1d

.field private static final EVENT_VILTE_SLOT1:I = 0x1

.field private static final EVENT_VILTE_SLOT2:I = 0x12

.field private static final EVENT_VOLTE_ROAMING:I = 0xb

.field private static final EVENT_VOLTE_SLOT1:I = 0x0

.field private static final EVENT_VOLTE_SLOT2:I = 0x11

.field private static final EVENT_VOWIFI_SLOT1:I = 0xa

.field private static final EVENT_VOWIFI_SLOT2:I = 0x13

.field private static final LOG_TAG:Ljava/lang/String; = "RegiObsMgr"

.field private static final SILENT_LOG_CHANGED_ACTION:Ljava/lang/String; = "com.sec.android.app.servicemodeapp.SILENT_LOG_CHANGED"

.field private static sUriMatcher:Landroid/content/UriMatcher;


# instance fields
.field private mChatbotAgreementObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$ChatbotAgreementObserver;

.field private mCompleteSetupWizardObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$CompleteSetupWizardObserver;

.field protected mContext:Landroid/content/Context;

.field protected mHandler:Landroid/os/Handler;

.field protected mHandlerThread:Landroid/os/HandlerThread;

.field private mImsServiceSwitchObserver:Landroid/database/ContentObserver;

.field private mRegContentObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$RegContentObserver;

.field protected mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

.field private mSilentLogReceiver:Landroid/content/BroadcastReceiver;

.field protected mSimManagers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/ISimManager;",
            ">;"
        }
    .end annotation
.end field

.field private mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 95
    new-instance v0, Landroid/content/UriMatcher;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Landroid/content/UriMatcher;-><init>(I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->sUriMatcher:Landroid/content/UriMatcher;

    .line 98
    sget-object v0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->sUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->addUri(Landroid/content/UriMatcher;Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;I)V

    .line 99
    sget-object v0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->sUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_SLOT2:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    const/16 v2, 0x11

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->addUri(Landroid/content/UriMatcher;Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;I)V

    .line 100
    sget-object v0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->sUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VILTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->addUri(Landroid/content/UriMatcher;Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;I)V

    .line 101
    sget-object v0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->sUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VILTE_SLOT2:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    const/16 v2, 0x12

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->addUri(Landroid/content/UriMatcher;Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;I)V

    .line 102
    sget-object v0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->sUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->DATA_ROAMING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    const/4 v2, 0x2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->addUri(Landroid/content/UriMatcher;Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;I)V

    .line 103
    sget-object v0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->sUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->AIRPLANE_MODE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    const/4 v2, 0x3

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->addUri(Landroid/content/UriMatcher;Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;I)V

    .line 104
    sget-object v0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->sUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->MOBILE_DATA:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    const/4 v2, 0x4

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->addUri(Landroid/content/UriMatcher;Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;I)V

    .line 105
    sget-object v0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->sUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->LOCATION_MODE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    const/16 v2, 0xe

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->addUri(Landroid/content/UriMatcher;Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;I)V

    .line 106
    sget-object v0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->sUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_ROAMING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    const/16 v2, 0xb

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->addUri(Landroid/content/UriMatcher;Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;I)V

    .line 107
    sget-object v0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->sUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->LTE_DATA_MODE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    const/16 v2, 0xc

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->addUri(Landroid/content/UriMatcher;Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;I)V

    .line 108
    sget-object v0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->sUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->LTE_DATA_ROAMING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    const/16 v2, 0xf

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->addUri(Landroid/content/UriMatcher;Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;I)V

    .line 110
    sget-object v0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->sUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_GLOBAL:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    const/4 v2, 0x6

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->addUri(Landroid/content/UriMatcher;Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;I)V

    .line 111
    sget-object v0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->sUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_PROFILES:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    const/4 v2, 0x7

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->addUri(Landroid/content/UriMatcher;Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;I)V

    .line 112
    sget-object v0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->sUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_SIM_MOBILITY:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    const/16 v2, 0x17

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->addUri(Landroid/content/UriMatcher;Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;I)V

    .line 113
    sget-object v0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->sUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_NV_STORAGE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    const/16 v2, 0x9

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->addUri(Landroid/content/UriMatcher;Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;I)V

    .line 114
    sget-object v0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->sUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_DM_CONFIG:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->addUri(Landroid/content/UriMatcher;Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;I)V

    .line 116
    sget-object v0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->sUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOWIFI_SLOT1_ENABLE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    const/16 v2, 0xa

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->addUri(Landroid/content/UriMatcher;Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;I)V

    .line 117
    sget-object v0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->sUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOWIFI_SLOT2_ENABLE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    const/16 v3, 0x13

    invoke-static {v0, v1, v3}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->addUri(Landroid/content/UriMatcher;Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;I)V

    .line 119
    sget-object v0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->sUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOWIFI_SLOT1_ROAMING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->addUri(Landroid/content/UriMatcher;Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;I)V

    .line 120
    sget-object v0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->sUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOWIFI_SLOT2_ROAMING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-static {v0, v1, v3}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->addUri(Landroid/content/UriMatcher;Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;I)V

    .line 122
    sget-object v0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->sUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOWIFI_SLOT1_PREFERENCE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->addUri(Landroid/content/UriMatcher;Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;I)V

    .line 123
    sget-object v0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->sUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOWIFI_SLOT2_PREFERENCE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-static {v0, v1, v3}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->addUri(Landroid/content/UriMatcher;Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;I)V

    .line 125
    sget-object v0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->sUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_DOWNLOAD_CONFIG:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    const/16 v2, 0x15

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->addUri(Landroid/content/UriMatcher;Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;I)V

    .line 126
    sget-object v0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->sUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_RESET_DOWNLOAD_CONFIG:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    const/16 v2, 0x16

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->addUri(Landroid/content/UriMatcher;Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;I)V

    .line 127
    sget-object v0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->sUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->SMK_MNOMAP_UPDATED:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    const/16 v2, 0x1d

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->addUri(Landroid/content/UriMatcher;Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;I)V

    .line 129
    sget-object v0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->sUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->RCS_USER_SETTING1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    const/16 v2, 0x1e

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->addUri(Landroid/content/UriMatcher;Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;I)V

    .line 130
    sget-object v0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->sUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->RCS_USER_SETTING2:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    const/16 v2, 0x1f

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->addUri(Landroid/content/UriMatcher;Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;I)V

    .line 131
    return-void
.end method

.method public constructor <init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Ljava/util/List;Landroid/content/Context;)V
    .locals 1
    .param p1, "regMan"    # Lcom/sec/internal/ims/imsservice/IRegistrationManager;
    .param p2, "simManagers"    # Ljava/util/List;
    .param p3, "context"    # Landroid/content/Context;

    .line 134
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mHandlerThread:Landroid/os/HandlerThread;

    .line 55
    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mHandler:Landroid/os/Handler;

    .line 57
    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mImsServiceSwitchObserver:Landroid/database/ContentObserver;

    .line 58
    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mChatbotAgreementObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$ChatbotAgreementObserver;

    .line 59
    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mCompleteSetupWizardObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$CompleteSetupWizardObserver;

    .line 86
    new-instance v0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$1;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$1;-><init>(Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mSilentLogReceiver:Landroid/content/BroadcastReceiver;

    .line 135
    iput-object p3, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mContext:Landroid/content/Context;

    .line 136
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    .line 137
    iput-object p2, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mSimManagers:Ljava/util/List;

    .line 138
    return-void
.end method

.method static synthetic access$000()Landroid/content/UriMatcher;
    .locals 1

    .line 48
    sget-object v0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->sUriMatcher:Landroid/content/UriMatcher;

    return-object v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;
    .param p1, "x1"    # I

    .line 48
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->onVolteSettingChanged(I)V

    return-void
.end method

.method static synthetic access$1000(Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;
    .param p1, "x1"    # I

    .line 48
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->onVolteRoamingSettingChanged(I)V

    return-void
.end method

.method static synthetic access$1100(Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;
    .param p1, "x1"    # I

    .line 48
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->onLteDataNetworkModeSettingChanged(I)V

    return-void
.end method

.method static synthetic access$1200(Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;
    .param p1, "x1"    # I

    .line 48
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->onLocationModeChanged(I)V

    return-void
.end method

.method static synthetic access$1300(Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;

    .line 48
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->onLteRoamingSettingChanged()V

    return-void
.end method

.method static synthetic access$1400(Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;
    .param p1, "x1"    # I

    .line 48
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->onRcsUserSettingChanged(I)V

    return-void
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;
    .param p1, "x1"    # I

    .line 48
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->onVilteSettingChanged(I)V

    return-void
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;
    .param p1, "x1"    # I

    .line 48
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->onDataRoamingSettingChanged(I)V

    return-void
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;

    .line 48
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->onAirplaneModeSettingChanged()V

    return-void
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;
    .param p1, "x1"    # I

    .line 48
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->onMobileDataSettingChanged(I)V

    return-void
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;Landroid/net/Uri;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;
    .param p1, "x1"    # Landroid/net/Uri;
    .param p2, "x2"    # I

    .line 48
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->onImsSettingsChanged(Landroid/net/Uri;I)V

    return-void
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;Landroid/net/Uri;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;
    .param p1, "x1"    # Landroid/net/Uri;
    .param p2, "x2"    # I

    .line 48
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->onMnoMapUpdatedBySmk(Landroid/net/Uri;I)V

    return-void
.end method

.method static synthetic access$800(Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;Landroid/net/Uri;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;
    .param p1, "x1"    # Landroid/net/Uri;
    .param p2, "x2"    # I

    .line 48
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->onImsDmConfigChanged(Landroid/net/Uri;I)V

    return-void
.end method

.method static synthetic access$900(Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;
    .param p1, "x1"    # I

    .line 48
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->onVoWiFiSettingsChanged(I)V

    return-void
.end method

.method private getNetworkMode(I)I
    .locals 5
    .param p1, "phoneId"    # I

    .line 311
    const/4 v0, -0x1

    .line 312
    .local v0, "network":I
    const/16 v1, 0x9

    .line 314
    .local v1, "NETWORK_MODE_AUTO":I
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->PREFFERED_NETWORK_MODE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 315
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getName()Ljava/lang/String;

    move-result-object v4

    .line 314
    invoke-interface {v2, v3, v4, p1}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getIntAtIndex(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 316
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getNetworkMode["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "] = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "RegiObsMgr"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 319
    const/4 v2, -0x1

    if-ne v0, v2, :cond_0

    .line 320
    const-string v2, "getIntAtIndex fail return automode"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 321
    return v1

    .line 323
    :cond_0
    return v0
.end method

.method private onAirplaneModeSettingChanged()V
    .locals 4

    .line 242
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "airplane_mode_on"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 244
    .local v0, "airPlaneModeOn":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onAirplaneModeSettingChanged: now ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x1

    if-ne v0, v3, :cond_0

    move v1, v3

    :cond_0
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "RegiObsMgr"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 246
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v1, v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->notifyAirplaneModeChanged(I)V

    .line 247
    return-void
.end method

.method private onDataRoamingSettingChanged(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 234
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->DATA_ROAMING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mContext:Landroid/content/Context;

    sget v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->LTE_DATA_ROAMING_DISABLED:I

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->get(Landroid/content/Context;I)I

    move-result v0

    .line 236
    .local v0, "roamingDataOn":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDataRoamingSettingChanged: now ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "RegiObsMgr"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 238
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v1, v0, p1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->notifyRoamingDataSettigChanged(II)V

    .line 239
    return-void
.end method

.method private onImsDmConfigChanged(Landroid/net/Uri;I)V
    .locals 2
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "phoneId"    # I

    .line 268
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onImsDmConfigChanged, phoneId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiObsMgr"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 269
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0, p1, p2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->notifyConfigChanged(Landroid/net/Uri;I)V

    .line 270
    return-void
.end method

.method private onImsSettingsChanged(Landroid/net/Uri;I)V
    .locals 2
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "phoneId"    # I

    .line 258
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onImsSettingsChanged, phoneId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiObsMgr"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0, p1, p2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->notifyImsSettingChanged(Landroid/net/Uri;I)V

    .line 260
    return-void
.end method

.method private onLocationModeChanged(I)V
    .locals 6
    .param p1, "phoneId"    # I

    .line 286
    const-string v0, "RegiObsMgr"

    const-string v1, "onLocationModeChanged:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 287
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mSimManagers:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/ISimManager;

    .line 288
    .local v1, "simManager":Lcom/sec/internal/ims/imsservice/ISimManager;
    if-nez v1, :cond_0

    .line 289
    return-void

    .line 291
    :cond_0
    invoke-interface {v1}, Lcom/sec/internal/ims/imsservice/ISimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v2

    .line 292
    .local v2, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_1

    .line 293
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const/4 v4, 0x0

    const-string v5, "location_mode"

    invoke-static {v3, v5, v4}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v3

    .line 295
    .local v3, "locationMode":I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onLocationModeChanged: locationMode = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 296
    if-eqz v3, :cond_1

    .line 297
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->notifyLocationModeChanged()V

    .line 300
    .end local v3    # "locationMode":I
    :cond_1
    return-void
.end method

.method private onLteDataNetworkModeSettingChanged(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 278
    const-string v0, "RegiObsMgr"

    const-string v1, "onLteDataNetworkModeSettingChaged:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 279
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->LTE_DATA_MODE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 280
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getName()Ljava/lang/String;

    move-result-object v1

    sget v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->LTE_DATA_NETWORK_MODE_ENABLED:I

    .line 279
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 281
    .local v0, "isLteDataNetworkModeOn":I
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    sget v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->LTE_DATA_NETWORK_MODE_ENABLED:I

    if-ne v0, v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-interface {v1, v2, p1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->notifyLteDataNetworkModeSettingChanged(ZI)V

    .line 283
    return-void
.end method

.method private onLteRoamingSettingChanged()V
    .locals 5

    .line 303
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->LTE_DATA_ROAMING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mContext:Landroid/content/Context;

    sget v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->LTE_DATA_ROAMING_DISABLED:I

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->get(Landroid/content/Context;I)I

    move-result v0

    .line 305
    .local v0, "roamingLteOn":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onLteRoamingSettingChanged: now ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_0

    move v4, v3

    goto :goto_0

    :cond_0
    move v4, v2

    :goto_0
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, "]"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v4, "RegiObsMgr"

    invoke-static {v4, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 307
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    if-ne v0, v3, :cond_1

    move v2, v3

    :cond_1
    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->notifyRoamingLteSettigChanged(Z)V

    .line 308
    return-void
.end method

.method private onMnoMapUpdatedBySmk(Landroid/net/Uri;I)V
    .locals 2
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "phoneId"    # I

    .line 263
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onMnoMapUpdatedBySmk, phoneId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiObsMgr"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 264
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0, p1, p2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->notifyMnoMapUpdated(Landroid/net/Uri;I)V

    .line 265
    return-void
.end method

.method private onMobileDataSettingChanged(I)V
    .locals 4
    .param p1, "phoneId"    # I

    .line 250
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/sec/ims/extensions/Extensions$Settings$Global;->MOBILE_DATA:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 252
    .local v0, "mobileDataOn":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onMobileDataSettingChanged: now ["

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "RegiObsMgr"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 254
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v1, v0, p1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->notifyMobileDataSettingeChanged(II)V

    .line 255
    return-void
.end method

.method private onRcsUserSettingChanged(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 155
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mContext:Landroid/content/Context;

    const/4 v1, 0x1

    invoke-static {v0, v1, p1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getRcsUserSetting(Landroid/content/Context;II)I

    move-result v0

    .line 157
    .local v0, "rcsUserSetting":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRcsUserSettingChanged rcsUserSetting:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "RegiObsMgr"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 158
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v1, v0, p1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->notifyRcsUserSettingChanged(II)V

    .line 159
    return-void
.end method

.method private onVilteSettingChanged(I)V
    .locals 6
    .param p1, "phoneId"    # I

    .line 202
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mContext:Landroid/content/Context;

    const/4 v1, -0x1

    invoke-static {v0, v1, p1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getVideoCallType(Landroid/content/Context;II)I

    move-result v0

    .line 205
    .local v0, "videoType":I
    const-string v2, "RegiObsMgr"

    if-ne v0, v1, :cond_0

    .line 206
    const-string/jumbo v1, "onVilteSettingChanged : unknown"

    invoke-static {v2, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 207
    return-void

    .line 210
    :cond_0
    const/4 v1, 0x1

    if-nez v0, :cond_1

    move v3, v1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    .line 211
    .local v3, "isVideoCallOn":Z
    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "onVilteSettingChanged : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, p1, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 213
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v2, v3, v1, p1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->notifyVolteSettingChanged(ZZI)V

    .line 214
    return-void
.end method

.method private onVoWiFiSettingsChanged(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 273
    const-string v0, "RegiObsMgr"

    const-string/jumbo v1, "onVoWiFiSettingsChanged:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 274
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->notifyVowifiSettingChanged(I)V

    .line 275
    return-void
.end method

.method private onVolteRoamingSettingChanged(I)V
    .locals 7
    .param p1, "phoneId"    # I

    .line 217
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mSimManagers:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/ISimManager;

    .line 218
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/ISimManager;
    if-nez v0, :cond_0

    .line 219
    return-void

    .line 221
    :cond_0
    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/ISimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    .line 222
    .local v1, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_ROAMING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mContext:Landroid/content/Context;

    sget v4, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_ROAMING_ENABLED:I

    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->get(Landroid/content/Context;I)I

    move-result v2

    .line 223
    .local v2, "voiceType":I
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "onVolteRoamingSettingChanged: now ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 224
    sget v4, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_ROAMING_ENABLED:I

    if-ne v2, v4, :cond_1

    const-string v4, "VOLTE"

    goto :goto_0

    :cond_1
    const-string v4, "CS"

    :goto_0
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "]"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 223
    const-string v4, "RegiObsMgr"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 226
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-ne v1, v3, :cond_3

    .line 227
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    sget v6, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_ROAMING_ENABLED:I

    if-ne v2, v6, :cond_2

    goto :goto_1

    :cond_2
    move v4, v5

    :goto_1
    invoke-interface {v3, v4, v5, p1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->notifyVolteSettingChanged(ZZI)V

    goto :goto_3

    .line 229
    :cond_3
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    sget v6, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_ROAMING_ENABLED:I

    if-ne v2, v6, :cond_4

    goto :goto_2

    :cond_4
    move v4, v5

    :goto_2
    invoke-interface {v3, v4, p1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->notifyVolteRoamingSettingChanged(ZI)V

    .line 231
    :goto_3
    return-void
.end method

.method private onVolteSettingChanged(I)V
    .locals 11
    .param p1, "phoneId"    # I

    .line 162
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mContext:Landroid/content/Context;

    const/4 v1, -0x1

    invoke-static {v0, v1, p1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getVoiceCallType(Landroid/content/Context;II)I

    move-result v0

    .line 165
    .local v0, "voiceType":I
    const-string v2, "RegiObsMgr"

    if-ne v0, v1, :cond_0

    .line 166
    const-string/jumbo v1, "onVolteSettingChanged : unknown"

    invoke-static {v2, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    goto/16 :goto_2

    .line 168
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mSimManagers:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/ISimManager;

    .line 169
    .local v1, "simManager":Lcom/sec/internal/ims/imsservice/ISimManager;
    if-nez v1, :cond_1

    .line 170
    return-void

    .line 173
    :cond_1
    const/4 v3, 0x0

    if-nez v0, :cond_2

    const/4 v4, 0x1

    goto :goto_0

    :cond_2
    move v4, v3

    .line 174
    .local v4, "isVoLteOn":Z
    :goto_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "onVolteSettingChanged : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v4, :cond_3

    const-string v6, "VOLTE"

    goto :goto_1

    :cond_3
    const-string v6, "CS"

    :goto_1
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, p1, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 175
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v5, v4, v3, p1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->notifyVolteSettingChanged(ZZI)V

    .line 177
    invoke-interface {v1}, Lcom/sec/internal/ims/imsservice/ISimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v5

    .line 178
    .local v5, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v6, Lcom/sec/internal/ims/util/Mno;->TELEFONICA_UK:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v6, :cond_4

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->TELEFONICA_UK_LAB:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v6, :cond_7

    .line 179
    :cond_4
    invoke-interface {v1}, Lcom/sec/internal/ims/imsservice/ISimManager;->getImsi()Ljava/lang/String;

    move-result-object v6

    .line 180
    .local v6, "imsi":Ljava/lang/String;
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 181
    return-void

    .line 183
    :cond_5
    const-string/jumbo v7, "user_config"

    .line 184
    .local v7, "prefName":Ljava/lang/String;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "last_volte_switch_"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 187
    .local v8, "lastVolteSwitch":Ljava/lang/String;
    const-string/jumbo v10, "ro.product.first_api_level"

    invoke-static {v10, v3}, Landroid/os/SemSystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v3

    const/16 v10, 0x1c

    if-lt v3, v10, :cond_6

    .line 188
    const-string v7, "imsswitch"

    .line 189
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v9, 0x5

    invoke-virtual {v6, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 193
    :cond_6
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getInstance(I)Lcom/sec/internal/ims/imsservice/SlotBasedConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getEntitlementNsds()Z

    move-result v3

    if-eqz v3, :cond_7

    .line 194
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mContext:Landroid/content/Context;

    invoke-static {p1, v3, v7, v8, v0}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->save(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    .line 195
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "set lastVoLTESwitch: "

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, p1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 199
    .end local v1    # "simManager":Lcom/sec/internal/ims/imsservice/ISimManager;
    .end local v4    # "isVoLteOn":Z
    .end local v5    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v6    # "imsi":Ljava/lang/String;
    .end local v7    # "prefName":Ljava/lang/String;
    .end local v8    # "lastVolteSwitch":Ljava/lang/String;
    :cond_7
    :goto_2
    return-void
.end method

.method private registerObservers()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/database/sqlite/SQLiteFullException;
        }
    .end annotation

    .line 349
    const-string v0, "RegiObsMgr"

    const-string/jumbo v1, "registerObservers:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 350
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 351
    .local v0, "mnos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/internal/ims/util/Mno;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mSimManagers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/ISimManager;

    .line 352
    .local v2, "sm":Lcom/sec/internal/ims/imsservice/ISimManager;
    invoke-interface {v2}, Lcom/sec/internal/ims/imsservice/ISimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 353
    .end local v2    # "sm":Lcom/sec/internal/ims/imsservice/ISimManager;
    goto :goto_0

    .line 356
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegContentObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$RegContentObserver;

    const/4 v3, 0x0

    invoke-direct {p0, v1, v3, v2}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->registerObservers(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 359
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_SLOT2:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegContentObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$RegContentObserver;

    invoke-direct {p0, v1, v3, v2}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->registerObservers(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 362
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->RCS_USER_SETTING1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegContentObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$RegContentObserver;

    invoke-direct {p0, v1, v3, v2}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->registerObservers(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 365
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->RCS_USER_SETTING2:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegContentObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$RegContentObserver;

    invoke-direct {p0, v1, v3, v2}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->registerObservers(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 368
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VILTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegContentObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$RegContentObserver;

    invoke-direct {p0, v1, v3, v2}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->registerObservers(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 371
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VILTE_SLOT2:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegContentObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$RegContentObserver;

    invoke-direct {p0, v1, v3, v2}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->registerObservers(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 374
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->DATA_ROAMING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegContentObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$RegContentObserver;

    invoke-direct {p0, v1, v3, v2}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->registerObservers(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 377
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->AIRPLANE_MODE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegContentObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$RegContentObserver;

    invoke-direct {p0, v1, v3, v2}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->registerObservers(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 380
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->MOBILE_DATA:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegContentObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$RegContentObserver;

    invoke-direct {p0, v1, v3, v2}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->registerObservers(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 383
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_SWITCHES:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mImsServiceSwitchObserver:Landroid/database/ContentObserver;

    invoke-direct {p0, v1, v3, v2}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->registerObservers(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 386
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->WIFI_SETTING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegContentObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$RegContentObserver;

    invoke-direct {p0, v1, v3, v2}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->registerObservers(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 389
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_GLOBAL:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegContentObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$RegContentObserver;

    const/4 v4, 0x1

    invoke-direct {p0, v1, v4, v2}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->registerObservers(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 392
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_PROFILES:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegContentObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$RegContentObserver;

    invoke-direct {p0, v1, v4, v2}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->registerObservers(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 395
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_SIM_MOBILITY:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegContentObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$RegContentObserver;

    invoke-direct {p0, v1, v4, v2}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->registerObservers(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 398
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_NV_STORAGE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegContentObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$RegContentObserver;

    invoke-direct {p0, v1, v4, v2}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->registerObservers(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 401
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_DM_CONFIG:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegContentObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$RegContentObserver;

    invoke-direct {p0, v1, v4, v2}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->registerObservers(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 404
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/util/Mno;

    .line 405
    .local v2, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-virtual {v2}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v5

    if-nez v5, :cond_2

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v5, :cond_1

    goto :goto_2

    .line 409
    .end local v2    # "mno":Lcom/sec/internal/ims/util/Mno;
    :cond_1
    goto :goto_1

    .line 406
    .restart local v2    # "mno":Lcom/sec/internal/ims/util/Mno;
    :cond_2
    :goto_2
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_ROAMING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegContentObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$RegContentObserver;

    invoke-direct {p0, v1, v3, v5}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->registerObservers(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 407
    nop

    .line 412
    .end local v2    # "mno":Lcom/sec/internal/ims/util/Mno;
    :cond_3
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/util/Mno;

    .line 413
    .restart local v2    # "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v5, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v5, :cond_4

    .line 414
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->LOCATION_MODE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 415
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegContentObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$RegContentObserver;

    .line 414
    invoke-direct {p0, v1, v3, v5}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->registerObservers(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 416
    goto :goto_4

    .line 418
    .end local v2    # "mno":Lcom/sec/internal/ims/util/Mno;
    :cond_4
    goto :goto_3

    .line 421
    :cond_5
    :goto_4
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->LTE_DATA_MODE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegContentObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$RegContentObserver;

    invoke-direct {p0, v1, v3, v2}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->registerObservers(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 424
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOWIFI_SLOT1_ENABLE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegContentObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$RegContentObserver;

    invoke-direct {p0, v1, v3, v2}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->registerObservers(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 425
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOWIFI_SLOT2_ENABLE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegContentObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$RegContentObserver;

    invoke-direct {p0, v1, v3, v2}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->registerObservers(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 428
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOWIFI_SLOT1_ROAMING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegContentObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$RegContentObserver;

    invoke-direct {p0, v1, v3, v2}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->registerObservers(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 429
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOWIFI_SLOT2_ROAMING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegContentObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$RegContentObserver;

    invoke-direct {p0, v1, v3, v2}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->registerObservers(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 432
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOWIFI_SLOT1_PREFERENCE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegContentObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$RegContentObserver;

    invoke-direct {p0, v1, v3, v2}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->registerObservers(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 433
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOWIFI_SLOT2_PREFERENCE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegContentObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$RegContentObserver;

    invoke-direct {p0, v1, v3, v2}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->registerObservers(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 436
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->PREFFERED_VOICE_CALL:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegContentObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$RegContentObserver;

    invoke-direct {p0, v1, v4, v2}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->registerObservers(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 439
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->PREFFERED_NETWORK_MODE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegContentObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$RegContentObserver;

    invoke-direct {p0, v1, v3, v2}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->registerObservers(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 442
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/util/Mno;

    .line 443
    .restart local v2    # "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-virtual {v2}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v4

    if-eqz v4, :cond_6

    .line 444
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->LTE_DATA_ROAMING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegContentObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$RegContentObserver;

    invoke-direct {p0, v1, v3, v4}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->registerObservers(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 445
    goto :goto_6

    .line 447
    .end local v2    # "mno":Lcom/sec/internal/ims/util/Mno;
    :cond_6
    goto :goto_5

    .line 450
    :cond_7
    :goto_6
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_DOWNLOAD_CONFIG:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegContentObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$RegContentObserver;

    invoke-direct {p0, v1, v3, v2}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->registerObservers(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 451
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_RESET_DOWNLOAD_CONFIG:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegContentObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$RegContentObserver;

    invoke-direct {p0, v1, v3, v2}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->registerObservers(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 452
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->SMK_MNOMAP_UPDATED:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegContentObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$RegContentObserver;

    invoke-direct {p0, v1, v3, v2}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->registerObservers(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 455
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/util/Mno;

    .line 456
    .restart local v2    # "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-virtual {v2}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v4

    if-eqz v4, :cond_8

    .line 457
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$Uris;->MMS_PREFERENCE_PROVIDER_KEY_URI:Landroid/net/Uri;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mChatbotAgreementObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$ChatbotAgreementObserver;

    invoke-direct {p0, v1, v3, v4}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->registerObservers(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 458
    goto :goto_8

    .line 460
    .end local v2    # "mno":Lcom/sec/internal/ims/util/Mno;
    :cond_8
    goto :goto_7

    .line 463
    :cond_9
    :goto_8
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->SETUP_WIZARD:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mCompleteSetupWizardObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$CompleteSetupWizardObserver;

    invoke-direct {p0, v1, v3, v2}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->registerObservers(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 464
    return-void
.end method

.method private registerObservers(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    .locals 5
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "notifyForDescendants"    # Z
    .param p3, "observer"    # Landroid/database/ContentObserver;

    .line 333
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "/\\*$"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 334
    .local v0, "validUri":Landroid/net/Uri;
    invoke-virtual {p1, v0}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 335
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "registerObservers: validateUri ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "] -> ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "RegiObsMgr"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 336
    const/4 p2, 0x1

    .line 340
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, v0, p2, p3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 345
    goto :goto_0

    .line 342
    :catch_0
    move-exception v1

    .line 343
    .local v1, "e":Ljava/lang/RuntimeException;
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getEventLog()Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "registerObservers() : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " failed!"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 344
    invoke-virtual {v1}, Ljava/lang/RuntimeException;->printStackTrace()V

    .line 346
    .end local v1    # "e":Ljava/lang/RuntimeException;
    :goto_0
    return-void
.end method

.method private registerSilentLogIntentReceiver()V
    .locals 3

    .line 467
    const-string v0, "RegiObsMgr"

    const-string/jumbo v1, "registerSilentLogIntentReceiver"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 468
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 469
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "com.sec.android.app.servicemodeapp.SILENT_LOG_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 470
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mSilentLogReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 471
    return-void
.end method


# virtual methods
.method public init()V
    .locals 2

    .line 141
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "RegistrationObserverManager"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mHandlerThread:Landroid/os/HandlerThread;

    .line 142
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 143
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mHandler:Landroid/os/Handler;

    .line 145
    new-instance v0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$RegContentObserver;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mHandler:Landroid/os/Handler;

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$RegContentObserver;-><init>(Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegContentObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$RegContentObserver;

    .line 146
    new-instance v0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$ImsServiceSwitchObserver;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mHandler:Landroid/os/Handler;

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$ImsServiceSwitchObserver;-><init>(Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mImsServiceSwitchObserver:Landroid/database/ContentObserver;

    .line 147
    new-instance v0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$ChatbotAgreementObserver;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mHandler:Landroid/os/Handler;

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$ChatbotAgreementObserver;-><init>(Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mChatbotAgreementObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$ChatbotAgreementObserver;

    .line 148
    new-instance v0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$CompleteSetupWizardObserver;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mHandler:Landroid/os/Handler;

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$CompleteSetupWizardObserver;-><init>(Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mCompleteSetupWizardObserver:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$CompleteSetupWizardObserver;

    .line 149
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/ims/util/os/TelephonyManagerWrapper;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/os/ITelephonyManager;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    .line 150
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->registerSilentLogIntentReceiver()V

    .line 151
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->registerObservers()V

    .line 152
    return-void
.end method
