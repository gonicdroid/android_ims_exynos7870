.class public Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;
.super Ljava/lang/Object;
.source "ImsConstants.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/ImsConstants;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SystemSettings"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;
    }
.end annotation


# static fields
.field public static final AIRPLANE_MODE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field public static final AUTHOTIRY_IWLAN_SETTINGS:Ljava/lang/String; = "iwlansettings"

.field public static final AUTHOTIRY_RCS_DM_CONFIG:Ljava/lang/String; = "com.samsung.rcs.dmconfigurationprovider"

.field public static final DATA_ROAMING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field public static DATA_ROAMING_UNKNOWN:I = 0x0

.field public static final DEFAULT_SMS_APP:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field private static EPDG_IWLAN:Ljava/lang/String; = null

.field private static GLOBAL:Ljava/lang/String; = null

.field public static final IMS_DM_CONFIG:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field public static final IMS_DOWNLOAD_CONFIG:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field public static final IMS_GLOBAL:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field private static IMS_NV:Ljava/lang/String; = null

.field public static final IMS_NV_STORAGE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field private static IMS_OMADM:Ljava/lang/String; = null

.field private static IMS_PROFILE:Ljava/lang/String; = null

.field public static final IMS_PROFILES:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field public static final IMS_RESET_DOWNLOAD_CONFIG:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field public static final IMS_SIM_MOBILITY:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field private static IMS_SWITCH:Ljava/lang/String; = null

.field public static final IMS_SWITCHES:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field private static IMS_USER:Ljava/lang/String; = null

.field public static final LOCATION_MODE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field public static final LTE_DATA_MODE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field public static LTE_DATA_NETWORK_MODE_ENABLED:I = 0x0

.field public static final LTE_DATA_ROAMING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field public static LTE_DATA_ROAMING_DISABLED:I = 0x0

.field public static final MOBILE_DATA:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field public static final MPTCP_VALUE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field public static final PREFFERED_NETWORK_MODE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field public static final PREFFERED_VOICE_CALL:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field public static final RCS_ALLOWED_URI:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field public static final RCS_DISABLED:I = 0x0

.field public static final RCS_DISABLED_BY_NETWORK:I = -0x2

.field public static final RCS_ENABLED:I = 0x1

.field public static final RCS_ENABLED_BY_NETWORK:I = 0x3

.field public static final RCS_NOTSET:I = -0x1

.field public static final RCS_ROAMING_PREF:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field public static final RCS_TURNING_OFF:I = 0x2

.field public static final RCS_USER_SETTING1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field public static final RCS_USER_SETTING2:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field public static ROAMING_DATA_ENABLED:I = 0x0

.field private static SECURE:Ljava/lang/String; = null

.field public static final SETUP_WIZARD:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field private static SIM_MOBILITY:Ljava/lang/String; = null

.field public static final SMK_MNOMAP_UPDATED:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field private static SYSTEM:Ljava/lang/String; = null

.field public static final USER_TOGGLED_VOLTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field public static final USER_TOGGLED_VOLTE_SLOT2:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field public static final VIDEO_DISABLED:I = 0x1

.field public static final VIDEO_ENABLED:I = 0x0

.field public static final VIDEO_UNKNOWN:I = -0x1

.field public static final VILTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field public static final VILTE_SLOT2:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field public static final VOICE_CS:I = 0x1

.field public static final VOICE_DEFAULT_RESTORE:I = -0x2

.field public static final VOICE_UNKNOWN:I = -0x1

.field public static final VOICE_VOLTE:I = 0x0

.field public static final VOLTE_PROVISIONING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field public static final VOLTE_PROVISIONING_DISABLED:I = 0x0

.field public static final VOLTE_PROVISIONING_ENABLED:I = 0x1

.field public static final VOLTE_ROAMING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field public static VOLTE_ROAMING_DISABLED:I

.field public static VOLTE_ROAMING_ENABLED:I

.field public static VOLTE_ROAMING_UNKNOWN:I

.field public static final VOLTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field public static final VOLTE_SLOT2:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field public static final VOWIFI_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field public static final VOWIFI_SLOT1_ENABLE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field public static final VOWIFI_SLOT1_PREFERENCE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field public static final VOWIFI_SLOT1_ROAMING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field public static final VOWIFI_SLOT2:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field public static final VOWIFI_SLOT2_ENABLE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field public static final VOWIFI_SLOT2_PREFERENCE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field public static final VOWIFI_SLOT2_ROAMING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

.field public static final WIFI_SETTING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 69
    const/4 v0, 0x1

    sput v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->ROAMING_DATA_ENABLED:I

    .line 71
    const-string/jumbo v1, "system"

    sput-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->SYSTEM:Ljava/lang/String;

    .line 72
    const-string v1, "global"

    sput-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->GLOBAL:Ljava/lang/String;

    .line 73
    const-string/jumbo v1, "secure"

    sput-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->SECURE:Ljava/lang/String;

    .line 74
    const-string/jumbo v1, "profile"

    sput-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_PROFILE:Ljava/lang/String;

    .line 75
    const-string/jumbo v1, "userconfig"

    sput-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_USER:Ljava/lang/String;

    .line 76
    const-string v1, "imsswitch"

    sput-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_SWITCH:Ljava/lang/String;

    .line 77
    const-string v1, "nvstorage"

    sput-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_NV:Ljava/lang/String;

    .line 78
    const-string v1, "omadm/./3GPP_IMS"

    sput-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_OMADM:Ljava/lang/String;

    .line 79
    const-string/jumbo v1, "todos"

    sput-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->EPDG_IWLAN:Ljava/lang/String;

    .line 80
    const-string/jumbo v1, "simmobility"

    sput-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->SIM_MOBILITY:Ljava/lang/String;

    .line 88
    new-instance v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->SYSTEM:Ljava/lang/String;

    const-string/jumbo v3, "settings"

    const-string/jumbo v4, "voicecall_type"

    invoke-direct {v1, v3, v2, v4}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 90
    new-instance v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->SYSTEM:Ljava/lang/String;

    const-string/jumbo v4, "voicecall_type2"

    invoke-direct {v1, v3, v2, v4}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_SLOT2:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 98
    new-instance v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->SYSTEM:Ljava/lang/String;

    const-string/jumbo v4, "voicecall_type_user_action"

    invoke-direct {v1, v3, v2, v4}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->USER_TOGGLED_VOLTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 100
    new-instance v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->SYSTEM:Ljava/lang/String;

    const-string/jumbo v4, "voicecall_type_user_action2"

    invoke-direct {v1, v3, v2, v4}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->USER_TOGGLED_VOLTE_SLOT2:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 103
    new-instance v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->SYSTEM:Ljava/lang/String;

    const-string/jumbo v4, "videocall_type"

    invoke-direct {v1, v3, v2, v4}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VILTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 105
    new-instance v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->SYSTEM:Ljava/lang/String;

    const-string/jumbo v4, "videocall_type2"

    invoke-direct {v1, v3, v2, v4}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VILTE_SLOT2:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 111
    new-instance v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->SYSTEM:Ljava/lang/String;

    const-string/jumbo v4, "rcs_user_setting"

    invoke-direct {v1, v3, v2, v4}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->RCS_USER_SETTING1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 113
    new-instance v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->SYSTEM:Ljava/lang/String;

    const-string/jumbo v4, "rcs_user_setting2"

    invoke-direct {v1, v3, v2, v4}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->RCS_USER_SETTING2:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 130
    new-instance v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->GLOBAL:Ljava/lang/String;

    const-string v4, "data_roaming"

    invoke-direct {v1, v3, v2, v4}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->DATA_ROAMING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 132
    const/4 v1, -0x1

    sput v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->DATA_ROAMING_UNKNOWN:I

    .line 136
    new-instance v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v4, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->GLOBAL:Ljava/lang/String;

    const-string v5, "airplane_mode_on"

    invoke-direct {v2, v3, v4, v5}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->AIRPLANE_MODE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 138
    new-instance v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v4, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->GLOBAL:Ljava/lang/String;

    const-string v5, "mobile_data"

    invoke-direct {v2, v3, v4, v5}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->MOBILE_DATA:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 140
    new-instance v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v4, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->GLOBAL:Ljava/lang/String;

    const-string/jumbo v5, "wifi_on"

    invoke-direct {v2, v3, v4, v5}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->WIFI_SETTING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 142
    new-instance v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v4, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->SECURE:Ljava/lang/String;

    const-string/jumbo v5, "sms_default_application"

    invoke-direct {v2, v3, v4, v5}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->DEFAULT_SMS_APP:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 144
    new-instance v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v4, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->SECURE:Ljava/lang/String;

    const-string v5, "location_providers_allowed"

    invoke-direct {v2, v3, v4, v5}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->LOCATION_MODE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 146
    new-instance v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v4, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->SECURE:Ljava/lang/String;

    const-string/jumbo v5, "user_setup_complete"

    invoke-direct {v2, v3, v4, v5}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->SETUP_WIZARD:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 148
    new-instance v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v4, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->GLOBAL:Ljava/lang/String;

    const-string v5, "hd_voice_roaming_enabled"

    invoke-direct {v2, v3, v4, v5}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_ROAMING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 150
    sput v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_ROAMING_UNKNOWN:I

    .line 151
    const/4 v1, 0x0

    sput v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_ROAMING_DISABLED:I

    .line 152
    sput v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_ROAMING_ENABLED:I

    .line 154
    new-instance v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v4, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->SECURE:Ljava/lang/String;

    const-string v5, "lte_mode_on"

    invoke-direct {v2, v3, v4, v5}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->LTE_DATA_MODE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 157
    sput v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->LTE_DATA_NETWORK_MODE_ENABLED:I

    .line 159
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->SYSTEM:Ljava/lang/String;

    const-string v4, "lte_roaming_mode_on"

    invoke-direct {v0, v3, v2, v4}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->LTE_DATA_ROAMING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 162
    sput v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->LTE_DATA_ROAMING_DISABLED:I

    .line 164
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->GLOBAL:Ljava/lang/String;

    const-string/jumbo v2, "preferred_network_mode"

    invoke-direct {v0, v3, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->PREFFERED_NETWORK_MODE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 166
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->SYSTEM:Ljava/lang/String;

    const-string/jumbo v2, "prefered_voice_call"

    invoke-direct {v0, v3, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->PREFFERED_VOICE_CALL:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 168
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->SYSTEM:Ljava/lang/String;

    const-string v2, "allow_volte_provisioning"

    invoke-direct {v0, v3, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_PROVISIONING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 173
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->SYSTEM:Ljava/lang/String;

    const-string v2, "mptcp_value"

    invoke-direct {v0, v3, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->MPTCP_VALUE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 177
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->GLOBAL:Ljava/lang/String;

    const-string v2, ""

    const-string v3, "com.sec.ims.settings"

    invoke-direct {v0, v3, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_GLOBAL:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 179
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_PROFILE:Ljava/lang/String;

    const-string v4, "*"

    invoke-direct {v0, v3, v1, v4}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_PROFILES:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 181
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->SIM_MOBILITY:Ljava/lang/String;

    invoke-direct {v0, v3, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_SIM_MOBILITY:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 183
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_SWITCH:Ljava/lang/String;

    invoke-direct {v0, v3, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_SWITCHES:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 185
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_USER:Ljava/lang/String;

    invoke-direct {v0, v3, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->RCS_ROAMING_PREF:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 187
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_NV:Ljava/lang/String;

    invoke-direct {v0, v3, v1, v4}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_NV_STORAGE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 189
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_OMADM:Ljava/lang/String;

    const-string v5, "com.samsung.rcs.dmconfigurationprovider"

    invoke-direct {v0, v5, v1, v4}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_DM_CONFIG:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 193
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->EPDG_IWLAN:Ljava/lang/String;

    const-string v4, "iwlansettings"

    const-string/jumbo v5, "vowifisetting"

    invoke-direct {v0, v4, v1, v5}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOWIFI_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 195
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->EPDG_IWLAN:Ljava/lang/String;

    const-string/jumbo v5, "vowifisetting2"

    invoke-direct {v0, v4, v1, v5}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOWIFI_SLOT2:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 197
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->EPDG_IWLAN:Ljava/lang/String;

    const-string/jumbo v5, "vowifisetting/wifi_call_enable"

    invoke-direct {v0, v4, v1, v5}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOWIFI_SLOT1_ENABLE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 199
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->EPDG_IWLAN:Ljava/lang/String;

    const-string/jumbo v5, "vowifisetting2/wifi_call_enable"

    invoke-direct {v0, v4, v1, v5}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOWIFI_SLOT2_ENABLE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 202
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->EPDG_IWLAN:Ljava/lang/String;

    const-string/jumbo v5, "vowifisetting/wifi_call_when_roaming"

    invoke-direct {v0, v4, v1, v5}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOWIFI_SLOT1_ROAMING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 204
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->EPDG_IWLAN:Ljava/lang/String;

    const-string/jumbo v5, "vowifisetting2/wifi_call_when_roaming"

    invoke-direct {v0, v4, v1, v5}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOWIFI_SLOT2_ROAMING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 207
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->EPDG_IWLAN:Ljava/lang/String;

    const-string/jumbo v5, "vowifisetting/wifi_call_preferred"

    invoke-direct {v0, v4, v1, v5}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOWIFI_SLOT1_PREFERENCE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 209
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->EPDG_IWLAN:Ljava/lang/String;

    const-string/jumbo v5, "vowifisetting2/wifi_call_preferred"

    invoke-direct {v0, v4, v1, v5}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOWIFI_SLOT2_PREFERENCE:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 213
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    const-string v1, "com.sec.knox.provider2"

    const-string v4, "PhoneRestrictionPolicy"

    const-string v5, "isRCSEnabled"

    invoke-direct {v0, v1, v4, v5}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->RCS_ALLOWED_URI:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 219
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    const-string v1, "downloadconfig"

    invoke-direct {v0, v3, v2, v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_DOWNLOAD_CONFIG:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 222
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    const-string/jumbo v1, "resetconfig"

    invoke-direct {v0, v3, v2, v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_RESET_DOWNLOAD_CONFIG:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 225
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    const-string v1, "mnomap_downloadconfig"

    invoke-direct {v0, v3, v2, v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->SMK_MNOMAP_UPDATED:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 68
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->SYSTEM:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    .line 68
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->GLOBAL:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200()Ljava/lang/String;
    .locals 1

    .line 68
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->SECURE:Ljava/lang/String;

    return-object v0
.end method

.method public static addUri(Landroid/content/UriMatcher;Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;I)V
    .locals 2
    .param p0, "matcher"    # Landroid/content/UriMatcher;
    .param p1, "uri"    # Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;
    .param p2, "event"    # I

    .line 232
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getAuthority()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 233
    return-void
.end method

.method public static getRcsUserSetting(Landroid/content/Context;II)I
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "defaultValue"    # I
    .param p2, "phoneId"    # I

    .line 285
    const/4 v0, 0x2

    invoke-static {v0, p2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getSettingsItemByPhoneId(II)Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->get(Landroid/content/Context;I)I

    move-result v0

    return v0
.end method

.method public static getSettingsItemByPhoneId(II)Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;
    .locals 1
    .param p0, "item"    # I
    .param p1, "phoneId"    # I

    .line 321
    if-eqz p0, :cond_6

    const/4 v0, 0x1

    if-eq p0, v0, :cond_4

    const/4 v0, 0x2

    if-eq p0, v0, :cond_2

    const/4 v0, 0x3

    if-eq p0, v0, :cond_0

    .line 335
    const/4 v0, 0x0

    return-object v0

    .line 332
    :cond_0
    if-nez p1, :cond_1

    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOWIFI_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    return-object v0

    .line 333
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOWIFI_SLOT2:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    return-object v0

    .line 329
    :cond_2
    if-nez p1, :cond_3

    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->RCS_USER_SETTING1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    return-object v0

    .line 330
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->RCS_USER_SETTING2:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    return-object v0

    .line 326
    :cond_4
    if-nez p1, :cond_5

    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VILTE_SLOT2:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    return-object v0

    .line 327
    :cond_5
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VILTE_SLOT2:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    return-object v0

    .line 323
    :cond_6
    if-nez p1, :cond_7

    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    return-object v0

    .line 324
    :cond_7
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_SLOT2:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    return-object v0
.end method

.method public static getVideoCallType(Landroid/content/Context;II)I
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "defaultValue"    # I
    .param p2, "phoneId"    # I

    .line 298
    sget v0, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_1:I

    if-ne p2, v0, :cond_0

    .line 299
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VILTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v0, p0, p1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->get(Landroid/content/Context;I)I

    move-result v0

    .local v0, "videoType":I
    goto :goto_0

    .line 301
    .end local v0    # "videoType":I
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VILTE_SLOT2:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v0, p0, p1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->get(Landroid/content/Context;I)I

    move-result v0

    .line 303
    .restart local v0    # "videoType":I
    :goto_0
    return v0
.end method

.method public static getVoiceCallType(Landroid/content/Context;II)I
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "defaultValue"    # I
    .param p2, "phoneId"    # I

    .line 237
    sget v0, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_1:I

    if-ne p2, v0, :cond_0

    .line 238
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v0, p0, p1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->get(Landroid/content/Context;I)I

    move-result v0

    .local v0, "voiceType":I
    goto :goto_0

    .line 240
    .end local v0    # "voiceType":I
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_SLOT2:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v0, p0, p1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->get(Landroid/content/Context;I)I

    move-result v0

    .line 242
    .restart local v0    # "voiceType":I
    :goto_0
    return v0
.end method

.method public static isUserToggledVoiceCallType(Landroid/content/Context;I)Z
    .locals 3
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "phoneId"    # I

    .line 276
    sget v0, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_1:I

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    .line 277
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->USER_TOGGLED_VOLTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v0, p0, v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->get(Landroid/content/Context;I)I

    move-result v0

    .local v0, "isToggled":I
    goto :goto_0

    .line 279
    .end local v0    # "isToggled":I
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->USER_TOGGLED_VOLTE_SLOT2:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v0, p0, v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->get(Landroid/content/Context;I)I

    move-result v0

    .line 281
    .restart local v0    # "isToggled":I
    :goto_0
    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    move v1, v2

    :cond_1
    return v1
.end method

.method public static setRcsUserSetting(Landroid/content/Context;II)V
    .locals 3
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "newValue"    # I
    .param p2, "phoneId"    # I

    .line 289
    const/4 v0, 0x2

    invoke-static {v0, p2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getSettingsItemByPhoneId(II)Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    move-result-object v0

    .line 290
    .local v0, "si":Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;
    const/4 v1, -0x1

    invoke-virtual {v0, p0, v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->get(Landroid/content/Context;I)I

    move-result v2

    .line 291
    .local v2, "curValue":I
    if-ne v2, p1, :cond_0

    if-ne p1, v1, :cond_1

    .line 292
    :cond_0
    invoke-virtual {v0, p0, p1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->set(Landroid/content/Context;I)V

    .line 294
    :cond_1
    return-void
.end method

.method public static setVideoCallType(Landroid/content/Context;II)V
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "newValue"    # I
    .param p2, "phoneId"    # I

    .line 307
    sget v0, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_1:I

    const/4 v1, -0x1

    if-ne p2, v0, :cond_2

    .line 308
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VILTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v0, p0, v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->get(Landroid/content/Context;I)I

    move-result v0

    .line 309
    .local v0, "curValue":I
    if-ne v0, p1, :cond_0

    if-ne p1, v1, :cond_1

    .line 310
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VILTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1, p0, p1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->set(Landroid/content/Context;I)V

    .line 312
    .end local v0    # "curValue":I
    :cond_1
    goto :goto_0

    .line 313
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VILTE_SLOT2:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v0, p0, v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->get(Landroid/content/Context;I)I

    move-result v0

    .line 314
    .restart local v0    # "curValue":I
    if-ne v0, p1, :cond_3

    if-ne p1, v1, :cond_4

    .line 315
    :cond_3
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VILTE_SLOT2:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1, p0, p1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->set(Landroid/content/Context;I)V

    .line 318
    .end local v0    # "curValue":I
    :cond_4
    :goto_0
    return-void
.end method

.method public static setVoiceCallType(Landroid/content/Context;II)V
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "newValue"    # I
    .param p2, "phoneId"    # I

    .line 246
    const/4 v0, -0x1

    if-ne p1, v0, :cond_allow

    return-void

    :cond_allow
    sget v0, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_1:I

    const/4 v1, -0x1

    if-ne p2, v0, :cond_2

    .line 247
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v0, p0, v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->get(Landroid/content/Context;I)I

    move-result v0

    .line 248
    .local v0, "curValue":I
    if-ne v0, p1, :cond_0

    if-ne p1, v1, :cond_1

    .line 249
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1, p0, p1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->set(Landroid/content/Context;I)V

    .line 251
    .end local v0    # "curValue":I
    :cond_1
    goto :goto_0

    .line 252
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_SLOT2:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v0, p0, v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->get(Landroid/content/Context;I)I

    move-result v0

    .line 253
    .restart local v0    # "curValue":I
    if-ne v0, p1, :cond_3

    if-ne p1, v1, :cond_4

    .line 254
    :cond_3
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_SLOT2:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1, p0, p1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->set(Landroid/content/Context;I)V

    .line 257
    .end local v0    # "curValue":I
    :cond_4
    :goto_0
    return-void
.end method

.method public static setVoiceCallTypeUserAction(Landroid/content/Context;II)V
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "newValue"    # I
    .param p2, "phoneId"    # I

    .line 261
    sget v0, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_1:I

    const/4 v1, 0x0

    if-ne p2, v0, :cond_0

    .line 262
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->USER_TOGGLED_VOLTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v0, p0, v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->get(Landroid/content/Context;I)I

    move-result v0

    .line 263
    .local v0, "curValue":I
    if-eq v0, p1, :cond_1

    .line 264
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->USER_TOGGLED_VOLTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1, p0, p1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->set(Landroid/content/Context;I)V

    goto :goto_0

    .line 267
    .end local v0    # "curValue":I
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->USER_TOGGLED_VOLTE_SLOT2:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v0, p0, v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->get(Landroid/content/Context;I)I

    move-result v0

    .line 268
    .restart local v0    # "curValue":I
    if-eq v0, p1, :cond_1

    .line 269
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->USER_TOGGLED_VOLTE_SLOT2:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1, p0, p1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->set(Landroid/content/Context;I)V

    .line 272
    :cond_1
    :goto_0
    return-void
.end method
