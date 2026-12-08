.class public Lcom/sec/internal/ims/imsservice/SettingsProvider;
.super Landroid/content/ContentProvider;
.source "SettingsProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/imsservice/SettingsProvider$ImpuRecordTable;
    }
.end annotation


# static fields
.field public static final AUTHORITY:Ljava/lang/String; = "com.sec.ims.settings"

.field private static final CONFIG_DB_RESET:I = 0x1c

.field public static final CONFIG_URI:Ljava/lang/String; = "content://com.sec.ims.settings"

.field private static final CSC_PROFILE:I = 0x7

.field private static final CSC_PROFILE_ID:I = 0x8

.field private static final CSC_SETTING:I = 0x9

.field private static final CSC_SETTING_ID:I = 0xa

.field private static final DEBUG_CONFIG:I = 0x15

.field private static final DM_ACCESS:I = 0x18

.field private static final DM_CONFIG_URI:Ljava/lang/String; = "com.samsung.rcs.dmconfigurationprovider"

.field private static final DNS_BLOCK:I = 0x14

.field private static final DOWNLOAD_CONFIG:I = 0x1d

.field private static final DUMP:I = 0x1b

.field private static final GCF_CONFIG_NAME:I = 0x13

.field private static final GCF_INIT_RAT:I = 0x23

.field private static final IMPU:I = 0x11

.field private static final IMS_GLOBAL:I = 0x4

.field private static final IMS_GLOBAL_ID:I = 0x5

.field private static final IMS_GLOBAL_RESET:I = 0x6

.field private static final IMS_PROFILE:I = 0x1

.field private static final IMS_PROFILE_ID:I = 0x2

.field private static final IMS_PROFILE_RESET:I = 0x3

.field private static final IMS_SMK_SECRET_KEY:I = 0x21

.field private static final IMS_SWITCH:I = 0xb

.field private static final IMS_SWITCH_NAME:I = 0xd

.field private static final IMS_SWITCH_RESET:I = 0xc

.field private static final IMS_USER_SETTING:I = 0x24

.field public static final LOG_TAG:Ljava/lang/String; = "ImsSettingsProvider"

.field private static final MNO:I = 0x17

.field private static final NV_LIST:I = 0x1a

.field private static final NV_STORAGE:I = 0xf

.field public static final OMADM_PREFIX:Ljava/lang/String; = "omadm/./3GPP_IMS/"

.field private static final PROFILE_MATCHER:I = 0x0

.field private static final RCS_VER:I = 0x1f

.field private static final READ_ALL_OMADM:I = 0x19

.field private static final RESET_DOWNLOAD_CONFIG:I = 0x1e

.field private static final SELF_PROVISIONING:I = 0x12

.field private static final SELF_WIFICALLINGACTIVATION:I = 0x16

.field private static final SIM_DATA:I = 0xe

.field private static final SIM_MOBILITY:I = 0x20

.field private static final SIM_STATE_CHANGED_INTENT_FILTER:Landroid/content/IntentFilter;

.field private static final SMK_UPDATED_INFO:I = 0x22

.field public static final URI_FRAGMENT_SIM_SLOT:Ljava/lang/String; = "simslot"

.field private static final USER_CONFIG:I = 0x10

.field private static final mSecretKey:Ljava/lang/String; = "3C061A6726A7E3CAF9634D43D93CAC61"

.field private static final sUriMatcher:Landroid/content/UriMatcher;


# instance fields
.field private LOG_DELETE:Ljava/lang/String;

.field private LOG_INSERT:Ljava/lang/String;

.field private LOG_QUERY:Ljava/lang/String;

.field private LOG_UPDATE:Ljava/lang/String;

.field private mContext:Landroid/content/Context;

.field private mDeviceConfigManager:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/sec/internal/ims/imsservice/DeviceConfigManager;",
            ">;"
        }
    .end annotation
.end field

.field private mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

.field private mTelephonyManager:Landroid/telephony/TelephonyManager;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 120
    new-instance v0, Landroid/content/UriMatcher;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Landroid/content/UriMatcher;-><init>(I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    .line 122
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v1, "com.sec.ims.settings"

    const-string v2, "match_profile_id"

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 124
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v2, "profile"

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 125
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v2, "profile/#"

    const/4 v3, 0x2

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 126
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v2, "profile/reset"

    const/4 v3, 0x3

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 127
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "global"

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 128
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "global/#"

    const/4 v3, 0x5

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 129
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "global/reset"

    const/4 v3, 0x6

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 130
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "config/reset"

    const/16 v3, 0x1c

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 131
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "cscprofile"

    const/4 v3, 0x7

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 132
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "cscprofile/#"

    const/16 v3, 0x8

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 133
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "cscsetting"

    const/16 v3, 0x9

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 134
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "cscsetting/#"

    const/16 v3, 0xa

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 135
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "imsswitch"

    const/16 v3, 0xb

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 136
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "imsswitch/*"

    const/16 v3, 0xd

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 137
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "imsswitchreset"

    const/16 v3, 0xc

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 138
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v2, "simdata"

    const/16 v3, 0xe

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 139
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "nvstorage/*"

    const/16 v3, 0xf

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 140
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v2, "userconfig"

    const/16 v3, 0x10

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 141
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "impu"

    const/16 v3, 0x11

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 142
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v2, "selfprovisioning"

    const/16 v3, 0x12

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 143
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "gcfconfig"

    const/16 v3, 0x13

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 144
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "dnsblock"

    const/16 v3, 0x14

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 145
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "debugconfig/#"

    const/16 v3, 0x15

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 146
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v2, "selfwificallingactivation"

    const/16 v3, 0x16

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 148
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "mno"

    const/16 v3, 0x17

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 151
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const/16 v2, 0x18

    const-string v3, "com.samsung.rcs.dmconfigurationprovider"

    const-string v4, "omadm/./3GPP_IMS/*"

    invoke-virtual {v0, v3, v4, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 152
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v4, "omadm"

    invoke-virtual {v0, v3, v4, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 153
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v4, "presence"

    invoke-virtual {v0, v3, v4, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 154
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v4, "*"

    invoke-virtual {v0, v3, v4, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 155
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 158
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "omadm/*"

    const/16 v4, 0x19

    invoke-virtual {v0, v3, v2, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 161
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "nvlist"

    const/16 v3, 0x1a

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 163
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "ims_info/rcs_ver"

    const/16 v3, 0x1f

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 166
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v2, "secretkey"

    const/16 v3, 0x21

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 168
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "downloadconfig"

    const/16 v3, 0x1d

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 169
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v2, "resetconfig"

    const/16 v3, 0x1e

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 171
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v2, "smkupdatedinfo"

    const/16 v3, 0x22

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 173
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->SIM_STATE_CHANGED_INTENT_FILTER:Landroid/content/IntentFilter;

    .line 174
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->SIM_STATE_CHANGED_INTENT_FILTER:Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.SIM_STATE_CHANGED"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 175
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->SIM_STATE_CHANGED_INTENT_FILTER:Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.ACTION_DEFAULT_DATA_SUBSCRIPTION_CHANGED"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 177
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v2, "simmobility"

    const/16 v3, 0x20

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 178
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "gcfinitrat"

    const/16 v3, 0x23

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 179
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "imsusersetting"

    const/16 v3, 0x24

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 180
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 54
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    .line 57
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->mContext:Landroid/content/Context;

    .line 60
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->mDeviceConfigManager:Ljava/util/Map;

    .line 63
    const-string v0, "Query"

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->LOG_QUERY:Ljava/lang/String;

    .line 64
    const-string v0, "Insert"

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->LOG_INSERT:Ljava/lang/String;

    .line 65
    const-string v0, "Delete"

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->LOG_DELETE:Ljava/lang/String;

    .line 66
    const-string v0, "Update"

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->LOG_UPDATE:Ljava/lang/String;

    return-void
.end method

.method private dumpBinderInfo(Ljava/lang/String;ZLjava/lang/String;Z)V
    .locals 6
    .param p1, "action"    # Ljava/lang/String;
    .param p2, "useEventLog"    # Z
    .param p3, "additionalInfo"    # Ljava/lang/String;
    .param p4, "showCaller"    # Z

    .line 779
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v0

    .line 781
    .local v0, "pid":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 782
    .local v1, "logs":Ljava/lang/String;
    const-string v2, ") : "

    if-eqz p4, :cond_0

    .line 783
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v0}, Lcom/sec/internal/ims/config/ImsUtil;->getProcessNameById(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v3

    .line 784
    .local v3, "processName":Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "."

    invoke-virtual {v3, v5}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v5

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v3, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 785
    .end local v3    # "processName":Ljava/lang/String;
    goto :goto_0

    .line 786
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 789
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/util/IMSLog;->isShipBuild()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 790
    const-string v2, "impu"

    invoke-virtual {p3, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "imsi"

    invoke-virtual {p3, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    .line 794
    :cond_1
    const-string v2, "\\d++@"

    const-string/jumbo v3, "xxx@"

    invoke-virtual {p3, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    goto :goto_2

    .line 791
    :cond_2
    :goto_1
    const-string v2, "\\d"

    const-string/jumbo v3, "x"

    invoke-virtual {p3, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 797
    :cond_3
    :goto_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 799
    if-eqz p2, :cond_4

    .line 800
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    goto :goto_3

    .line 802
    :cond_4
    const-string v2, "ImsSettingsProvider"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 804
    :goto_3
    return-void
.end method

.method private getAllServiceSwitches()Ljava/util/ArrayList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 234
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 236
    .local v0, "ret":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const-string/jumbo v1, "volte"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 237
    const-string/jumbo v1, "rcs"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 238
    const-string v1, "ims"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 239
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VILTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 240
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 241
    const-string v1, "defaultmsgappinuse"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 244
    const-string v1, "mmtel"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 245
    const-string v1, "mmtel-video"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 246
    const-string v1, "mmtel-call-composer"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 247
    const-string/jumbo v1, "smsip"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 248
    const-string/jumbo v1, "ss"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 249
    const-string v1, "cdpn"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 250
    const-string/jumbo v1, "options"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 251
    const-string/jumbo v1, "presence"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 252
    const-string v1, "im"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 253
    const-string v1, "ft"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 254
    const-string v1, "ft_http"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 255
    const-string/jumbo v1, "slm"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 256
    const-string v1, "lastseen"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 257
    const-string v1, "is"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 258
    const-string/jumbo v1, "vs"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 259
    const-string v1, "euc"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 260
    const-string v1, "gls"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 261
    const-string/jumbo v1, "profile"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 262
    const-string v1, "ec"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 263
    const-string v1, "cab"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 264
    const-string v1, "cms"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 265
    const-string v1, "chatbot-communication"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 267
    return-object v0
.end method

.method private getSavedImpu(Ljava/lang/String;)Landroid/database/Cursor;
    .locals 4
    .param p1, "imsi"    # Ljava/lang/String;

    .line 271
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->mContext:Landroid/content/Context;

    const/4 v1, -0x1

    const-string/jumbo v2, "saved_impu"

    const-string v3, ""

    invoke-static {v1, v0, v2, p1, v3}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getString(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 273
    .local v0, "impuString":Ljava/lang/String;
    new-instance v1, Landroid/database/MatrixCursor;

    const-string v2, "impu"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 274
    .local v1, "c":Landroid/database/MatrixCursor;
    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    invoke-virtual {v1, v2}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 275
    return-object v1
.end method

.method private getShortenKeyForXNode(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p1, "xNodeKey"    # Ljava/lang/String;

    .line 890
    const-string v0, "\\./3GPP_IMS/"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 891
    .local v0, "shortenKey":[Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 893
    .local v2, "rtn":Ljava/lang/StringBuilder;
    array-length v3, v0

    .line 894
    .local v3, "len":I
    const/4 v4, 0x2

    if-lt v3, v4, :cond_0

    .line 895
    add-int/lit8 v4, v3, -0x2

    aget-object v4, v0, v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v3, -0x1

    aget-object v1, v0, v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 896
    :cond_0
    if-lez v3, :cond_1

    .line 897
    const/4 v1, 0x0

    aget-object v1, v0, v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 900
    :cond_1
    :goto_0
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private isMdecSecondaryDevice()Z
    .locals 8

    .line 924
    new-instance v0, Lcom/samsung/android/cmcsetting/CmcSettingManager;

    invoke-direct {v0}, Lcom/samsung/android/cmcsetting/CmcSettingManager;-><init>()V

    .line 925
    .local v0, "cmcSettingMgr":Lcom/samsung/android/cmcsetting/CmcSettingManager;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/samsung/android/cmcsetting/CmcSettingManager;->init(Landroid/content/Context;Lcom/samsung/android/cmcsetting/CmcSettingListener;)Z

    .line 926
    invoke-virtual {v0}, Lcom/samsung/android/cmcsetting/CmcSettingManager;->getOwnDeviceType()Lcom/samsung/android/cmcsetting/CmcSettingManagerConstants$DeviceType;

    move-result-object v1

    .line 927
    .local v1, "type":Lcom/samsung/android/cmcsetting/CmcSettingManagerConstants$DeviceType;
    invoke-virtual {v0}, Lcom/samsung/android/cmcsetting/CmcSettingManager;->deInit()V

    .line 928
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onCreate: isMdecSecondaryDevice: api: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ImsSettingsProvider"

    invoke-static {v3, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 929
    sget-object v2, Lcom/samsung/android/cmcsetting/CmcSettingManagerConstants$DeviceType;->DEVICE_TYPE_SD:Lcom/samsung/android/cmcsetting/CmcSettingManagerConstants$DeviceType;

    const/4 v4, 0x1

    if-ne v1, v2, :cond_0

    .line 930
    return v4

    .line 931
    :cond_0
    sget-object v2, Lcom/samsung/android/cmcsetting/CmcSettingManagerConstants$DeviceType;->DEVICE_TYPE_PD:Lcom/samsung/android/cmcsetting/CmcSettingManagerConstants$DeviceType;

    const/4 v5, 0x0

    if-ne v1, v2, :cond_1

    .line 932
    return v5

    .line 934
    :cond_1
    const-string/jumbo v2, "ro.cmc.device_type"

    const-string v6, ""

    invoke-static {v2, v6}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 935
    .local v2, "deviceType_prop":Ljava/lang/String;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_3

    .line 936
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "onCreate: isMdecSecondaryDevice: prop: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 937
    const-string/jumbo v3, "sd"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 938
    return v4

    .line 940
    :cond_2
    return v5

    .line 943
    :cond_3
    return v5
.end method

.method private resetStoredConfig(Z)V
    .locals 6
    .param p1, "isMnoMapUpdate"    # Z

    .line 752
    if-eqz p1, :cond_0

    .line 754
    const/4 v0, 0x0

    .line 755
    .local v0, "sp":Landroid/content/SharedPreferences;
    const/4 v1, 0x0

    .line 756
    .local v1, "editor":Landroid/content/SharedPreferences$Editor;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->mDeviceConfigManager:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 757
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->mContext:Landroid/content/Context;

    const/4 v4, 0x0

    const-string v5, "globalsettings"

    invoke-static {v2, v3, v5, v4, v4}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 759
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 760
    const-string v3, "mnoname"

    const-string v4, "default"

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 761
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 756
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 765
    .end local v0    # "sp":Landroid/content/SharedPreferences;
    .end local v1    # "editor":Landroid/content/SharedPreferences$Editor;
    .end local v2    # "i":I
    :cond_0
    const/4 v0, 0x0

    .local v0, "phoneId":I
    :goto_1
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->mDeviceConfigManager:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 766
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->mDeviceConfigManager:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->restoreDefaultImsProfile()Z

    .line 767
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->mDeviceConfigManager:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getGlobalSettingsRepo()Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->reset()V

    .line 768
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->mDeviceConfigManager:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getGlobalSettingsRepo()Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->loadBySmk()V

    .line 769
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->mDeviceConfigManager:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getRcsPolicySettings()Lcom/sec/internal/ims/settings/RcsPolicySettings;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/settings/RcsPolicySettings;->load(Z)Z

    .line 770
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->CONTENT_URI:Landroid/net/Uri;

    .line 771
    invoke-virtual {v2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Lcom/sec/internal/ims/config/ImsUtil;->buildUri(Ljava/lang/String;I)Landroid/net/Uri;

    move-result-object v2

    const/4 v3, 0x0

    .line 770
    invoke-virtual {v1, v2, v3}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 765
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 773
    .end local v0    # "phoneId":I
    :cond_1
    return-void
.end method

.method private sendData(ILandroid/content/ContentValues;)V
    .locals 17
    .param p1, "phoneId"    # I
    .param p2, "cv"    # Landroid/content/ContentValues;

    .line 808
    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    invoke-static/range {p2 .. p2}, Lcom/sec/internal/ims/config/ImsUtil;->isNullOrEmpty(Landroid/content/ContentValues;)Z

    move-result v3

    if-nez v3, :cond_a

    .line 809
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 810
    .local v3, "data":Landroid/content/ContentValues;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 813
    .local v4, "itemInfo":Ljava/lang/StringBuilder;
    const-string v5, "INTERNAL_KEY_PROCESS_NAME"

    invoke-virtual {v2, v5}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 814
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v7

    invoke-static {v6, v7}, Lcom/sec/internal/ims/config/ImsUtil;->getProcessNameById(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v6

    .local v6, "processName":Ljava/lang/String;
    goto :goto_0

    .line 816
    .end local v6    # "processName":Ljava/lang/String;
    :cond_0
    invoke-virtual {v2, v5}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 818
    .restart local v6    # "processName":Ljava/lang/String;
    :goto_0
    invoke-virtual {v2, v5}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    .line 820
    const/high16 v5, 0x10040000

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ",UPD:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ","

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 821
    invoke-virtual/range {p2 .. p2}, Landroid/content/ContentValues;->size()I

    move-result v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 820
    invoke-static {v5, v7}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 822
    invoke-virtual/range {p2 .. p2}, Landroid/content/ContentValues;->keySet()Ljava/util/Set;

    move-result-object v5

    .line 823
    .local v5, "keySet":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const-string v10, "^"

    const-string v11, "ImsSettingsProvider"

    if-eqz v9, :cond_9

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 825
    .local v9, "key":Ljava/lang/String;
    const-string v12, "nv_init_done"

    invoke-virtual {v9, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_1

    .line 826
    goto :goto_1

    .line 830
    :cond_1
    const/4 v12, -0x1

    .line 831
    .local v12, "idxOfKey":I
    sget-object v13, Lcom/sec/ims/configuration/DATA;->DM_FIELD_LIST:Ljava/util/List;

    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_2
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_3

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;

    .line 832
    .local v14, "field":Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;
    invoke-virtual {v14}, Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;->getPathName()Ljava/lang/String;

    move-result-object v15

    .line 833
    .local v15, "name":Ljava/lang/String;
    invoke-virtual {v15, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v16

    if-eqz v16, :cond_2

    .line 834
    invoke-virtual {v14}, Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;->getIndex()I

    move-result v12

    .line 835
    goto :goto_3

    .line 837
    .end local v14    # "field":Lcom/sec/ims/configuration/DATA$DM_FIELD_INFO;
    .end local v15    # "name":Ljava/lang/String;
    :cond_2
    goto :goto_2

    .line 840
    :cond_3
    :goto_3
    invoke-virtual {v2, v9}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 841
    .local v13, "value":Ljava/lang/String;
    const/4 v14, -0x1

    if-ne v12, v14, :cond_4

    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_4

    .line 842
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Ignore: "

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, ": ["

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, "]"

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v11, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 843
    goto :goto_1

    .line 847
    :cond_4
    const-string v14, ":"

    if-ltz v12, :cond_5

    .line 848
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 850
    :cond_5
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "xNode item: "

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v11, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 851
    const-string v2, "X:"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 855
    :goto_4
    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_8

    .line 856
    invoke-virtual {v13, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_6

    const-string v2, "."

    invoke-virtual {v13, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 857
    :cond_6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Replace sensitive data: "

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v11, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 858
    const-string v2, "HIDE"

    move-object v13, v2

    .line 860
    :cond_7
    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 863
    :cond_8
    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 864
    const v2, 0x10040001

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 865
    invoke-direct {v0, v9}, Lcom/sec/internal/ims/imsservice/SettingsProvider;->getShortenKeyForXNode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 864
    invoke-static {v2, v10}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 866
    .end local v9    # "key":Ljava/lang/String;
    .end local v12    # "idxOfKey":I
    .end local v13    # "value":Ljava/lang/String;
    move-object/from16 v2, p2

    goto/16 :goto_1

    .line 868
    :cond_9
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_a

    .line 870
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    const/4 v7, 0x1

    sub-int/2addr v2, v7

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    .line 871
    const/4 v2, 0x0

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p2 .. p2}, Landroid/content/ContentValues;->size()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v2, v8}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    .line 873
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v8, "DMST"

    invoke-virtual {v3, v8, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 874
    const-string v2, "USRC"

    invoke-virtual {v3, v2, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 875
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "sendData : "

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v11, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 876
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->mContext:Landroid/content/Context;

    const-string v8, "DMUI"

    invoke-static {v1, v2, v8, v3}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->sendLogToAgent(ILandroid/content/Context;Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 878
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 879
    .local v2, "dailyReport":Landroid/content/ContentValues;
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const-string/jumbo v9, "send_mode"

    invoke-virtual {v2, v9, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 880
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const-string/jumbo v9, "overwrite_mode"

    invoke-virtual {v2, v9, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 881
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const-string v8, "DMUC"

    invoke-virtual {v2, v8, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 882
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->mContext:Landroid/content/Context;

    const-string v8, "DRPT"

    invoke-static {v1, v7, v8, v2}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->storeLogToAgent(ILandroid/content/Context;Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 886
    .end local v2    # "dailyReport":Landroid/content/ContentValues;
    .end local v3    # "data":Landroid/content/ContentValues;
    .end local v4    # "itemInfo":Ljava/lang/StringBuilder;
    .end local v5    # "keySet":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v6    # "processName":Ljava/lang/String;
    :cond_a
    return-void
.end method

.method private setSavedImpu(Landroid/content/ContentValues;)I
    .locals 5
    .param p1, "values"    # Landroid/content/ContentValues;

    .line 279
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->mContext:Landroid/content/Context;

    .line 280
    const-string v1, "imsi"

    invoke-virtual {p1, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 281
    const-string v2, "impu"

    invoke-virtual {p1, v2}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 279
    const/4 v3, -0x1

    const-string/jumbo v4, "saved_impu"

    invoke-static {v3, v0, v4, v1, v2}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->save(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 282
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public applyBatch(Ljava/util/ArrayList;)[Landroid/content/ContentProviderResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/content/ContentProviderOperation;",
            ">;)[",
            "Landroid/content/ContentProviderResult;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/OperationApplicationException;
        }
    .end annotation

    .line 230
    .local p1, "arg0":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/ContentProviderOperation;>;"
    invoke-super {p0, p1}, Landroid/content/ContentProvider;->applyBatch(Ljava/util/ArrayList;)[Landroid/content/ContentProviderResult;

    move-result-object v0

    return-object v0
.end method

.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 9
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;

    .line 536
    invoke-static {p1}, Lcom/sec/internal/ims/config/ImsUtil;->getSimSlotFromUri(Landroid/net/Uri;)I

    move-result v0

    .line 537
    .local v0, "phoneId":I
    const-string v1, "ImsSettingsProvider"

    const-string v2, "delete:"

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 538
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/SettingsProvider;->getDeviceConfigManager(I)Lcom/sec/internal/ims/imsservice/DeviceConfigManager;

    move-result-object v2

    .line 539
    .local v2, "dcm":Lcom/sec/internal/ims/imsservice/DeviceConfigManager;
    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 540
    return v3

    .line 543
    :cond_0
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->LOG_DELETE:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    invoke-direct {p0, v4, v6, v5, v6}, Lcom/sec/internal/ims/imsservice/SettingsProvider;->dumpBinderInfo(Ljava/lang/String;ZLjava/lang/String;Z)V

    .line 545
    move-object v4, p1

    .line 546
    .local v4, "uriWoFragment":Landroid/net/Uri;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "#"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/net/Uri;->getFragment()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 547
    .local v5, "frag":Ljava/lang/String;
    invoke-static {v5}, Lcom/sec/internal/ims/config/ImsUtil;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1

    .line 548
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, ""

    invoke-virtual {v6, v5, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    .line 551
    :cond_1
    const/4 v6, 0x0

    .line 552
    .local v6, "count":I
    sget-object v7, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    invoke-virtual {v7, v4}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v7

    if-eqz v7, :cond_5

    const/4 v8, 0x2

    if-eq v7, v8, :cond_4

    const/4 v8, 0x5

    if-eq v7, v8, :cond_5

    const/16 v8, 0xf

    if-eq v7, v8, :cond_3

    const/16 v8, 0x11

    if-eq v7, v8, :cond_5

    const/16 v8, 0x18

    if-eq v7, v8, :cond_3

    const/16 v8, 0x1e

    if-eq v7, v8, :cond_2

    packed-switch v7, :pswitch_data_0

    .line 574
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Unknown URI "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 569
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/settings/ImsAutoUpdate;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->clearDownloadConfig()V

    .line 570
    invoke-direct {p0, v3}, Lcom/sec/internal/ims/imsservice/SettingsProvider;->resetStoredConfig(Z)V

    .line 571
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v1, p1, v3}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 572
    goto :goto_0

    .line 566
    :cond_3
    invoke-virtual {v2, v4, p2, p3}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->deleteDm(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v6

    .line 567
    goto :goto_0

    .line 562
    :cond_4
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getProfileCache()Lcom/sec/internal/ims/settings/ImsProfileCache;

    move-result-object v1

    invoke-virtual {v4}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/settings/ImsProfileCache;->remove(I)V

    .line 563
    goto :goto_0

    .line 559
    :cond_5
    :pswitch_0
    const-string v3, "delete: not supported."

    invoke-static {v1, v0, v3}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 560
    nop

    .line 577
    :goto_0
    return v6

    nop

    :pswitch_data_0
    .packed-switch 0x8
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 4
    .param p1, "fd"    # Ljava/io/FileDescriptor;
    .param p2, "writer"    # Ljava/io/PrintWriter;
    .param p3, "args"    # [Ljava/lang/String;

    .line 905
    new-instance v0, Lcom/sec/internal/ims/util/IndentingPrintWriter;

    const-string v1, "  "

    invoke-direct {v0, p2, v1}, Lcom/sec/internal/ims/util/IndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V

    .line 906
    .local v0, "pw":Lcom/sec/internal/ims/util/IndentingPrintWriter;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/util/SimpleEventLog;->dump(Lcom/sec/internal/ims/util/IndentingPrintWriter;)V

    .line 907
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 908
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/SettingsProvider;->getDeviceConfigManager(I)Lcom/sec/internal/ims/imsservice/DeviceConfigManager;

    move-result-object v2

    .line 909
    .local v2, "dcm":Lcom/sec/internal/ims/imsservice/DeviceConfigManager;
    if-nez v2, :cond_0

    .line 910
    goto :goto_1

    .line 912
    :cond_0
    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->dumpImsSwitch(Lcom/sec/internal/ims/util/IndentingPrintWriter;)V

    .line 913
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getProfileCache()Lcom/sec/internal/ims/settings/ImsProfileCache;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-static {}, Lcom/sec/internal/ims/util/os/Debug;->isProductShip()I

    move-result v3

    if-nez v3, :cond_1

    .line 914
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getProfileCache()Lcom/sec/internal/ims/settings/ImsProfileCache;

    move-result-object v3

    invoke-virtual {v3, p1, p2, p3}, Lcom/sec/internal/ims/settings/ImsProfileCache;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 916
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getNvStorage()Lcom/sec/internal/ims/imsservice/NvStorage;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 917
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getNvStorage()Lcom/sec/internal/ims/imsservice/NvStorage;

    move-result-object v3

    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/imsservice/NvStorage;->dump(Lcom/sec/internal/ims/util/IndentingPrintWriter;)V

    .line 907
    .end local v2    # "dcm":Lcom/sec/internal/ims/imsservice/DeviceConfigManager;
    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 921
    .end local v1    # "i":I
    :cond_2
    return-void
.end method

.method getDeviceConfigManager(I)Lcom/sec/internal/ims/imsservice/DeviceConfigManager;
    .locals 3
    .param p1, "phoneId"    # I

    .line 218
    const/4 v0, 0x0

    .line 219
    .local v0, "res":Lcom/sec/internal/ims/imsservice/DeviceConfigManager;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->mDeviceConfigManager:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v0, v1

    check-cast v0, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;

    .line 220
    if-nez v0, :cond_0

    .line 221
    const-string v1, "ImsSettingsProvider"

    const-string v2, "getDeviceConfigManager: Not exist."

    invoke-static {v1, p1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 223
    :cond_0
    return-object v0
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;

    .line 479
    const/4 v0, 0x0

    return-object v0
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 10
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;

    .line 484
    invoke-static {p1}, Lcom/sec/internal/ims/config/ImsUtil;->getSimSlotFromUri(Landroid/net/Uri;)I

    move-result v0

    .line 485
    .local v0, "phoneId":I
    const-string v1, "ImsSettingsProvider"

    const-string v2, "insert:"

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 486
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/SettingsProvider;->getDeviceConfigManager(I)Lcom/sec/internal/ims/imsservice/DeviceConfigManager;

    move-result-object v2

    .line 487
    .local v2, "dcm":Lcom/sec/internal/ims/imsservice/DeviceConfigManager;
    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 488
    return-object v3

    .line 491
    :cond_0
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->LOG_INSERT:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Uri["

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, "], value : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/content/ContentValues;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    invoke-direct {p0, v4, v6, v5, v6}, Lcom/sec/internal/ims/imsservice/SettingsProvider;->dumpBinderInfo(Ljava/lang/String;ZLjava/lang/String;Z)V

    .line 493
    move-object v4, p1

    .line 494
    .local v4, "uriWoFragment":Landroid/net/Uri;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "#"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/net/Uri;->getFragment()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 495
    .local v5, "frag":Ljava/lang/String;
    invoke-static {v5}, Lcom/sec/internal/ims/config/ImsUtil;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_1

    .line 496
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, ""

    invoke-virtual {v7, v5, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    .line 499
    :cond_1
    const-wide/16 v7, 0x0

    .line 500
    .local v7, "id":J
    sget-object v9, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    invoke-virtual {v9, v4}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v9

    if-eqz v9, :cond_5

    if-eq v9, v6, :cond_4

    const/4 v6, 0x4

    if-eq v9, v6, :cond_5

    const/4 v6, 0x7

    if-eq v9, v6, :cond_5

    const/16 v6, 0x9

    if-eq v9, v6, :cond_5

    const/16 v1, 0x15

    if-eq v9, v1, :cond_3

    const/16 v1, 0x18

    if-eq v9, v1, :cond_2

    packed-switch v9, :pswitch_data_0

    .line 525
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Unknown URI "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 508
    :pswitch_0
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/imsservice/SettingsProvider;->setSavedImpu(Landroid/content/ContentValues;)I

    .line 509
    goto :goto_0

    .line 511
    :pswitch_1
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getUserConfigStorage()Lcom/sec/internal/ims/imsservice/UserConfigStorage;

    move-result-object v1

    invoke-virtual {v1, p2}, Lcom/sec/internal/ims/imsservice/UserConfigStorage;->insert(Landroid/content/ContentValues;)V

    .line 512
    goto :goto_0

    .line 521
    :cond_2
    :pswitch_2
    invoke-direct {p0, v0, p2}, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sendData(ILandroid/content/ContentValues;)V

    .line 522
    invoke-virtual {v2, v4, p2}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->insertDm(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    .line 523
    goto :goto_0

    .line 517
    :cond_3
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getDebugConfigStorage()Lcom/sec/internal/ims/imsservice/DebugConfigStorage;

    move-result-object v1

    invoke-virtual {v1, v0, p2}, Lcom/sec/internal/ims/imsservice/DebugConfigStorage;->insert(ILandroid/content/ContentValues;)V

    .line 518
    goto :goto_0

    .line 514
    :cond_4
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getProfileCache()Lcom/sec/internal/ims/settings/ImsProfileCache;

    move-result-object v1

    new-instance v6, Lcom/sec/ims/settings/ImsProfile;

    invoke-direct {v6, p2}, Lcom/sec/ims/settings/ImsProfile;-><init>(Landroid/content/ContentValues;)V

    invoke-virtual {v1, v6}, Lcom/sec/internal/ims/settings/ImsProfileCache;->insert(Lcom/sec/ims/settings/ImsProfile;)I

    move-result v1

    int-to-long v7, v1

    .line 515
    goto :goto_0

    .line 505
    :cond_5
    const-string v6, "insert: not supported."

    invoke-static {v1, v0, v6}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 506
    nop

    .line 528
    :goto_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p1, v3}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 530
    invoke-static {v7, v8}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    return-object v1

    :pswitch_data_0
    .packed-switch 0xf
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onCreate()Z
    .locals 6

    .line 198
    const-string v0, "ImsSettingsProvider"

    const-string v1, "Starting ImsSettingsProvider"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->mContext:Landroid/content/Context;

    .line 201
    new-instance v1, Lcom/sec/internal/ims/util/SimpleEventLog;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->mContext:Landroid/content/Context;

    const/16 v3, 0x1f4

    invoke-direct {v1, v2, v0, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    .line 203
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->mContext:Landroid/content/Context;

    .line 204
    const-string/jumbo v2, "phone"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/TelephonyManager;

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 205
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 206
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->mDeviceConfigManager:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->mContext:Landroid/content/Context;

    invoke-direct {v4, v5, v1}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;-><init>(Landroid/content/Context;I)V

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 205
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 209
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v1

    if-nez v1, :cond_1

    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/SettingsProvider;->isMdecSecondaryDevice()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 210
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->mDeviceConfigManager:Ljava/util/Map;

    sget v2, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_1:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v3, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->mContext:Landroid/content/Context;

    sget v5, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_1:I

    invoke-direct {v3, v4, v5}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;-><init>(Landroid/content/Context;I)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 212
    const-string v1, "MDEC supported no NOSIM model : DeviceConfigManager"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 214
    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 18
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "projection"    # [Ljava/lang/String;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;
    .param p5, "sortOrder"    # Ljava/lang/String;

    .line 288
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v10, p2

    move-object/from16 v11, p3

    move-object/from16 v12, p4

    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/config/ImsUtil;->getSimSlotFromUri(Landroid/net/Uri;)I

    move-result v13

    .line 289
    .local v13, "phoneId":I
    invoke-virtual {v1, v13}, Lcom/sec/internal/ims/imsservice/SettingsProvider;->getDeviceConfigManager(I)Lcom/sec/internal/ims/imsservice/DeviceConfigManager;

    move-result-object v14

    .line 290
    .local v14, "dcm":Lcom/sec/internal/ims/imsservice/DeviceConfigManager;
    const/4 v0, 0x0

    if-nez v14, :cond_0

    .line 291
    return-object v0

    .line 294
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Uri["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, "]"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 296
    .local v3, "uriInfo":Ljava/lang/String;
    move-object/from16 v4, p1

    .line 297
    .local v4, "uriWoFragment":Landroid/net/Uri;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "#"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getFragment()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    .line 298
    .local v15, "frag":Ljava/lang/String;
    invoke-static {v15}, Lcom/sec/internal/ims/config/ImsUtil;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result v5

    const-string v6, ""

    if-nez v5, :cond_1

    .line 299
    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v15, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    move-object v9, v4

    goto :goto_0

    .line 298
    :cond_1
    move-object v9, v4

    .line 302
    .end local v4    # "uriWoFragment":Landroid/net/Uri;
    .local v9, "uriWoFragment":Landroid/net/Uri;
    :goto_0
    if-eqz v11, :cond_2

    .line 303
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", sel : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 305
    :cond_2
    if-eqz v10, :cond_3

    .line 306
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", pro : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p2 .. p2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object v8, v3

    goto :goto_1

    .line 305
    :cond_3
    move-object v8, v3

    .line 309
    .end local v3    # "uriInfo":Ljava/lang/String;
    .local v8, "uriInfo":Ljava/lang/String;
    :goto_1
    invoke-static {}, Lcom/sec/internal/ims/util/IMSLog;->isShipBuild()Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_4

    .line 310
    iget-object v3, v1, Lcom/sec/internal/ims/imsservice/SettingsProvider;->LOG_QUERY:Ljava/lang/String;

    invoke-direct {v1, v3, v4, v8, v4}, Lcom/sec/internal/ims/imsservice/SettingsProvider;->dumpBinderInfo(Ljava/lang/String;ZLjava/lang/String;Z)V

    .line 313
    :cond_4
    sget-object v3, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    invoke-virtual {v3, v9}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v3

    const-string v7, "mnoname"

    const-string/jumbo v0, "profile"

    const-string v5, "ImsSettingsProvider"

    packed-switch v3, :pswitch_data_0

    .line 471
    :pswitch_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unknown Uri: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v13, v0}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 472
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unknown URI "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 380
    :pswitch_1
    invoke-virtual {v14, v10}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->queryImsUserSetting([Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0

    .line 445
    :pswitch_2
    new-instance v0, Landroid/database/MatrixCursor;

    const-string/jumbo v3, "smkupdatedinfo"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    move-object v3, v0

    .line 446
    .local v3, "cur":Landroid/database/MatrixCursor;
    const/4 v7, 0x0

    .line 448
    .local v7, "updatedInfo":Ljava/lang/String;
    :try_start_0
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/SettingsProvider;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/settings/ImsAutoUpdate;

    move-result-object v0

    .line 449
    invoke-virtual {v0}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->getDownloadConfig()Lcom/google/gson/JsonObject;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/JsonObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v7, v0

    .line 452
    goto :goto_2

    .line 450
    :catch_0
    move-exception v0

    .line 451
    .local v0, "e":Ljava/lang/Exception;
    const-string v4, "failed to get SMK Updated Information"

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 453
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_2
    if-eqz v7, :cond_5

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_5

    .line 454
    const-string/jumbo v0, "updated info return, query to ImsSettings"

    invoke-static {v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 455
    invoke-virtual {v3}, Landroid/database/MatrixCursor;->newRow()Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    .line 456
    return-object v3

    .line 461
    .end local v3    # "cur":Landroid/database/MatrixCursor;
    .end local v7    # "updatedInfo":Ljava/lang/String;
    :cond_5
    :pswitch_3
    const-string v0, ""

    .line 462
    .local v0, "gcfInitRat":Ljava/lang/String;
    const/4 v3, -0x1

    iget-object v4, v1, Lcom/sec/internal/ims/imsservice/SettingsProvider;->mContext:Landroid/content/Context;

    const-string v5, "gcf_init_rat"

    const/4 v7, 0x0

    invoke-static {v3, v4, v5, v7, v7}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 464
    .local v3, "sp":Landroid/content/SharedPreferences;
    const-string/jumbo v4, "rat"

    invoke-interface {v3, v4, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 465
    new-instance v5, Landroid/database/MatrixCursor;

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    invoke-direct {v5, v4}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    move-object v4, v5

    .line 466
    .local v4, "cur":Landroid/database/MatrixCursor;
    invoke-virtual {v4}, Landroid/database/MatrixCursor;->newRow()Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    .line 467
    return-object v4

    .line 427
    .end local v0    # "gcfInitRat":Ljava/lang/String;
    .end local v3    # "sp":Landroid/content/SharedPreferences;
    .end local v4    # "cur":Landroid/database/MatrixCursor;
    :pswitch_4
    new-instance v0, Landroid/database/MatrixCursor;

    const-string/jumbo v3, "secretkey"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 428
    .local v0, "cur":Landroid/database/MatrixCursor;
    invoke-virtual {v0}, Landroid/database/MatrixCursor;->newRow()Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v3

    const-string v4, "3C061A6726A7E3CAF9634D43D93CAC61"

    invoke-virtual {v3, v4}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    .line 429
    return-object v0

    .line 439
    .end local v0    # "cur":Landroid/database/MatrixCursor;
    :pswitch_5
    new-instance v0, Landroid/database/MatrixCursor;

    const-string/jumbo v3, "simmobility"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 440
    .restart local v0    # "cur":Landroid/database/MatrixCursor;
    invoke-virtual {v0}, Landroid/database/MatrixCursor;->newRow()Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v3

    invoke-static {v13}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getInstance(I)Lcom/sec/internal/ims/imsservice/SlotBasedConfig;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->isSimMobilityActivated()Z

    move-result v4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    .line 441
    return-object v0

    .line 433
    .end local v0    # "cur":Landroid/database/MatrixCursor;
    :pswitch_6
    new-instance v0, Landroid/database/MatrixCursor;

    const-string/jumbo v3, "rcs_ver"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 434
    .restart local v0    # "cur":Landroid/database/MatrixCursor;
    invoke-virtual {v0}, Landroid/database/MatrixCursor;->newRow()Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v3

    const-string v4, "6.0.2"

    invoke-virtual {v3, v4}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    .line 435
    return-object v0

    .line 409
    .end local v0    # "cur":Landroid/database/MatrixCursor;
    :pswitch_7
    new-instance v0, Landroid/database/MatrixCursor;

    const-string v3, "NVLIST"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 410
    .local v0, "cursor":Landroid/database/MatrixCursor;
    invoke-virtual {v14}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getNvList()Ljava/util/ArrayList;

    move-result-object v3

    if-eqz v3, :cond_6

    invoke-virtual {v14}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getNvList()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_6

    .line 411
    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    .line 412
    invoke-virtual {v14}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getNvList()Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    .line 411
    invoke-virtual {v0, v3}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 415
    :cond_6
    return-object v0

    .line 399
    .end local v0    # "cursor":Landroid/database/MatrixCursor;
    :pswitch_8
    invoke-virtual {v9}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    const-string v3, "*"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 400
    const/4 v0, 0x1

    move-object v3, v14

    move-object v4, v9

    move-object/from16 v5, p2

    move-object/from16 v6, p3

    move-object/from16 v7, p4

    move-object/from16 v16, v8

    .end local v8    # "uriInfo":Ljava/lang/String;
    .local v16, "uriInfo":Ljava/lang/String;
    move-object/from16 v8, p5

    move-object/from16 v17, v9

    .end local v9    # "uriWoFragment":Landroid/net/Uri;
    .local v17, "uriWoFragment":Landroid/net/Uri;
    move v9, v0

    invoke-virtual/range {v3 .. v9}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->queryDm(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Z)Landroid/database/Cursor;

    move-result-object v0

    return-object v0

    .line 399
    .end local v16    # "uriInfo":Ljava/lang/String;
    .end local v17    # "uriWoFragment":Landroid/net/Uri;
    .restart local v8    # "uriInfo":Ljava/lang/String;
    .restart local v9    # "uriWoFragment":Landroid/net/Uri;
    :cond_7
    move-object/from16 v16, v8

    move-object/from16 v17, v9

    .end local v8    # "uriInfo":Ljava/lang/String;
    .end local v9    # "uriWoFragment":Landroid/net/Uri;
    .restart local v16    # "uriInfo":Ljava/lang/String;
    .restart local v17    # "uriWoFragment":Landroid/net/Uri;
    goto :goto_3

    .line 419
    .end local v16    # "uriInfo":Ljava/lang/String;
    .end local v17    # "uriWoFragment":Landroid/net/Uri;
    .restart local v8    # "uriInfo":Ljava/lang/String;
    .restart local v9    # "uriWoFragment":Landroid/net/Uri;
    :pswitch_9
    new-instance v0, Landroid/database/MatrixCursor;

    const-string v3, "hassim"

    const-string v4, "mvnoname"

    filled-new-array {v7, v4, v3}, [Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 421
    .restart local v0    # "cursor":Landroid/database/MatrixCursor;
    invoke-virtual {v0}, Landroid/database/MatrixCursor;->newRow()Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v5

    invoke-virtual {v14}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getMnoName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v7, v6}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/String;Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v5

    .line 422
    invoke-virtual {v14}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getMvnoName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v4, v6}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/String;Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v4

    .line 423
    invoke-virtual {v14}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getHasSim()Z

    move-result v5

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-virtual {v4, v3, v5}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/String;Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    .line 424
    return-object v0

    .line 396
    .end local v0    # "cursor":Landroid/database/MatrixCursor;
    :pswitch_a
    invoke-virtual {v14}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getDebugConfigStorage()Lcom/sec/internal/ims/imsservice/DebugConfigStorage;

    move-result-object v0

    invoke-virtual {v0, v13, v10}, Lcom/sec/internal/ims/imsservice/DebugConfigStorage;->query(I[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0

    .line 393
    :pswitch_b
    invoke-virtual {v14}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->queryGcfConfig()Landroid/database/Cursor;

    move-result-object v0

    return-object v0

    .line 325
    :pswitch_c
    const/4 v3, 0x0

    aget-object v0, v12, v3

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/imsservice/SettingsProvider;->getSavedImpu(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0

    .line 390
    :pswitch_d
    invoke-virtual {v14}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getUserConfigStorage()Lcom/sec/internal/ims/imsservice/UserConfigStorage;

    move-result-object v0

    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/imsservice/UserConfigStorage;->query([Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0

    .line 313
    :pswitch_e
    move-object/from16 v16, v8

    move-object/from16 v17, v9

    .line 405
    .end local v8    # "uriInfo":Ljava/lang/String;
    .end local v9    # "uriWoFragment":Landroid/net/Uri;
    .restart local v16    # "uriInfo":Ljava/lang/String;
    .restart local v17    # "uriWoFragment":Landroid/net/Uri;
    :goto_3
    const/4 v9, 0x0

    move-object v3, v14

    move-object/from16 v4, v17

    move-object/from16 v5, p2

    move-object/from16 v6, p3

    move-object/from16 v7, p4

    move-object/from16 v8, p5

    invoke-virtual/range {v3 .. v9}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->queryDm(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Z)Landroid/database/Cursor;

    move-result-object v0

    return-object v0

    .line 384
    .end local v16    # "uriInfo":Ljava/lang/String;
    .end local v17    # "uriWoFragment":Landroid/net/Uri;
    .restart local v8    # "uriInfo":Ljava/lang/String;
    .restart local v9    # "uriWoFragment":Landroid/net/Uri;
    :pswitch_f
    move-object/from16 v16, v8

    move-object/from16 v17, v9

    .end local v8    # "uriInfo":Ljava/lang/String;
    .end local v9    # "uriWoFragment":Landroid/net/Uri;
    .restart local v16    # "uriInfo":Ljava/lang/String;
    .restart local v17    # "uriWoFragment":Landroid/net/Uri;
    if-nez v10, :cond_8

    .line 385
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/SettingsProvider;->getAllServiceSwitches()Ljava/util/ArrayList;

    move-result-object v0

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    move-object v10, v0

    .line 387
    .end local p2    # "projection":[Ljava/lang/String;
    .local v10, "projection":[Ljava/lang/String;
    :cond_8
    invoke-virtual {v14, v10}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->queryImsSwitch([Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0

    .line 377
    .end local v10    # "projection":[Ljava/lang/String;
    .end local v16    # "uriInfo":Ljava/lang/String;
    .end local v17    # "uriWoFragment":Landroid/net/Uri;
    .restart local v8    # "uriInfo":Ljava/lang/String;
    .restart local v9    # "uriWoFragment":Landroid/net/Uri;
    .restart local p2    # "projection":[Ljava/lang/String;
    :pswitch_10
    invoke-virtual {v14}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getGlobalSettingsRepo()Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    move-result-object v0

    invoke-virtual {v0, v10, v11, v12}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->query([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0

    .line 365
    :pswitch_11
    move-object/from16 v16, v8

    move-object/from16 v17, v9

    .end local v8    # "uriInfo":Ljava/lang/String;
    .end local v9    # "uriWoFragment":Landroid/net/Uri;
    .restart local v16    # "uriInfo":Ljava/lang/String;
    .restart local v17    # "uriWoFragment":Landroid/net/Uri;
    new-instance v3, Landroid/database/MatrixCursor;

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 366
    .local v3, "cursor":Landroid/database/MatrixCursor;
    nop

    .line 367
    invoke-virtual {v14}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getProfileCache()Lcom/sec/internal/ims/settings/ImsProfileCache;

    move-result-object v4

    .line 368
    invoke-virtual/range {v17 .. v17}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 367
    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/settings/ImsProfileCache;->getProfile(I)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    .line 370
    .local v4, "profile":Lcom/sec/ims/settings/ImsProfile;
    if-eqz v4, :cond_9

    .line 371
    invoke-virtual {v3}, Landroid/database/MatrixCursor;->newRow()Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v5

    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->toJson()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v0, v6}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/String;Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    .line 373
    :cond_9
    return-object v3

    .line 332
    .end local v3    # "cursor":Landroid/database/MatrixCursor;
    .end local v4    # "profile":Lcom/sec/ims/settings/ImsProfile;
    .end local v16    # "uriInfo":Ljava/lang/String;
    .end local v17    # "uriWoFragment":Landroid/net/Uri;
    .restart local v8    # "uriInfo":Ljava/lang/String;
    .restart local v9    # "uriWoFragment":Landroid/net/Uri;
    :pswitch_12
    move-object/from16 v16, v8

    move-object/from16 v17, v9

    .end local v8    # "uriInfo":Ljava/lang/String;
    .end local v9    # "uriWoFragment":Landroid/net/Uri;
    .restart local v16    # "uriInfo":Ljava/lang/String;
    .restart local v17    # "uriWoFragment":Landroid/net/Uri;
    new-instance v3, Landroid/database/MatrixCursor;

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 335
    .restart local v3    # "cursor":Landroid/database/MatrixCursor;
    invoke-static/range {p3 .. p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_e

    .line 336
    const-string v4, "="

    invoke-virtual {v11, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    const/4 v6, 0x1

    add-int/2addr v4, v6

    invoke-virtual {v11, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 337
    .local v4, "token":Ljava/lang/String;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "ImsProfile query with  "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v13, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 338
    const-string v6, "mdmn_type"

    invoke-virtual {v11, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_a

    .line 340
    invoke-virtual {v14}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getProfileCache()Lcom/sec/internal/ims/settings/ImsProfileCache;

    move-result-object v5

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/settings/ImsProfileCache;->getProfileListByMdmnType(Ljava/lang/String;)Ljava/util/List;

    move-result-object v5

    .local v5, "profiles":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/settings/ImsProfile;>;"
    goto :goto_4

    .line 341
    .end local v5    # "profiles":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/settings/ImsProfile;>;"
    :cond_a
    const-string/jumbo v6, "salescode"

    invoke-virtual {v11, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_b

    .line 342
    const-string v6, "Not supported selection, sales code"

    invoke-static {v5, v13, v6}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 343
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .restart local v5    # "profiles":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/settings/ImsProfile;>;"
    goto :goto_4

    .line 344
    .end local v5    # "profiles":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/settings/ImsProfile;>;"
    :cond_b
    const-string v6, "mccmnc"

    invoke-virtual {v11, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_c

    .line 345
    const-string v6, "Not supported selection, MCCMNC"

    invoke-static {v5, v13, v6}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 346
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .restart local v5    # "profiles":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/settings/ImsProfile;>;"
    goto :goto_4

    .line 347
    .end local v5    # "profiles":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/settings/ImsProfile;>;"
    :cond_c
    invoke-virtual {v11, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_d

    .line 348
    invoke-virtual {v14}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getGlobalSettingsRepo()Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->getGlobalGcEnabled()Z

    move-result v5

    .line 349
    .local v5, "isGlobalGcEnabled":Z
    invoke-virtual {v14}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getProfileCache()Lcom/sec/internal/ims/settings/ImsProfileCache;

    move-result-object v6

    invoke-virtual {v6, v4, v5}, Lcom/sec/internal/ims/settings/ImsProfileCache;->getProfileListByMnoName(Ljava/lang/String;Z)Ljava/util/List;

    move-result-object v5

    .line 350
    .local v5, "profiles":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/settings/ImsProfile;>;"
    goto :goto_4

    .line 351
    .end local v5    # "profiles":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/settings/ImsProfile;>;"
    :cond_d
    const-string v6, "Not supported selection"

    invoke-static {v5, v13, v6}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 352
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 354
    .end local v4    # "token":Ljava/lang/String;
    .restart local v5    # "profiles":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/settings/ImsProfile;>;"
    :goto_4
    goto :goto_5

    .line 355
    .end local v5    # "profiles":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/settings/ImsProfile;>;"
    :cond_e
    invoke-virtual {v14}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getProfileCache()Lcom/sec/internal/ims/settings/ImsProfileCache;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/settings/ImsProfileCache;->getAllProfileList()Ljava/util/List;

    move-result-object v5

    .line 358
    .restart local v5    # "profiles":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/settings/ImsProfile;>;"
    :goto_5
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_6
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_f

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/ims/settings/ImsProfile;

    .line 359
    .local v6, "p":Lcom/sec/ims/settings/ImsProfile;
    invoke-virtual {v3}, Landroid/database/MatrixCursor;->newRow()Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v7

    invoke-virtual {v6}, Lcom/sec/ims/settings/ImsProfile;->toJson()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v0, v8}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/String;Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    .line 360
    .end local v6    # "p":Lcom/sec/ims/settings/ImsProfile;
    goto :goto_6

    .line 361
    :cond_f
    return-object v3

    .line 320
    .end local v3    # "cursor":Landroid/database/MatrixCursor;
    .end local v5    # "profiles":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/settings/ImsProfile;>;"
    .end local v16    # "uriInfo":Ljava/lang/String;
    .end local v17    # "uriWoFragment":Landroid/net/Uri;
    .restart local v8    # "uriInfo":Ljava/lang/String;
    .restart local v9    # "uriWoFragment":Landroid/net/Uri;
    :pswitch_13
    move-object/from16 v16, v8

    move-object/from16 v17, v9

    .end local v8    # "uriInfo":Ljava/lang/String;
    .end local v9    # "uriWoFragment":Landroid/net/Uri;
    .restart local v16    # "uriInfo":Ljava/lang/String;
    .restart local v17    # "uriWoFragment":Landroid/net/Uri;
    const-string/jumbo v0, "query: not supported."

    invoke-static {v5, v13, v0}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 322
    nop

    .line 474
    const/4 v0, 0x0

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_0
        :pswitch_10
        :pswitch_13
        :pswitch_0
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_f
        :pswitch_0
        :pswitch_f
        :pswitch_0
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_0
        :pswitch_b
        :pswitch_0
        :pswitch_a
        :pswitch_0
        :pswitch_9
        :pswitch_e
        :pswitch_8
        :pswitch_7
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_2
        :pswitch_3
        :pswitch_1
    .end packed-switch
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 16
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;

    .line 582
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const/4 v3, 0x1

    .line 583
    .local v3, "notifyChange":Z
    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/config/ImsUtil;->getSimSlotFromUri(Landroid/net/Uri;)I

    move-result v4

    .line 584
    .local v4, "phoneId":I
    const-string v5, "ImsSettingsProvider"

    const-string/jumbo v6, "update:"

    invoke-static {v5, v4, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 585
    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/imsservice/SettingsProvider;->getDeviceConfigManager(I)Lcom/sec/internal/ims/imsservice/DeviceConfigManager;

    move-result-object v6

    .line 586
    .local v6, "dcm":Lcom/sec/internal/ims/imsservice/DeviceConfigManager;
    const/4 v7, 0x0

    if-nez v6, :cond_0

    .line 587
    return v7

    .line 590
    :cond_0
    iget-object v8, v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->LOG_UPDATE:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Uri["

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v10, "], value : "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p2 .. p2}, Landroid/content/ContentValues;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x1

    invoke-direct {v0, v8, v10, v9, v10}, Lcom/sec/internal/ims/imsservice/SettingsProvider;->dumpBinderInfo(Ljava/lang/String;ZLjava/lang/String;Z)V

    .line 592
    move-object/from16 v8, p1

    .line 593
    .local v8, "uriWoFragment":Landroid/net/Uri;
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "#"

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getFragment()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 594
    .local v9, "frag":Ljava/lang/String;
    invoke-static {v9}, Lcom/sec/internal/ims/config/ImsUtil;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_1

    .line 595
    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v11

    const-string v12, ""

    invoke-virtual {v11, v9, v12}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v8

    .line 598
    :cond_1
    const/4 v11, 0x0

    .line 599
    .local v11, "count":I
    sget-object v12, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sUriMatcher:Landroid/content/UriMatcher;

    invoke-virtual {v12, v8}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v12

    const/4 v13, 0x0

    packed-switch v12, :pswitch_data_0

    .line 741
    :pswitch_0
    move-object/from16 v10, p3

    move-object/from16 v12, p4

    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Unknown URI "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 688
    :pswitch_1
    const-string v7, "name"

    invoke-virtual {v2, v7}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 689
    .local v7, "name":Ljava/lang/String;
    const-string/jumbo v10, "value"

    invoke-virtual {v2, v10}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    .line 690
    .local v10, "value":I
    invoke-virtual {v6, v7, v10}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->setImsUserSetting(Ljava/lang/String;I)V

    .line 691
    move-object/from16 v10, p3

    move-object/from16 v12, p4

    goto/16 :goto_0

    .line 737
    .end local v7    # "name":Ljava/lang/String;
    .end local v10    # "value":I
    :pswitch_2
    invoke-virtual {v6, v2}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->updateGcfInitRat(Landroid/content/ContentValues;)V

    .line 738
    move-object/from16 v10, p3

    move-object/from16 v12, p4

    goto/16 :goto_0

    .line 650
    :pswitch_3
    const-string/jumbo v12, "update: SMK DownloadConfig."

    invoke-static {v5, v4, v12}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 651
    const v12, 0x10040010

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v15, ",SMK UPDATE"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v12, v14}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 653
    iget-object v12, v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->mContext:Landroid/content/Context;

    invoke-static {v12}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/settings/ImsAutoUpdate;

    move-result-object v12

    .line 654
    .local v12, "autoUpdate":Lcom/sec/internal/ims/settings/ImsAutoUpdate;
    sget-object v14, Lcom/sec/internal/ims/imsservice/ImsConstants;->DOWNLOAD_CONFIG:Ljava/lang/String;

    invoke-virtual {v2, v14}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v14}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->updateDownloadConfig(Ljava/lang/String;)V

    .line 656
    const-string/jumbo v14, "remove_mnomap"

    invoke-virtual {v12, v7, v14}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->getMnomap(ILjava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v14

    sget-object v15, Lcom/google/gson/JsonNull;->INSTANCE:Lcom/google/gson/JsonNull;

    if-ne v14, v15, :cond_2

    .line 658
    const-string v14, "add_mnomap"

    invoke-virtual {v12, v7, v14}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->getMnomap(ILjava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v14

    sget-object v15, Lcom/google/gson/JsonNull;->INSTANCE:Lcom/google/gson/JsonNull;

    if-eq v14, v15, :cond_3

    :cond_2
    move v7, v10

    .line 660
    .local v7, "isMnoMapUpdated":Z
    :cond_3
    invoke-direct {v0, v7}, Lcom/sec/internal/ims/imsservice/SettingsProvider;->resetStoredConfig(Z)V

    .line 661
    if-eqz v7, :cond_4

    .line 662
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v10

    .line 663
    const-string v14, "content://com.sec.ims.settings/mnomap_downloadconfig"

    invoke-static {v14}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v14

    .line 662
    invoke-virtual {v10, v14, v13}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 664
    const/4 v3, 0x0

    move-object/from16 v10, p3

    move-object/from16 v12, p4

    goto/16 :goto_0

    .line 661
    :cond_4
    move-object/from16 v10, p3

    move-object/from16 v12, p4

    goto/16 :goto_0

    .line 684
    .end local v7    # "isMnoMapUpdated":Z
    .end local v12    # "autoUpdate":Lcom/sec/internal/ims/settings/ImsAutoUpdate;
    :pswitch_4
    new-instance v7, Lcom/sec/internal/ims/config/adapters/StorageAdapter;

    invoke-direct {v7}, Lcom/sec/internal/ims/config/adapters/StorageAdapter;-><init>()V

    iget-object v10, v0, Lcom/sec/internal/ims/imsservice/SettingsProvider;->mContext:Landroid/content/Context;

    invoke-virtual {v7, v10}, Lcom/sec/internal/ims/config/adapters/StorageAdapter;->forceDeleteALL(Landroid/content/Context;)V

    .line 685
    move-object/from16 v10, p3

    move-object/from16 v12, p4

    goto/16 :goto_0

    .line 732
    :pswitch_5
    invoke-direct {v0, v4, v2}, Lcom/sec/internal/ims/imsservice/SettingsProvider;->sendData(ILandroid/content/ContentValues;)V

    .line 733
    move-object/from16 v10, p3

    move-object/from16 v12, p4

    invoke-virtual {v6, v8, v2, v10, v12}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->updateDm(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 734
    goto/16 :goto_0

    .line 728
    :pswitch_6
    move-object/from16 v10, p3

    move-object/from16 v12, p4

    invoke-virtual {v6, v2}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->updateMno(Landroid/content/ContentValues;)V

    .line 729
    goto/16 :goto_0

    .line 724
    :pswitch_7
    move-object/from16 v10, p3

    move-object/from16 v12, p4

    invoke-virtual {v6, v2}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->updateWificallingProperty(Landroid/content/ContentValues;)V

    .line 725
    goto/16 :goto_0

    .line 720
    :pswitch_8
    move-object/from16 v10, p3

    move-object/from16 v12, p4

    invoke-virtual {v6, v2}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->updateDnsBlock(Landroid/content/ContentValues;)V

    .line 721
    goto/16 :goto_0

    .line 716
    :pswitch_9
    move-object/from16 v10, p3

    move-object/from16 v12, p4

    invoke-virtual {v6, v2}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->updateGcfConfig(Landroid/content/ContentValues;)V

    .line 717
    goto/16 :goto_0

    .line 712
    :pswitch_a
    move-object/from16 v10, p3

    move-object/from16 v12, p4

    invoke-virtual {v6, v2}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->updateProvisioningProperty(Landroid/content/ContentValues;)V

    .line 713
    goto/16 :goto_0

    .line 708
    :pswitch_b
    move-object/from16 v10, p3

    move-object/from16 v12, p4

    const-string/jumbo v7, "update: not supported in NV_STORAGE. use insert"

    invoke-static {v5, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 709
    goto/16 :goto_0

    .line 704
    :pswitch_c
    move-object/from16 v10, p3

    move-object/from16 v12, p4

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->resetImsSwitch()V

    .line 705
    goto/16 :goto_0

    .line 695
    :pswitch_d
    move-object/from16 v10, p3

    move-object/from16 v12, p4

    const-string/jumbo v7, "service"

    invoke-virtual {v2, v7}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 696
    .local v7, "service":Ljava/lang/String;
    const-string v14, "enabled"

    invoke-virtual {v2, v14}, Landroid/content/ContentValues;->getAsBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v14

    .line 697
    .local v14, "enabled":Z
    const-string v15, "ipme"

    invoke-virtual {v15, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_5

    .line 698
    const/4 v3, 0x0

    .line 700
    :cond_5
    invoke-virtual {v6, v7, v14}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->enableImsSwitch(Ljava/lang/String;Z)V

    .line 701
    goto/16 :goto_0

    .line 678
    .end local v7    # "service":Ljava/lang/String;
    .end local v14    # "enabled":Z
    :pswitch_e
    move-object/from16 v10, p3

    move-object/from16 v12, p4

    const-string/jumbo v7, "update: reset."

    invoke-static {v5, v4, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 679
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getGlobalSettingsRepo()Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->reset()V

    .line 680
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getGlobalSettingsRepo()Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->load()V

    .line 681
    goto/16 :goto_0

    .line 674
    :pswitch_f
    move-object/from16 v10, p3

    move-object/from16 v12, p4

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getGlobalSettingsRepo()Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    move-result-object v7

    invoke-virtual {v7, v2}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->update(Landroid/content/ContentValues;)V

    .line 675
    goto/16 :goto_0

    .line 669
    :pswitch_10
    move-object/from16 v10, p3

    move-object/from16 v12, p4

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->restoreDefaultImsProfile()Z

    .line 670
    goto/16 :goto_0

    .line 631
    :pswitch_11
    move-object/from16 v10, p3

    move-object/from16 v12, p4

    invoke-virtual {v8}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 633
    .local v7, "id":I
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getGlobalSettingsRepo()Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    move-result-object v14

    invoke-virtual {v14}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->getPreviousMno()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v14

    .line 634
    .local v14, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getProfileCache()Lcom/sec/internal/ims/settings/ImsProfileCache;

    move-result-object v15

    invoke-virtual {v15, v7}, Lcom/sec/internal/ims/settings/ImsProfileCache;->getProfile(I)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v15

    invoke-virtual {v15}, Lcom/sec/ims/settings/ImsProfile;->getBadEventExpiry()I

    move-result v15

    .line 635
    .local v15, "badEventExpiry":I
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getProfileCache()Lcom/sec/internal/ims/settings/ImsProfileCache;

    move-result-object v13

    invoke-virtual {v13, v7}, Lcom/sec/internal/ims/settings/ImsProfileCache;->getProfile(I)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v13

    invoke-virtual {v13}, Lcom/sec/ims/settings/ImsProfile;->getExtendedPublishTimer()I

    move-result v13

    .line 637
    .local v13, "extendedPublishTimer":I
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getProfileCache()Lcom/sec/internal/ims/settings/ImsProfileCache;

    move-result-object v0

    invoke-virtual {v0, v7, v2}, Lcom/sec/internal/ims/settings/ImsProfileCache;->update(ILandroid/content/ContentValues;)I

    move-result v11

    .line 638
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-ne v14, v0, :cond_7

    .line 639
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getProfileCache()Lcom/sec/internal/ims/settings/ImsProfileCache;

    move-result-object v0

    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/settings/ImsProfileCache;->getProfile(I)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getBadEventExpiry()I

    move-result v0

    if-ne v15, v0, :cond_6

    .line 640
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getProfileCache()Lcom/sec/internal/ims/settings/ImsProfileCache;

    move-result-object v0

    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/settings/ImsProfileCache;->getProfile(I)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    .line 641
    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getExtendedPublishTimer()I

    move-result v0

    if-eq v13, v0, :cond_7

    .line 643
    :cond_6
    const-string/jumbo v0, "update : badEventExpiry or badEventExpiry for ATT"

    invoke-static {v5, v4, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 644
    return v11

    .line 610
    .end local v7    # "id":I
    .end local v13    # "extendedPublishTimer":I
    .end local v14    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v15    # "badEventExpiry":I
    :pswitch_12
    move-object/from16 v10, p3

    move-object/from16 v12, p4

    const-string/jumbo v0, "update: Bulk edit not supported."

    invoke-static {v5, v4, v0}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 611
    return v7

    .line 606
    :pswitch_13
    move-object/from16 v10, p3

    move-object/from16 v12, p4

    const-string/jumbo v0, "update: not supported."

    invoke-static {v5, v4, v0}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 607
    nop

    .line 744
    :cond_7
    :goto_0
    if-eqz v3, :cond_8

    .line 745
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "notifyChange uri ["

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, "]"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 746
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v5, 0x0

    invoke-virtual {v0, v1, v5}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 748
    :cond_8
    return v11

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_f
        :pswitch_e
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_d
        :pswitch_c
        :pswitch_d
        :pswitch_0
        :pswitch_b
        :pswitch_0
        :pswitch_13
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
